# Interested Parties & Requirements (ISO/IEC 27001:2022 Clause 4.2)

| Interested Party | Role / Relationship | Needs & Expectations | Legal / Contractual Obligation | ISMS & Purview Mapping |
|---|---|---|---|---|
| **Partner Outpatient Clinics** | B2B Clients (PII Controllers) | Strict confidentiality and integrity of uploaded patient lab/imaging records; rapid incident notification. | Master Services Agreement (MSA), Business Associate Agreement (BAA) / DPA. | Purview Sensitivity Labels (`Restricted-ePHI`), SharePoint access controls, 24h breach SLA. |
| **Patients** | Data Subjects (PII Principals) | Protection of sensitive medical diagnoses and national IDs from unauthorized disclosure. | Healthcare privacy laws & patient confidentiality rights. | Exchange Online encryption, DLP blocking external leaks. |
| **Health Insurance Partners** | External Claim Recipients | Accurate, tamper-proof billing claims and secure transmission channels. | Partner security questionnaires & ISO 27001:2022 compliance mandate. | DLP rules on `Insurance-Claims` site & encrypted email transport. |
| **Healthcare & Data Regulators** | Legal / Oversight Authorities | Lawful processing, mandatory medical record retention (7 years), and timely breach reporting. | Statutory healthcare record retention & privacy regulations. | Purview Data Lifecycle Management (7-year retention labels & disposition review). |
| **MediCore Employees** | Internal Workforce | Clear, practical security rules that do not disrupt urgent clinical workflows; privacy of HR records. | Employment contracts, NDAs, Acceptable Use Policy. | Auto-labeling (minimizing manual clicks) & DLP policy tips. |
| **Executive Leadership** | Shareholders / Governance | Business growth via enterprise contracts, zero regulatory fines, and controlled compliance costs. | Fiduciary governance & ISO 27001 Clause 5 leadership duties. | Maximizing existing M365 E5 Purview licenses; Management Reviews. |
