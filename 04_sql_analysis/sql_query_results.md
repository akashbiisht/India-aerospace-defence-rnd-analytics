# SQL Query Results Log (`india_defence_rnd` — MySQL 8.0)

**Database:** `india_defence_rnd`  
**Scripts Executed:** `01_setup_and_import.sql` · `02_research_queries.sql`  
**Verified Row Counts:** `dim_supplier` (`25`), `fact_mod_budget` (`86`), `fact_peer_milex` (`130`), `fact_india_transfers` (`415`)

---

## Q1 (`RQ1`): MoD Budget Composition & DRDO R&D Share (FY25–FY27, ₹ Crore)

| Budget_Type | Service | 2024-25 Actuals | 2025-26 BE | 2025-26 RE | 2026-27 BE | FY26 RE vs BE (%) | FY27 Share (%) |
|---|---|---:|---:|---:|---:|---:|---:|
| Revenue | Army | 198,025.76 | 207,520.00 | 230,836.95 | 243,238.98 | +11.24% | 31.00% |
| Revenue | Pensions | 157,653.65 | 160,795.00 | 169,186.50 | 171,338.22 | +5.22% | 21.84% |
| Capital | Joint / Tri-Service & Other Capital | 66,290.02 | 81,883.49 | 67,010.05 | 102,676.98 | -18.16% | 13.09% |
| Capital | Air Force / Aerospace | 44,625.88 | 50,316.22 | 74,431.06 | 65,352.75 | +47.93% | 8.33% |
| Revenue | Air Force | 49,331.66 | 53,700.00 | 63,100.00 | 63,150.00 | +17.50% | 8.05% |
| Revenue | Navy | 32,735.23 | 38,149.80 | 43,937.71 | 46,800.00 | +15.17% | 5.96% |
| Capital | Navy | 31,185.83 | 28,890.95 | 25,896.81 | 29,357.33 | -10.36% | 3.74% |
| Capital | R&D (DRDO) | 14,096.58 | 14,923.82 | 15,343.82 | 17,250.25 | +2.81% | 2.20% |
| Revenue | MoD Civil (BRO, Coast Guard & Admin) | 16,767.97 | 16,295.35 | 16,137.85 | 16,851.36 | -0.97% | 2.15% |
| Revenue | R&D (DRDO) | 10,696.83 | 11,893.00 | 11,403.00 | 11,850.00 | -4.12% | 1.51% |
| Capital | MoD Civil (BRO, Coast Guard & Admin) | 10,848.48 | 12,387.62 | 10,963.15 | 11,703.25 | -11.50% | 1.49% |
| Capital | Army | 3,570.09 | 3,985.52 | 3,772.46 | 4,669.16 | -5.35% | 0.60% |
| Revenue | Directorate of Ordnance | 175.03 | 469.50 | 492.40 | 440.00 | +4.88% | 0.06% |
| **Total** | **All MoD Demands (19–22)** | **636,003.01** | **681,210.27** | **732,511.76** | **784,678.28** | **+7.53%** | **100.00%** |

**Key Finding (`RQ1`):** Army Revenue (`31.00%`) + Pensions (`21.84%`) consume **`52.84%`** of the FY27 MoD budget, squeezing combined DRDO R&D (`₹29,100.25 Cr`) to just **`3.71%`** (`2.20%` Capital + `1.51%` Revenue).

---

## Q2 (`RQ1`): Capital Outlay Execution Discipline (`BE_2025_26 >= ₹300 Cr`)

| Line Item | Service | 2025-26 BE | 2025-26 RE | Variance (₹ Cr) | Variance (%) | Status |
|---|---|---:|---:|---:|---:|---|
| Projects of the Army | Army | 335.00 | 76.00 | -259.00 | -77.31% | Underspent / Surrendered |
| Land | Joint / Tri-Service & Other Capital | 1,021.38 | 678.89 | -342.49 | -33.53% | Underspent / Surrendered |
| Procurement of Rolling Stock | Joint / Tri-Service & Other Capital | 500.00 | 358.00 | -142.00 | -28.40% | Underspent / Surrendered |
| Joint Staff | Joint / Tri-Service & Other Capital | 2,352.82 | 1,689.16 | -663.66 | -28.21% | Underspent / Surrendered |
| Other Equipments | Joint / Tri-Service & Other Capital | 63,099.03 | 50,760.27 | -12,338.76 | -19.55% | Underspent / Surrendered |
| Naval Fleet | Navy | 24,390.95 | 21,396.81 | -2,994.14 | -12.28% | Underspent / Surrendered |
| Special Projects | Joint / Tri-Service & Other Capital | 1,731.52 | 1,519.89 | -211.63 | -12.22% | Underspent / Surrendered |
| Construction Works | Joint / Tri-Service & Other Capital | 11,451.74 | 10,105.82 | -1,345.92 | -11.75% | Underspent / Surrendered |
| MoD Civil Capital (Net) | MoD Civil (BRO, Coast Guard & Admin) | 12,387.62 | 10,963.15 | -1,424.47 | -11.50% | Underspent / Surrendered |
| Projects of the Air Force | Air Force / Aerospace | 1,702.16 | 1,650.91 | -51.25 | -3.01% | Underspent / Surrendered |
| Investment in Public Enterprises | Joint / Tri-Service & Other Capital | 1,494.00 | 1,494.00 | 0.00 | 0.00% | On Target |
| Naval Dockyard/ Projects | Navy | 4,500.00 | 4,500.00 | 0.00 | 0.00% | On Target |
| Heavy and Medium Vehicles | Army | 3,650.52 | 3,696.46 | +45.94 | +1.26% | Mid-Year Surge |
| Research and Development | R&D (DRDO) | 14,923.82 | 15,343.82 | +420.00 | +2.81% | Mid-Year Surge |
| Aircraft and Aero Engines | Air Force / Aerospace | 48,614.06 | 72,780.15 | +24,166.09 | +49.71% | Mid-Year Surge |

**Key Finding (`RQ1`):** While domestic Make prototype funds (`Projects of the Army`) dropped **`-77.31%`** and `Other Equipments` surrendered **`₹12,338.76 Cr`**, **`Aircraft and Aero Engines` jumped `+49.71%` (`+₹24,166.09 Cr`)** mid-year.

---

## Q3 (`RQ2`): Aerospace Import Dependence vs. Licensed Production (`2000–2025`)

| Weapon Category | Acquisition Mode | Deals | Total TIV Ordered | Total TIV Delivered |
|---|---|---:|---:|---:|
| Aerospace | Licensed / Local Assembly | 31 | 20,761.95 | 16,240.85 |
| Aerospace | Direct Off-the-Shelf Import | 84 | 20,170.00 | 18,105.90 |
| Aerospace | Second Hand Import | 10 | 315.22 | 255.22 |
| Air Defence & Missiles | Direct Off-the-Shelf Import | 101 | 9,282.53 | 7,855.74 |
| Air Defence & Missiles | Licensed / Local Assembly | 38 | 8,023.47 | 5,294.97 |
| Land & Other Systems | Licensed / Local Assembly | 39 | 12,374.63 | 8,300.14 |
| Land & Other Systems | Direct Off-the-Shelf Import | 23 | 886.88 | 886.88 |
| Land & Other Systems | Second Hand Import | 1 | 9.90 | 9.90 |
| Naval | Licensed / Local Assembly | 58 | 5,687.72 | 3,552.22 |
| Naval | Direct Off-the-Shelf Import | 28 | 5,630.73 | 5,219.13 |
| Naval | Second Hand Import | 2 | 713.30 | 53.30 |

**Key Finding (`RQ2`):** `Aerospace` accounts for **`41,247.17` of `83,856.33` total TIV (`49.19%`)**, split almost evenly between `Licensed / Local Assembly` (`31` large platform/engine deals, `20,761.95` TIV) and `Direct Off-the-Shelf Import` (`84` deals, `20,170.00` TIV).

---

## Q4 (`RQ3`): Top-5 Supplier Concentration & Rank Shift

| Period | Rank | Supplier | Deals | Total TIV Ordered | Period Share (%) |
|---|---:|---|---:|---:|---:|
| `2000-2013` | 1 | Russia | 106 | 40,783.02 | 65.26% |
| `2000-2013` | 2 | Israel | 65 | 6,974.20 | 11.16% |
| `2000-2013` | 3 | France | 20 | 5,197.12 | 8.32% |
| `2000-2013` | 4 | United States | 17 | 3,327.70 | 5.32% |
| `2000-2013` | 5 | United Kingdom | 5 | 1,729.18 | 2.77% |
| `2014-2025` | 1 | Russia | 29 | 7,789.10 | 36.46% |
| `2014-2025` | 2 | France | 17 | 4,194.10 | 19.63% |
| `2014-2025` | 3 | United States | 33 | 3,245.42 | 15.19% |
| `2014-2025` | 4 | Germany | 7 | 2,012.00 | 9.42% |
| `2014-2025` | 5 | Spain | 3 | 1,128.00 | 5.28% |

**Key Finding (`RQ3`):** India's **Top-3 Supplier Concentration** eased from **`84.74%`** (`2000–2013`: Russia, Israel, France) to **`71.28%`** (`2014–2025`: Russia, France, USA), as France (`+11.31 pp`) and USA (`+9.87 pp`) rose into the top 3.

---

## Q5 (`RQ3`): Geopolitical Bloc Shift (Observed Directly in MySQL Tab 5)

| Period | Supplier Bloc | Deals | Total TIV Ordered | Bloc Share (%) |
|---|---|---:|---:|---:|
| `2000-2013` | Russia & CIS | 127 | 42,689.03 | 68.31% |
| `2000-2013` | USA & Western Allies | 87 | 12,700.48 | 20.32% |
| `2000-2013` | Israel | 65 | 6,974.20 | 11.16% |
| `2000-2013` | Other / Unknown | 3 | 131.10 | 0.21% |
| `2014-2025` | USA & Western Allies | 78 | 11,502.69 | 53.85% |
| `2014-2025` | Russia & CIS | 31 | 7,853.10 | 36.76% |
| `2014-2025` | Israel | 18 | 1,021.05 | 4.78% |
| `2014-2025` | Other / Unknown | 6 | 984.68 | 4.61% |

---

## Q6 (`RQ4`): India vs. Peer Military Spending Benchmark (`2024` vs `2025`)

| Country | 2024 Constant US$ (M) | 2024 % GDP | 2025 Constant US$ (M) | 2025 % GDP | YoY Real Growth (%) |
|---|---:|---:|---:|---:|---:|
| China | 311,900.35 | 1.66% | 335,017.62 | 1.72% | +7.41% |
| India | 85,597.08 | 2.22% | 93,254.68 | 2.30% | +8.95% |
| Japan | 54,245.07 | 1.29% | 59,493.14 | 1.41% | +9.67% |
| South Korea | 47,604.58 | 2.54% | 48,848.00 | 2.60% | +2.61% |
| Pakistan | 10,303.48 | 2.73% | 11,479.35 | 2.91% | +11.41% |

**Key Finding (`RQ4`):** In `2025`, China's real military spending (`$335.02B`) was **`3.59x` India's (`$93.25B`)** despite China spending only **`1.72%` of GDP** vs. India's **`2.30%` of GDP**.
