# MediCore Clear Desk & Clear Screen Standard Operating Procedure (SOP)

* **Document ID:** `SEC-SOP-003` | **Effective Date:** December 21, 2026 | **Version:** `1.0`
* **Owner:** IT Security Lead & Clinical Operations Lead
* **Standards Alignment:** **ISO/IEC 27001:2022 Annex A 7.7** (Clear desk and clear screen), **Annex A 8.1** (User endpoint devices), **Annex A 7.10** (Storage media)
* **Risk Addressed:** **`R-06`** (Credential exposure via sticky notes / unattended unlocked screens in hybrid clinical & billing workstations — **Non-Purview Administrative & Entra Control**)

---

## 1. Purpose & Non-Purview Control Boundary
Because Microsoft Purview inspects cloud data-in-transit and data-at-rest rather than physical desk surfaces, **Risk `R-06`** is mitigated through a layered combination of **Microsoft Entra ID Passwordless / FIDO2 authentication**, automated endpoint idle-lock enforcement, and this mandatory **Clear Desk & Clear Screen SOP**, verified via internal audit workstation walkthroughs (`AUD-RPT-001` / `CAPA-01`).

## 2. Mandatory Workstation & Hybrid Office Rules
1. **Zero Written Passwords or Login Hints (`Strict Prohibition`):** Writing passwords, PINs, temporary portal hints, or patient MRNs (`MC-####-###`) on sticky notes, notebooks, or whiteboards is strictly prohibited. All staff must authenticate using **Microsoft Entra Passwordless / Microsoft Authenticator / FIDO2** or the approved enterprise password manager.
2. **Clear Screen & Idle Lock (`<= 3 Minutes`):** All clinical, lab, and billing workstations (Windows/macOS) must lock automatically after **3 minutes** of inactivity (`Intune / Endpoint Policy`), and staff must manually lock screens (`Win + L` / `Ctrl + Cmd + Q`) whenever stepping away—even briefly in home-office or shared clinical spaces.
3. **Privacy Screen Filters:** Staff handling patient claims (`MediCore-Insurance-Claims`) or lab diagnostics (`MediCore-Clinical-Results`) outside private offices must use polarized **3M privacy screen filters** to prevent shoulder surfing.
4. **Paperless & Removable Media Restriction:** MediCore operates a digital-first cloud workflow. Printing ePHI is restricted (`SEC-SPEC-002`); any authorized temporary printouts must be retrieved immediately, stored in a locked cabinet when unattended, and cross-cut shredded (`DIN P-4`) immediately after use. Unencrypted USB flash drives are strictly prohibited (`Annex A 7.10`).

## 3. Compliance Verification & CAPA Enforcement
* **Monthly Spot Checks (`Operating_Model.md` & `CAPA-01`):** IT Security Lead and Clinical/Billing Leads conduct monthly physical/video workstation spot checks verifying `0` written credentials on monitor bezels or desks.
* **Escalation:** Any observed violation is logged as a nonconformity in `06_Audit_and_Improvement/CAPA_Log_10.2.md` with immediate credential rotation and mandatory security refresher coaching.
