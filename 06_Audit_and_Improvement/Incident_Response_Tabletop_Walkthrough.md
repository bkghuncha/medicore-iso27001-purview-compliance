# MediCore End-to-End Incident Response Tabletop Walkthrough

* **Document ID:** `AUD-TTX-001` | **Exercise Date:** December 21, 2026 | **Facilitator:** Compliance & Privacy Lead & IT Security Lead
* **Playbook Exercised:** `03_Policies_and_SOPs/Incident_Response_and_Breach_Escalation_Playbook.md` (`SEC-SOP-004`)
* **Risks & Controls Tested:** **`R-01`**, **`R-02`**, **`R-05`**, **`R-07`** | **ISO/IEC 27001:2022 Annex A 5.5, 5.24, 5.25, 5.26, 5.28, 6.5, 8.3, 8.12, 8.15, 8.16** & **Clauses 9.1, 10.2** | **ISO/IEC 27701:2019 Clause 8.5.4**
* **Data Safety Notice:** This tabletop exercise uses **100% synthetic test data** (`MRN: MC-4821-903`, synthetic `SSN: 999-01-4421`). Zero real patient records exist in the MediCore environment.

---

## 1. Tabletop Exercise Scenario
During routine clinical billing operations (`FLOW-03`), a **MediCore Billing Coordinator** attempts two consecutive unauthorized actions using synthetic patient records:
1. Attempts to upload/share a synthetic patient lab report and billing batch (`Dummy_Lab_Report_MC-4821-903.docx` / `Dummy_Billing_Claim_Batch01.xlsx` containing `MRN: MC-4821-903` and diagnosis `ICD-10: E11.9`) to an external personal OneDrive / external SharePoint link.
2. Minutes later, attempts to email an insurance claim PDF (`Dummy_Billing_Claim_Batch01.pdf`) to an unauthorized external `@gmail.com` address instead of the contracted insurer domain.

---

## 2. Operational Timeline & End-to-End Evidence Chain

| Step | Time | Action / Event | Purview / Technical & Administrative Evidence | ISO / Privacy Control |
|---|---|---|---|---|
| **1** | `T+0 min` | Billing Coordinator attempts to share `Dummy_Billing_Claim_Batch01.xlsx` / `Dummy_Lab_Report_MC-4821-903.docx` externally via SharePoint/OneDrive (`FLOW-03`). | `MediCore-SharePoint-ExternalBlock` DLP evaluates `MediCore-Restricted-ePHI` label + `MediCore-MRN-Pattern` (`\bMC-\d{4}-\d{3}\b` + clinical keywords). | `A.8.12`, `A.5.14` |
| **2** | `T+1 min` | DLP Policy Tip blocks the external share; user then attempts outbound email to an unauthorized external Gmail address and is blocked by `MediCore-ePHI-Exchange` DLP with a high-severity alert. | `DLP_Policy_Test_Log.md`, `09_DLP_Simulation_Results.png`, `10_DLP_Enforcement_Blocked_Email.png` | `A.8.12`, `A.8.15` |
| **3** | `T+5 min` | Insider Risk Management (`IRM`) policy `MediCore-Departing-Clinical-Leaks` (`85/126` indicators) correlates the sequential external-sharing and outbound-email DLP blocks into a risk score alert. | `Audit_IRM_eDiscovery_Evidence.md`, `14_InsiderRisk_Policy_Alert.png` | `A.8.16`, `A.6.5` |
| **4** | `T+10 min` | **IT Security Lead** triages the DLP + IRM alert in Purview Activity Explorer & Unified Audit (`27` audit events reviewed); confirms synthetic test payload (`MC-4821-903`) and `0` real ePHI exfiltration. | `13_Audit_Log_Search_ePHI.png`, `SEC-SOP-004` Incident Triage Log | `A.5.24`, `A.5.25` |
| **5** | `T+15 min` | **Containment:** Security Lead verifies `0` active external links on `MediCore-Insurance-Claims`, inspects Entra ID sign-in logs for anomalous IP/session tokens, and verifies Intune endpoint compliance (`SEC-SPEC-002`). | `07_SharePoint_Encrypted_File_Access.png`, `Endpoint_DLP_and_ConditionalAccess_Spec.md` | `A.5.26`, `A.8.3` |
| **6** | `T+30 min` | **Privacy Escalation Check:** Compliance & Privacy Lead evaluates whether real Controller ePHI left the tenant boundary. *(If confirmed in production: mandatory written breach notification to the Partner Clinic Controller within **24 hours** per `LEG-DPA-001` Section 5.)* | `05_ISO27701_Privacy_Processor/MediCore_DPA_2page.md` (`LEG-DPA-001`), `SEC-SOP-004` | `ISO 27701 Cl. 8.5.4` / `A.5.5` |
| **7** | `T+1 day` | **Forensic Preservation:** Compliance & Privacy Lead places a custodian and SharePoint site legal hold in Microsoft Purview eDiscovery (Premium) (`Hold-Clinical-Breach-Sim`, `12/12` locations) to prevent spoliation during HR/security review. | `Audit_IRM_eDiscovery_Evidence.md`, `15_eDiscovery_LegalHold_Case.png` | `A.5.28`, `A.8.15` |
| **8** | `T+3 days` | **Root Cause & CAPA Tuning (`Clause 10.2`):** Post-incident review reveals the Billing Coordinator attempted an override due to confusion over approved insurer domains and flagged a secondary false-positive question on procurement POs (`PO_MC-2026-001`). Logged under **`CAPA-03`** (quarterly DLP override justification audit) and SIT keyword proximity refinement (`SEC-SIT-001`). | `06_Audit_and_Improvement/CAPA_Log_10.2.md` (`CAPA-03`), `SIT_Design_Clinical.md` | `Clause 10.2` |
| **9** | `T+7 days` | **Effectiveness Verification (`Clause 9.1`):** IT Security Lead re-tests external email block with synthetic file, verifies `0` false positives on `PO_MC-2026-001` (`AutoLabel_Simulation_Results.md`), and records Unified Audit confirmation. | `AutoLabel_Simulation_Results.md` (`3 TP / 3 TN / 0 FP`), `10_DLP_Enforcement_Blocked_Email.png` | `Clause 9.1` / `10.2` |

---

## 3. Tabletop Takeaways & Governance Closure
* **100% Synthetic Data:** This tabletop uses exclusively synthetic data (`MC-4821-903`, `999-01-4421`) and simulated tenant actions.
* **Technical-to-Administrative Handoff:** It demonstrates the handoff between Purview technical alerts (`DLP`, `IRM`, `Unified Audit`, `eDiscovery`) and administrative/Entra/CAPA controls (`IT Security Lead`, `Compliance & Privacy Lead`, `Entra/Intune` containment, and `DPA` 24-hour Controller notification).
* **Closed-Loop Compliance:** It closes the loop between **`R-01` / `R-02` / `R-05` / `R-07`**, **Gate 4** technical evidence, **Gate 6** Incident Response Playbook (`SEC-SOP-004`), and **Clause 10.2** CAPA continual improvement (`CAPA_Log_10.2.md`).
