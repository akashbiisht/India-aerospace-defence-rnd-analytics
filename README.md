# India Aerospace & Defence R&D Analytics (2000–2026)

An end-to-end **Business, Data & MIS Analytics** portfolio project analyzing India's Ministry of Defence (MoD) Union Budgets (`FY25–FY27`), SIPRI Arms Transfers (`415` deals), and Peer Military Expenditure (`2000–2025`) using **Excel (Power Query M, `SUMIFS`, `XLOOKUP`, Scenario Modeling)**, **MySQL 8.0**, and **Power BI (Star Schema & DAX)**.

---

## Executive Snapshot (Verified Figures)

| Research Question | Key Verified Finding |
|---|---|
| **RQ1: MoD Budget & R&D Share** | FY27 MoD Budget = **`₹7,84,678.28 Cr`**. Army Revenue (`31.00%`) + Pensions (`21.84%`) consume **`52.84%`**, squeezing DRDO R&D to **`3.71%` (`₹29,100.25 Cr`)**. In FY26 RE vs. BE, `Projects of the Army` (Make) fell **`-77.31%`** while `Aircraft & Aero Engines` surged **`+49.71%` (`+₹24,166.09 Cr`)**. |
| **RQ2: Aerospace Import Dependence** | Across `415` SIPRI deals (`83,856.33` TIV), **Aerospace = `49.19%` (`41,247.17` TIV)** — split between Licensed/Local Assembly (`20,761.95` TIV) and Direct Off-the-Shelf Imports (`20,170.00` TIV). Total Licensed Assembly share = `55.87%`. |
| **RQ3: Supplier Concentration** | Top-3 Supplier Share eased from **`84.74%`** (`2000–2013`) to **`71.28%`** (`2014–2025`). **`Russia & CIS`** fell **`68.31% → 36.76%`** while **`USA & Western Allies`** climbed **`20.32% → 53.85%`**. |
| **RQ4: Macro Peer Benchmark** | In `2025` (`Constant 2024 US$`), **China (`$335.02B`)** outspent **India (`$93.25B`)** by **`3.59x`** despite India spending a *higher* share of GDP (`2.30%` vs. China `1.72%`). |

---

## Power BI Dashboard Previews

### Page 1 — Macro Spending & MoD R&D Execution
![Page 1 - Macro & MoD R&D Execution](07_portfolio_assets/screenshots/pbi_page1_macro_rnd.png)

### Page 2 — Aerospace Imports & Supplier Risk (2000–2025)
![Page 2 - Aerospace Imports & Supplier Risk](07_portfolio_assets/screenshots/pbi_page2_aerospace_suppliers.png)

### Page 3 — Policy Summary & Methodology Caveats
![Page 3 - Policy Summary & Methodology Caveats](07_portfolio_assets/screenshots/pbi_page3_policy_caveats.png)

- **Full Interactive PDF Export:** [India_Aerospace_Defence_Explorer.pdf](07_portfolio_assets/screenshots/India_Aerospace_Defence_Explorer.pdf)

---

## Public Repository Structure

```text
india-aerospace-defence-rnd-analytics/
├── README.md
├── 02_cleaned_data/
│   ├── dim_supplier.csv          # 25 unique suppliers + geopolitical bloc mapping
│   ├── fact_india_transfers.csv  # 415 SIPRI deals (2000-2025) cleaned via Power Query
│   ├── fact_mod_budget.csv       # 86 net MoD budget lines (Demands 19-22, ₹7,84,678.28 Cr FY27)
│   └── fact_peer_milex.csv       # 130 rows (India, China, Pakistan, Japan, South Korea, 2000-2025)
├── 04_sql_analysis/
│   ├── 01_setup_and_import.sql   # MySQL 8.0 DDL + NULL handling for 47 blank-quantity deals
│   ├── 02_research_queries.sql   # JOIN, GROUP BY, HAVING, CASE WHEN, CTE, RANK() & LAG()
│   └── sql_query_results.md      # Audited Q1-Q6 SQL query outputs
├── 06_documentation/
│   ├── 02_KPI_Dictionary_and_Cleaning_Log.md
│   └── 03_Executive_Policy_Brief.md
└── 07_portfolio_assets/
    └── screenshots/              # 3 dashboard PNG previews + 3-page Power BI PDF export
```

*(Note: Source `.pbix` and `.xlsx` workbooks are excluded from the public repository to protect source formatting and are available for walkthroughs during technical interviews.)*

---

## Methodology Caveats

1. **SIPRI TIV ≠ Financial Contract Value:** TIV measures transferred military capability volume, not rupee/dollar contract prices.
2. **BE vs. RE vs. Actuals:** Fiscal phases (`2024-25 Actuals`, `2025-26 BE/RE`, `2026-27 BE`) are strictly separated.
3. **Licensed Production ≠ Full Indigenisation:** `55.87%` of TIV involves foreign-designed licensed/local assembly still reliant on imported propulsion and avionics.
4. **Constant Prices & Order Cutoff:** Macro peer trends use `Constant (2024) US$` and `% of GDP`; SIPRI `2000–2025` delivery extracts include `86` legacy orders placed in `1962–1999`.

---

**Author:** Akash Singh Bisht · *Data Sources: Union Budget of India Demands for Grants (2026–27), PRS Legislative Research (Feb 2026), SIPRI Arms Transfers & Military Expenditure Databases (2026).*
