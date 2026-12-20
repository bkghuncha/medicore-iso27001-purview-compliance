# MediCore ISO/IEC 27001:2022 & ISO 27701:2019 GRC Implementation with Microsoft Purview

End-to-end ISO/IEC 27001:2022 and ISO 27701:2019 governance, risk, and compliance (GRC) implementation with Microsoft Purview technical enforcement for a healthcare SaaS environment (MediCore).

## Objective
Map ISO/IEC 27001:2022 and ISO/IEC 27701:2019 requirements to a healthcare SaaS environment and implement enforceable Microsoft Purview controls for sensitive patient data (ePHI) used by Microsoft 365 Copilot and AI tools.

## Scope
- ISO/IEC 27001:2022 Annex A controls (organizational, people, physical, technological)
- ISO/IEC 27701:2019 PIMS controls
- Microsoft Purview: sensitivity labels, auto-labeling, DLP, retention, disposition review, eDiscovery holds, Audit, Insider Risk Management, DSPM for AI
- Locations: SharePoint Online, Exchange Online, OneDrive, Microsoft Teams, Devices

## Repository Structure
- `01_Context_and_Scope/` — ISO context, interested parties, ISMS scope, and ISO 27701 role determination
- `02_Risk_and_SoA/` — risk assessment, risk treatment, Statement of Applicability (SoA)
- `03_Policies_and_SOPs/` — policies, SOPs, and clinical SIT design
- `04_Purview_Remediation/` — Purview configuration evidence, DLP test logs, rollout schedule, retention/disposition evidence, audit/IRM/eDiscovery evidence, and screenshots
- `05_ISO27701_Privacy_Processor/` — ISO 27701 privacy processor controls and mapping

## What Was Built
- Baseline ISO compliance assessment and gap analysis
- Sensitivity label taxonomy and service-side auto-labeling (`MediCore-Restricted-ePHI`)
- DLP policies:
  - `MediCore-SharePoint-ExternalBlock` — blocks external sharing of labeled ePHI files and alerts admins
  - `MediCore-ePHI-Exchange` — blocks outbound Exchange emails containing MediCore MRNs or SSNs
- Custom Sensitive Information Types: `MediCore-MRN-Pattern`, plus U.S. SSN
- Retention and disposition:
  - `MediCore-7Yr-Clinical-Hold` — 7-year retain, review, then delete; record classification
  - `MediCore-Contract-Termination-Purge` — 1-day retain with disposition review
  - Disposition reviewers assigned (`sohail@ghunchas.com`)
- eDiscovery:
  - Case `MediCore-Clinical-Investigation-Simulation`
  - Legal hold `Hold-Clinical-Breach-Sim` covering 12/12 locations and 4 data sources
- Audit:
  - Search queries for ePHI activity in SharePoint and Exchange
- Insider Risk Management:
  - `MediCore-Departing-Clinical-Leaks` policy with priority content and 85/126 indicators
- Microsoft 365 Copilot / AI protection:
  - DLP and label controls to prevent sensitive ePHI from being processed or surfaced by Copilot and connected AI tools

## Evidence
- Screenshots in `04_Purview_Remediation/Evidence_Screenshots/`
- Logs and test reports:
  - `DLP_Policy_Test_Log.md`
  - `DLP_Rollout_Schedule.md`
  - `Retention_Disposition_Evidence.md`
  - `Audit_IRM_eDiscovery_Evidence.md`

## Result
A working, evidence-backed GRC and technical enforcement blueprint for a healthcare SaaS environment, demonstrating:
- ISO/IEC 27001:2022 and ISO/IEC 27701:2019 control mapping
- Enforceable DLP, sensitivity labeling, retention, disposition, eDiscovery, audit, and Insider Risk controls
- Protection of ePHI used by Microsoft 365 Copilot and AI agents
