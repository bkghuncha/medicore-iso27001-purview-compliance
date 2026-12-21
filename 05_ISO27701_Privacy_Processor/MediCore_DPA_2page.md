# MediCore Data Processing Agreement (DPA) — ISO/IEC 27701:2019 Processor Addendum

* **Document ID:** `LEG-DPA-001` | **Effective Date:** December 20, 2026 | **Version:** `1.0`
* > **Standards Transition Note (ISO/IEC 27701:2019 → ISO/IEC 27701:2025):**  
> This portfolio is built against **ISO/IEC 27701:2019** (extension structure to ISO/IEC 27001). **ISO/IEC 27701:2025** was published in October 2025 as a standalone PIMS standard with a 3-year transition period ending **October 2028**; MediCore’s processor control mapping (`Clause 5.2.1` / `Clause 8`) is structurally compatible with the 2025 standalone PII Processor requirements and will be formally re-mapped under MediCore's scheduled transition roadmap.

* **Regulatory & Standards Baseline:** **ISO/IEC 27701:2019 Clause 5.2.1** (PII Processor Governance), **ISO/IEC 27001:2022 Annex A 5.19, 5.20, 5.34**, and **HIPAA Business Associate Requirements**

---

## 1. Parties, Roles & Regulatory Capacity (ISO 27701 Clause 5.2.1)
This Data Processing Agreement ("DPA") forms part of the Master Services Agreement between the contracting healthcare provider (**"Partner Clinic"** or **"PII Controller"**) and **MediCore Health Solutions** (**"MediCore"** or **"PII Processor"**).
* **PII Controller:** Partner Clinic determines the purposes and means of processing patient Electronic Protected Health Information ("ePHI") and Personally Identifiable Information ("PII").
* **PII Processor:** MediCore processes patient ePHI/PII strictly on behalf of, and upon documented instructions from, the Partner Clinic under **ISO/IEC 27701:2019 Clause 5.2.1**.
* **Authorized Cloud Sub-Processor:** **Microsoft Corporation (Microsoft 365 E5)** provides underlying cloud hosting, encryption, and compliance infrastructure within North American data centers.

## 2. Scope, Nature & Documented Processing Instructions
MediCore shall process patient ePHI solely to deliver diagnostic reporting, telehealth clinical consultation, and medical insurance claim processing across three authorized operational data flows:
1. **Diagnostic Lab & Radiology Ingestion:** Partner clinic lab systems upload patient diagnostic reports (`MRN: MC-####-###`, ICD-10 codes) to isolated SharePoint Online clinical repositories (`MediCore-Clinical-Results`).
2. **Clinical Telehealth & Consultation:** Authorized MediCore physicians review diagnostic results and communicate clinical guidance via encrypted Exchange Online mailboxes.
3. **Medical Billing & Claims Submission:** Authorized billing specialists process patient claim batches (`MediCore-Insurance-Claims`) for insurer submission.

MediCore shall never process, aggregate, or use Partner Clinic ePHI for secondary marketing, commercial resale, or external generative AI model training.

## 3. Technical & Organizational Security Measures (ISO 27001 Annex A)
MediCore maintains a certified-aligned Information Security and Privacy Information Management System (ISMS/PIMS) enforcing the following verified technical controls:
* **Classification & AES-256 Encryption:** Automated and mandatory sensitivity labeling (`MediCore-Restricted-ePHI`) enforcing AES-256 encryption, restricted access control, and visual header/footer markings (`POL-SEC-002`).
* **Data Loss Prevention (DLP):** Active inline blocking of unauthorized external ePHI email transmission (`MediCore-ePHI-Exchange`) and external/anonymous SharePoint sharing (`MediCore-SharePoint-ExternalBlock`), plus AI prompt ingestion guardrails (`MediCore-AI-Copilot-ePHI-Block`).
* **Records Retention & Immutability:** 7-year immutable record hold (`MediCore-7Yr-Clinical-Hold`) preventing premature deletion during statutory retention windows.
* **Logging, Insider Threat & Legal Hold:** Unified Purview Audit logging, Insider Risk exfiltration monitoring (`MediCore-Departing-Clinical-Leaks`), and eDiscovery (Premium) legal hold capability.

## 4. Sub-Processor Governance (ISO 27001 Annex A 5.19 & 5.20)
* **Approved Sub-Processor:** Microsoft 365 E5 (`Microsoft Corporation`) is authorized as MediCore's cloud infrastructure sub-processor.
* **Liability & Notification:** MediCore remains fully liable to the Partner Clinic for sub-processor data protection obligations and shall provide at least **30 days' prior written notice** before engaging any new sub-processor, granting the Controller the right to object on reasonable data protection grounds.

## 5. Personal Data Breach Notification
Upon confirming any unauthorized access, disclosure, loss, or compromise of Partner Clinic ePHI, MediCore shall:
* Notify the Partner Clinic's designated Privacy Officer **without undue delay and no later than 24 hours** after confirmation.
* Provide full forensic timelines, affected MRN counts, and containment logs from Microsoft Purview Audit and eDiscovery to assist the Controller in meeting statutory regulatory and patient notification deadlines.

## 6. Data Subject Rights & Controller Assistance
MediCore shall promptly assist the Partner Clinic in fulfilling patient rights requests (access, rectification, restriction, or erasure where legally permissible) by querying scoped repositories via **Microsoft Purview Content Search / eDiscovery** within **5 business days** of Controller instruction.

## 7. Return or Secure Deletion Upon Contract Termination (`R-03` / Annex A 8.10)
Within **30 calendar days** of contract termination or expiration, MediCore shall, at the Controller's written election, return all Partner Clinic ePHI in a structured export format or permanently purge all repositories using the **`MediCore-Contract-Termination-Purge`** retention workflow, subject to formal Compliance & Privacy Lead **Disposition Review** sign-off and issuance of a Certificate of Destruction (except where 7-year statutory medical record retention applies).

## 8. Audit & Verification Rights
Upon **15 business days' prior written notice** (or immediately following a confirmed breach), the Partner Clinic or its independent auditor may inspect MediCore's ISO/IEC 27001:2022 and ISO/IEC 27701:2019 Statement of Applicability, Purview compliance posture evidence pack, and technical control logs.

---

| Role | Name / Title | Signature | Date |
|---|---|---|---|
| **PII Processor (MediCore)** | Compliance & Privacy Lead, MediCore Health Solutions | *Approved — MediCore ISMS/PIMS* | December 20, 2026 |
| **PII Controller (Partner Clinic)** | Authorized Privacy Officer, Partner Clinic | *Counter-Signed Upon Onboarding* | December 20, 2026 |
