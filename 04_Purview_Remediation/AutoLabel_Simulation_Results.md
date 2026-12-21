# MediCore Auto-Labeling Simulation & Negative Control Validation Log

* **Document ID:** `PUR-SIM-001` | **Effective Date:** December 21, 2026 | **Owner:** IT Security Lead
* **Policy Tested:** `MediCore-AutoLabel-Clinical` → applies **`MediCore-Restricted-ePHI`** (AES-256 encryption + restricted permissions)
* **ISO/IEC 27001:2022 Alignment:** **Annex A 8.2** (Information classification), **Annex A 8.3** (Information access restriction), **Annex A 8.24** (Use of cryptography), **Annex A 8.32** (Change management)
* **Evidence Reference:** `04_Purview_Remediation/Evidence_Screenshots/06_AutoLabel_Simulation_Results.png`

---

## 1. Simulation & Negative Control Test Matrix (`3 TP / 3 TN / 0 FP`)

Prior to enabling enforcement (`ISO/IEC 27001:2022 Annex A 8.32`), `MediCore-AutoLabel-Clinical` was validated against **3 synthetic ePHI positive files** and **3 non-clinical negative control files** (including two adversarial format-collision test cases containing `MC-####-###` strings without clinical keywords):

| Test File Name | Repository / Scope | Synthetic Payload & Corroborative Context | Expected Outcome | Simulation / Rule Result | Classification Outcome |
|---|---|---|---|---|---|
| `Dummy_Lab_Report_MC-4821-903.docx` | `MediCore-Clinical-Results` | Contains `MRN: MC-4821-903` + corroborative keywords `Patient`, `Lab Report`, `ICD-10: E11.9` within 300 chars. | **Apply `MediCore-Restricted-ePHI`** | Matched (`MediCore-Restricted-ePHI` applied) | **True Positive (TP)** |
| `Dummy_Radiology_MC-7732-118.docx` | `MediCore-Clinical-Results` | Contains `MRN: MC-7732-118` + corroborative keywords `Radiology`, `Clinical`, `Diagnosis` within 300 chars. | **Apply `MediCore-Restricted-ePHI`** | Matched (`MediCore-Restricted-ePHI` applied) | **True Positive (TP)** |
| `Dummy_Billing_Claim_Batch01.xlsx` | `MediCore-Insurance-Claims` | Contains synthetic `SSN` (`999-01-4421`), `MRN: MC-4821-903`, `Patient`, `Claim Batch`. | **Apply `MediCore-Restricted-ePHI`** | Matched (`MediCore-Restricted-ePHI` applied) | **True Positive (TP)** |
| `PO_MC-2026-001_Purchase_Order.docx` | `MediCore-Clinical-Results` *(Negative Control)* | Contains procurement number `PO_MC-2026-001` (`MC-####-###` format collision) + vendor invoice terms; **zero clinical keywords**. | **Do NOT label** | Excluded (No label applied) | **True Negative (TN)** |
| `Device_Asset_MC-1234-567_Inventory.xlsx` | `MediCore-Clinical-Results` *(Negative Control)* | Contains IT hardware asset tag `MC-1234-567` (`MC-####-###` format collision) + serial numbers; **zero clinical keywords**. | **Do NOT label** | Excluded (No label applied) | **True Negative (TN)** |
| `Negative_Control_Office_Memo.docx` | `MediCore-Clinical-Results` *(Negative Control)* | Standard administrative office memo (`Holiday schedule & parking policy`); no MRN, SSN, or clinical keywords. | **Do NOT label** | Excluded (No label applied) | **True Negative (TN)** |

---

## 2. Validation Summary & Enforcement Readiness
* **True Positives (TP):** **`3 / 3` (`100%` recall)** on synthetic clinical lab, radiology, and billing files.
* **True Negatives (TN):** **`3 / 3` (`100%` specificity)** across administrative memos and `MC-####-###` format-collision negative controls.
* **False Positives (FP) / False Negatives (FN):** **`0` False Positives (`0%` FP rate)** | **`0` False Negatives**.
* **Outcome:** Approved by IT Security Lead and Compliance & Privacy Lead for active auto-labeling enforcement (`06_AutoLabel_Simulation_Results.png` & `07_SharePoint_Encrypted_File_Access.png`).
