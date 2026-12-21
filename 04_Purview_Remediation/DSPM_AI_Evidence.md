# MediCore DSPM for AI & Microsoft 365 Copilot Guardrail Evidence

* **Document ID:** `EVID-AI-001` | **Effective Date:** December 21, 2026 | **Owner:** IT Security Lead & Compliance & Privacy Lead
* **Standards Alignment:** **ISO/IEC 27001:2022 Annex A 5.23, 8.12, 8.23** | **ISO/IEC 27701:2019 Clause 5.2.1**
* **Risk Mitigated:** **`R-08`** (Inherent Score `15` -> Residual Score `5` — Generative AI oversharing & ePHI prompt/grounding exposure)

---

## 1. DSPM for AI Posture & Oversharing Assessment Summary
* **Assessment Name:** `MediCore-AI-ePHI-Oversharing-Assessment`
* **Scope:** SharePoint repositories (`MediCore-Clinical-Results`, `MediCore-Insurance-Claims`) and Exchange Online workloads.
* **Key Findings & Remediation:**
  1. Identified sensitive clinical & billing files carrying `MediCore-Restricted-ePHI` (`AES-256`) that could be surfaced in Copilot semantic grounding if accessible to broad user groups.
  2. Verified strict SharePoint site permissions (restricted to authorized Clinical & Billing security groups; `0` organization-wide "Everyone except external users" links).
  3. Deployed and synced Purview Data Loss Prevention policy **`MediCore-AI-Copilot-ePHI-Block`** to exclude `MediCore-Restricted-ePHI` labeled files from Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork processing.

---

## 2. Active Copilot DLP Policy Configuration (`MediCore-AI-Copilot-ePHI-Block`)

| Configuration Attribute | Verified Tenant Value |
|---|---|
| **Policy Name** | `MediCore-AI-Copilot-ePHI-Block` |
| **Rule Name** | `Exclude-Restricted-ePHI-From-Copilot` |
| **Condition** | Sensitivity label = **`MediCore-Restricted-ePHI`** |
| **Locations** | `Microsoft Copilot, Copilot Chat, and Copilot Cowork - 1 account` (lab scope) |
| **Policy Mode** | **`On`** (`image_o3ansL.png` / `19_Copilot_DLP_Policy_On.png`) |
| **Sync Status** | **`Sync completed`** — active and enforced (`image_54mDpG.png` / `20_Copilot_DLP_Policy_Sync_Completed.png`) |

---

## 3. Visual Proof Index (`04_Purview_Remediation/Evidence_Screenshots/`)
* **`17_DSPM_AI_Posture_Overview.png`** — DSPM for AI posture dashboard and data risk overview.
* **`18_DSPM_AI_Risk_Remediation.png`** — DSPM for AI oversharing assessment (`MediCore-AI-ePHI-Oversharing-Assessment`) and remediation controls.
* **`19_Copilot_DLP_Policy_On.png`** — `MediCore-AI-Copilot-ePHI-Block` policy overview (`Rule: Exclude-Restricted-ePHI-From-Copilot`, `Mode: On`).
* **`20_Copilot_DLP_Policy_Sync_Completed.png`** — `MediCore-AI-Copilot-ePHI-Block` policy sync status (`Sync completed`).
