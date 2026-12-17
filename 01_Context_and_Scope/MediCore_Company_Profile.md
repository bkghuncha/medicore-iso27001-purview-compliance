# MediCore Health SaaS — Organization Profile & Baseline Architecture

## 1. Company Overview
* **Organization Name:** MediCore Health Solutions (MediCore)
* **Industry / Model:** B2B Health SaaS (Outpatient Diagnostics & Telehealth Cloud Platform)
* **Workforce Size:** 50 employees (Islamabad engineering/operations hub + remote clinical reviewers)
* **Business Driver:** MediCore processes Electronic Protected Health Information (ePHI) on behalf of partner outpatient clinics and health insurers. Enterprise insurance partners require **ISO/IEC 27001:2022** certification (with **ISO/IEC 27701:2019** PII Processor controls) prior to contract renewal.

## 2. Organizational Roles (Representative Personas)

| Department | Headcount | Primary Data Handled |
|---|---|---|
| **Executive Management** | 3 | Approves ISMS policy, risk appetite, and management reviews |
| **IT & Security Operations** | 4 | Administers Microsoft 365 E5, Entra ID, Intune, and Purview |
| **Clinical Review Team** | 25 | Reviews patient lab/imaging reports and issues digital prescriptions |
| **Medical Billing & Claims** | 12 | Processes patient identifiers, ICD-10 codes, and insurance claims |
| **HR & Administration** | 6 | Manages employee onboarding, NDAs, and internal personnel records |

## 3. Technical Footprint & Core ePHI Data Flows
MediCore operates a **100% cloud-native Microsoft 365 E5 architecture** with zero on-premises servers:
* **Identity & Endpoints:** Microsoft Entra ID + Microsoft Intune (managed corporate laptops).
* **Collaboration & Storage:** Exchange Online, SharePoint Online, OneDrive for Business, and Microsoft Teams.

### Primary In-Scope Data Flows
1. **Diagnostic Intake Flow:** Partner Clinic Lab Techs upload patient blood/imaging PDFs to SharePoint Online (`Clinical-Results` site) for MediCore Clinical Reviewers.
2. **Clinical Reporting Flow:** MediCore Doctors review findings and transmit diagnostic reports externally via Exchange Online to Patients and Partner Clinics.
3. **Insurance Billing Flow:** Billing Coordinators compile patient claim spreadsheets in SharePoint Online (`Insurance-Claims` site) and submit them to external Insurance Claim Portals.

## 4. Current "Organic Security" Baseline (Pre-Remediation)
Prior to formal ISMS implementation, MediCore relied on default cloud security settings without structured governance:
* **Existing Controls:** Entra ID Multi-Factor Authentication (MFA), automated M365 cloud backups, and basic Intune device enrollment.
* **Identified Baseline Deficiencies:**
  * No formal Information Security Management System (ISMS) policies or risk register.
  * Zero Microsoft Purview Sensitivity Labels or automated ePHI classification.
  * Zero Data Loss Prevention (DLP) policies across Exchange, Teams, or SharePoint.
  * No data retention schedules or formal disposition review workflows.
  * Unclear security alert triage ownership and informal password-handling habits (sticky notes observed during initial walkthrough).
