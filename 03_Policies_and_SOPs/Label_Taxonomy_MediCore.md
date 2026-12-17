# Microsoft Purview Sensitivity Label Taxonomy — MediCore

* **ISO/IEC 27001:2022 Mapping:** Annex A 5.12, A.5.13, A.5.34, A.8.2, A.8.3, A.8.24
* **Sandbox Isolation Prefix:** All MediCore labels use the `MediCore-` prefix and are published via a scoped label policy (`MediCore-Label-Policy`) assigned strictly to MediCore clinical/billing test personas.

## 1. Purview Label Configuration Matrix

| Priority Order | Purview Display Name | Scope | Encryption Setting | Content Marking | Auto-Labeling Trigger |
|---|---|---|---|---|---|
| **0 (Lowest)** | `MediCore-Public` | Files & emails | None | None | Manual selection only |
| **1** | `MediCore-Internal` | Files & emails | None | Footer: `MediCore Internal Use Only` | Default label for new internal documents |
| **2** | `MediCore-Confidential` | Files & emails | Encrypt: Authenticated MediCore users (Co-Author) | Header: `CONFIDENTIAL — MediCore Business` | Manual selection for HR/MSA documents |
| **3 (Highest)** | `MediCore-Restricted-ePHI` | Files & emails | **AES-256 Encryption:** Assign permissions now → Clinical Reviewers & Billing Staff (View/Edit); disable offline unencrypted copy; block print/extract for external guests | Header: `CONFIDENTIAL – ePHI | Authorized Clinical Access Only`<br>Footer: `Protected Health Information — Unauthorized Disclosure Prohibited` | **Automatic** via `MediCore-AutoLabel-Clinical` when ePHI SITs match |

## 2. Role-Based Permission Mapping (Annex A 8.2 & A.8.3)
* **Clinical Reviewers (`dr.sara` / test persona):** Co-Author permissions on `MediCore-Restricted-ePHI` files.
* **Medical Billing (`billing.ali` / test persona):** View/Edit permissions on claims files; blocked from forwarding externally without DLP exception.
* **External / Unauthenticated Users:** Zero decryption rights unless explicitly sent via approved encrypted Exchange workflow.
