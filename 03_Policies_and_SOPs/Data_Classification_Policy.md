# MediCore Data Classification & Handling Policy

* **Document ID:** POL-SEC-002 | **Version:** 1.0 | **Effective Date:** December 17, 2026
* **Owner:** Compliance & Privacy Lead | **Approved By:** Executive Management
* **ISO/IEC 27001:2022 Alignment:** Annex A 5.12 (Classification of information), A.5.13 (Labelling of information), A.5.34 (Privacy and protection of PII), A.8.3 (Information access restriction), A.8.24 (Use of cryptography)

## 1. Purpose & Scope
This policy establishes a mandatory four-tier data classification framework across **MediCore Health Solutions** to ensure all clinical, billing, and corporate records stored or transmitted within Microsoft 365 (SharePoint Online, Exchange Online, OneDrive, Teams) are labeled and protected according to sensitivity and regulatory risk.

## 2. Classification Tiers & Mandatory Handling Rules

| Tier | Label Name | Data Definition & Examples | Mandatory Technical & Handling Controls |
|---|---|---|---|
| **Tier 1** | `MediCore-Public` | Information approved for external public release (marketing brochures, public website FAQs, published clinic hours). | • No encryption required.<br>• May be shared externally without restriction. |
| **Tier 2** | `MediCore-Internal` | Routine internal operational documents not intended for public release (internal SOPs, general meeting notes, non-sensitive announcements). | • Basic footer marking (`MediCore Internal`).<br>• No encryption; external sharing discouraged without business need. |
| **Tier 3** | `MediCore-Confidential` | Sensitive corporate, financial, or HR records containing non-ePHI business data (partner clinic MSAs, employee payroll, internal audit reports). | • Visual header/footer marking.<br>• Encryption restricted to authenticated MediCore employees.<br>• External sharing requires manager approval. |
| **Tier 4** | `MediCore-Restricted-ePHI` | Regulated Electronic Protected Health Information (ePHI) and high-risk patient identifiers (lab results, ICD-10 diagnoses, patient MRNs `MC-####-###`, national IDs/SSNs, insurance claims). | • **AES-256 Encryption** enforced via Microsoft Purview.<br>• **Access Restriction:** Limited strictly to authorized Clinical Review & Medical Billing groups.<br>• **Content Marking:** Header & Footer (`CONFIDENTIAL – ePHI | MediCore Health`).<br>• **External Sharing:** Blocked by default; outbound patient/insurer delivery permitted only via encrypted Exchange workflow. |

## 3. Automated Classification & User Responsibilities
* **Auto-Labeling Priority:** To minimize clinical workflow friction, Microsoft Purview auto-labeling automatically detects ePHI patterns in SharePoint (`MediCore-Clinical-Results` and `MediCore-Insurance-Claims`) and applies `MediCore-Restricted-ePHI`.
* **Manual Labeling:** Staff creating new clinical or billing documents must verify that the appropriate label is applied prior to saving or sharing.
* **Downgrading Labels:** Downgrading a file from `MediCore-Restricted-ePHI` to a lower tier requires documented business justification and triggers an alert to IT Security.
