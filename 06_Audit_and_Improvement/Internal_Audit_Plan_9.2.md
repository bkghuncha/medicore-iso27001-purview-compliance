# MediCore Internal Audit Plan — Clause 9.2

* **Document ID:** `AUD-PLAN-001` | **Version:** `1.0` | **Audit Date:** December 21, 2026
* **Next Planned Audit:** June 21, 2027 (Semi-annual internal audit cycle; annual full-scope cycle per ISMS Calendar)
* **Lead Auditor:** Independent Simulated Internal Auditor (Read-Only Evidence Reviewer)

---

## 1. Audit Objectives & Criteria
To verify whether MediCore Health Solutions' Information Security Management System (ISMS) and Privacy Information Management System (PIMS) conform to planned organizational requirements and international standards, and are effectively implemented and maintained:
* **ISO/IEC 27001:2022:** Management System Clauses 4.1 through 10.2, and 8 core Annex A controls (`A.5.23`, `A.5.34`, `A.8.2`, `A.8.3`, `A.8.10`, `A.8.12`, `A.8.15`, `A.8.16`).
* **ISO/IEC 27701:2019:** PII Processor governance obligations (`Clause 5.2.1`, `Clause 7.2.5 / 8.2`), Data Processing Agreement (`LEG-DPA-001`), and Data Protection Impact Assessment (`PRV-DPIA-001`).
* **Internal Policies & SOPs:** `POL-SEC-001` (Information Security & Clear Desk Policy), `POL-SEC-002` (Data Classification & Labeling Policy), `DLP_Rollout_Schedule.md`, and `Operating_Model.md`.

## 2. Audit Scope
* **Organizational & Technical Boundary:** MediCore Health Solutions (40–60 staff, 100% cloud-native Microsoft 365 E5 environment, zero on-premises servers).
* **In-Scope M365 Workloads & Repositories:** Exchange Online (clinical/billing mail flow), SharePoint Online (`MediCore-Clinical-Results` and `MediCore-Insurance-Claims`), Microsoft Purview (Information Protection, DLP, Records Management, Audit, Insider Risk Management, eDiscovery Premium, DSPM for AI, Compliance Manager), and Microsoft Entra ID (RBAC/PIM, MFA/Passwordless).
* **In-Scope Governance Documentation:** Folders `01_ISMS_Governance/` through `05_ISO27701_Privacy_Processor/` in `medicore-iso27001-purview-compliance`.

## 3. Impartiality & Objectivity Statement (Clause 9.2.2)
In accordance with **ISO/IEC 27001:2022 Clause 9.2.2**, the internal audit was conducted by an independent simulated reviewer who did not configure the Purview policies, author the risk assessments, or hold administrative write permissions on the audited workloads. Verification relied strictly on read-only configuration inspection, system-generated telemetry, and timestamped evidence artifacts (`01` through `18`).

## 4. Sampling Method, Schedule & Evidence Retention
* **Sampling Method:** Judgmental and risk-based sampling targeting high/critical risk treatments (`R-01` through `R-10`), synthetic ePHI test payloads (`MC-4821-903`, `MC-7732-118`, synthetic SSNs), negative control files (`Negative_Control_Office_Memo.docx`), and non-Purview physical/endpoint walkthrough verification (`R-06`).
* **Audit Schedule (December 21, 2026):**
  * **09:00–10:30:** Clauses 4–7 & 9–10 Governance Review (Scope, Policies, Risk Register, SoA, Compliance Manager baseline vs. post-remediation delta).
  * **10:30–12:30:** Technical Control Sampling (`A.8.2`, `A.8.3`, `A.8.10`, `A.8.12`, `A.8.15`, `A.8.16`, `A.5.23`) across Purview screenshots (`01`–`18`) and test logs.
  * **13:30–14:30:** Privacy Processor & AI Governance Review (`A.5.19`, `A.5.20`, `A.5.34`, `LEG-DPA-001`, `PRV-DPIA-001`, DSPM for AI) + Workstation Clear Desk Walkthrough (`R-06`).
  * **14:30–15:30:** Closing Briefing & Issuance of `Internal_Audit_Report.md` and `CAPA_Log_10.2.md`.
* **Evidence Retention:** All audit plans, reports, workpapers, and CAPA records shall be retained in `06_Audit_and_Improvement/` for a minimum of **3 years** to demonstrate continual improvement across certification audit cycles.
