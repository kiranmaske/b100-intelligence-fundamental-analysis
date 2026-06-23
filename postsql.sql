DROP TABLE IF EXISTS dim_company;

CREATE TABLE dim_company (
    id TEXT PRIMARY KEY,
    company_logo TEXT,
    company_name TEXT,
    chart_link TEXT,
    about_company TEXT,
    website TEXT,
    nse_profile TEXT,
    bse_profile TEXT,
    face_value NUMERIC,
    book_value NUMERIC,
    roce_percentage NUMERIC,
    roe_percentage NUMERIC
);
SELECT column_name, data_type
FROM information_schema.columns
WHERE table_name = 'dim_company';

SELECT COUNT(*) FROM dim_company;

CREATE TABLE fact_profit_loss (
    id BIGINT,
    company_id TEXT,
    year TEXT,
    sales NUMERIC,
    expenses NUMERIC,
    operating_profit NUMERIC,
    opm_percentage NUMERIC,
    other_income NUMERIC,
    interest NUMERIC,
    depreciation NUMERIC,
    profit_before_tax NUMERIC,
    tax_percentage NUMERIC,
    net_profit NUMERIC,
    eps NUMERIC,
    dividend_payout NUMERIC
);

SELECT COUNT(*) FROM fact_profit_loss;

CREATE TABLE fact_balance_sheet (
    id BIGINT,
    company_id TEXT,
    year TEXT,
    equity_capital NUMERIC,
    reserves NUMERIC,
    borrowings NUMERIC,
    other_liabilities NUMERIC,
    total_liabilities NUMERIC,
    fixed_assets NUMERIC,
    cwip NUMERIC,
    investments NUMERIC,
    other_asset NUMERIC,
    total_assets NUMERIC
);

SELECT COUNT(*) FROM fact_balance_sheet;

CREATE TABLE fact_cash_flow (
    id BIGINT,
    company_id TEXT,
    year TEXT,
    operating_activity NUMERIC,
    investing_activity NUMERIC,
    financing_activity NUMERIC,
    net_cash_flow NUMERIC
);

SELECT COUNT(*) FROM fact_cash_flow;

DROP TABLE IF EXISTS fact_analysis;

CREATE TABLE fact_analysis (
    id BIGINT,
    company_id TEXT,
    compunded_sales_growth TEXT,
    compunded_profit_growth TEXT,
    stock_price_cagr TEXT,
    roe TEXT
);

SELECT COUNT(*) FROM fact_analysis;

CREATE TABLE fact_pros_cons (
    id BIGINT,
    company_id TEXT,
    pros TEXT,
    cons TEXT
);

SELECT COUNT(*) FROM fact_pros_cons;

CREATE TABLE documents (
    id BIGINT,
    company_id TEXT,
    year TEXT,
    annual_report TEXT
);

SELECT COUNT(*) FROM documents;

