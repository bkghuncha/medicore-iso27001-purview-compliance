# MediCore Health Solutions — Executive ISMS/PIMS & Microsoft Purview Portfolio Report

* **Document ID:** `EXEC-RPT-001` | **Date:** December 21, 2026 | **Version:** `1.0`
* **Disclaimer:** *MediCore Health Solutions is a fictional B2B Health SaaS organization (40–60 personnel) simulated in a Microsoft 365 E5 lab environment using 100% synthetic test data. This portfolio demonstrates an audit-ready ISO/IEC 27001:2022 and ISO/IEC 27701:2019 implementation with simulated internal audit and does not represent formal accredited ISO certification.*

---

## 1. Executive Summary
To protect sensitive patient Electronic Protected Health Information (`ePHI`) processed on behalf of partner healthcare clinics and insurers, **MediCore Health Solutions** designed and operationalized an integrated Information Security and Privacy Management System (**ISMS/PIMS**) aligned **85% to ISO/IEC 27001:2022** and **15% to ISO/IEC 27701:2019** (PII Processor governance). Across six structured delivery gates, MediCore transitioned from baseline risk identification to enforced technical data protection in **Microsoft Purview** and **Microsoft Entra ID**, elevating its Microsoft Compliance Manager posture from **56% (`0/1,812` customer points)** to **63% (`297/1,812` customer points; Microsoft-managed `2,372/2,408`)** *(note: Compliance Manager scores measure technical configuration progress, not certification)* and reducing all 10 high/critical inherent risks (`R-01`–`R-10`) to **Low residual risk (`4–5`)**.

## 2. Organizational Scope, Data Flows & Framework Alignment
* **Architecture & Scope:** 100% cloud-native Microsoft 365 E5 tenant (`40–60` staff; zero on-premises servers). MediCore acts as **PII Processor** (`ISO/IEC 27701:2019 Clause 5.2.1`) for partner clinics (**PII Controllers**).
* **Three Core ePHI Data Flows:**
  1. **Diagnostic Ingestion:** Lab technicians upload patient lab and radiology reports (`MRN: MC-####-###`, ICD-10 codes) to isolated SharePoint site `MediCore-Clinical-Results`.
  2. **Clinical Consultation:** Physicians review diagnostic files and communicate clinical guidance via Exchange Online.
  3. **Insurance Billing:** Billing specialists process patient claim batches (`MediCore-Insurance-Claims`) for insurer submission.

## 3. Statement of Applicability (SoA) & Risk Treatment Summary
* **Statement of Applicability (`93` Total ISO/IEC 27001:2022 Annex A Controls):**
  * **Applicable Controls:** **`80`** (`18` **Implemented** across core ISMS/Purview/Privacy controls including `A.5.8`, `A.5.14`, `A.5.19`, `A.5.20`, `A.5.23`, `A.5.28`, `A.5.31`, `A.5.34`, `A.8.2`, `A.8.3`, `A.8.10`, `A.8.12`, `A.8.15`, `A.8.16`, `A.8.24`; `62` **Partially Implemented / Operational Roadmap**).
  * **Excluded Controls:** **`13`** (`5` physical data center facility controls inherited by Microsoft Azure/M365 + `8` custom software development/SDLC controls as MediCore operates COTS SaaS without custom application coding).
* **Risk Register (`R-01`–`R-10` | Acceptance Threshold `>= 10`):** All `10` risks exceeded threshold `>= 10` (`12–16` inherent); **100% (`10/10`) treated** (`0` accepted without treatment), achieving residual risk scores of `4–5` (`Low`).

## 4. Microsoft Purview Technical Remediation Metrics

| Capability | Policy / Artifact | Verified Lab Metric & Audit Evidence |
|---|---|---|
| **Custom Classification** | `MediCore-MRN-Pattern` (`\bMC-\d{4}-\d{3}\b`) + `U.S. SSN` | Validated regex + keyword proximity (`04_SIT_Pattern_Test.png`). |
| **Auto-Labeling & Encryption** | `MediCore-AutoLabel-Clinical` → `MediCore-Restricted-ePHI` | **`3/3` true positives (`100%`)**, **`0` false positives** on negative control (`06_AutoLabel_Simulation_Results.png`), AES-256 rights protection (`07_SharePoint_Encrypted_File_Access.png`). |
| **Data Loss Prevention (DLP)** | `MediCore-SharePoint-ExternalBlock` & `MediCore-ePHI-Exchange` | Simulation: **`26` items scanned / `4` matches (`0` FP)** (`09_DLP_Simulation_Results.png`). Enforcement: inline block of external ePHI emails & SharePoint links (`10_DLP_Enforcement_Blocked_Email.png`). |
| **Records & Disposition** | `MediCore-7Yr-Clinical-Hold` & `MediCore-Contract-Termination-Purge` | Immutable **Record** deletion block verified in SharePoint + both queues active in Disposition Review (`11` & `12`). |
| **Audit, IRM & eDiscovery** | Audit Search, `MediCore-Departing-Clinical-Leaks`, `Hold-Clinical-Breach-Sim` | **`27` timestamped audit events** (`13`), `85/126` prioritized IRM indicators (`14`), **`12/12` locations preserved** on legal hold (`15`). |
| **Privacy & DSPM for AI** | `LEG-DPA-001`, `PRV-DPIA-001`, `MediCore-AI-Copilot-ePHI-Block` | Scoped oversharing scan (`5` items) + active Copilot DLP guardrail blocking `MediCore-Restricted-ePHI` (`17` & `18`). |

## 5. Honest Architectural Boundary: Purview vs. Entra / Endpoint / Administrative Controls

| Governance Domain | Covered by Microsoft Purview | Covered by Entra ID, Defender & Administrative Controls |
|---|---|---|
| **Identity & Privileged Access** | Sensitivity label permissions & DLP user/group scoping. | Entra ID RBAC, Privileged Identity Management (PIM), and phishing-resistant MFA/Passwordless (`A.8.2`, `A.8.3`). |
| **Workstation Clear Desk (`R-06`)** | Not covered by Purview telemetry. | Clear Desk SOP (`POL-SEC-001`), Entra Passwordless authentication, staff training, and physical/video audit walkthroughs (`NC-01` / `CAPA-01`). |
| **Generative AI Exposure (`R-08`)** | DSPM for AI posture scans & Copilot DLP (`MediCore-AI-Copilot-ePHI-Block`) inside M365. | Microsoft Defender for Endpoint web filtering (`A.8.23`) and Acceptable Use Policy prohibiting pasting ePHI into unsanctioned external web AI tools. |

## 6. Internal Audit, Management Review & 90-Day Improvement Roadmap
* **Simulated Internal Audit (`AUD-RPT-001`) & Management Review (`MGT-REV-001`):** Confirmed overall conformance with **0 Major NCs**, **1 Minor NC (`NC-01` — sticky notes during workstation walkthrough)**, and **3 Observations (`OBS-01`–`OBS-03`)**, all tracked under `CAPA_Log_10.2.md` (`CAPA-01`–`CAPA-04`) and governed by `Operating_Model.md`.
* **90-Day Roadmap:** Close `CAPA-01`–`CAPA-04` by January 15, 2027; execute Q1 2027 DLP override and access reviews; conduct next semi-annual Internal Audit and Management Review on June 21, 2027 ahead of external Stage 1 certification readiness.
