USE india_defence_rnd;

-- ============================================================
-- Q1 (RQ1): MoD Budget Composition & DRDO R&D Share (FY25-FY27)
-- Skills: GROUP BY, Aggregate SUM, Percentage Share
-- ============================================================
SELECT
    budget_type,
    service,
    ROUND(SUM(actuals_2024_25), 2) AS actuals_2024_25,
    ROUND(SUM(be_2025_26), 2)      AS be_2025_26,
    ROUND(SUM(re_2025_26), 2)      AS re_2025_26,
    ROUND(SUM(be_2026_27), 2)      AS be_2026_27,
    ROUND(100.0 * (SUM(re_2025_26) - SUM(be_2025_26)) / SUM(be_2025_26), 2) AS fy26_re_vs_be_pct,
    ROUND(100.0 * SUM(be_2026_27) / (SELECT SUM(be_2026_27) FROM fact_mod_budget), 2) AS fy27_share_pct
FROM fact_mod_budget
GROUP BY budget_type, service
ORDER BY be_2026_27 DESC;


-- ============================================================
-- Q2 (RQ1): Capital Outlay Execution Discipline (Major Line Items)
-- Skills: WHERE + GROUP BY + HAVING + CASE WHEN
-- ============================================================
SELECT
    line_item,
    service,
    ROUND(SUM(be_2025_26), 2) AS be_2025_26,
    ROUND(SUM(re_2025_26), 2) AS re_2025_26,
    ROUND(SUM(re_2025_26) - SUM(be_2025_26), 2) AS variance_cr,
    ROUND(100.0 * (SUM(re_2025_26) - SUM(be_2025_26)) / SUM(be_2025_26), 2) AS variance_pct,
    CASE
        WHEN SUM(re_2025_26) < SUM(be_2025_26) THEN 'Underspent / Surrendered'
        WHEN SUM(re_2025_26) > SUM(be_2025_26) THEN 'Mid-Year Surge'
        ELSE 'On Target'
    END AS execution_status
FROM fact_mod_budget
WHERE budget_type = 'Capital'
GROUP BY line_item, service
HAVING SUM(be_2025_26) >= 300
ORDER BY variance_pct ASC;


-- ============================================================
-- Q3 (RQ2): Aerospace Import Dependence vs. Licensed Production
-- Skills: Multi-column GROUP BY, SUM, Conditional % Share
-- ============================================================
SELECT
    weapon_category,
    acquisition_mode,
    COUNT(*) AS deal_count,
    ROUND(SUM(tiv_total_order), 2) AS total_tiv_ordered,
    ROUND(SUM(tiv_delivered), 2)   AS total_tiv_delivered
FROM fact_india_transfers
GROUP BY weapon_category, acquisition_mode
ORDER BY weapon_category, total_tiv_ordered DESC;


-- ============================================================
-- Q4 (RQ3): Supplier Concentration & Rank Shift (2000-13 vs 2014-25)
-- Skills: LEFT JOIN + 1 CTE + Window Functions (RANK & SUM OVER)
-- ============================================================
WITH supplier_period AS (
    SELECT
        t.period_bucket,
        t.supplier,
        d.supplier_bloc,
        COUNT(*) AS deal_count,
        ROUND(SUM(t.tiv_total_order), 2) AS total_tiv
    FROM fact_india_transfers t
    LEFT JOIN dim_supplier d ON t.supplier = d.supplier
    GROUP BY t.period_bucket, t.supplier, d.supplier_bloc
)
SELECT
    period_bucket,
    supplier,
    supplier_bloc,
    deal_count,
    total_tiv,
    ROUND(100.0 * total_tiv / SUM(total_tiv) OVER (PARTITION BY period_bucket), 2) AS share_pct,
    RANK() OVER (PARTITION BY period_bucket ORDER BY total_tiv DESC) AS supplier_rank
FROM supplier_period
ORDER BY period_bucket, supplier_rank;


-- ============================================================
-- Q5 (RQ3): Geopolitical Bloc Shift Across Periods (Top-3 Summary)
-- Skills: LEFT JOIN + GROUP BY + Window Share
-- ============================================================
SELECT
    t.period_bucket,
    d.supplier_bloc,
    COUNT(*) AS deals,
    ROUND(SUM(t.tiv_total_order), 2) AS total_tiv,
    ROUND(100.0 * SUM(t.tiv_total_order) / SUM(SUM(t.tiv_total_order)) OVER (PARTITION BY t.period_bucket), 2) AS bloc_share_pct
FROM fact_india_transfers t
LEFT JOIN dim_supplier d ON t.supplier = d.supplier
GROUP BY t.period_bucket, d.supplier_bloc
ORDER BY t.period_bucket, total_tiv DESC;


-- ============================================================
-- Q6 (RQ4): India vs. Peer Military Spending YoY Growth (2020-2025)
-- Skills: Window Function LAG() + % Growth
-- ============================================================
WITH milex_lag AS (
    SELECT
        country,
        year,
        ROUND(milex_const_2024_usd_m, 2) AS milex_usd_m,
        milex_pct_gdp,
        LAG(milex_const_2024_usd_m) OVER (PARTITION BY country ORDER BY year) AS prev_year_usd_m
    FROM fact_peer_milex
)
SELECT
    country,
    year,
    milex_usd_m,
    milex_pct_gdp,
    ROUND(100.0 * (milex_usd_m - prev_year_usd_m) / prev_year_usd_m, 2) AS yoy_growth_pct
FROM milex_lag
WHERE year >= 2020
ORDER BY year DESC, milex_usd_m DESC;