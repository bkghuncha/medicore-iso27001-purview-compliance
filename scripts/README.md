# MediCore Microsoft Purview Automation Templates (`/scripts`)

> **Governance & Lab-Validation Disclaimer (`ISO/IEC 27001:2022 Annex A 8.32`):**  
> These PowerShell scripts are **deployment templates validated against an isolated Microsoft 365 E5 sandbox lab tenant** to demonstrate repeatable Infrastructure/Compliance-as-Code (`CaC`) capability. They were **not** executed against a live production healthcare environment. Never execute these scripts against a production tenant without formal Change Management review, `-WhatIf` dry-run verification, and dual sign-off from the **IT Security Lead** and **Compliance & Privacy Lead** (`Annex A 8.32`).

---

## 1. Script Inventory

| Script File | Purview Capability Automated | Linked Risk & ISO Control | Key Safety Controls Built In |
|---|---|---|---|
| `Deploy-MediCore-MRN-SIT.ps1` | Creates custom Sensitive Information Type **`MediCore-MRN-Pattern`** (`\bMC-\d{4}-\d{3}\b` + 7 clinical keywords within 300 chars) via XML rule package. | **`R-05`** \| `Annex A 8.2, 8.32` | Supports native `-WhatIf` dry run; enforces `75%` / `85%` confidence tiers to eliminate false positives. |
| `Deploy-MediCore-DLP-Exchange.ps1` | Creates Exchange Online DLP policy **`MediCore-ePHI-Exchange`** blocking outbound external emails containing `MediCore-MRN-Pattern` or `U.S. SSN`. | **`R-01`** \| `Annex A 5.14, 8.12, 8.15, 8.32` | Defaults to `-SimulationMode $true` (`TestWithNotifications`); supports `-WhatIf`; logs justified overrides (`CAPA-03`). |

---

## 2. Prerequisites & Safe Lab Execution Steps
1. **Required Permissions:** Sign in with an account assigned the **Compliance Administrator** or **Purview Compliance Admin** role (via Entra PIM just-in-time activation).
2. **PowerShell Module:** Install the Exchange Online / Security & Compliance PowerShell v3 module:
   ```powershell
   Install-Module -Name ExchangeOnlineManagement -Scope CurrentUser
   ```
3. **Dry-Run Verification (`-WhatIf`):** Always preview changes before applying to the sandbox tenant:
   ```powershell
   .\Deploy-MediCore-MRN-SIT.ps1 -WhatIf
   .\Deploy-MediCore-DLP-Exchange.ps1 -SimulationMode \$true -WhatIf
   ```
4. **Phased Rollout (`Annex A 8.32`):** Deploy `Deploy-MediCore-DLP-Exchange.ps1` with `-SimulationMode $true` first (`TestWithNotifications`), review Purview Activity Explorer matches (`26` scanned / `4` matches baseline), and only switch `-SimulationMode $false` (`Enable`) after Change Advisory sign-off.
