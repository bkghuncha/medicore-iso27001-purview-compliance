# MediCore Information Security & Privacy Policy — Clause 5.2

* **Document ID:** `POL-SEC-001` | **Effective Date:** December 21, 2026 | **Version:** `1.0`
* **Owner:** Compliance & Privacy Lead | **Approved By:** Chief Executive Officer (Top Management)
* **Standards Alignment:** **ISO/IEC 27001:2022 Clause 5.2**, **ISO/IEC 27701:2019 Clause 5.2.2** (with ISO/IEC 27701:2025 transition alignment), and HIPAA Security Rule administrative safeguards

---

## 1. Purpose & Scope
**MediCore Health Solutions** is committed to protecting the confidentiality, integrity, and availability (`CIA`) of all Electronic Protected Health Information (`ePHI`) and Personally Identifiable Information (`PII`) processed on behalf of partner healthcare clinics and insurers (**PII Controllers**) across our 100% cloud-native Microsoft 365 E5 SaaS environment (`40–60` staff; zero on-premises servers).

## 2. Core Policy Commitments (Clause 5.2)
1. **Risk-Driven Security & Privacy Governance:** MediCore maintains a formal risk management methodology (`Clause 6.1.2`) with a strict risk acceptance threshold of **`< 10`** (`1–25` scale). All risks scoring **`>= 10`** (`R-01` through `R-10`) must undergo documented treatment (`Clause 6.1.3`).
2. **PII Processor Accountability (`ISO/IEC 27701:2019 Clause 5.2.1`):** MediCore processes patient ePHI strictly in accordance with documented Partner Clinic Controller instructions (`LEG-DPA-001`), prohibiting secondary commercial use, unauthorized sub-processing (`LEG-SUB-001`), or ingestion into external generative AI models (`MediCore-AI-Copilot-ePHI-Block`).
3. **Mandatory Classification & Encryption (`Annex A 8.2, 8.3, 8.24`):** All ePHI repositories and clinical documents must carry the sensitivity label **`MediCore-Restricted-ePHI`** enforced with AES-256 rights protection and automated Sensitive Information Type (`SIT`) detection (`MediCore-MRN-Pattern` + `U.S. SSN`).
4. **Zero-Trust Identity & Endpoint Hygiene (`Annex A 7.7, 8.2, 8.3`):** Access to M365 workloads requires phishing-resistant MFA / Entra Passwordless authentication, least-privilege RBAC/PIM, and strict adherence to `Clear_Desk_Clear_Screen_SOP.md` (`R-06`).
5. **Data Loss Prevention, Retention & Breach Escalation (`Annex A 5.24, 8.10, 8.12`):** Outbound external transmission of unlabeled or unauthorized ePHI is blocked via Microsoft Purview DLP; clinical records follow statutory 7-year retention (`MediCore-7Yr-Clinical-Hold`) and contract-termination purge (`MediCore-Contract-Termination-Purge`); confirmed ePHI breaches are escalated to Partner Clinic Controllers within **24 hours** (`SEC-SOP-004`).
6. **Legal, Regulatory & Continual Improvement Commitment (`Clauses 5.2c, 5.2d, 9.2, 9.3, 10.2`):** Top Management commits to fulfilling all applicable contractual, regulatory, and ISO/IEC 27001:2022 & 27701:2019 requirements and continually improving the ISMS/PIMS through semi-annual internal audits, management reviews, and corrective actions (`CAPA_Log_10.2.md`).

## 3. Policy Enforcement & Review
Violations of this policy may result in disciplinary action up to termination of employment or vendor contract. This policy is communicated to all personnel during onboarding and reviewed **annually** during Management Review (`Clause 9.3`).
