# MediCore Health Solutions — ISO/IEC 27001:2022 & ISO/IEC 27701:2019 GRC Portfolio with Microsoft Purview

> **60-Second Executive & Recruiter Summary:**  
> An end-to-end, audit-ready **ISO/IEC 27001:2022 (85%)** and **ISO/IEC 27701:2019 PII Processor (15%)** governance, risk, and compliance (GRC) implementation with live **Microsoft Purview** technical enforcement for **MediCore Health Solutions** (a fictional 40–60 person B2B Health SaaS running 100% on Microsoft 365 E5 with zero on-premises servers). Covers asset and 3-flow ePHI mapping, quantitative risk assessment (`R-01`–`R-10`, threshold `>= 10`), 93-control Statement of Applicability (`80` Applicable, `13` Excluded), custom SIT regex (`MC-####-###`) with corroborative keyword proximity, automated AES-256 sensitivity labeling (`3/3` TP, `3/3` TN, `0` FP), DLP simulation-to-enforcement (`26` scanned / `4` matches → active Exchange & SharePoint blocking), 7-year immutable record retention with disposition review, Unified Audit, Insider Risk Management, eDiscovery (Premium) legal hold, ISO 27701 Processor DPA/DPIA/Sub-processor governance, **DSPM for AI** & active Copilot DLP guardrails (`Mode: On`), and a simulated Clause 9.2 Internal Audit, Clause 9.3 Management Review, Clause 10.2 CAPA Log, and Incident Response Tabletop Walkthrough.

---

## Gate 1–6 Portfolio Status Tracker

| Gate | Stage Focus | Key Deliverables & Live M365 Purview Artifacts | Status |
|---|---|---|---|
| **Gate 1** | Context, Scope & Governance Foundation | ISMS/PIMS Scope (`4.3`), Interested Parties (`4.2`), Security, Classification & Clear Desk Policies, Compliance Manager Baseline (`56%` / `0` pts) | **Complete** |
| **Gate 2** | Risk Assessment & Statement of Applicability | Asset & 3-Flow Inventory, Risk Register (`R-01`–`R-10`, threshold `>= 10`), Risk Treatment Plan (`6.1.3`), SoA (`93` total / `80` applicable / `13` excluded) | **Complete** |
| **Gate 3** | Information Protection & Auto-Labeling | Custom SIT `MediCore-MRN-Pattern` (corroborative proximity), `MediCore-Restricted-ePHI` (AES-256), `MediCore-AutoLabel-Clinical` (`3/3` TP, `3/3` TN, `0` FP), Encrypted SharePoint verification | **Complete** |
| **Gate 4** | DLP, Retention, Audit, IRM & eDiscovery | Exchange & SharePoint DLP (`26` scanned / `4` matches → Enforced), `7-Yr` Record lock + Disposition Review, Audit (`27` events), IRM (`85/126` indicators), eDiscovery Legal Hold (`12/12` locations) | **Complete** |
| **Gate 5** | ISO/IEC 27701:2019 Processor & DSPM for AI | 2-Page Processor DPA (`LEG-DPA-001`, 2025 transition note), 2-Page DPIA (`PRV-DPIA-001`), Sub-Processor Register, Processor Lifecycle SOP, DSPM for AI Assessment, Active Copilot DLP (`Mode: On` / `Sync completed`) | **Complete** |
| **Gate 6** | Internal Audit, Management Review & CAPA | Clause 9.2 Audit Plan & Report (`0` Major, `1` Minor `NC-01`, `3` Obs), Clause 9.3 Management Review Minutes, Clause 10.2 CAPA Log, Operating Model, Tabletop Walkthrough, Cross-Artifact Check, Executive Report | **Complete** |

---

## 5-Second Architecture & Data-Flow Overview

```mermaid
flowchart LR
    CLINIC["Partner Clinics & Labs<br/>(PII Controllers — Synthetic Data)"] -->|"HTTPS / TLS 1.2+"| SP["SharePoint ePHI Sites<br/>(FLOW-01 & FLOW-03)"]
    SP --> EXO["Exchange Online & Teams<br/>(FLOW-02 & Claim Routing)"]
    SP & EXO --> SIT["Custom SIT: MediCore-MRN-Pattern<br/>(\bMC-\d{4}-\d{3}\b + 300-char keywords) & SSN"]
    SIT --> LABEL["Auto-Label: MediCore-Restricted-ePHI<br/>(AES-256 | 3 TP / 3 TN / 0 FP)"]
    LABEL --> DLP["Purview DLP Block<br/>Exchange & SharePoint (R-01, R-02)"]
    LABEL --> AI["DSPM for AI & Copilot DLP On<br/>(R-08)"]
    LABEL --> GOV["7-Yr Hold | Termination Purge | Audit | IRM | eDiscovery<br/>(R-03, R-07, R-10)"]
```

*(Full technical & governance diagrams plus Gate-to-Evidence traceability live in [`docs/Architecture_DataFlow.md`](docs/Architecture_DataFlow.md) and [`docs/Gate_Evidence_Map.md`](docs/Gate_Evidence_Map.md).)*

---

## Repository Structure

```text
medicore-iso27001-purview-compliance/
├── README.md
├── docs/                                  # Mermaid architecture & Gate-to-Evidence traceability maps
│   ├── Architecture_DataFlow.md
│   └── Gate_Evidence_Map.md
├── scripts/                               # Lab-validated Purview PowerShell deployment templates
│   ├── Deploy-MediCore-MRN-SIT.ps1
│   ├── Deploy-MediCore-DLP-Exchange.ps1
│   └── README.md
├── 01_Context_and_Scope/
│   ├── MediCore_Company_Profile.md
│   ├── Context_Analysis_4.1.md
│   ├── Interested_Parties_4.2.md
│   ├── ISMS_Scope_4.3.md
│   └── Role_Determination_27701.md
├── 02_Risk_and_SoA/
│   ├── Asset_and_DataFlow_Inventory.md
│   ├── Risk_Assessment_Methodology.md
│   ├── Risk_Register_6.1.2.md             # GitHub preview + Risk_Register_6.1.2.xlsx
│   ├── Risk_Treatment_Plan_6.1.3.md       # GitHub preview + Risk_Treatment_Plan_6.1.3.xlsx
│   └── Statement_of_Applicability_SoA.md  # GitHub preview + Statement_of_Applicability_SoA.xlsx
├── 03_Policies_and_SOPs/
│   ├── Information_Security_Policy_5.2.md
│   ├── Clear_Desk_Clear_Screen_SOP.md
│   ├── Data_Classification_Policy.md
│   ├── Label_Taxonomy_MediCore.md
│   ├── Data_Masking_Redaction_Procedure.md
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
│   └── Evidence_Screenshots/              # Screenshots 01–20 (100% synthetic test data)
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
│   ├── Operating_Model.md
│   ├── Cross_Artifact_Consistency_Check.md
│   └── Incident_Response_Tabletop_Walkthrough.md
└── 07_Final_Portfolio_Report/
    └── Executive_Report_MediCore.md
```

---

## Key Evidence & Artifact Links
* **Executive Summary & Posture Delta (`56% → 63%`):** [`07_Final_Portfolio_Report/Executive_Report_MediCore.md`](07_Final_Portfolio_Report/Executive_Report_MediCore.md)
* **Context, Scope & ISO 27701 Role Determination:** [`01_Context_and_Scope/ISMS_Scope_4.3.md`](01_Context_and_Scope/ISMS_Scope_4.3.md) | [`01_Context_and_Scope/Role_Determination_27701.md`](01_Context_and_Scope/Role_Determination_27701.md)
* **Asset Inventory, Risk Register (`R-01`–`R-10`), Risk Treatment & SoA (`93/80/13`):** [`02_Risk_and_SoA/Asset_and_DataFlow_Inventory.md`](02_Risk_and_SoA/Asset_and_DataFlow_Inventory.md) | [`02_Risk_and_SoA/Risk_Register_6.1.2.md`](02_Risk_and_SoA/Risk_Register_6.1.2.md) | [`02_Risk_and_SoA/Risk_Treatment_Plan_6.1.3.md`](02_Risk_and_SoA/Risk_Treatment_Plan_6.1.3.md) | [`02_Risk_and_SoA/Statement_of_Applicability_SoA.md`](02_Risk_and_SoA/Statement_of_Applicability_SoA.md)
* **Policies, Clear Desk SOP, SIT Design & Incident Playbook:** [`03_Policies_and_SOPs/Information_Security_Policy_5.2.md`](03_Policies_and_SOPs/Information_Security_Policy_5.2.md) | [`03_Policies_and_SOPs/Clear_Desk_Clear_Screen_SOP.md`](03_Policies_and_SOPs/Clear_Desk_Clear_Screen_SOP.md) | [`03_Policies_and_SOPs/SIT_Design_Clinical.md`](03_Policies_and_SOPs/SIT_Design_Clinical.md) | [`03_Policies_and_SOPs/Incident_Response_and_Breach_Escalation_Playbook.md`](03_Policies_and_SOPs/Incident_Response_and_Breach_Escalation_Playbook.md)
* **ISO/IEC 27701:2019 Processor Governance (DPA, DPIA, Sub-Processors & Lifecycle SOP):** [`05_ISO27701_Privacy_Processor/MediCore_DPA_2page.md`](05_ISO27701_Privacy_Processor/MediCore_DPA_2page.md) | [`05_ISO27701_Privacy_Processor/MediCore_DPIA_2page.md`](05_ISO27701_Privacy_Processor/MediCore_DPIA_2page.md) | [`05_ISO27701_Privacy_Processor/Subprocessor_Register_and_FlowDown_Matrix.md`](05_ISO27701_Privacy_Processor/Subprocessor_Register_and_FlowDown_Matrix.md) | [`05_ISO27701_Privacy_Processor/PII_Processor_Lifecycle_SOP.md`](05_ISO27701_Privacy_Processor/PII_Processor_Lifecycle_SOP.md)
* **Purview Enforcement, AI Guardrails & Endpoint Specs:** [`04_Purview_Remediation/AutoLabel_Simulation_Results.md`](04_Purview_Remediation/AutoLabel_Simulation_Results.md) | [`04_Purview_Remediation/DLP_Policy_Test_Log.md`](04_Purview_Remediation/DLP_Policy_Test_Log.md) | [`04_Purview_Remediation/Retention_Disposition_Evidence.md`](04_Purview_Remediation/Retention_Disposition_Evidence.md) | [`04_Purview_Remediation/Audit_IRM_eDiscovery_Evidence.md`](04_Purview_Remediation/Audit_IRM_eDiscovery_Evidence.md) | [`04_Purview_Remediation/DSPM_AI_Evidence.md`](04_Purview_Remediation/DSPM_AI_Evidence.md) | [`04_Purview_Remediation/Endpoint_DLP_and_ConditionalAccess_Spec.md`](04_Purview_Remediation/Endpoint_DLP_and_ConditionalAccess_Spec.md)
* **Visual Proof Gallery (`01`–`20`):** [`04_Purview_Remediation/Evidence_Screenshots/`](04_Purview_Remediation/Evidence_Screenshots/)
* **Clause 9.2 Audit, Clause 9.3 Management Review, Clause 10.2 CAPA, Operating Model & Cross-Artifact Check:** [`06_Audit_and_Improvement/Internal_Audit_Report.md`](06_Audit_and_Improvement/Internal_Audit_Report.md) | [`06_Audit_and_Improvement/Management_Review_Minutes_9.3.md`](06_Audit_and_Improvement/Management_Review_Minutes_9.3.md) | [`06_Audit_and_Improvement/CAPA_Log_10.2.md`](06_Audit_and_Improvement/CAPA_Log_10.2.md) | [`06_Audit_and_Improvement/Operating_Model.md`](06_Audit_and_Improvement/Operating_Model.md) | [`06_Audit_and_Improvement/Cross_Artifact_Consistency_Check.md`](06_Audit_and_Improvement/Cross_Artifact_Consistency_Check.md)

---

