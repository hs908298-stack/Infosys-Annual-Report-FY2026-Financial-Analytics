CREATE DATABASE infosys_annual_report;
USE infosys_annual_report;
CREATE TABLE non_current_investments (
    particulars VARCHAR(255),
    fy2026_cr DECIMAL(15,2),
    fy2025_cr DECIMAL(15,2)
);
SELECT * 
FROM non_current_investments;
SELECT COUNT(*) AS total_records
FROM non_current_investments;
SELECT
    SUM(fy2026_cr) AS total_fy2026,
    SUM(fy2025_cr) AS total_fy2025,
    SUM(fy2026_cr) - SUM(fy2025_cr) AS investment_change
FROM non_current_investments
WHERE particulars <> 'Total non-current investments';
SELECT
    particulars,
    fy2026_cr,
    fy2025_cr,
    fy2026_cr - fy2025_cr AS change_cr
FROM non_current_investments
WHERE particulars <> 'Total non-current investments'
ORDER BY change_cr DESC;
SELECT
    particulars,
    fy2026_cr,
    fy2025_cr,
    ROUND(
        (fy2026_cr - fy2025_cr) / NULLIF(fy2025_cr, 0) * 100,
        2
    ) AS change_percentage
FROM non_current_investments
WHERE particulars <> 'Total non-current investments'
ORDER BY change_percentage DESC;
SELECT
    'Non-Current Investments' AS analysis_name,
    8930 AS FY2026_Total_Cr,
    11059 AS FY2025_Total_Cr,
    ROUND((8930 - 11059) / 11059 * 100, 2) AS percentage_change;
    CREATE TABLE current_investments (
    particulars VARCHAR(255),
    fy2026_cr DECIMAL(15,2),
    fy2025_cr DECIMAL(15,2)
);
SELECT COUNT(*) AS total_records
FROM current_investments;
SELECT
    (SELECT fy2026_cr
     FROM non_current_investments
     WHERE particulars = 'Total non-current investments') +
    (SELECT fy2026_cr
     FROM current_investments
     WHERE particulars = 'Total current investments')
    AS FY2026_Total_Investments_Cr,

    (SELECT fy2025_cr
     FROM non_current_investments
     WHERE particulars = 'Total non-current investments') +
    (SELECT fy2025_cr
     FROM current_investments
     WHERE particulars = 'Total current investments')
    AS FY2025_Total_Investments_Cr;
    SELECT
    'Current Investments' AS investment_type,
    12950 AS FY2026_Cr,
    12482 AS FY2025_Cr,
    ROUND((12950 - 12482) / 12482 * 100, 2) AS change_pct

UNION ALL

SELECT
    'Non-Current Investments',
    8930,
    11059,
    ROUND((8930 - 11059) / 11059 * 100, 2);
    SELECT
    particulars,
    fy2026_cr,
    fy2025_cr,
    fy2026_cr - fy2025_cr AS change_cr
FROM current_investments
WHERE particulars NOT IN (
    'Total current investments',
    'Total investments'
)
ORDER BY change_cr DESC;
SELECT
    particulars,
    fy2026_cr,
    fy2025_cr,
    ROUND(
        (fy2026_cr - fy2025_cr) /
        NULLIF(fy2025_cr, 0) * 100,
        2
    ) AS change_percentage
FROM current_investments
WHERE particulars NOT IN (
    'Total current investments',
    'Total investments'
)
ORDER BY change_percentage DESC;
SELECT
    'Current' AS investment_type,
    SUM(fy2026_cr) AS FY2026_Cr,
    SUM(fy2025_cr) AS FY2025_Cr
FROM current_investments
WHERE particulars NOT IN ('Total current investments', 'Total investments')

UNION ALL

SELECT
    'Non-Current',
    SUM(fy2026_cr),
    SUM(fy2025_cr)
FROM non_current_investments
WHERE particulars <> 'Total non-current investments';
SELECT
    'Current' AS investment_type,
    12950 AS investment_value,
    ROUND(12950 / 21880 * 100, 2) AS contribution_pct

UNION ALL

SELECT
    'Non-Current',
    8930,
    ROUND(8930 / 21880 * 100, 2);
    CREATE TABLE investment_classification (
    particulars VARCHAR(255),
    fy2026_cr DECIMAL(15,2),
    fy2025_cr DECIMAL(15,2)
);
SELECT COUNT(*) AS total_records
FROM investment_classification;
SELECT * FROM investment_classification;
SHOW TABLES;
USE infosys_annual_report;
SHOW TABLES;
SELECT COUNT(*) AS total_records
FROM investment_classification;
SELECT * FROM investment_classification;
DESCRIBE investment_classification;
INSERT INTO investment_classification
(particulars, fy2026_cr, fy2025_cr)
VALUES
('Test Record', 100, 200);
SELECT * FROM investment_classification;
DELETE FROM investment_classification
WHERE particulars = 'Test Record';
DELETE FROM investment_classification
WHERE particulars = 'Test Record'
LIMIT 1;
INSERT INTO investment_classification
(particulars, fy2026_cr, fy2025_cr)
VALUES
('Aggregate amount of quoted investments', 9339, 13584),
('Market value of quoted investments - current', 1356, 3369),
('Market value of quoted investments - non current', 8009, 10392),
('Aggregate amount of unquoted investments', 12541, 9957),
('Investments carried at amortized cost', 531, 1650),
('Investments carried at fair value through other comprehensive income', 18651, 19248),
('Investments carried at fair value through profit or loss', 2698, 2643);
SELECT COUNT(*) AS total_records
FROM investment_classification;
SELECT * FROM investment_classification;
SELECT
    particulars,
    fy2026_cr,
    fy2025_cr,
    fy2026_cr - fy2025_cr AS change_cr,
    ROUND(
        (fy2026_cr - fy2025_cr) / fy2025_cr * 100, 2
    ) AS change_pct
FROM investment_classification
WHERE particulars IN (
    'Aggregate amount of quoted investments',
    'Aggregate amount of unquoted investments'
);
SELECT
    particulars,
    fy2026_cr,
    ROUND(
        fy2026_cr / 21880 * 100, 2
    ) AS share_pct
FROM investment_classification
WHERE particulars IN (
    'Aggregate amount of quoted investments',
    'Aggregate amount of unquoted investments'
);
SELECT
    particulars,
    fy2026_cr,
    fy2025_cr,
    fy2026_cr - fy2025_cr AS change_cr,
    ROUND(
        (fy2026_cr - fy2025_cr) / NULLIF(fy2025_cr, 0) * 100, 2
    ) AS change_pct
FROM investment_classification
WHERE particulars IN (
    'Investments carried at amortized cost',
    'Investments carried at fair value through other comprehensive income',
    'Investments carried at fair value through profit or loss'
);
SELECT
    particulars,
    fy2026_cr,
    ROUND(fy2026_cr / 21880 * 100, 2) AS share_pct
FROM investment_classification
WHERE particulars IN (
    'Investments carried at amortized cost',
    'Investments carried at fair value through other comprehensive income',
    'Investments carried at fair value through profit or loss'
);
CREATE TABLE non_current_loans (
    particulars VARCHAR(255),
    fy2026_cr DECIMAL(15,2),
    fy2025_cr DECIMAL(15,2)
);
SELECT COUNT(*) AS total_records
FROM non_current_loans;
INSERT INTO non_current_loans
(particulars, fy2026_cr, fy2025_cr)
VALUES
('Loans to employees', 6, 16),
('Loans credit impaired - Unsecured', NULL, NULL),
('Other loans', NULL, NULL),
('Loans to employees', 3, 3),
('Less: Allowance for credit impairment', -3, -3),
('Total non-current loans', 6, 16);
SELECT COUNT(*) AS total_records
FROM non_current_loans;
SELECT * FROM non_current_loans;
SELECT
    fy2026_cr AS FY2026_Cr,
    fy2025_cr AS FY2025_Cr,
    fy2026_cr - fy2025_cr AS change_cr,
    ROUND(
        (fy2026_cr - fy2025_cr) / NULLIF(fy2025_cr, 0) * 100, 2
    ) AS change_pct
FROM non_current_loans
WHERE particulars = 'Total non-current loans';
CREATE TABLE current_loans (
    particulars VARCHAR(255),
    fy2026_cr DECIMAL(15,2),
    fy2025_cr DECIMAL(15,2)
);
SELECT COUNT(*) AS total_records
FROM current_loans;
INSERT INTO current_loans
(particulars, fy2026_cr, fy2025_cr)
VALUES
('Loans to employees', 234, 249),
('Total current loans', 234, 249),
('Total loans', 240, 265);
SELECT COUNT(*) AS total_records
FROM current_loans;
SELECT
    'Current Loans' AS loan_type,
    234 AS FY2026_Cr,
    249 AS FY2025_Cr
UNION ALL
SELECT
    'Non-Current Loans',
    6,
    16
UNION ALL
SELECT
    'Total Loans',
    240,
    265;
    SELECT
    'Current Loans' AS loan_type,
    ROUND(234 / 240 * 100, 2) AS share_pct
UNION ALL
SELECT
    'Non-Current Loans',
    ROUND(6 / 240 * 100, 2);
    SELECT
    'Total Investments' AS category,
    21880 AS FY2026_Cr,
    23541 AS FY2025_Cr
UNION ALL
SELECT
    'Total Loans',
    240,
    265;
    SELECT
    ROUND(21880 / 240, 2) AS FY2026_Investment_to_Loan_Ratio,
    ROUND(23541 / 265, 2) AS FY2025_Investment_to_Loan_Ratio;