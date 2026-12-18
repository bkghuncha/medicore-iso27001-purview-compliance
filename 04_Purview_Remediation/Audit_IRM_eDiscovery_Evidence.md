# MediCore Audit Logging, Insider Risk & eDiscovery Legal Hold Evidence (Stage 4 — Tasks 4.3 & 4.4)

* **Owner:** IT Security Lead & Compliance Lead
* **ISO/IEC 27001:2022 Alignment:** Annex A 5.28 (Collection of evidence), A.8.15 (Logging), A.8.16 (Monitoring activities)
* **Evidence Screenshots:** `13_Audit_Log_Search_ePHI.png`, `14_InsiderRisk_Policy_Alert.png`, `15_eDiscovery_LegalHold_Case.png`

## 1. Purview Unified Audit Log Search (Task 4.3A — Annex A 8.15)
* **Audit Recording Status:** Enabled and verified across Exchange Online and SharePoint Online.
* **Search Parameters:** Date range covering active testing window; target site filter `MediCore-Clinical-Results`.
* **Captured Events (`13_Audit_Log_Search_ePHI.png`):**
  * File creation and upload events for synthetic test corpus (`Dummy_Lab_Report_MC-4821-903.docx`, `Dummy_Radiology_MC-7732-118.docx`, `Dummy_Billing_Claim_Batch01.xlsx`).
  * Sensitivity label application (`SensitivityLabelApplied` → `MediCore-Restricted-ePHI`) and SharePoint search re-indexing activity.
  * File access, external sharing test attempts, and bulk download simulation events with full user identity (`sohail@ghunchas.com`), client IP, and UTC timestamps.

## 2. Insider Risk Management Policy (Task 4.3B — Annex A 8.16)
* **Policy Name:** `MediCore-Departing-Clinical-Leaks` (Template: *Data leaks — Custom policy*)
* **Scoped Users:** Restricted strictly to authorized clinical/billing test persona (`sohail@ghunchas.com`) to maintain sandbox isolation.
* **Prioritized Content & Noise-Reduction Tuning Rationale:**
  * Configured with **`Get alerts only for activity that includes priority content`** targeting `MediCore-Clinical-Results`, `MediCore-Insurance-Claims`, sensitivity label `MediCore-Restricted-ePHI`, and SITs `MediCore-MRN-Pattern` / `U.S. SSN`.
  * **Threshold Rationale:** Filtering strictly on prioritized ePHI repositories and labels eliminates false-positive alert fatigue from routine administrative file downloads while applying heightened sensitivity (50% threshold reduction on priority content) to anomalous SharePoint bulk downloads, external sharing, and USB copy indicators (`85/126` indicators active).

## 3. eDiscovery (Premium) Legal Hold Case (Task 4.4 — Annex A 5.28)
* **Case Name:** `MediCore-Clinical-Investigation-Simulation`
* **Hold Policy Name:** `Hold-Clinical-Breach-Sim` (**Status:** `On` — `12/12` locations preserved across `4` data sources)
* **Preserved Custodians & Data Sources (`15_eDiscovery_LegalHold_Case.png`):**
  * **Custodian Mailbox:** `sohail@ghunchas.com` (Exchange Online)
  * **SharePoint Sites:** `https://sharepoint.com` and `https://sharepoint.com`
* **Forensic & Regulatory Purpose:** Places an immutable in-place preservation hold across all matched clinical communications and patient files during a simulated HIPAA breach or regulatory audit, preventing permanent spoliation or deletion even if a user empties their mailbox or SharePoint Recycle Bin.
