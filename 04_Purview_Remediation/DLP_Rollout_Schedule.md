# MediCore DLP & Technical Enforcement Rollout Schedule (Stage 4)

- **Owner:** IT Security Lead | **Approved By:** Compliance & Privacy Lead
- **ISO/IEC 27001:2022 Alignment:** Annex A 5.14 (Information transfer), A.8.12 (Data leakage prevention), A.8.32 (Change management)
- **Treated Risks:** R-01 (Outbound claim misdirection), R-02 (Unauthorized external sharing of lab reports)

## 1. Phased Rollout Methodology (Change Management — Annex A 8.32)

To prevent disruption to clinical patient care or insurance claim processing, MediCore enforces all Data Loss Prevention (DLP) policies using a gated three-phase rollout:

| Phase | Duration / Gate | Policy State | Operational Objective & Exit Criteria |
|---|---|---|---|
| **Phase 1: Simulation & Shadow Monitoring** | Stage 4A (Baseline Validation) — Dec 17–18, 2026 | Simulation Mode (Policy Tips enabled) | Evaluate SIT accuracy (`MediCore-MRN-Pattern`, U.S. SSN) and label detection (`MediCore-Restricted-ePHI`) across scoped Exchange and SharePoint workloads without blocking clinical workflows. **Exit Criteria:** 0 unresolved false positives on test corpus. |
| **Phase 2: SIT & Threshold Tuning** | Stage 4B (Calibration) — Dec 18, 2026 | Simulation Mode (Tuned Rules) | Review Activity Explorer and DLP simulation matches; refine proximity keywords, confidence thresholds (Medium confidence, 1 to Any instance), and legitimate business override justifications. |
| **Phase 3: Active Enforcement** | Stage 4C (Production Block) — Dec 18, 2026 onward | Enforced (Turn on policy / policy tips + block) | Block unauthorized external email egress and external/anonymous SharePoint sharing of ePHI; require encryption and audit all business-justification overrides. |

## 2. Scoped DLP Policy Architecture

| Policy Name | Target Workload & Scope | Detection Condition | Enforced Action |
|---|---|---|---|
| **MediCore-ePHI-Exchange** | Exchange Online (Scoped to MediCore clinical/billing test accounts) | Content contains `MediCore-MRN-Pattern` OR U.S. Social Security Number (SSN) | Block external email transmission; require encryption; allow documented business-justification override for authorized insurers. |
| **MediCore-SharePoint-ExternalBlock** | SharePoint Online (`MediCore-Clinical-Results` & `MediCore-Insurance-Claims`) | Content is shared with people outside the organization AND contains `MediCore-MRN-Pattern` OR U.S. SSN (Medium confidence, 1 to Any) | Notify users with email and policy tips; restrict access to the content for external users; send alerts to Administrator. |

## 3. Actual Execution Timeline & Evidence (Gate 4 Verification Record)

| Date / Time | Action Taken | Evidence Screenshot | Result / Metric |
|---|---|---|---|
| **Dec 17, 2026 2:23 PM** | Created auto-labeling policy `MediCore-AutoLabel-Clinical` (`MediCore-Restricted-ePHI`), simulation mode. | `07_AutoLabeling_Simulation_Clinical.png` | Estimated matches: **3**; 0 false positives. |
| **Dec 17, 2026 7:09 PM** | Completed auto-labeling simulation on `MediCore-Clinical-Results`. | `07_AutoLabeling_Simulation_Clinical.png` | 3/3 true positives (`Dummy_Lab_Report_MC-4821-903.docx`, `Dummy_Radiology_MC-7732-118.docx`, `Dummy_Billing_Claim_Batch01.xlsx`); negative control excluded. |
| **Dec 18, 2026** | Completed `MediCore-SharePoint-ExternalBlock` DLP simulation across 2 SharePoint sites. | `09_DLP_Simulation_Results.png` | **26 items scanned, 4 matches found**, 100% scan completed. |
| **Dec 18, 2026** | Configured rule `Block-Restricted-ePHI-External-Share` (external sharing + MRN/SSN condition). | `06A_AutoLabel_Rule_Logic.png` / DLP rule screenshot | Medium confidence, 1 to Any instance; evaluates message or attachment. |
| **Dec 18, 2026 1:05 PM** | DLP match alert generated for `Dummy_Billing_Claim_Batch01.xlsx` in SharePoint. | `10_DLP_Enforcement_Blocked_Email.png` / alert screenshot | Alert ID `487ae223-d258-51ec-9800-08df5cdd7926`; severity Low; user `sohail@ghunchas.com`; policy `MediCore-SharePoint-ExternalBlock`. |
| **Dec 18, 2026** | Tested external email with synthetic ePHI (`Patient Name: John Doe`, `MRN: MC-4821-903`, `Diagnosis: E11.9`). | Policy tip screenshot | Outlook policy tip: *"External transmission is blocked unless justified for authorized insurer processing."* |
| **Dec 18, 2026** | Tested external email with labeled attachment `Dummy_Billing_Claim_Batch01.xlsx`. | Attachment block screenshot | "Incompatible sensitivity…" warning + red icon; "Recipients can't access links" modal with **Send anyway / Don't send**. |
| **Post-Gate 4** | Reviewed updated Compliance Manager customer-managed score after Stage 3–4 controls (labels, DLP, retention) were implemented. | `16_ComplianceManager_PostGate4_Progress.png` | **63% overall (2,669/4,220); Your points: 297/1,812** (up from 0/1,812 baseline); Microsoft-managed: 2,372/2,408. |
## 4. Enforcement Decision & Override Path

- **Decision:** After simulation and tuning completed with 0 unresolved false positives on the synthetic corpus, policies were moved to enforcement for the scoped MediCore test accounts and sites.
- **Business Override:** External transmission of ePHI is blocked by default. Authorized clinical/billing staff may override only with documented business justification (authorized insurer processing), and all overrides are logged in Purview Audit and alerted to the Administrator.
- **Rollback Path:** If a clinical workflow disruption is reported, IT Security Lead can revert the policy to Simulation Mode via Purview DLP policy settings without deleting the policy or losing historical alerts.

## 5. Record Retention & Governance

- This schedule is version-controlled in `04_Purview_Remediation/` and reviewed annually or upon significant change (new partner clinic, M365 Copilot rollout, or new data flow).


### Post-Gate 4 Compliance Manager Progress
![Post-Gate 4 Compliance Manager Score](Evidence_Screenshots/16_ComplianceManager_PostGate4_Progress.png)
*Figure: Compliance Manager score increased to 63% overall, with customer-managed "Your points" rising from 0/1,812 to 297/1,812 after implementing MediCore sensitivity labels, DLP, and retention policies.*
