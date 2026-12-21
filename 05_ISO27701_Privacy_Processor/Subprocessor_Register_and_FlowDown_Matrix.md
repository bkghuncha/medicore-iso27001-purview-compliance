# MediCore Sub-Processor Register & Privacy Flow-Down Matrix

* **Document ID:** `LEG-SUB-001` | **Effective Date:** December 21, 2026 | **Owner:** Compliance & Privacy Lead
* **Standards Alignment:** **ISO/IEC 27701:2019 Clause 8.5.6 / 8.5.7** (Sub-contracted PII Processing), **ISO/IEC 27001:2022 Annex A 5.19, 5.20, 5.21, 5.23**, and `LEG-DPA-001` Clause 4
* **Standards Transition Note:** Built against ISO/IEC 27701:2019 (extension structure); compatible with ISO/IEC 27701:2025 (standalone standard published October 2025, 3-year transition window ending October 2028) and scheduled for formal clause re-mapping prior to transition deadline.

---

## 1. Authorized Sub-Processor Register & Flow-Down Controls

| Sub-Processor Entity | Cloud / SaaS Service | Categories of Data Processed | Hosting / Processing Location | Contractual & Technical Flow-Down Controls | Last Review & Next Scheduled Review |
|---|---|---|---|---|---|
| **Microsoft Corporation** | **Microsoft 365 E5 & Microsoft Azure** (Exchange Online, SharePoint Online, Microsoft Purview, Microsoft Entra ID, Microsoft 365 Copilot) | Patient ePHI at rest and in transit (`MRN: MC-####-###`, SSN, ICD-10 diagnosis codes, lab/radiology reports, insurance claim files) on behalf of Partner Clinic Controllers. | North American / United States Cloud Regions (Microsoft Healthcare Cloud boundary) | • Executed **Microsoft Products and Services Data Protection Addendum (DPA)** & **HIPAA Business Associate Agreement (BAA)**.<br>• Independent third-party certifications: **ISO/IEC 27001, ISO/IEC 27017, ISO/IEC 27018, ISO/IEC 27701, SOC 2 Type II**.<br>• Customer-controlled AES-256 sensitivity label encryption (`MediCore-Restricted-ePHI`), DLP enforcement, and Purview Audit logging. | **Reviewed:** Dec 21, 2026<br>**Next Review:** Dec 21, 2027 (Annual) |
| **Synthetic SMS / Appointment Gateway (`NotifyHealth-Sim API`)** *(Illustrative SaaS interface in MediCore architecture)* | Outbound SMS / Email appointment reminder webhook interface | **Interface metadata only** (tokenized appointment reference ID + destination phone/email); **strictly prohibited from receiving ePHI payloads** (no MRN, SSN, diagnosis, or lab results). | United States (TLS 1.2+ encrypted transit) | • Technical payload minimization filter stripping all clinical fields prior to API call (`Data Minimization`).<br>• Covered by binding **Sub-Processor DPA Flow-Down Addendum** prohibiting secondary data use, requiring encryption in transit, and enforcing 24-hour incident notification. | **Reviewed:** Dec 21, 2026<br>**Next Review:** Dec 21, 2027 (Annual) |

---

## 2. Sub-Processor Onboarding, Change Notification & Flow-Down Governance
1. **Pre-Onboarding Due Diligence (`Annex A 5.19`):** No third-party cloud service or API may process or interface with MediCore workloads without Compliance & Privacy Lead security/privacy review, SOC 2 Type II / ISO 27001 verification, and execution of a flow-down DPA/BAA matching `LEG-DPA-001` obligations.
2. **30-Day Controller Advance Notice (`LEG-DPA-001` Clause 4):** MediCore notifies all Partner Clinic Controllers at least **30 calendar days** prior to authorizing any new sub-processor or changing the scope of an existing sub-processor, providing Controllers the contractual right to object.
3. **Annual Re-Evaluation:** Compliance & Privacy Lead reviews sub-processor certification attestations, SLA performance, and security incident history annually during Management Review (`Clause 9.3`).
