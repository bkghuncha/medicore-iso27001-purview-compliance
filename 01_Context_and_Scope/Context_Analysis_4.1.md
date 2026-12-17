# Organizational Context Analysis (ISO/IEC 27001:2022 Clause 4.1)

## 1. External Issues

| Issue Category | Description | ISMS & Technical Impact |
|---|---|---|
| **Regulatory & Privacy Mandates** | Cross-border healthcare privacy obligations (HIPAA BAA requirements, GDPR special category data, Pakistan data protection guidelines) and ISO/IEC 27701:2019 processor rules. | Requires strict ePHI encryption, access restrictions, breach notification SLAs, and 7-year clinical retention. |
| **Enterprise Client Audits** | Partner clinics and health insurers mandate third-party ISO/IEC 27001:2022 certification before API/SharePoint data onboarding. | Requires formal SoA, documented policies, and auditable technical evidence. |
| **Emerging AI & Cloud Risks** | Clinical and billing staff adopting generative AI tools (M365 Copilot / external web AI) risk inadvertent ePHI exposure. | Requires Data Security Posture Management (DSPM) for AI and DLP guardrails. |

## 2. Internal Issues

| Issue Category | Description | ISMS & Technical Impact |
|---|---|---|
| **100% Cloud Reliance** | Entire clinical and billing workflow depends on Microsoft 365 E5 availability and tenant configuration integrity. | Requires strong tenant-level Purview, Entra ID, and shared-responsibility tracking. |
| **Siloed Compliance Ownership** | IT admins manage M365 settings ad-hoc without formal risk assessments, alert triage SLAs, or quarterly reviews. | Requires defined RACI, daily/weekly alert operating model, and internal audits. |
| **Paper Policy vs. Reality Gap** | Management informally claims "zero credential leaks," yet initial physical walkthroughs revealed staff writing temporary passwords on desk sticky notes. | Maps to **Annex A 5.17** (Authentication info) & **A.6.3** (Awareness). Demonstrates boundary of Purview: requires administrative clean-desk enforcement and MFA policies. |
