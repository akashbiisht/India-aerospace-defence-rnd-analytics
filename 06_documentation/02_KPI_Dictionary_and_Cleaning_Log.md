# KPI Dictionary & Data Cleaning Log

**Project:** India Aerospace & Defence R&D Analytics (2000–2026)  
**Sources:** Ministry of Defence Demands for Grants (`dg19`–`dg22`, `sbe20`–`sbe21`), PRS Legislative Research (`DfG_Analysis_2026-27-Defence.pdf`), SIPRI Arms Transfers (`trade-register.csv`), SIPRI Military Expenditure (`SIPRI-Milex-data-1949-2025_v1.2.xlsx`)

---

## 1. KPI Dictionary (Consistent Across Excel, MySQL & Power BI)

| KPI Name | Business Definition | Formula / DAX / SQL Logic | Latest Verified Value |
|---|---|---|---|
| **MoD FY27 BE (₹ Cr)** | Net Union Budget allocation across Demands 19–22 (`2026-27 BE`) | `SUM(fact_mod_budget[BE_2026_27])` | `₹7,84,678.28 Cr` |
| **DRDO R&D FY27 (₹ Cr)** | Combined Capital (`Item 3`) + Revenue (`Major Head 2080`) R&D allocation | `CALCULATE([MoD FY27 BE (Cr)], Service = "R&D (DRDO)")` | `₹29,100.25 Cr` |
| **R&D Share of MoD (%)** | Share of total MoD net outlay directed to R&D | `DRDO R&D FY27 / MoD FY27 BE` | `3.71%` |
| **FY26 RE vs. BE Variance (%)** | Mid-year execution adjustment (`>0` = surge, `<0` = surrender) | `(RE_2025_26 - BE_2025_26) / BE_2025_26` | `+7.53%` total (`-77.31%` Army Make; `+49.71%` Aircraft) |
| **Total Deals** | Count of arms transfer deals delivered to India (`2000–2025`) | `COUNTROWS(fact_india_transfers)` | `415 deals` |
| **Total TIV Ordered** | SIPRI Trend Indicator Value capability volume across deals | `SUM(SIPRI TIV for total order)` | `83,856.33 TIV` |
| **Aerospace Share of TIV (%)** | Share of import TIV in aircraft, helicopters, drones, turbofans & avionics | `Aerospace TIV / Total TIV Ordered` | `49.19%` (`41,247.17 TIV`) |
| **Licensed Production Share (%)** | Share of TIV tagged `Licensed / Local Assembly` | `Licensed Assembly TIV / Total TIV Ordered` | `55.87%` (`46,847.77 TIV`) |
| **Top-3 Supplier Concentration (%)** | Combined TIV share of top 3 exporting nations in a period | `SUM(Top-3 Supplier TIV) / Period Total TIV` | `84.74%` (`2000–13`) → `71.28%` (`2014–25`) |
| **Milex (Constant 2024 US$ B)** | Inflation- and FX-adjusted annual defence spending | `Milex_Const_2024_USD_M / 1000` | India `$93.25B` vs. China `$335.02B` (`2025`) |
| **Milex % of GDP** | Annual defence spending as share of national GDP | `Milex_Pct_GDP / 100` (in Power BI `%` format) | India `2.30%` vs. China `1.72%` (`2025`) |

---

## 2. Data Cleaning & Transformation Log (Excel Power Query + MySQL + Power BI)

| Table | Raw Source | Cleaning & Quality Fixes Applied | Traps Caught & Resolved |
|---|---|---|---|
| **`fact_india_transfers`** (`415` rows) | `trade-register.csv` (`426` lines) | Removed 11 metadata rows; promoted Row 12 headers; renamed 3 blank `?` uncertainty flag columns (`Order_Year_Uncertain`, `Qty_Ordered_Uncertain`, `Delivered_Uncertain`); trimmed text; classified `Weapon_Category`, `Acquisition_Mode`, and `Period_Bucket`. | **1.** Checked `aircraft carrier` before `aircraft` so INS Vikramaditya (`1,250` TIV) stayed `Naval`, not `Aerospace`.<br>**2.** Caught **47 rows** (`16` blank `Number ordered`, `43` blank `Deliveries`) silently rejected by MySQL `INT` import; reloaded as `VARCHAR(20)` → `NULLIF` → `ALTER TABLE INT NULL` to recover all `415` rows.<br>**3.** Detected `86` pre-2000 legacy orders (`1962–1999`) causing `(Blank)` in Power BI `dim_year`; expanded `dim_year` to `GENERATESERIES(1962, 2025, 1)`. |
| **`dim_supplier`** (`25` rows) | Power Query Reference of `fact_india_transfers` | Removed other columns, deduplicated `Supplier`, mapped `Supplier_Bloc` (`Russia & CIS`, `USA & Western Allies`, `Israel`, `Other / Unknown`). | Enables `1 → *` Star Schema filtering without many-to-many joins; verified `"unknown supplier(s)"` (`2` deals) mapped cleanly. |
| **`fact_peer_milex`** (`130` rows) | `SIPRI-Milex-data-1949-2025_v1.2.xlsx` (`Constant (2024) US$` + `Share of GDP`) | Deleted auto-added `Promoted Headers`, removed top 5 rows, filtered 5 target countries (`China`, `India`, `Japan`, `Korea, South`, `Pakistan`), unpivoted `2000–2025`, merged USD & `% GDP`, multiplied `% GDP` fraction × 100 and rounded to 2 decimals, renamed `Korea, South` → `South Korea`. | Caught SIPRI's empty Row 7 spacer (`null` row) and extra footnote column `Column2` in `Constant (2024) US$`; verified zero `...` or `xxx` values in `2000–2025` for all 5 peers. |
| **`fact_mod_budget`** (`86` rows) | `sbe21.xlsx` (`20`), `sbe20.xlsx` (`63`), `dg22.xlsx` (`1`), `dg19.xlsx` (`2`) | Selected exact `Total` columns across 4 fiscal years; filtered `sbe21` by `Item_Code` ends with `.`; filtered `sbe20` by `Item_Code` contains `.` AND does not end with `.`; pulled Net totals from `dg22` & `dg19`; unified `Service` labels and appended. | **1.** Caught **7 subtotal/header rows** in `sbe20` (`Army.`, `Total - Navy.`, etc.) that initially inflated row count from `86` to `93`.<br>**2.** Avoided `sbe21` Section B (`Grand Total` repeated 4×) and Section C (`7` DPSU repeats).<br>**3.** Reconciled total FY27 BE to **`₹7,84,678.28 Cr`** (exact PRS Union Budget match). |
