# MediCore Health Solutions — Technical Architecture & ePHI Data-Flow Map

* **Document ID:** `ARC-DFD-001` | **Effective Date:** December 21, 2026 | **Owner:** IT Security Lead & Compliance & Privacy Lead
* **Standards Alignment:** **ISO/IEC 27001:2022 Annex A 5.9, 5.14, 8.2, 8.3, 8.10, 8.12, 8.15, 8.16, 8.23, 8.24** | **ISO/IEC 27701:2019 Clauses 5.2, 8.2–8.5**
* **Canonical Risk & SoA Baseline:** `R-01`–`R-10` (Acceptance Threshold **`>= 10`**; `10/10` treated) | SoA **`93`** Total Controls (**`80`** Applicable / **`13`** Excluded)

---

## 1. End-to-End ePHI Data-Flow & Microsoft Purview Enforcement Architecture

```mermaid
flowchart LR
    subgraph EXT_IN["1. PII Controllers (Partner Clinics & Labs)"]
        CLINIC["Partner Clinics & Diagnostic Labs<br/>(100% Synthetic Test Payloads)"]
    end

    subgraph M365["2. MediCore M365 E5 Cloud Boundary (Zero On-Prem Servers)"]
        FLOW1["FLOW-01: Diagnostic Ingestion<br/>SharePoint: MediCore-Clinical-Results"]
        FLOW2["FLOW-02: Clinical Care Coordination<br/>Exchange Online & Teams"]
        FLOW3["FLOW-03: Insurance Claim Billing<br/>SharePoint: MediCore-Insurance-Claims"]

        SIT["Custom SIT: MediCore-MRN-Pattern<br/>(\bMC-\d{4}-\d{3}\b + 300-char keywords)<br/>& Built-in U.S. SSN"]
        LABEL["Auto-Labeling: MediCore-AutoLabel-Clinical<br/>Applies MediCore-Restricted-ePHI (AES-256)<br/>[3 TP / 3 TN / 0 FP]"]
        DLP["Purview DLP Enforcement<br/>MediCore-ePHI-Exchange &<br/>MediCore-SharePoint-ExternalBlock"]
        COPILOT["DSPM for AI & Copilot Guardrail<br/>MediCore-AI-Copilot-ePHI-Block (Mode: On)"]
        GOV["Records, Audit, IRM & eDiscovery<br/>7-Yr Hold | Termination Purge | Audit | IRM | Legal Hold"]
    end

    subgraph EXT_OUT["3. Authorized vs. Blocked External Destinations"]
        INSURER["Contracted Health Insurers<br/>(Authorized Claim Recipients — Justified Override)"]
        BLOCKED["Unauthorized External Gmail / Personal OneDrive / Copilot Grounding<br/>(HARD BLOCKED + Alert + Audit Log)"]
    end

    CLINIC -->|"HTTPS / TLS 1.2+"| FLOW1
    CLINIC -->|"HTTPS / TLS 1.2+"| FLOW3
    FLOW1 --> FLOW2
    FLOW1 & FLOW2 & FLOW3 --> SIT
    SIT --> LABEL
    LABEL --> DLP
    LABEL --> COPILOT
    LABEL --> GOV
    DLP -->|"Verified Insurer Domain + Override Log"| INSURER
    DLP -->|"R-01 / R-02 Blocked"| BLOCKED
    COPILOT -->|"R-08 Blocked"| BLOCKED
```

### Architectural Scope & Traceability Notes
* The diagram maps the **3 MediCore ePHI data flows** (`FLOW-01`, `FLOW-02`, `FLOW-03`) to specific **Microsoft Purview controls** and **ISO/IEC 27001:2022 Annex A controls**.
* It does **not** replace the 93-control Statement of Applicability (`02_Risk_and_SoA/Statement_of_Applicability_SoA.xlsx` / `.md`); it visualizes how critical risks **`R-01`**, **`R-02`**, **`R-03`**, and **`R-08`** are mitigated across the M365 E5 tenant.

---

## 2. ISO/IEC 27001:2022 & 27701:2019 Governance & Continual Improvement Loop

```mermaid
flowchart TD
    G1["Gate 1: Context & Scope (Clauses 4.1–4.3, 5.2)<br/>ISMS/PIMS Scope | Clear Desk SOP | Baseline: 56% (0/1,812 pts)"]
    G2["Gate 2: Risk & SoA (Clauses 6.1.2, 6.1.3)<br/>10 Risks (R-01–R-10, Threshold >= 10) | SoA: 93 Total (80 App / 13 Excl)"]
    G3["Gate 3: Information Protection (Annex A 8.2, 8.24)<br/>SIT Regex + Proximity | AES-256 Label | 3 TP / 3 TN / 0 FP"]
    G4["Gate 4: DLP, Retention, Audit, IRM & eDiscovery<br/>26 Scanned / 4 Matches -> Enforced | 7-Yr Hold | 12/12 Legal Hold"]
    G5["Gate 5: ISO 27701 Processor & DSPM for AI<br/>DPA (LEG-DPA-001) | DPIA | Sub-Processor Register | Copilot DLP On"]
    G6["Gate 6: Audit, Mgmt Review & CAPA (Clauses 9.2, 9.3, 10.2)<br/>Posture: 63% (297/1,812 pts) | 0 Major, 1 Minor NC-01 -> CAPA-01–04"]

    G1 --> G2 --> G3 --> G4 --> G5 --> G6
    G6 -->|"Continual Improvement Feedback Loop (Clause 10.2)"| G2
```
