# MediCore Gate 1–6 Evidence & Control Traceability Map

* **Document ID:** `ARC-MAP-002` | **Effective Date:** December 21, 2026 | **Owner:** Compliance & Privacy Lead
* **Purpose:** One-page cross-reference linking every ISO/IEC 27001:2022 & 27701:2019 Gate (`Gates 1–6`) to its mapped risks (`R-01`–`R-10`), Annex A controls, Markdown deliverables, and live Purview screenshots (`01`–`20`).

---

## Gate-by-Gate Audit Traceability Matrix

| Gate | Standard Clauses & Annex A Controls | Risks Mitigated | Primary Repository Artifacts | Live Purview / Lab Proof (`04_Purview_Remediation/Evidence_Screenshots/`) |
|---|---|---|---|---|
| **Gate 1: Governance & Scope** | `ISO 27001 Cl. 4.1–4.3, 5.2`; `ISO 27701 Cl. 5.2`; `A.5.1, A.7.7` | `R-06` *(Non-Purview)* | `01_Context_and_Scope/*`, `03_Policies_and_SOPs/Information_Security_Policy_5.2.md`, `Clear_Desk_Clear_Screen_SOP.md` | `01_Compliance_Manager_Baseline_56pct.png` (`56%` overall / `0/1,812` customer pts) |
| **Gate 2: Risk & SoA** | `ISO 27001 Cl. 6.1.2, 6.1.3`; `A.5.9` (`93` total / `80` applicable / `13` excluded) | `R-01`–`R-10` (`>= 10` threshold) | `02_Risk_and_SoA/Asset_and_DataFlow_Inventory.md`, `Risk_Register_6.1.2.md`, `Risk_Treatment_Plan_6.1.3.md`, `Statement_of_Applicability_SoA.md` | `02_SharePoint_ePHI_Repositories.png` (`MediCore-Clinical-Results` & `Claims`) |
| **Gate 3: Classification & Auto-Labeling** | `A.5.12, A.8.2, A.8.3, A.8.24, A.8.32` | `R-02`, `R-04`, `R-05` | `03_Policies_and_SOPs/SIT_Design_Clinical.md`, `04_Purview_Remediation/AutoLabel_Simulation_Results.md` (`3 TP / 3 TN / 0 FP`) | `03`–`07` (`04_SIT_Pattern_Test.png`, `06_AutoLabel_Simulation_Results.png`, `07_SharePoint_Encrypted_File_Access.png`) |
| **Gate 4: DLP, Retention, Audit, IRM & eDiscovery** | `A.5.14, A.5.24–5.28, A.5.31, A.8.10, A.8.12, A.8.15, A.8.16` | `R-01`, `R-02`, `R-03`, `R-07`, `R-10` | `03_Policies_and_SOPs/Incident_Response_and_Breach_Escalation_Playbook.md`, `04_Purview_Remediation/DLP_Policy_Test_Log.md`, `Retention_Disposition_Evidence.md`, `Audit_IRM_eDiscovery_Evidence.md` | `08`–`16` (`10_DLP_Enforcement_Blocked_Email.png`, `12_Disposition_Review_Queue.png`, `13_Audit_Log_Search_ePHI.png`, `14_InsiderRisk_Policy_Alert.png`, `15_eDiscovery_LegalHold_Case.png`, `16_Compliance_Manager_PostGate4_63pct.png`) |
| **Gate 5: ISO 27701 Processor & DSPM for AI** | `ISO 27701 Cl. 5.2, 8.2–8.5` (with `2025` transition note); `A.5.8, A.5.19, A.5.20, A.5.23, A.5.34, A.8.23` | `R-08`, `R-09` | `05_ISO27701_Privacy_Processor/MediCore_DPA_2page.md`, `MediCore_DPIA_2page.md`, `Subprocessor_Register_and_FlowDown_Matrix.md`, `PII_Processor_Lifecycle_SOP.md`, `04_Purview_Remediation/DSPM_AI_Evidence.md` | `17_DSPM_AI_Posture_Overview.png`, `18_DSPM_AI_Risk_Remediation.png`, `19_Copilot_DLP_Policy_On.png`, `20_Copilot_DLP_Policy_Sync_Completed.png` |
| **Gate 6: Internal Audit, Mgmt Review & CAPA** | `ISO 27001 Cl. 9.1, 9.2, 9.3, 10.2` | `R-01`–`R-10` (Verification & Closure) | `06_Audit_and_Improvement/Internal_Audit_Plan_9.2.md`, `Internal_Audit_Report.md`, `Management_Review_Minutes_9.3.md`, `CAPA_Log_10.2.md`, `Operating_Model.md`, `Cross_Artifact_Consistency_Check.md`, `Incident_Response_Tabletop_Walkthrough.md`, `07_Final_Portfolio_Report/Executive_Report_MediCore.md` | Compliance Manager Posture Delta: **`56% → 63%`** (**`+297 / 1,812`** customer points) |
