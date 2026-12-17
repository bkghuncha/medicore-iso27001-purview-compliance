# Privacy Role Determination (ISO/IEC 27701:2019 Clause 5.2.1)

## 1. Dual-Role Determination
In accordance with **ISO/IEC 27701:2019 Clause 5.2.1**, MediCore Health Solutions formally defines its privacy roles across its processing activities:

| Processing Activity | Data Subjects | Data Categories | MediCore Role | Governing Controls |
|---|---|---|---|---|
| **Diagnostic Lab Review, Telehealth Reporting & Insurance Claims** | Patients of Partner Clinics | ePHI, Lab Results, ICD-10 Codes, National IDs/SSNs | **PII Processor** (acting on documented instructions of Partner Clinics / Controllers) | ISO/IEC 27701:2019 **Clause 8 & Annex B** (PII Processor Controls) |
| **Internal Human Resources & Payroll Administration** | MediCore Employees & Contractors | Employee IDs, Bank Details, Background Checks, NDAs | **PII Controller** | ISO/IEC 27701:2019 **Clause 7 & Annex A** (PII Controller Controls) |

## 2. Scope Boundary for Privacy Extension
* Separate control sets are maintained for each role.
* Because MediCore's primary B2B risk lies in handling client patient records, this implementation prioritizes **ISO/IEC 27701:2019 PII Processor obligations** (governed via a formal Data Processing Agreement and Data Protection Impact Assessment in `05_ISO27701_Privacy_Processor/`).
