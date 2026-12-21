# MediCore ISMS/PIMS & Microsoft Purview Operating Model

* **Document ID:** `OPS-MOD-001` | **Effective Date:** December 21, 2026 | **Version:** `1.0`
* **Scope:** Ongoing governance, monitoring, exception handling, and change control across MediCore's Microsoft 365 E5 environment (`40–60` staff).

---

## 1. Governance RACI Matrix

| Operational Activity | IT Security Lead | Compliance & Privacy Lead | Clinical Operations Lead | Billing Manager | Executive Management (CEO) |
|---|---|---|---|---|---|
| **Sensitivity Label & SIT Rule Maintenance** | **R** | **A** | **C** | **C** | **I** |
| **DLP Policy Enforcement & Threshold Tuning** | **R** | **A** | **C** | **C** | **I** |
| **Daily DLP & Insider Risk Alert Triage** | **R** | **A** | **I** | **I** | **I** |
| **DLP Business-Justification Override Review** | **C** | **A / R** | **C** | **C** | **I** |
| **Records Management Disposition Sign-Off (5-Day SLA)** | **C** | **A / R** | **C** | **C** | **I** |
| **eDiscovery Legal Hold & Breach Forensics** | **R** | **A** | **I** | **I** | **C** |
| **DSPM for AI Posture & Copilot Guardrail Review** | **R** | **A** | **C** | **I** | **I** |
| **Clear Desk Walkthrough & Endpoint Compliance (`R-06`)** | **R** | **A** | **R** | **R** | **I** |
| **Annual Risk Reassessment, SoA, Internal Audit & Mgt Review** | **R** | **R** | **C** | **C** | **A** |

*(**R** = Responsible, **A** = Accountable, **C** = Consulted, **I** = Informed)*

---

## 2. Operational Cadence & Review Schedule

| Cadence | Operational Control Activities | Primary Owner | Output / Evidence Artifact |
|---|---|---|---|
| **Daily** | Triage high/medium Purview DLP alerts (`MediCore-ePHI-Exchange`, `MediCore-SharePoint-ExternalBlock`, `MediCore-AI-Copilot-ePHI-Block`) and Insider Risk alerts (`MediCore-Departing-Clinical-Leaks`). | IT Security Lead | Purview Alert Queue & Incident Triage Log |
| **Weekly** | Review Purview Unified Audit exceptions (`A.8.15`), anomalous external sharing attempts, and Insider Risk user risk score trends (`A.8.16`). | IT Security Lead | Weekly Security Operations Summary |
| **Monthly** | Audit auto-labeling accuracy (`MediCore-AutoLabel-Clinical`), clear pending Records Management Disposition Review queue (`5-business-day SLA` per `CAPA-02`), and conduct Clear Desk workstation spot checks (`CAPA-01`). | Compliance & Privacy Lead | Monthly Compliance & Disposition Log |
| **Quarterly** | Execute Entra ID privileged access/RBAC review (`A.8.2`, `A.8.3`), review all DLP user override business justifications (`CAPA-03`), verify DSPM for AI posture, and sync Compliance Manager evidence attachments (`CAPA-04`). | IT Security Lead & Compliance Lead | Quarterly Access & DLP Override Audit Report |
| **Annually** | Perform full Risk Assessment & Risk Treatment Plan update (`Clause 6.1.2`), Statement of Applicability review (`Clause 6.1.3`), DPIA review (`PRV-DPIA-001`), independent Internal Audit (`Clause 9.2`), Management Review (`Clause 9.3`), and staff security/privacy awareness training (`Clause 7.3`). | Compliance & Privacy Lead & CEO | Annual Audit Report, Management Review Minutes, Training Roster |

---

## 3. Exception, Override & Change Control Path (`Annex A 8.32`)
* **DLP Override Workflow:** Authorized billing or clinical staff may override a `MediCore-ePHI-Exchange` Policy Tip **only** when transmitting ePHI to a verified, contracted insurer/clinic recipient lacking portal access and must enter a structured business justification (`Partner Name + Ticket/Claim ID`). All overrides are logged automatically and audited quarterly (`CAPA-03`).
* **Policy & Rule Change Control:** Any modification to SIT confidence thresholds, sensitivity label encryption permissions, DLP enforcement rules, or retention periods requires:
  1. Documented change request and impact assessment (`Annex A 8.32`).
  2. Minimum **7-day Simulation Mode validation** (`0` unintended business disruption).
  3. Dual sign-off by **IT Security Lead** and **Compliance & Privacy Lead** before switching to `Mode: On` and updating Compliance Manager within 48 hours (`CAPA-04`).

## 4. Key Performance Indicators (KPIs) & Targets
* **DLP True-Positive Block / Containment Rate:** `100%` of unauthorized external ePHI transmissions blocked or justified.
* **Auto-Labeling False-Positive Rate:** `< 2%` across clinical and billing SharePoint libraries (currently `0%`).
* **Disposition Review SLA Compliance:** `100%` of expired records reviewed within **5 business days**.
* **Breach Notification Readiness:** `< 24 hours` from confirmed ePHI incident to Partner Clinic Controller notification (`LEG-DPA-001`).
* **CAPA On-Time Closure Rate:** `>= 95%` closed by target due date.
