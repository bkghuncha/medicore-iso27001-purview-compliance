# Information Security Risk Assessment & Treatment Methodology (Clause 6.1.2 & 6.1.3)

## 1. Purpose & Repeatability
This methodology establishes a repeatable, consistent, and objective process for identifying, analyzing, evaluating, and treating information security risks across **MediCore Health Solutions** in accordance with **ISO/IEC 27001:2022 Clauses 6.1.2 and 6.1.3**.

## 2. Risk Scoring Criteria (5 × 5 Matrix)
**Risk Score = Likelihood × Impact** (Range: `1` to `25`).

### Likelihood Scale (1–5)

| Score | Rating | Healthcare SaaS Frequency Definition |
|---|---|---|
| **1** | Rare | Expected to occur once in 5+ years under current controls |
| **2** | Unlikely | Expected to occur once every 2–5 years |
| **3** | Possible | Expected to occur roughly once per year |
| **4** | Likely | Expected to occur quarterly or multiple times per year |
| **5** | Almost Certain | Expected to occur monthly or more frequently |

### Impact Scale (1–5)

| Score | Rating | Clinical, Regulatory & Business Impact Definition |
|---|---|---|
| **1** | Negligible | No ePHI exposure; minor internal administrative inconvenience |
| **2** | Minor | Localized workflow delay; zero external disclosure of patient data |
| **3** | Moderate | Limited ePHI exposure (<10 records); internal incident investigation required |
| **4** | Major | Confirmed ePHI exposure or retention breach; partner clinic escalation and regulatory notification likely |
| **5** | Critical | Mass ePHI breach, severe HIPAA/privacy penalty, partner contract termination, or prolonged clinical outage |

### Risk Appetite & Acceptance Threshold
* **Scores ≥ 10 (Medium-High to Critical):** Unacceptable. Requires a formal **Risk Treatment Plan** approved by Executive Management.
* **Scores 5 – 9 (Low-Moderate):** Requires targeted operational monitoring or management sign-off.
* **Scores ≤ 4 (Low):** Within MediCore’s risk appetite; accepted and reviewed annually.

### Risk Acceptance Threshold Statement
All 10 inherent risk scores in the MediCore Risk Register range from 10 to 20 (R-10 = 10 minimum; R-01 and R-02 = 20 maximum). Every inherent score meets or exceeds the risk appetite treatment threshold of ≥ 10. Therefore, all 10 risks require formal treatment plans; zero risks are marked "Accepted without treatment." Any future risk scored ≤ 9 may be formally accepted by the relevant Risk Owner and recorded in the Risk Register with justification.

## 3. Assessment Procedure & Review Cadence
1. **Asset & Data Flow Identification:** Map core clinical and billing flows (`Clinical-Results`, `Insurance-Claims`, Exchange Online).
2. **Inherent Risk Scoring:** Score Likelihood and Impact against MediCore’s "organic baseline" (acknowledging existing Entra MFA/Intune controls, prior to Purview remediation).
3. **Risk Ownership:** Assign each risk to a functional role (*Clinical Operations Lead, Billing Manager, IT Security Lead, Compliance & Privacy Lead*).
4. **Control Selection & Residual Scoring:** Map Annex A controls and calculate post-remediation residual risk.
5. **Review Cadence:** Conducted **annually** and upon any significant change (new partner clinic onboarding, M365 Copilot rollout, or regulatory update).

## 4. Risk Treatment Options (Clause 6.1.3)
* **Modify:** Implement technical controls (Microsoft Purview Sensitivity Labels, DLP, DLM Retention, Insider Risk, DSPM for AI) and administrative SOPs.
* **Avoid:** Discontinue high-risk legacy practices (e.g., unencrypted email attachments).
* **Transfer:** Share financial/contractual liability via cyber insurance and partner clinic Data Processing Agreements (DPAs).
* **Accept:** Formally accept residual scores ≤ 4 with Risk Owner sign-off.

## 5. Statement of Applicability (SoA) Governance Rules
* All **93 controls** in ISO/IEC 27001:2022 Annex A are explicitly evaluated (`Applicable` vs. `Excluded`).
* Exclusions require documented business/architectural justification (zero on-prem data centers; zero custom software development); entire control groups are never excluded.
* Every Applicable control links directly to treated Risk IDs (`R-01`–`R-10`), implementation status, and verifiable Purview or policy evidence.
