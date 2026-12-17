# Information Security Management System (ISMS) Scope (Clause 4.3)

## 1. Formal ISMS Scope Statement
The Information Security Management System (ISMS) of **MediCore Health Solutions** covers the people, processes, and cloud information systems supporting **Outpatient Diagnostic Review, Telehealth Reporting, and Insurance Claims Processing** within MediCore’s **Microsoft 365 E5 cloud tenant** (Exchange Online, SharePoint Online, OneDrive for Business, Microsoft Teams, Entra ID, and Intune-managed corporate endpoints), operated by personnel in Islamabad and authorized remote locations.

## 2. Scope Boundaries & Justified Exclusions

| Asset / Environment | Status | Justification |
|---|---|---|
| **Microsoft 365 E5 Tenant** (`Clinical-Results`, `Insurance-Claims`, Exchange, Teams) | **In Scope** | Core repository and transmission channel for all ePHI and billing PII. |
| **Corporate Endpoints (Intune-managed)** | **In Scope** | Used by clinical reviewers and billing staff to access M365 ePHI. |
| **Partner Clinic On-Premises Lab/MRI Hardware** | **Excluded** | Owned, physically secured, and air-gapped on partner clinic networks; interacts with MediCore only via encrypted SharePoint upload interface. |
| **Clinic Guest Wi-Fi & Public Marketing Website** | **Excluded** | Network-segregated with zero connectivity to the M365 production tenant or ePHI repositories. |
| **Third-Party External Insurer Portals** | **External Interface** | Governed via supplier security agreements (Annex A 5.19); MediCore scope ends upon encrypted transmission/upload. |

> **Technical Control Note:** Operating a 100% cloud-native environment does **not** exclude Annex A.8 Technological Controls. All applicable A.8 controls (DLP, cryptography, logging, retention) remain fully in scope via Microsoft Purview and Entra ID.
