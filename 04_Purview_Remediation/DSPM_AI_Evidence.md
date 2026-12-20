# MediCore DSPM for AI Posture & Guardrail Evidence (Stage 5 — Task 5.3)

* **Owner:** IT Security Lead & Compliance Lead
* **ISO/IEC 27001:2022 & 27701:2019 Alignment:** Annex A 5.23 (Information security for use of cloud services), A.8.12 (Data leakage prevention), Risk `R-08`
* **Evidence Screenshots:** `17_DSPM_AI_Posture_Overview.png`, `18_DSPM_AI_Risk_Remediation.png`

## 1. Assessment Scope & Objectives
To remediate Risk `R-08` (exposure of unlabeled or overshared ePHI to generative AI assistants), MediCore evaluated Data Security Posture Management (DSPM) for AI in Microsoft Purview across:
* **Target Repository:** `https://ghunchaas.sharepoint.com/sites/MediCore-Clinical-Results` (and `MediCore-Insurance-Claims`)
* **Target AI Surface:** Microsoft 365 Copilot and Copilot Chat interactions for scoped MediCore accounts.

## 2. Posture Assessment Findings (`17_DSPM_AI_Posture_Overview.png`)
* **Baseline AI Exposure Finding:** DSPM for AI identified that prior to sensitivity label enforcement, clinical diagnostic files containing patient MRNs (`MC-4821-903`, `MC-7732-118`) and SSNs were eligible for Microsoft 365 Copilot semantic indexing and prompt grounding if left unlabeled.
* **Post-Labeling Posture:** Following activation of `MediCore-AutoLabel-Clinical`, all `3` clinical files in `MediCore-Clinical-Results` carry `MediCore-Restricted-ePHI` with AES-256 encryption, restricting AI grounding strictly to authorized rights-holders.

## 3. Implemented AI Guardrails & Remediation Links (`18_DSPM_AI_Risk_Remediation.png`)
1. **Automated Sensitivity Labeling & Encryption:** `MediCore-AutoLabel-Clinical` stamps `MediCore-Restricted-ePHI` (AES-256) onto files matching `MediCore-MRN-Pattern` or `U.S. SSN`.
2. **AI DLP Prompt Protection Policy (`MediCore-AI-Copilot-ePHI-Block`):** Configured via Purview DSPM for AI / DLP to block Microsoft 365 Copilot from processing or summarizing content labeled `MediCore-Restricted-ePHI`.
3. **Continuous DSPM for AI Monitoring:** Enabled DSPM for AI posture recommendations and activity auditing to detect oversharing or anomalous AI prompt interactions.

## 4. Architectural Boundary & Compensating Controls (Governance Transparency)
* **Microsoft Purview DSPM for AI Boundary:** DSPM for AI and Copilot DLP govern **in-tenant Microsoft 365 Copilot and enterprise AI interactions** grounded in Exchange, SharePoint, and OneDrive data.
* **Shadow / Unsanctioned Web AI Mitigation:** Consumer web-based AI tools (e.g., public chatbots accessed via browser outside M365) are outside Purview Copilot DLP scope and are mitigated through **Microsoft Defender for Endpoint web content filtering (`ISO 27001 Annex A 8.23`)**, browser DLP controls, and MediCore's Acceptable Use Policy (`POL-SEC-001`) prohibiting pasting ePHI into unauthorized external AI websites.
