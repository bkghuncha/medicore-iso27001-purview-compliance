# MediCore Health Solutions — ISO/IEC 27001:2022 & ISO/IEC 27701:2019 GRC Portfolio with Microsoft Purview

> **60-Second Executive & Recruiter Summary:**  
> An end-to-end, audit-ready **ISO/IEC 27001:2022 (85%)** and **ISO/IEC 27701:2019 PII Processor (15%)** governance, risk, and compliance (GRC) implementation with live **Microsoft Purview** technical enforcement for **MediCore Health Solutions** (a fictional 40–60 person B2B Health SaaS running 100% on Microsoft 365 E5 with zero on-premises servers). Covers asset and 3-flow ePHI mapping, quantitative risk assessment (`R-01`–`R-10`, threshold `>= 10`), 93-control Statement of Applicability (`80` Applicable, `13` Excluded), custom SIT regex (`MC-####-###`) with corroborative keyword proximity, automated AES-256 sensitivity labeling (`3/3` TP, `3/3` TN, `0` FP), DLP simulation-to-enforcement (`26` scanned / `4` matches → active Exchange & SharePoint blocking), 7-year immutable record retention with disposition review, Unified Audit, Insider Risk Management, eDiscovery (Premium) legal hold, ISO 27701 Processor DPA/DPIA/Sub-processor governance, **DSPM for AI** Copilot guardrails, and a simulated Clause 9.2 Internal Audit, Clause 9.3 Management Review, and Clause 10.2 CAPA Log.

---

## Gate 1–6 Portfolio Status Tracker

| Gate | Stage Focus | Key Deliverables & Live M365 Purview Artifacts | Status |
|---|---|---|---|
| **Gate 1** | Context, Scope & Governance Foundation | ISMS/PIMS Scope (`4.3`), Interested Parties (`4.2`), Security, Classification & Clear Desk Policies, Compliance Manager Baseline (`56%` / `0` pts) | **Complete** |
| **Gate 2** | Risk Assessment & Statement of Applicability | Asset & 3-Flow Inventory, Risk Register (`R-01`–`R-10`, threshold `>= 10`), Risk Treatment Plan (`6.1.3`), SoA (`93` total / `80` applicable / `13` excluded) | **Complete** |
| **Gate 3** | Information Protection & Auto-Labeling | Custom SIT `MediCore-MRN-Pattern` (corroborative proximity), `MediCore-Restricted-ePHI` (AES-256), `MediCore-AutoLabel-Clinical` (`3/3` TP, `3/3` TN, `0` FP), Encrypted SharePoint verification | **Complete** |
| **Gate 4** | DLP, Retention, Audit, IRM & eDiscovery | Exchange & SharePoint DLP (`26` scanned / `4` matches → Enforced), `7-Yr` Record lock + Disposition Review, Audit (`27` events), IRM (`85/126` indicators), eDiscovery Legal Hold (`12/12` locations) | **Complete** |
| **Gate 5** | ISO/IEC 27701:2019 Processor & DSPM for AI | 2-Page Processor DPA (`LEG-DPA-001`, 2025 transition note), 2-Page DPIA (`PRV-DPIA-001`), Sub-Processor Register, Processor Lifecycle SOP, DSPM for AI Oversharing Assessment, Copilot DLP Guardrail | **Complete** |
| **Gate 6** | Internal Audit, Management Review & CAPA | Clause 9.2 Audit Plan & Report (`0` Major, `1` Minor `NC-01`, `3` Obs), Clause 9.3 Management Review Minutes, Clause 10.2 CAPA Log, Operating Model, Cross-Artifact Audit Check, Executive Report | **Complete** |

---

## Repository Structure

```text
medicore-iso27001-purview-compliance/
├── README.md
├── 01_Context_and_Scope/                  # ISO 27001/27701 context, interested parties, ISMS/PIMS scope & role determination
├── 02_Risk_and_SoA/                       # Asset/data-flow inventory, Risk Register (R-01–R-10), Risk Treatment Plan & SoA (93 controls)
├── 03_Policies_and_SOPs/
│   ├── SIT_Design_Clinical.md
│   └── Incident_Response_and_Breach_Escalation_Playbook.md
├── 04_Purview_Remediation/
│   ├── AutoLabel_Simulation_Results.md
│   ├── DLP_Rollout_Schedule.md
│   ├── DLP_Policy_Test_Log.md
│   ├── Retention_Disposition_Evidence.md
│   ├── Audit_IRM_eDiscovery_Evidence.md
│   ├── DSPM_AI_Evidence.md
│   ├── Endpoint_DLP_and_ConditionalAccess_Spec.md
│   ├── Operating_Model.md
│   └── Evidence_Screenshots/              # Screenshots 01–18 (100% synthetic test data)
├── 05_ISO27701_Privacy_Processor/
│   ├── MediCore_DPA_2page.md
│   ├── MediCore_DPIA_2page.md
│   ├── Subprocessor_Register_and_FlowDown_Matrix.md
│   └── PII_Processor_Lifecycle_SOP.md
├── 06_Audit_and_Improvement/
│   ├── Internal_Audit_Plan_9.2.md
│   ├── Internal_Audit_Report.md
│   ├── Management_Review_Minutes_9.3.md
│   ├── CAPA_Log_10.2.md
│   └── Cross_Artifact_Consistency_Check.md
└── 07_Final_Portfolio_Report/
    └── Executive_Report_MediCore.md
```

---

## Key Evidence & Artifact Links
* **Executive Summary & Posture Delta (`56% → 63%`):** [`07_Final_Portfolio_Report/Executive_Report_MediCore.md`](07_Final_Portfolio_Report/Executive_Report_MediCore.md)
* **Policies, SIT Design & Incident Response Playbook:** [`03_Policies_and_SOPs/SIT_Design_Clinical.md`](03_Policies_and_SOPs/SIT_Design_Clinical.md) | [`03_Policies_and_SOPs/Incident_Response_and_Breach_Escalation_Playbook.md`](03_Policies_and_SOPs/Incident_Response_and_Breach_Escalation_Playbook.md)
* **ISO/IEC 27701:2019 Processor Governance (DPA, DPIA, Sub-Processors & Lifecycle SOP):** [`05_ISO27701_Privacy_Processor/MediCore_DPA_2page.md`](05_ISO27701_Privacy_Processor/MediCore_DPA_2page.md) | [`05_ISO27701_Privacy_Processor/MediCore_DPIA_2page.md`](05_ISO27701_Privacy_Processor/MediCore_DPIA_2page.md) | [`05_ISO27701_Privacy_Processor/Subprocessor_Register_and_FlowDown_Matrix.md`](05_ISO27701_Privacy_Processor/Subprocessor_Register_and_FlowDown_Matrix.md) | [`05_ISO27701_Privacy_Processor/PII_Processor_Lifecycle_SOP.md`](05_ISO27701_Privacy_Processor/PII_Processor_Lifecycle_SOP.md)
* **Purview Enforcement, AI Guardrails, Endpoint Specs & Operating Model:** [`04_Purview_Remediation/AutoLabel_Simulation_Results.md`](04_Purview_Remediation/AutoLabel_Simulation_Results.md) | [`04_Purview_Remediation/DLP_Policy_Test_Log.md`](04_Purview_Remediation/DLP_Policy_Test_Log.md) | [`04_Purview_Remediation/Retention_Disposition_Evidence.md`](04_Purview_Remediation/Retention_Disposition_Evidence.md) | [`04_Purview_Remediation/Audit_IRM_eDiscovery_Evidence.md`](04_Purview_Remediation/Audit_IRM_eDiscovery_Evidence.md) | [`04_Purview_Remediation/DSPM_AI_Evidence.md`](04_Purview_Remediation/DSPM_AI_Evidence.md) | [`04_Purview_Remediation/Endpoint_DLP_and_ConditionalAccess_Spec.md`](04_Purview_Remediation/Endpoint_DLP_and_ConditionalAccess_Spec.md) | [`04_Purview_Remediation/Operating_Model.md`](04_Purview_Remediation/Operating_Model.md)
* **Visual Proof Gallery (`01`–`18`):** [`04_Purview_Remediation/Evidence_Screenshots/`](04_Purview_Remediation/Evidence_Screenshots/)
* **Clause 9.2 Audit, Clause 9.3 Management Review, Clause 10.2 CAPA & Cross-Artifact Check:** [`06_Audit_and_Improvement/Internal_Audit_Report.md`](06_Audit_and_Improvement/Internal_Audit_Report.md) | [`06_Audit_and_Improvement/Management_Review_Minutes_9.3.md`](06_Audit_and_Improvement/Management_Review_Minutes_9.3.md) | [`06_Audit_and_Improvement/CAPA_Log_10.2.md`](06_Audit_and_Improvement/CAPA_Log_10.2.md) | [`06_Audit_and_Improvement/Cross_Artifact_Consistency_Check.md`](06_Audit_and_Improvement/Cross_Artifact_Consistency_Check.md)

---

## Authoritative Reference Sources
* **ISO/IEC 27001:2022** — *Information security, cybersecurity and privacy protection — Information security management systems — Requirements* ([ISO Official Standard](https://iso.org "ISO/IEC 27001:2022 official standard"))
* **ISO/IEC 27701:2019** (with **ISO/IEC 27701:2025** transition alignment) — *Security techniques — Extension to ISO/IEC 27001 and ISO/IEC 27002 for privacy information management — Requirements and guidelines* ([ISO Official Standard](https://iso.org "ISO/IEC 27701:2019 official standard"))
* **Microsoft Purview Documentation** — Information Protection, Data Loss Prevention, Records Management, Audit, Insider Risk Management, eDiscovery (Premium), DSPM for AI, and Compliance Manager ([Microsoft Learn — Microsoft Purview](https://microsoft.com "Microsoft Purview official documentation"))
* **ISO/IEC 27001:2022 Lead Implementer / Internal Auditor Methodology** — Perry Johnson Registrars (PJR) & accredited ISMS audit frameworks

---

## Disclaimer
*This repository represents a simulated, audit-ready implementation portfolio created for educational and GRC/Cloud Security demonstration purposes. MediCore Health Solutions is a fictional organization, all patient identifiers (MRNs, SSNs, diagnoses) are 100% synthetic, and Microsoft Compliance Manager scores (`56% → 63%`, `297/1,812` customer points) reflect technical configuration progress rather than formal accredited ISO/IEC 27001 or ISO/IEC 27701 certification.*
