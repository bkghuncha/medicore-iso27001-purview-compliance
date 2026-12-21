# MediCore Healthcare Incident Response & Breach Escalation Playbook

* **Document ID:** `SEC-SOP-004` | **Effective Date:** December 21, 2026 | **Version:** `1.0`
* **Owner:** IT Security Lead & Compliance & Privacy Lead
* **ISO/IEC 27001:2022 & 27701:2019 Alignment:** **Annex A 5.24, 5.25, 5.26, 5.28, 5.34**; **ISO/IEC 27701:2019 Clause 8.5.4**; `LEG-DPA-001` Section 5
* **Cross-Referenced Risks:** **`R-01`** (Outbound ePHI claim misdirection), **`R-02`** (Unauthorized external sharing of clinical reports), **`R-07`** (Delayed breach detection/escalation or insider exfiltration)

---

## 1. Purpose & Trigger Scope
This playbook defines MediCore Health Solutions' mandatory response and escalation workflow whenever a security or privacy event threatens patient Electronic Protected Health Information (`ePHI`) across our Microsoft 365 E5 SaaS environment (`40–60` staff). This SOP is triggered immediately upon any of the following five operational events:
1. **High/Medium Purview DLP Alert:** Blocked or overridden external ePHI transmission (`MediCore-ePHI-Exchange`, `MediCore-SharePoint-ExternalBlock`, or `MediCore-AI-Copilot-ePHI-Block`).
2. **Insider Risk Management (IRM) Alert:** Anomalous bulk download, external sharing, or departing-user data leak alert (`MediCore-Departing-Clinical-Leaks`).
3. **Purview Unified Audit Anomaly:** Unauthorized access attempt, sensitivity label downgrade, or permission elevation on `MediCore-Clinical-Results` or `MediCore-Insurance-Claims`.
4. **Lost, Stolen, or Compromised Endpoint:** Unaccounted-for clinical/billing laptop or suspected credential/session compromise.
5. **Misdirected External ePHI Email:** User-reported or DLP-flagged transmission of patient MRNs (`MC-####-###`), SSNs, or lab/claim files to an unintended external recipient.

---

## 2. Five-Step Incident Response & Escalation Workflow

### Step 1: Detect & Triage (`0 – 2 Hours`)
* **Trigger & Intake:** IT Security Lead reviews the alert in **Microsoft Purview → DLP Alerts / Insider Risk Management** or **Microsoft Entra ID Sign-in Logs** within **30 minutes** of generation.
* **Severity Classification:** Classify the event using MediCore's triage matrix and open a formal entry in the **Security & Privacy Incident Register (`INC-2026-###`)** within **2 hours**:

| Severity Level | Operational Criteria | Escalation SLA |
|---|---|---|
| **Critical (P1)** | Confirmed unauthorized external exfiltration of `>= 10` patient records, compromised privileged Entra ID account, or active ransomware/malware. | Immediate (`< 30 mins`) to Compliance & Privacy Lead + CEO |
| **High (P2)** | Confirmed misdirected external email or external link access involving `1–9` patient records (`ePHI`), lost unencrypted/unaccounted device, or high-confidence IRM leak alert. | Within **2 hours** to Compliance & Privacy Lead |
| **Medium (P3)** | Blocked DLP transmission (`0` external delivery), valid business-justification override requiring verification, or repeated failed access attempts. | Within **4 hours** (logged for daily triage) |
| **Low (P4)** | False-positive SIT match or benign policy tip warning without ePHI exposure. | Within **24 hours** (logged for tuning) |

### Step 2: Contain & Preserve Evidence (`2 – 4 Hours`)
To stop ongoing exposure while preserving forensic integrity (`Annex A 5.28`):
1. **Revoke External Sharing & Access:** Immediately disable external/anonymous sharing links in SharePoint (`MediCore-Clinical-Results` / `MediCore-Insurance-Claims`) and recall/purge misdirected messages where supported.
2. **Account & Session Containment (Entra ID):** Revoke active refresh tokens, reset credentials, and temporarily disable compromised or high-risk user accounts in **Microsoft Entra ID**.
3. **Device Isolation (Intune):** Trigger remote wipe or network isolation via **Microsoft Intune** for any lost, stolen, or compromised workstation.
4. **Forensic Preservation (eDiscovery Legal Hold):** Activate or scope an **eDiscovery (Premium) Legal Hold** (modeled on `Hold-Clinical-Breach-Sim`) across the affected custodian mailbox and SharePoint repositories to prevent evidence spoliation.

### Step 3: Assess Privacy Impact & Notify Controller (`<= 24 Hours`)
Under **ISO/IEC 27701:2019 Clause 8.5.4** and **`LEG-DPA-001` Section 5** (MediCore acting as **PII Processor**):
1. **ePHI Exposure Determination:** Compliance & Privacy Lead and IT Security Lead inspect Purview Audit logs (`A.8.15`) to determine whether `MediCore-Restricted-ePHI` AES-256 encryption prevented unauthorized readability, which patient MRNs were involved, and whether external access actually occurred.
2. **Mandatory 24-Hour Controller Notification:** Upon confirming any unauthorized access, acquisition, or disclosure of unencrypted Partner Clinic ePHI, the Compliance & Privacy Lead issues formal written breach notification to the affected **Partner Clinic Privacy Officer (PII Controller) within 24 hours** of confirmation—enabling the Controller to meet statutory **HIPAA Breach Notification Rule (60-day)** and **GDPR Article 33 (72-hour)** regulatory deadlines.
3. **Notification Package Contents:** Incident ID, discovery/confirmation timestamps, root cause summary, affected synthetic/patient MRN count, containment actions executed, and Purview Audit export references.

### Step 4: Eradicate & Recover (`24 – 72 Hours`)
* **Root-Cause Eradication:** Remediate underlying technical or human vulnerabilities (e.g., tightening DLP policy thresholds, revoking over-permissioned SharePoint group memberships, enforcing Entra Conditional Access session blocks, or rotating exposed secrets).
* **Service & Data Recovery:** Restore any altered or deleted files from versioned SharePoint libraries or immutable Retention Record repositories (`MediCore-7Yr-Clinical-Hold`), verifying integrity before resuming normal clinical/billing operations.

### Step 5: Post-Incident Review & CAPA (`Within 5 Business Days`)
* **Lessons Learned & CAPA (`Clause 10.2`):** For all `P1`, `P2`, and recurring `P3` incidents, the Compliance & Privacy Lead conducts a root-cause post-incident review within **5 business days**, logs systemic corrective actions in `06_Audit_and_Improvement/CAPA_Log_10.2.md`, updates the Risk Register (`R-01`, `R-02`, `R-07`), and briefs Executive Management (`Clause 9.3`).

---

## 3. Incident Response RACI Matrix & Evidence Retention

| Incident Phase | IT Security Lead | Compliance & Privacy Lead | Clinical / Billing Lead | Executive Management (CEO) |
|---|---|---|---|---|
| **Step 1: Detect & Triage (`0–2h`)** | **R** | **A** | **I** | **I** |
| **Step 2: Contain & Legal Hold (`2–4h`)** | **R** | **A** | **C** | **I** |
| **Step 3: Controller Breach Notice (`<= 24h`)** | **C** | **A / R** | **I** | **C** |
| **Step 4: Eradicate & Recover (`24–72h`)** | **R** | **A** | **C** | **I** |
| **Step 5: Post-Incident Review & CAPA** | **R** | **A / R** | **C** | **I** |

* **Mandatory Forensic Evidence Retention (`Annex A 5.28` & `8.15`):** All Purview Unified Audit CSV/JSON exports, DLP/IRM alert screenshots, eDiscovery hold logs, and timestamped Controller notification emails must be archived in a restricted incident repository for a minimum of **6 years** (matching HIPAA documentation retention baselines).
