# Pre-Remediation Baseline Log (Stage 1 Evidence)

## 1. Lab Environment & Isolation Disclosure
* **Capture Date:** December 17, 2026
* **Environment:** Multi-project Microsoft 365 E5 Partner Sandbox Tenant
* **Isolation Strategy:** All MediCore assessments are isolated inside the `MediCore-ISMS` Compliance Manager group (`Copy data from an existing group` unchecked). All subsequent technical controls and synthetic ePHI files will be strictly prefixed with `MediCore-` and scoped to dedicated SharePoint sites (`MediCore-Clinical-Results` and `MediCore-Insurance-Claims`) to prevent cross-contamination with pre-existing host tenant labs.

## 2. Baseline Metrics Recorded (Before MediCore Remediation)

| Purview Module / View | Screenshot Reference | Baseline Metric / Finding |
|---|---|---|
| **Compliance Manager — Score Overview** | `01_Baseline_Compliance_Manager_Score.png` | **Overall Score:** `56%` (`2,372 / 4,220` points)<br>**Microsoft-Managed Points:** `2,372 / 2,408` (~98.5%)<br>**Your Points (MediCore):** **`0 / 1,812` (0%)** — Proves zero customer-managed ISO 27001 controls are evidenced yet. |
| **Compliance Manager — 123 Control Items** | `02_Baseline_ISO27001_123_Controls_Breakdown.png` | Confirms full **ISO/IEC 27001:2022** structure (`123 items`: 30 Clause 4–10 requirements + 93 Annex A controls across Organizational, People, Physical, and Technological [34]). |
| **Compliance Manager — Control Status Chart** | `03_Baseline_Control_Status_Chart.png` | Visualizes unaddressed customer-managed control gaps across Organizational, People, and Technological families. |
| **Information Protection — Sensitivity Labels** | `04_Baseline_Sensitivity_Labels.png` | **11 existing tenant labels** (5 Microsoft defaults + 6 prior host sandbox labels). **`0` MediCore-scoped sensitivity labels** configured. |
| **Data Loss Prevention (DLP) — Policies** | `05_Baseline_DLP_Policies.png` | **15 existing tenant policies** (Microsoft defaults + prior host sandbox rules). **`0` MediCore-scoped DLP policies** protecting MediCore clinical or billing data flows. |

## 3. Gate 1 Confirmation
* Zero MediCore sensitivity labels, DLP policies, retention labels, or Insider Risk rules have been configured prior to Stage 2 Risk Assessment & SoA completion.
