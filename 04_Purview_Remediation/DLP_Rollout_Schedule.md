# MediCore DLP & Technical Enforcement Rollout Schedule (Stage 4)

* **Owner:** IT Security Lead | **Approved By:** Compliance & Privacy Lead
* **ISO/IEC 27001:2022 Alignment:** Annex A 5.14 (Information transfer), A.8.12 (Data leakage prevention), A.8.32 (Change management)
* **Treated Risks:** `R-01` (Outbound claim misdirection), `R-02` (Unauthorized external sharing of lab reports)

## 1. Phased Rollout Methodology (Change Management — Annex A 8.32)
To prevent disruption to clinical patient care or insurance claim processing, MediCore enforces all Data Loss Prevention (DLP) policies using a gated three-phase rollout:

| Phase | Duration / Gate | Policy State | Operational Objective & Exit Criteria |
|---|---|---|---|
| **Phase 1: Simulation & Shadow Monitoring** | Stage 4A (Baseline Validation) | **Simulation Mode** (Policy Tips enabled) | Evaluate SIT accuracy (`MediCore-MRN-Pattern`, `U.S. SSN`) and label detection (`MediCore-Restricted-ePHI`) across scoped Exchange and SharePoint workloads without blocking clinical workflows. **Exit Criteria:** 0 unresolved false positives on test corpus. |
| **Phase 2: SIT & Threshold Tuning** | Stage 4B (Calibration) | **Simulation Mode** (Tuned Rules) | Review Activity Explorer and DLP simulation matches; refine proximity keywords, confidence thresholds, and legitimate business override justifications. |
| **Phase 3: Active Enforcement** | Stage 4C (Production Block) | **Enforced (`Turn on policy`)** | Block unauthorized external email egress and external/anonymous SharePoint sharing of ePHI; require encryption and audit all business-justification overrides. |

## 2. Scoped DLP Policy Architecture

| Policy Name | Target Workload & Scope | Detection Condition | Enforced Action |
|---|---|---|---|
| **`MediCore-ePHI-Exchange`** | Exchange Online (Scoped to MediCore clinical/billing test accounts) | Content contains `MediCore-MRN-Pattern` OR `U.S. Social Security Number (SSN)` | Block external email transmission; require encryption; allow documented business-justification override for authorized insurers. |
| **`MediCore-SharePoint-ExternalBlock`** | SharePoint Online (`MediCore-Clinical-Results` & `MediCore-Insurance-Claims`) | Content carries sensitivity label `MediCore-Restricted-ePHI` | Block external/guest sharing and anonymous links; restrict access strictly to authorized internal clinical/billing roles. |
