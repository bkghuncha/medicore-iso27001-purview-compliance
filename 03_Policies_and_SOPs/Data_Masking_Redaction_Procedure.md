# Data Masking and Redaction Procedure
**MediCore Health SaaS — ISO/IEC 27001:2022 A.8.11 & A.5.34 Supporting SOP**

| Document Control | Value |
|---|---|
| Owner | IT Security Lead |
| Approver | Compliance & Privacy Lead |
| Version | 1.0 |
| Classification | Internal / Confidential |
| Review Cadence | Annual |

## 1. Purpose
Define how MediCore masks or redacts patient identifiers in non-clinical logs, reports, analytics, support tickets, and Purview test datasets where full patient identity is not required, reducing ePHI exposure risk and satisfying Annex A.8.11 (Data masking) and A.5.34 (Privacy and protection of PII).

## 2. Scope
Applies to:
- Audit log exports and administrative reports
- Analytics dashboards and billing summaries
- Support tickets and incident records
- Purview DLP/auto-labeling simulation and test datasets

Excludes direct clinical treatment records where full identity is legally/operationally required; access to those records is governed separately by A.8.3 (Information access restriction) and A.8.24 (Use of cryptography).

## 3. Masking and Redaction Rules
| Identifier | Rule |
|---|---|
| Medical Record Number (MRN) | Mask middle digits, retain last 2 (e.g., `MRN-****-42`) or replace with tokenized pseudonym |
| Social Security Number (SSN) | Full redaction: `***-**-****` |
| Date of Birth (DOB) | Reduce to year or age band (e.g., `1980` or `40–49`) unless clinically required |
| Patient Name | Replace with initials or pseudonym (`Patient-A`) |
| ICD-10 / Diagnosis Codes | Retain code for analytics only when no direct identifier (name/MRN/DOB) is co-located; otherwise redact direct identifier |

## 4. Test and Simulation Data Rule (Purview)
- Purview DLP, sensitivity label, and auto-labeling simulation/testing must use **100% synthetic dummy patient data** with pre-masked identifiers.
- Zero real ePHI may be used in test datasets.
- Test datasets are stored in an isolated SharePoint test site/folder labeled **Confidential** and restricted to IT Security/Compliance testers.

## 5. Exceptions
Any exception to masking/redaction requires written approval from the Compliance & Privacy Lead and must be recorded with risk justification in the Risk Register.

## 6. Verification and Evidence
- IT Security Lead conducts annual sample checks on logs, reports, and test datasets.
- Evidence of masking/redaction and synthetic test data setup is retained under `06_Audit_and_Improvement/` and presented during internal audit.
