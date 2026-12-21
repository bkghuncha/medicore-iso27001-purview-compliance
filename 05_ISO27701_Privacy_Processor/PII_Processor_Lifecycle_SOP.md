# MediCore PII Processor Lifecycle SOP (Instructions, DSAR/Erasure & Contract Termination Disposal)

* **Document ID:** `PRV-SOP-001` | **Effective Date:** December 21, 2026 | **Owner:** Compliance & Privacy Lead
* **Standards Alignment:** **ISO/IEC 27701:2019 Clauses 8.2, 8.3, 8.4, 8.5**, **ISO/IEC 27001:2022 Annex A 5.34, 8.10**, and `LEG-DPA-001`

---

## 1. Purpose & Processor Role Boundary
This Standard Operating Procedure (SOP) governs end-to-end operational handling of Partner Clinic (**Controller**) patient ePHI/PII by **MediCore Health Solutions** (**PII Processor**) from ingestion through Data Subject Rights (DSAR) fulfillment and post-contract secure disposal.

## 2. Documented Controller Instruction Enforcement (`ISO 27701 Clause 8.2.1`)
1. **Authorized Processing Scope:** MediCore personnel and automated workflows may process patient ePHI solely in accordance with documented instructions in the Partner Clinic Master Services Agreement and `LEG-DPA-001` (diagnostics ingestion, clinical consultation, and insurance claim submission).
2. **Prohibited Secondary Processing:** Using Partner Clinic ePHI for analytics, marketing, commercial resale, or external generative AI training is strictly prohibited and technically blocked via `MediCore-AI-Copilot-ePHI-Block`.
3. **Instruction Conflict & Escalation:** If a MediCore staff member receives an ad-hoc request that falls outside documented Controller instructions—or if Compliance & Privacy Lead determines an instruction infringes applicable privacy law—processing is immediately paused and escalated to the Partner Clinic's Privacy Officer within **24 hours**.

## 3. Data Subject Rights (DSAR / Access / Erasure) Workflow (`ISO 27701 Clause 8.3`)
MediCore does not respond directly to patients without Controller authorization; instead, MediCore executes technical retrieval and erasure within **5 business days** of a verified Controller ticket:
1. **Intake & Verification (`Day 0–1`):** Compliance & Privacy Lead logs the Controller DSAR ticket (specifying patient `MRN: MC-####-###`, requested action: *Access Export*, *Rectification*, or *Erasure*, and legal hold check).
2. **Targeted Discovery (`Day 1–2`):** IT Security Lead runs a scoped **Microsoft Purview Content Search / eDiscovery** query across `MediCore-Clinical-Results`, `MediCore-Insurance-Claims`, and Exchange Online using the patient's synthetic MRN.
3. **Execution (`Day 2–4`):**
   * **Access / Portability:** Export matched items in encrypted, password-protected format and deliver securely to the Controller.
   * **Rectification:** Apply documented correction in coordination with the originating clinical lab/billing owner and verify audit log capture (`A.8.15`).
   * **Erasure:** Confirm no active `eDiscovery Legal Hold` or statutory 7-year medical record hold (`MediCore-7Yr-Clinical-Hold`) bars deletion; purge targeted records and log statutory retention exceptions back to the Controller.
4. **Closure (`Day 5`):** Provide timestamped Purview Audit confirmation to the Controller.

## 4. Contract Termination Return & Disposal Workflow (`ISO 27701 Clause 8.4` / `Annex A 8.10`)
Upon contract termination or expiration (`Risk R-03`):
1. **Data Export Window (`Days 1–15`):** Export all Partner Clinic repositories via Purview eDiscovery / SharePoint export and confirm receipt with the Controller.
2. **Retention Label & Disposition Execution (`Days 16–25`):** Apply **`MediCore-Contract-Termination-Purge`** across non-statutorily locked repositories. Once items surface in **Microsoft Purview Records Management → Disposition Review**, the Compliance & Privacy Lead reviews and approves permanent destruction within MediCore's **5-business-day SLA** (`CAPA-02`). *(Any clinical records subject to mandatory 7-year medical record retention remain locked under `MediCore-7Yr-Clinical-Hold` until statutory expiration.)*
3. **Certificate of Destruction (`Day 30`):** Issue the signed **Certificate of Return & Secure Disposal** below to the Partner Clinic Controller and archive in `05_ISO27701_Privacy_Processor/`.

---

## Appendix A: MediCore Certificate of Return & Secure Disposal (Template)

```text
================================================================================
MEDI-CORE HEALTH SOLUTIONS — CERTIFICATE OF RETURN & SECURE DISPOSAL
================================================================================
Certificate ID: CERT-DISP-2026-001          Contract / BAA Ref: [Partner Clinic MSA]
PII Controller: [Partner Clinic Name]       PII Processor: MediCore Health Solutions

1. Certification Statement:
MediCore Health Solutions certifies that in accordance with Data Processing Agreement
(LEG-DPA-001, Section 7) and ISO/IEC 27701:2019 Clause 8.4 / ISO/IEC 27001:2022 Annex A 8.10,
all Controller-owned ePHI/PII repositories listed below have been returned and/or
permanently purged via Microsoft Purview Records Management Disposition Review.

2. Scoped Repositories & Purview Verification:
- SharePoint Sites: MediCore-Clinical-Results / MediCore-Insurance-Claims
- Retention Label Executed: MediCore-Contract-Termination-Purge (Disposition Approved)
- Statutory Exceptions Retained (if any): [None / 7-Yr HIPAA Hold items itemized]
- Purview Audit Log Verification Reference: [Audit Search ID / Timestamp]

Approved By (Compliance & Privacy Lead): ______________________   Date: ____________
Verified By (IT Security Lead):          ______________________   Date: ____________
================================================================================
```
