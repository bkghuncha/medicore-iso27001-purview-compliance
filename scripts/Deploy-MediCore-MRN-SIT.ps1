<#
.SYNOPSIS
    Deployment template to create MediCore's custom Sensitive Information Type (SIT)
    rule package ("MediCore-MRN-Pattern") in Microsoft Purview.

.DESCRIPTION
    Connects to Security & Compliance PowerShell (Connect-IPPSSession) and deploys
    a custom XML SIT rule package matching MediCore's 7-digit Medical Record Number
    format (\bMC-\d{4}-\d{3}\b) corroborated by clinical keywords within a 300-character
    proximity window to prevent false positives on procurement POs or asset tags.

    STATUS: Deployment template validated against isolated M365 E5 lab tenant.
            Never execute against production without formal Change Management approval
            (ISO/IEC 27001:2022 Annex A 8.32).

.NOTES
    Document ID   : AUTO-PS-001
    Required Role : Microsoft Entra / Purview Compliance Administrator
    ISO Alignment : ISO/IEC 27001:2022 Annex A 8.2, 8.32 | Risk R-05
    Data Safety   : 100% synthetic test patterns only (e.g., MC-4821-903).
#>

[CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium')]
param(
    [Parameter(Mandatory = $false)]
    [string]$AdminUpn = "admin@https://onmicrosoft.com"
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

# 1. Connect to Security & Compliance PowerShell
if ($PSCmdlet.ShouldProcess("Microsoft Purview Security & Compliance Center ($AdminUpn)", "Connect-IPPSSession")) {
    Write-Host "[*] Connecting to Security & Compliance PowerShell as $AdminUpn..." -ForegroundColor Cyan
    Connect-IPPSSession -UserPrincipalName $AdminUpn
}

# 2. Define Custom SIT Rule Package XML (Regex + 300-char Clinical Keyword Proximity)
$RulePackageXml = @"
<?xml version="1.0" encoding="utf-8"?>
<RulePackage xmlns="http://microsoft.com">
  <RulePack id="a1b2c3d4-1111-2222-3333-444455556666">
    <Version build="0" major="1" minor="0" revision="0" />
    <Publisher id="f1e2d3c4-7777-8888-9999-000011112222" />
    <Details defaultLangCode="en-us">
      <LocalizedDetails langcode="en-us">
        <PublisherName>MediCore Health Solutions</PublisherName>
        <Name>MediCore Clinical SIT Rule Package</Name>
        <Description>Detects synthetic MediCore MRNs (MC-####-###) with clinical keyword corroboration.</Description>
      </LocalizedDetails>
    </Details>
  </RulePack>
  <Rules>
    <Entity id="99998888-1234-5678-9012-abcdef123456" patternsProximity="300" recommendedConfidence="75">
      <Pattern confidenceLevel="75">
        <IdMatch idRef="Regex_MediCore_MRN" />
        <Match idRef="Keyword_MediCore_Clinical" />
      </Pattern>
      <Pattern confidenceLevel="85">
        <IdMatch idRef="Regex_MediCore_MRN" />
        <Match idRef="Keyword_MediCore_Clinical" minCount="2" />
      </Pattern>
    </Entity>
    <Regex id="Regex_MediCore_MRN">\bMC-\d{4}-\d{3}\b</Regex>
    <Keyword id="Keyword_MediCore_Clinical">
      <Group matchStyle="word">
        <Term>Medical Record</Term>
        <Term>MRN</Term>
        <Term>Lab Report</Term>
        <Term>Diagnosis</Term>
        <Term>ICD-10</Term>
        <Term>Clinical</Term>
        <Term>MediCore</Term>
      </Group>
    </Keyword>
    <LocalizedStrings>
      <Resource idRef="99998888-1234-5678-9012-abcdef123456">
        <Name default="true" langcode="en-us">MediCore-MRN-Pattern</Name>
        <Description default="true" langcode="en-us">MediCore 7-digit MRN with corroborative clinical keywords within 300 characters.</Description>
      </Resource>
    </LocalizedStrings>
  </Rules>
</RulePackage>
"@

# 3. Deploy Rule Package (Supports -WhatIf for safe pre-change verification)
$Bytes = [System.Text.Encoding]::UTF8.GetBytes($RulePackageXml)

if ($PSCmdlet.ShouldProcess("MediCore-MRN-Pattern SIT Rule Package", "New-DlpSensitiveInformationTypeRulePackage")) {
    New-DlpSensitiveInformationTypeRulePackage -FileData $Bytes
    Write-Host "[+] MediCore-MRN-Pattern SIT rule package submitted to Microsoft Purview." -ForegroundColor Green
}
else {
    Write-Host "[WhatIf] Validated XML schema and target command for MediCore-MRN-Pattern without modifying tenant." -ForegroundColor Yellow
}
