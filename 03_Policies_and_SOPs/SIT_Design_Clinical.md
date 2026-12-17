# Clinical Sensitive Information Types (SITs) Design Specification

* **Target Policy:** `MediCore-AutoLabel-Clinical` (Stage 3) & `MediCore-ePHI-DLP` (Stage 4)
* **Data Safety Rule (Annex A 8.33):** All test patterns and sample documents use **100% synthetic dummy identifiers**. Zero real patient records exist in this environment.

## 1. Sensitive Information Types (SITs) Selected

| SIT Name | Type | Detection Logic / Pattern | Confidence Level | Trigger Threshold |
|---|---|---|---|---|
| **MediCore-MRN-Pattern** | **Custom Regex SIT** | Primary Pattern: `\bMC-\d{4}-\d{3}\b` (e.g., `MC-4821-903`)<br>Supporting Keywords (within 300 chars): `Patient ID`, `Medical Record`, `Lab Report`, `Diagnosis`, `Clinical`, `MediCore` | **High** (Primary regex + ≥1 supporting keyword) | 1 or more matches |
| **U.S. Social Security Number (SSN)** | **Built-in Microsoft SIT** | Standard 9-digit SSN pattern (`999-01-XXXX` synthetic test range) + SSN keywords | **High** | 1 or more matches |
| **ICD-10-CM / Healthcare Terms** | **Built-in / Keyword Dictionary SIT** | Built-in *International Classification of Diseases (ICD-10-CM)* or supporting clinical dictionary (`ICD-10`, `E11.9`, `Type 2 Diabetes`, `Hemoglobin`, `ePHI`) | **Medium / High** | 1 or more matches |

## 2. Composite Rule Logic for `MediCore-Restricted-ePHI`
To eliminate false positives on routine administrative spreadsheets (such as invoice numbers or dates), `MediCore-AutoLabel-Clinical` requires:
* **Condition Group A (High Confidence):** Match of **`MediCore-MRN-Pattern`** (`MC-####-###`) OR **`U.S. SSN`** (High confidence), **OR**
* **Condition Group B (Composite Healthcare Match):** Match of **`ICD-10-CM`** / clinical diagnosis keyword **AND** patient name/identifier supporting keywords within 300 characters.
