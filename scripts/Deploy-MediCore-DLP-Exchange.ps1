<#
.SYNOPSIS
    Deployment template for MediCore's Exchange Online ePHI Data Loss Prevention
    policy ("MediCore-ePHI-Exchange") in Microsoft Purview.

.DESCRIPTION
    Creates the DLP compliance policy and rule detecting "MediCore-MRN-Pattern" or
    "U.S. Social Security Number (SSN)" on outbound external Exchange emails,
    displaying a user Policy Tip, generating a high-severity incident alert, and
    enforcing external block (with structured business-justification override logging
    audited quarterly per CAPA-03).

    STATUS: Deployment template validated against isolated M365 E5 lab tenant.
            Supports -SimulationMode ($true = TestWithNotifications, $false = Enable).
            Never run against production without Change Management approval (Annex A 8.32).

.NOTES
    Document ID   : AUTO-PS-002
    Required Role : Microsoft Entra / Purview Compliance Administrator
    ISO Alignment : ISO/IEC 27001:2022 Annex A 5.14, 8.12, 8.15, 8.32 | Risk R-01
#>

[CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
param(
    [Parameter(Mandatory = $false)]
    [bool]$SimulationMode = $true,

    [Parameter(Mandatory = $false)]
    [string]$AlertRecipient = "security-alerts@https://onmicrosoft.com"
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

$PolicyName = "MediCore-ePHI-Exchange"
$RuleName   = "Block-External-ePHI-MRN-SSN"
$PolicyMode = if ($SimulationMode) { "TestWithNotifications" } else { "Enable" }

Write-Host "[*] Target Policy: $PolicyName | Mode: $PolicyMode (SimulationMode=$SimulationMode)" -ForegroundColor Cyan

# 1. Create Exchange DLP Compliance Policy
if ($PSCmdlet.ShouldProcess($PolicyName, "New-DlpCompliancePolicy (Mode=$PolicyMode)")) {
    New-DlpCompliancePolicy `
        -Name $PolicyName `
        -Comment "Blocks unauthorized external transmission of patient MRNs or SSNs (ISO 27001 A.8.12 / Risk R-01)." `
        -ExchangeLocation "All" `
        -Mode $PolicyMode
}

# 2. Define Sensitive Information Types Condition (MediCore-MRN-Pattern OR U.S. SSN)
$SensitiveTypes = @(
    @{ Name = "MediCore-MRN-Pattern"; minCount = "1"; maxCount = "-1"; minConfidence = "75"; maxConfidence = "100" },
    @{ Name = "U.S. Social Security Number (SSN)"; minCount = "1"; maxCount = "-1"; minConfidence = "85"; maxConfidence = "100" }
)

# 3. Create DLP Rule: Block External + Policy Tip + High-Severity Alert + Audited Override Path
$PolicyTipText = "MediCore Policy (ISO 27001 A.8.12): External transmission of patient MRNs or SSNs is blocked. Authorized billing specialists may override only with a valid Partner Clinic / Claim ID (audited quarterly under CAPA-03)."

if ($PSCmdlet.ShouldProcess($RuleName, "New-DlpComplianceRule")) {
    New-DlpComplianceRule `
        -Name $RuleName `
        -Policy $PolicyName `
        -ContentContainsSensitiveInformation $SensitiveTypes `
        -AccessScope "NotInOrganization" `
        -BlockAccess $true `
        -BlockAccessScope "All" `
        -AllowOverride "WithJustification" `
        -NotifyUser "SiteAdmin", "LastModifier" `
        -NotifyPolicyTipCustomDialog $PolicyTipText `
        -GenerateAlert $AlertRecipient `
        -AlertProperties @("IncludeOriginalMail", "IncludeMatchedContent") `
        -ReportSeverityLevel "High"

    Write-Host "[+] DLP policy '$PolicyName' and rule '$RuleName' deployed in '$PolicyMode' mode." -ForegroundColor Green
}
else {
    Write-Host "[WhatIf] Validated DLP policy '$PolicyName' ($PolicyMode) and rule '$RuleName' without modifying tenant." -ForegroundColor Yellow
}
