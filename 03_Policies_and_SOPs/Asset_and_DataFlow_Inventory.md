# MediCore Information Asset & ePHI Data-Flow Inventory

* **Document ID:** `INV-AST-001` | **Effective Date:** December 21, 2026 | **Version:** `1.0`
* **Owner:** IT Security Lead & Compliance & Privacy Lead
* **Standards Alignment:** **ISO/IEC 27001:2022 Annex A 5.9** (Inventory of information and other associated assets), **ISO/IEC 27701:2019 Clause 8.2.3** (Records of processing activities)
* **Companion Workbook:** `02_Risk_and_SoA/Asset_and_DataFlow_Inventory.xlsx`

---

## 1. Core Information & Cloud Asset Register (100% Cloud-Native M365 E5)

| Asset ID | Asset Name | Asset Category | Primary Data / Classification | Asset Owner | M365 / Cloud Location | Associated Risks |
|---|---|---|---|---|---|---|
| **AST-01** | `MediCore-Clinical-Results` | SharePoint Online Document Library | Patient lab reports & radiology findings (`MRN: MC-####-###`, ICD-10) — **`MediCore-Restricted-ePHI`** | Clinical Operations Lead | Microsoft 365 SharePoint Online (US Cloud) | `R-02`, `R-03`, `R-05`, `R-08` |
| **AST-02** | `MediCore-Insurance-Claims` | SharePoint Online Document Library | Patient billing claim batches (`MRN`, synthetic `SSN`, CPT/ICD-10) — **`MediCore-Restricted-ePHI`** | Billing Manager | Microsoft 365 SharePoint Online (US Cloud) | `R-01`, `R-03`, `R-05`, `R-08` |
| **AST-03** | Exchange Online Clinical/Billing Mail | Cloud Messaging Workload | Clinical consultations & insurer claim correspondence — **`MediCore-Restricted-ePHI`** | IT Security Lead | Microsoft 365 Exchange Online (US Cloud) | `R-01`, `R-07`, `R-10` |
| **AST-04** | Microsoft Purview Compliance & Security Suite | Governance & DLP Control Plane | SIT definitions, sensitivity labels, DLP policies, retention records, unified audit logs, IRM & eDiscovery cases | Compliance & Privacy Lead | Microsoft Purview Portal (US Cloud) | `R-01`–`R-05`, `R-07`–`R-09` |
| **AST-05** | Microsoft Entra ID & Intune Endpoints | Identity & Hybrid Workstations (`40–60` staff) | Staff identities, RBAC/PIM roles, MFA/Passwordless tokens, managed Windows/macOS laptops | IT Security Lead | Microsoft Entra ID / Intune | `R-04`, `R-06`, `R-07` |
| **AST-06** | Microsoft 365 Copilot & AI Indexing Layer | Generative AI Productivity Service | Semantic index & prompt context across M365 repositories (restricted via `MediCore-AI-Copilot-ePHI-Block`) | IT Security Lead & Compliance Lead | Microsoft 365 Copilot (US Cloud) | `R-08` |

---

## 2. Three Core ePHI Data Flows (Controller → Processor Lifecycle)

| Flow ID | Flow Name | Source (Controller / Input) | Processing & Storage Repository | Authorized Recipients & Output | Primary Technical & Privacy Controls |
|---|---|---|---|---|---|
| **FLOW-01** | **Diagnostic Lab & Radiology Ingestion** | Partner Clinic / Lab Technicians upload diagnostic files (`Dummy_Lab_Report_MC-4821-903.docx`, `Dummy_Radiology_MC-7732-118.docx`) | SharePoint site `MediCore-Clinical-Results` (`AST-01`) | Authorized MediCore Physicians & Partner Clinic Care Team | `MediCore-MRN-Pattern` SIT → `MediCore-AutoLabel-Clinical` → AES-256 `MediCore-Restricted-ePHI` + `MediCore-7Yr-Clinical-Hold` |
| **FLOW-02** | **Clinical Consultation & Care Coordination** | MediCore Physicians review labeled diagnostic files in SharePoint | Exchange Online (`AST-03`) & Microsoft Teams | Partner Clinic Ordering Physicians (authorized clinical domain) | `MediCore-SharePoint-ExternalBlock` + `MediCore-ePHI-Exchange` DLP + `MediCore-AI-Copilot-ePHI-Block` + Unified Audit (`A.8.15`) |
| **FLOW-03** | **Insurance Billing & Claim Submission** | Billing Specialists compile patient claim batches (`Dummy_Billing_Claim_Batch01.xlsx`) | SharePoint site `MediCore-Insurance-Claims` (`AST-02`) → Exchange Online (`AST-03`) | Contracted Health Insurance Payers (verified external recipients) | `U.S. SSN` + `MRN` DLP block/override with business justification (`CAPA-03`) + `MediCore-Contract-Termination-Purge` (`PRV-SOP-001`) |
