# MediCore Entra Conditional Access & Purview Endpoint DLP Production Specification

* **Document ID:** `SEC-SPEC-002` | **Effective Date:** December 21, 2026 | **Version:** `1.0`
* **Owner:** IT Security Lead & Compliance & Privacy Lead
* **ISO/IEC 27001:2022 & 27701:2019 Alignment:** **Annex A 5.14, 5.15, 5.34, 7.10, 8.1, 8.3, 8.12, 8.20, 8.24**; **ISO/IEC 27701:2019 Clause 8.5**
* **Cross-Referenced Risks:** **`R-01`** (Outbound billing claim leakage), **`R-02`** (Unauthorized clinical report download/exfiltration), **`R-04`** (Unmanaged device access to ePHI), **`R-07`** (Endpoint data exfiltration via USB/personal cloud)

---

## 1. Purpose & Architectural Deployment Boundary
To close endpoint and device-level exfiltration vectors in a hybrid B2B Health SaaS environment (`40–60` personnel), MediCore extends cloud-level Microsoft Purview protections (`Exchange Online`, `SharePoint Online`, and `Microsoft 365 Copilot`) down to the identity session and workstation layer through **Microsoft Entra Conditional Access** and **Microsoft Purview Endpoint DLP**.

> **Lab vs. Production Boundary Note (Governance Transparency):**  
> In MediCore's M365 E5 shared lab tenant, **cloud-workload DLP (`MediCore-ePHI-Exchange`, `MediCore-SharePoint-ExternalBlock`, and `MediCore-AI-Copilot-ePHI-Block`) is actively enforced and verified via live screenshots (`09`, `10`, `18`)**, while **Entra Conditional Access** and **Microsoft Purview Endpoint DLP** are documented below as MediCore's standardized **production deployment specification** (requiring Intune-enrolled physical Windows endpoints).

---

## 2. Microsoft Entra Conditional Access Specification

### Policy: `MediCore-CA-Block-Unmanaged-Download-ePHI`
* **ISO/IEC 27001:2022 Control Mapping:** `A.8.3` (Information access restriction), `A.8.20` (Networks security), `A.8.24` (Use of cryptography), `A.5.15` (Access control), `A.5.34` (Privacy and protection of PII).
* **Target User Scope:**
  * **Include:** Security groups `SG-MediCore-Clinical-Staff`, `SG-MediCore-Billing-Specialists`, `SG-MediCore-Lab-Operations`, and `SG-MediCore-Compliance-Admins`.
  * **Exclude:** Emergency break-glass admin account (`BG-MediCore-BreakGlass-01`, monitored via Entra sign-in alerts).
* **Target Cloud Apps & Authentication Context:**
  * **Cloud Apps:** Microsoft 365 (`SharePoint Online`, `Exchange Online`, `Microsoft Teams`).
  * **Authentication Context (`C1 — Restricted ePHI Access`):** Bound directly to sensitivity label **`MediCore-Restricted-ePHI`** so accessing or downloading any labeled ePHI repository triggers Conditional Access evaluation.
* **Conditions:**
  * **Device Platforms:** Windows, macOS, iOS, Android.
  * **Client Apps:** Browser, Mobile apps, and Desktop clients.
  * **Device State / Filter:** Evaluate Microsoft Intune device compliance (`isCompliant == True`) and hybrid/Entra joined status.
* **Access Controls (Grant & Session):**
  * **Grant Control:** Require **Phishing-Resistant Multi-Factor Authentication (MFA / FIDO2 Passwordless)** **AND** require device to be marked as **Compliant** in Microsoft Intune (`Require all selected controls`).
  * **Session Controls (for Unmanaged / Web-Only Fallback Sessions):**
    * **Use Conditional Access App Control (Microsoft Defender for Cloud Apps):** Block download, print, and copy/cut of files labeled **`MediCore-Restricted-ePHI`** on unmanaged or non-compliant browsers.
    * **App Enforced Restrictions:** Enable SharePoint/OneDrive web-only limited access (`AllowLimitedAccess`), blocking offline sync and local caching.

---

## 3. Microsoft Purview Endpoint DLP Specification

### Policy: `MediCore-Endpoint-DLP-ePHI`
* **ISO/IEC 27001:2022 Control Mapping:** `A.8.12` (Data leakage prevention), `A.7.10` (Storage media), `A.8.1` (User endpoint devices), `A.5.14` (Information transfer).
* **Target Scope:** All Intune-enrolled, Microsoft Defender for Endpoint onboarded Windows 10/11 clinical, lab, and billing workstations (`SG-MediCore-Managed-Endpoints`).
* **Detection Conditions:**
  * File carries sensitivity label **`MediCore-Restricted-ePHI`** **OR** matches **`MediCore-MRN-Pattern`** (`\bMC-\d{4}-\d{3}\b` with corroborative clinical keywords) **OR** **`U.S. Social Security Number (SSN)`**.
* **Enforced Endpoint Activity Restrictions:**

| Endpoint Exfiltration Vector | Enforcement Action | User Experience & Audit Logging |
|---|---|---|
| **Copy to Removable USB Storage Media (`A.7.10`)** | **Block** | Hard block with Policy Tip notification; logged to Purview Activity Explorer (`A.8.15`). |
| **Print Sensitive ePHI Documents (`A.7.7` / `A.8.12`)** | **Block** | Hard block preventing local/network printing of labeled ePHI without exception approval. |
| **Upload to Unsanctioned Cloud Storage / Web AI (`A.8.23`)** | **Block** | Blocks browser upload to consumer cloud drives (Dropbox, Google Drive, personal OneDrive) and public web AI portals. |
| **Copy to Clipboard / Paste to Unapproved Apps** | **Block with Override** | Blocks paste into unapproved desktop apps; allows authorized billing/clinical staff to override **only** with structured business justification (`Partner Clinic / Claim ID`), audited quarterly (`CAPA-03`). |
| **Copy to Network Share / Bluetooth Transfer** | **Block** | Hard block on unencrypted local network share or Bluetooth file transfer. |

---

## 4. Production Rollout & Verification Checklist
1. **Onboarding:** Enroll 100% of clinical/billing endpoints in **Microsoft Intune** and onboard to **Microsoft Defender for Endpoint** (`Purview Device Onboarding`).
2. **Simulation Mode (`14 Days`):** Deploy `MediCore-Endpoint-DLP-ePHI` in **Audit / Simulation Mode** and `MediCore-CA-Block-Unmanaged-Download-ePHI` in **Report-Only Mode** to verify `0` disruption to authorized EHR/insurer workflows (`Annex A 8.32`).
3. **Production Enforcement:** Switch both policies to **On / Enforce** upon dual sign-off by **IT Security Lead** and **Compliance & Privacy Lead**, archiving policy configuration screenshots in `04_Purview_Remediation/Evidence_Screenshots/`.
