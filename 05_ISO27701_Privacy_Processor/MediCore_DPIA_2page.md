# MediCore Data Protection Impact Assessment (DPIA) — ePHI & AI Processing

* **Document ID:** `PRV-DPIA-001` | **Assessment Date:** December 20, 2026 | **Next Review:** December 20, 2027
* **Framework Alignment:** **ISO/IEC 27701:2019 Clause 7.2.5 / 8.2**, **ISO/IEC 27001:2022 Clause 6.1.2 & Annex A 5.34**
* **Assessed Risks:** `R-01` (Outbound claim misdirection), `R-02` (External sharing of lab reports), `R-03` (Post-contract ePHI retention), `R-08` (Unlabeled ePHI exposure to AI/Copilot)

---

## 1. Systematic Description of Processing Operations
* **Role & Systems:** MediCore acts as **PII Processor** on behalf of partner healthcare clinics (**Controllers**) using **Microsoft 365 E5** (Exchange Online, SharePoint Online, Microsoft Purview, and Microsoft 365 Copilot).
* **Categories of Data Subjects & PII/ePHI:** Adult and pediatric patients; processing includes full name, MediCore Medical Record Number (`MC-####-###`), Social Security Number (`SSN`), ICD-10 diagnosis codes, laboratory/radiology results, and insurance claim records.
* **Three Core Data Flows:**
  1. **Flow 1 (Diagnostics):** Lab technicians upload diagnostic reports into isolated SharePoint site `MediCore-Clinical-Results`.
  2. **Flow 2 (Clinical Consultations):** Physicians exchange patient diagnostic findings via Exchange Online.
  3. **Flow 3 (Insurance Billing):** Billing specialists compile and transmit patient claim batches (`MediCore-Insurance-Claims`).

## 2. Necessity, Proportionality & Data Minimization
* **Lawful Basis & Purpose Limitation:** Processing is strictly necessary to execute clinical diagnostic workflows and healthcare reimbursement under partner clinic Controller agreements (`LEG-DPA-001`).
* **Data Minimization Controls:** Clinical repositories are segmented by function (`Clinical-Results` vs. `Insurance-Claims`), external anonymous links are disabled, non-clinical administrative memos are excluded from ePHI classification, and records are bound to a 7-year statutory retention ceiling (`MediCore-7Yr-Clinical-Hold`).

## 3. Privacy & Security Risk Assessment (`R-01`, `R-02`, `R-03`, `R-08`)

| Risk ID | Threat & Privacy Impact Scenario | CIA / Privacy Impact | Inherent Score (L × I) | Implemented Purview & Governance Mitigations | Residual Score |
|---|---|---|---|---|---|
| **`R-01`** | Outbound billing claim email misdirected to unauthorized external recipient, exposing patient SSNs and MRNs. | **Confidentiality** (High — Regulatory fine & identity theft) | **16** (4 × 4 — High) | Custom SIT `MediCore-MRN-Pattern` + SSN detection; enforced Exchange DLP (`MediCore-ePHI-Exchange`) blocking external sends with Policy Tips & justification logging. | **4** (1 × 4 — Low) |
| **`R-02`** | External or anonymous sharing link created on patient lab/radiology reports in SharePoint. | **Confidentiality** (High — Unauthorized ePHI disclosure) | **15** (3 × 5 — Critical) | Auto-labeling (`MediCore-Restricted-ePHI` with AES-256 encryption) + enforced SharePoint DLP (`MediCore-SharePoint-ExternalBlock`) + Insider Risk exfiltration alerts. | **5** (1 × 5 — Low) |
| **`R-03`** | Partner clinic ePHI retained indefinitely after contract termination, violating storage limitation rules. | **Confidentiality / Storage Limitation** (Moderate-High) | **12** (3 × 4 — High) | `MediCore-Contract-Termination-Purge` retention label triggering mandatory Compliance Disposition Review (`LEG-DPA-001` Clause 7) + eDiscovery legal hold override for active audits. | **4** (1 × 4 — Low) |
| **`R-08`** | Unlabeled patient lab reports indexed and surfaced in Microsoft 365 Copilot / AI prompts across unauthorized users. | **Confidentiality & Integrity** (High — AI data leakage) | **15** (3 × 5 — Critical) | Automated `MediCore-Restricted-ePHI` sensitivity labeling + DSPM for AI posture monitoring + AI DLP guardrail (`MediCore-AI-Copilot-ePHI-Block`) blocking labeled ePHI ingestion. | **5** (1 × 5 — Low) |

## 4. Residual Risk Evaluation & Formal Sign-Off
All assessed high/critical inherent privacy risks (`12–16`) have been reduced to **Low residual risk (`4–5`)** through verified technical enforcement in Microsoft Purview. Residual risks are formally accepted under MediCore's Risk Acceptance Criteria (`<= 6`). This DPIA shall be reviewed annually or prior to onboarding any new clinical AI capability or cloud sub-processor.

* **Approved By:** Compliance & Privacy Lead, MediCore Health Solutions
* **Approval Date:** December 20, 2026 | **Mandatory Next Review Date:** December 20, 2027
