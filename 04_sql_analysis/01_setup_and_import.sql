-- ============================================================
-- 01_setup_and_import.sql
-- India Aerospace & Defence R&D Analytics (2000-2026)
-- ============================================================

CREATE DATABASE IF NOT EXISTS india_defence_rnd;
USE india_defence_rnd;

-- 1. Dimension Table: Suppliers (25 rows)
DROP TABLE IF EXISTS dim_supplier;
CREATE TABLE dim_supplier (
    supplier       VARCHAR(100) PRIMARY KEY,
    supplier_bloc  VARCHAR(50) NOT NULL
);

-- 2. Fact Table: MoD Union Budget FY25-FY27 (86 rows)
DROP TABLE IF EXISTS fact_mod_budget;
CREATE TABLE fact_mod_budget (
    demand           VARCHAR(100),
    budget_type      VARCHAR(30),
    service          VARCHAR(100),
    item_code        VARCHAR(20),
    line_item        VARCHAR(255),
    actuals_2024_25  DECIMAL(12,2),
    be_2025_26       DECIMAL(12,2),
    re_2025_26       DECIMAL(12,2),
    be_2026_27       DECIMAL(12,2)
);

-- 3. Fact Table: SIPRI Peer Military Expenditure 2000-2025 (130 rows)
DROP TABLE IF EXISTS fact_peer_milex;
CREATE TABLE fact_peer_milex (
    country                 VARCHAR(50),
    year                    INT,
    milex_const_2024_usd_m  DECIMAL(14,5),
    milex_pct_gdp           DECIMAL(6,2)
);

-- 4. Fact Table: SIPRI India Arms Transfers 2000-2025 (415 rows)
DROP TABLE IF EXISTS fact_india_transfers;
CREATE TABLE fact_india_transfers (
    recipient                VARCHAR(50),
    supplier                 VARCHAR(100),
    year_of_order            INT,
    order_year_uncertain     VARCHAR(10),
    number_ordered           VARCHAR(20), -- temporary VARCHAR so blanks don't drop rows
    qty_ordered_uncertain    VARCHAR(10),
    weapon_designation       VARCHAR(150),
    weapon_description       VARCHAR(150),
    deliveries_in_range      VARCHAR(20), -- temporary VARCHAR so blanks don't drop rows
    delivered_uncertain      VARCHAR(10),
    years_of_delivery        VARCHAR(255),
    status                   VARCHAR(50),
    comments                 TEXT,
    tiv_per_unit             DECIMAL(10,3),
    tiv_total_order          DECIMAL(12,3),
    tiv_delivered            DECIMAL(12,3),
    weapon_category          VARCHAR(60),
    acquisition_mode         VARCHAR(60),
    period_bucket            VARCHAR(20)
);
-- Clean blanks -> NULL and convert to INT
SET SQL_SAFE_UPDATES = 0;

UPDATE fact_india_transfers
SET number_ordered      = NULLIF(TRIM(number_ordered), ''),
    deliveries_in_range = NULLIF(TRIM(deliveries_in_range), '');

ALTER TABLE fact_india_transfers
    MODIFY COLUMN number_ordered INT NULL,
    MODIFY COLUMN deliveries_in_range INT NULL;

SET SQL_SAFE_UPDATES = 1;

-- Row Count & Total Verification
SELECT 'dim_supplier' AS tbl, COUNT(*) AS row_cnt FROM dim_supplier
UNION ALL SELECT 'fact_mod_budget', COUNT(*) FROM fact_mod_budget
UNION ALL SELECT 'fact_peer_milex', COUNT(*) FROM fact_peer_milex
UNION ALL SELECT 'fact_india_transfers', COUNT(*) FROM fact_india_transfers;

USE india_defence_rnd;
TRUNCATE TABLE fact_india_transfers;
ALTER TABLE fact_india_transfers
    MODIFY COLUMN number_ordered VARCHAR(20) NULL,
    MODIFY COLUMN deliveries_in_range VARCHAR(20) NULL;