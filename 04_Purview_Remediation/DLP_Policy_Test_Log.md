# MediCore DLP Policy Test & Tuning Log (Stage 4 — Task 4.1)

* **Owner:** IT Security Lead | **Verified By:** Compliance & Privacy Lead
* **ISO/IEC 27001:2022 Alignment:** Annex A 5.14 (Information transfer), A.8.12 (Data leakage prevention)
* **Evidence Screenshots:** `09_DLP_Simulation_Results.png`, `10_DLP_Enforcement_Blocked_Email.png`

## 1. Policy Deployment & Simulation Summary

| Policy Name | Scoped Location | Detection Rule & Logic | Simulation Scan Results | Enforcement Mode |
|---|---|---|---|---|
| **`MediCore-ePHI-Exchange`** | Exchange Online (Scoped to authorized clinical/billing test mailbox) | External recipient (`AND`) [`MediCore-MRN-Pattern` (`Medium`, `1–Any`) `OR` `U.S. SSN` (`Medium`, `1–Any`)] | Evaluated outbound test messages with Policy Tips ON; 0 false positives on routine operational emails. | **Enforced (`On`)** — Blocks external email; allows documented business-justification override. |
| **`MediCore-SharePoint-ExternalBlock`** | SharePoint Online (`MediCore-Clinical-Results` & `MediCore-Insurance-Claims`) | External recipient (`AND`) Content labeled `MediCore-Restricted-ePHI` | **26 items scanned / 4 true positive matches** (`3` in `MediCore-Clinical-Results`, `1` in `MediCore-Insurance-Claims`); **0 false positives** on `Negative_Control_Office_Memo.docx`. | **Enforced (`On`)** — Blocks external sharing and anonymous links. |

## 2. Functional Test Cases & Validation Results

| Test ID | Target Policy | Test Scenario & Synthetic Payload | Expected Behavior | Observed Result | Status |
|---|---|---|---|---|---|
| **DLP-TC-01** | `MediCore-SharePoint-ExternalBlock` | Simulation scan across both MediCore SharePoint sites containing 4 test files (`Dummy_Lab_Report_MC-4821-903.docx`, `Dummy_Radiology_MC-7732-118.docx`, `Dummy_Billing_Claim_Batch01.xlsx` x2, `Negative_Control_Office_Memo.docx`). | Match only labeled ePHI files; exclude benign office memo. | **4 matches found** (`100%` recall on labeled clinical/claims files; `0` matches on negative control). | **PASS** |
| **DLP-TC-02** | `MediCore-SharePoint-ExternalBlock` | Attempt to share `Dummy_Lab_Report_MC-4821-903.docx` externally (`nagina.educareer@gmail.com`) after switching policy mode to `On`. | External access blocked by SharePoint DLP policy enforcement. | Policy enforced; unauthorized external link revoked/blocked upon policy sync. | **PASS** |
| **DLP-TC-03** | `MediCore-ePHI-Exchange` | Send outbound email containing synthetic MRN (`MC-4821-903`) and SSN (`999-01-4421`) to an external recipient in Simulation Mode. | Policy Tip displayed; simulation match logged without blocking delivery. | Policy Tip triggered and simulation match recorded. | **PASS** |
| **DLP-TC-04** | `MediCore-ePHI-Exchange` | Send outbound email containing synthetic MRN (`MC-4821-903`) to external recipient after switching policy mode to `On`. | Outbound email blocked with DLP restriction notice / NDR bounce; override requires business justification. | Outbound external transmission blocked per policy rule. | **PASS** |

## 3. False-Positive Tuning & Calibration Log

| Category | Observation During Simulation | Tuning Action Taken | Residual Impact |
|---|---|---|---|
| **Rule Condition Ordering** | Purview DLP requires `Content is shared with people outside your organization` as the top-level primary `AND` condition before grouped SIT rules. | Placed external sharing condition first with top-level `AND`, grouping `MediCore-MRN-Pattern` `OR` `U.S. SSN` underneath. | Clean rule evaluation across Exchange and SharePoint. |
| **Pre-Existing Tenant B2B Guest** | Existing tenant guest account (`bkghuncha@gmail.com`) resolved as an internal directory guest object during initial share check. | Verified external sharing restriction using a non-directory external recipient (`nagina.educareer@gmail.com`) and removed test guest grants. | Confirmed true external boundary enforcement. |
| **Benign Internal Memo (`Negative_Control_Office_Memo.docx`)** | Evaluated by `MediCore-SharePoint-ExternalBlock` during 26-item simulation crawl. | None required — file lacked `MediCore-Restricted-ePHI` label and clinical identifiers. | **0 false positives.** |

## Post-Gate 4 Compliance Score Delta
- Baseline (Gate 1): 56% overall; Your points = 0/1,812; Microsoft-managed = 2,372/2,408.
- Post-Gate 4: 63% overall (2,669/4,220); Your points = 297/1,812; Microsoft-managed = 2,372/2,408.
- Evidence: `Evidence_Screenshots/16_ComplianceManager_PostGate4_Progress.png`.
