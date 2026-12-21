# MediCore Internal Audit Report — Clause 9.2

* **Document ID:** `AUD-RPT-001` | **Audit Date:** December 21, 2026 | **Lead Auditor:** Independent Simulated Internal Auditor
* **Audit Criteria:** ISO/IEC 27001:2022 (Clauses 4–10 & Annex A) + ISO/IEC 27701:2019 (Processor Extension)
* **Disclaimer:** Simulated internal audit of an audit-ready implementation portfolio using 100% synthetic test data; does not constitute formal third-party ISO certification.

---

## 1. Executive Summary & Overall Audit Opinion
An independent simulated internal audit of MediCore Health Solutions' ISMS/PIMS was completed on December 21, 2026. **Overall Audit Opinion: Effective with Minor Findings.** MediCore has established a well-structured, risk-driven ISMS/PIMS aligned to ISO/IEC 27001:2022 and ISO/IEC 27701:2019, supported by verified technical enforcement across Microsoft Purview and Entra ID. **Zero Major Nonconformities** were identified. **One Minor Nonconformity (`NC-01`)** and **three Observations (`OBS-01` through `OBS-03`)** were logged for corrective action prior to Management Review.

## 2. Positive Findings (Verified Conformities)
* **Risk-to-Control Traceability (Clauses 6.1.2, 6.1.3 & 8.2/8.3):** All 10 identified risks (`R-01`–`R-10`) exceeding MediCore's risk acceptance threshold (`>= 10`) have documented treatment plans reducing residual scores to `4–5` (`Low`), mapped accurately across the 93-control Statement of Applicability (`80 Applicable`, `13 Excluded`).
* **Automated Classification & Encryption (`A.8.2`, `A.8.3`, `A.8.24`):** Custom SIT `MediCore-MRN-Pattern` (`MC-####-###`) and auto-labeling policy `MediCore-AutoLabel-Clinical` achieved **100% true-positive accuracy (`3/3` files)** and **0% false positives** (`06_AutoLabel_Simulation_Results.png`), enforcing AES-256 encryption via `MediCore-Restricted-ePHI` (`07_SharePoint_Encrypted_File_Access.png`).
* **DLP Simulation-to-Enforcement & Change Control (`A.5.14`, `A.8.12`, `A.8.32`):** Both `MediCore-SharePoint-ExternalBlock` (`26` scanned / `4` true matches / `0` false positives in `09_DLP_Simulation_Results.png`) and `MediCore-ePHI-Exchange` progressed cleanly from simulation to active enforcement, blocking outbound synthetic ePHI emails (`10_DLP_Enforcement_Blocked_Email.png`).
* **Audit Logging, Insider Risk & eDiscovery Legal Hold (`A.5.28`, `A.8.15`, `A.8.16`):** Unified audit search confirmed timestamped activity attribution (`27` events in `13_Audit_Log_Search_ePHI.png`), Insider Risk policy `MediCore-Departing-Clinical-Leaks` was tuned to prioritized ePHI content (`14_InsiderRisk_Policy_Alert.png`), and eDiscovery legal hold `Hold-Clinical-Breach-Sim` preserved `12/12` locations (`15_eDiscovery_LegalHold_Case.png`).
* **ISO 27701 Processor Governance & AI Guardrails (`A.5.19`, `A.5.20`, `A.5.23`, `A.5.34`):** Binding 2-page DPA (`LEG-DPA-001`), 2-page DPIA (`PRV-DPIA-001`), DSPM for AI oversharing assessment (`17_DSPM_AI_Posture_Overview.png`), and Copilot DLP guardrail `MediCore-AI-Copilot-ePHI-Block` (`18_DSPM_AI_Risk_Remediation.png`) are fully documented and active.

## 3. Audit Findings (`NC-01` & Observations `OBS-01`–`OBS-03`)

| Finding ID | Classification | Clause / Control | Finding Description & Objective Evidence | CAPA Ref |
|---|---|---|---|---|
| **`NC-01`** | **Minor Nonconformity** | `A.7.7` (Clear desk and clear screen) / Risk `R-06` | During a simulated remote/hybrid clinical billing workstation walkthrough (non-Purview control), two sticky notes containing temporary portal login hints were observed affixed to a monitor bezel despite `POL-SEC-001` Clear Desk requirements and Entra Passwordless/MFA deployment. | **`CAPA-01`** |
| **`OBS-01`** | **Observation** | `A.8.10` (Information deletion) / Risk `R-03` | Initial inspection of Purview Records Management Disposition Review (`image_HXShqp.png`) showed `0` items in the queue due to the 24-hour background timer job delay on `MediCore-Contract-Termination-Purge` (`1-day` pilot label). Subsequent verification (`12_Disposition_Review_Queue.png`) confirmed both retention queues (`MediCore-7Yr-Clinical-Hold` and `MediCore-Contract-Termination-Purge`) active and `Pending disposition`, alongside SharePoint's immutable Record deletion block. Formal SLA tracking is recommended. | **`CAPA-02`** |
| **`OBS-02`** | **Observation** | `A.8.12` (Data leakage prevention) / Risk `R-01` | While `MediCore-ePHI-Exchange` blocks external ePHI emails and logs business-justification overrides (`10_DLP_Enforcement_Blocked_Email.png`), the quarterly audit review procedure for override justifications and false-positive threshold recalibration lacks a dedicated recurring ticket template in `Operating_Model.md`. | **`CAPA-03`** |
| **`OBS-03`** | **Observation** | Clause 9.1 (Monitoring & measurement) | Compliance Manager improved from baseline `56%` (`0/1,812` customer points) to `63%` (`297/1,812` customer points; Microsoft-managed `2,372/2,408`), but several completed governance actions (`LEG-DPA-001`, `PRV-DPIA-001`) had not yet been uploaded as evidence attachments inside the Compliance Manager assessment workflow. *(Note: Compliance Manager score measures configuration progress, not ISO certification.)* | **`CAPA-04`** |

## 4. Control Sample Results Table

| Control / Clause | Control Title | Sample Tested | Result | Objective Evidence Reference |
|---|---|---|---|---|
| **Clauses 4–7** | Context, Leadership, Planning, Support | Scope, ISMS/PIMS Policies, Risk Register, SoA | **Conforms** | `01_ISMS_Governance/`, `02_Risk_and_SoA/` |
| **`A.5.23`** | Information security for use of cloud services | M365 E5 tenant posture & DSPM for AI Copilot assessment | **Conforms** | `17_DSPM_AI_Posture_Overview.png`, `18_DSPM_AI_Risk_Remediation.png` |
| **`A.5.34`** | Privacy and protection of PII | Processor DPA (`LEG-DPA-001`) & DPIA (`PRV-DPIA-001`) | **Conforms** | `05_ISO27701_Privacy_Processor/` |
| **`A.7.7` (`R-06`)** | Clear desk and clear screen | Non-Purview workstation walkthrough & Entra MFA/Passwordless | **Minor NC (`NC-01`)** | `CAPA_Log_10.2.md` (`CAPA-01`) |
| **`A.8.2` / `A.8.3`** | Information classification & access restriction | `MediCore-Restricted-ePHI` auto-labeling & AES-256 encryption | **Conforms** | `06_AutoLabel_Simulation_Results.png`, `07_SharePoint_Encrypted_File_Access.png` |
| **`A.8.10`** | Information deletion | 7-yr Record deletion lock & Disposition Review queue | **Observation (`OBS-01`)** | `11_Retention_Label_Configuration.png`, `12_Disposition_Review_Queue.png` |
| **`A.8.12`** | Data leakage prevention | Exchange & SharePoint DLP simulation (`26` items) & enforcement | **Observation (`OBS-02`)** | `09_DLP_Simulation_Results.png`, `10_DLP_Enforcement_Blocked_Email.png` |
| **`A.8.15`** | Logging | Purview Unified Audit search across `MediCore-Clinical-Results` | **Conforms** | `13_Audit_Log_Search_ePHI.png` |
| **`A.8.16`** | Monitoring activities | Insider Risk policy `MediCore-Departing-Clinical-Leaks` | **Conforms** | `14_InsiderRisk_Policy_Alert.png` |

## 5. Conclusion & Recommendation for Management Review
MediCore's ISMS/PIMS demonstrates strong technical and governance maturity. The Lead Auditor recommends that Executive Management review and formally approve `CAPA-01` through `CAPA-04` during Management Review (`Clause 9.3`) to close `NC-01` and harden operational sustainability.
