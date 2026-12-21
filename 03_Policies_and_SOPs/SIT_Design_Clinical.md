# Clinical Sensitive Information Types (SITs) Design Specification

* **Document ID:** `SEC-SIT-001` | **Effective Date:** December 21, 2026 | **Version:** `1.1`
* **Target Policies:** `MediCore-AutoLabel-Clinical` (Stage 3), `MediCore-ePHI-Exchange` & `MediCore-SharePoint-ExternalBlock` (Stage 4), and `MediCore-AI-Copilot-ePHI-Block` (Stage 5)
* **Data Safety Rule (Annex A 8.33):** All test patterns and sample documents use **100% synthetic dummy identifiers**. Zero real patient records exist in this environment.

---

## 1. Sensitive Information Types (SITs) Selected

| SIT Name | Type | Detection Logic / Pattern | Confidence Level | Trigger Threshold |
|---|---|---|---|---|
| **MediCore-MRN-Pattern** | **Custom Regex SIT** | Primary Pattern: `\bMC-\d{4}-\d{3}\b` (e.g., `MC-4821-903`)<br>Corroborative Keywords (within 300 chars): `Medical Record`, `MRN`, `Lab Report`, `Diagnosis`, `ICD-10`, `Patient`, `Clinical`, `MediCore`, `Radiology`, `Specimen`, `Claim Batch` | **Medium** (1 keyword) / **High** (≥2 keywords or co-occurring SSN) | 1 or more matches |
| **U.S. Social Security Number (SSN)** | **Built-in Microsoft SIT** | Standard 9-digit SSN pattern (`999-01-XXXX` synthetic test range) + SSN corroborative keywords | **High** | 1 or more matches |
| **ICD-10-CM / Healthcare Terms** | **Built-in / Keyword Dictionary SIT** | Built-in *International Classification of Diseases (ICD-10-CM)* + supporting clinical dictionary (`ICD-10`, `E11.9`, `Type 2 Diabetes`, `Hemoglobin`, `ePHI`) | **Medium / High** | 1 or more matches |

---

## 2. Composite Rule Logic for `MediCore-Restricted-ePHI`
To eliminate false positives on routine administrative spreadsheets (such as procurement purchase orders `PO_MC-2026-001` or hardware asset tags `Device_Asset_MC-1234-567`), `MediCore-AutoLabel-Clinical` requires:
* **Condition Group A (High Confidence):** Match of **`MediCore-MRN-Pattern`** (`\bMC-\d{4}-\d{3}\b`) WITH corroborative clinical keyword proximity (`<= 300` characters) **OR** **`U.S. SSN`** (High confidence), **OR**
* **Condition Group B (Composite Healthcare Match):** Match of **`ICD-10-CM`** / clinical diagnosis keyword **AND** patient identifier supporting keywords within `300` characters.

---

## 3. Corroborative Evidence & False-Positive Reduction
* **Primary Regex Anchor:** `\bMC-\d{4}-\d{3}\b` enforces strict word boundaries (`\b`) so substring matches inside longer serial numbers are ignored.
* **300-Character Proximity Window:** Requires at least one clinical context term (`Medical Record`, `MRN`, `Lab Report`, `Diagnosis`, `ICD-10`, `Patient`, `Clinical`, `MediCore`) within 300 characters of the MRN pattern, preventing non-clinical collisions (`PO_MC-2026-001`, `Device_Asset_MC-1234-567`) from triggering sensitivity labels or DLP blocks.
* **Confidence Tier Governance:**
  * **Medium Confidence (`75%`):** Primary regex + `1` corroborative clinical keyword within 300 characters → triggers `MediCore-AutoLabel-Clinical` and DLP Policy Tips.
  * **High Confidence (`85%`):** Primary regex + `>= 2` clinical keywords OR co-occurrence with `U.S. SSN` → triggers immediate outbound block in `MediCore-ePHI-Exchange` and `MediCore-SharePoint-ExternalBlock`.
* **Production Scale & Evolution Path:**
  1. **Exact Data Match (EDM):** As partner clinic patient cohorts scale in production, MediCore will deploy an **Exact Data Match (EDM)** salted-hash index synced from the authoritative clinical EHR patient registry to eliminate synthetic-format collisions entirely.
  2. **Custom Trainable Classifiers:** For unstructured physician consultation notes, discharge summaries, and scanned radiology narratives lacking structured `MC-####-###` headers, MediCore will train a custom Microsoft Purview **Trainable Classifier** using 50+ synthetic clinical vs. administrative seed documents.
