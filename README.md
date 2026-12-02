# Infosys Annual Report FY2025–26 – Financial Analytics

A financial data analytics project based on the Infosys Integrated Annual Report FY2025–26, using **MySQL, Python, Pandas and Plotly**.

## Project Overview

This project analyzes the investment and loan position of Infosys by comparing FY2026 with FY2025. SQL queries are used to explore financial data, while Python and Plotly are used to build an interactive financial dashboard.

## Project Objectives

- Analyze current and non-current investments.
- Compare FY2026 and FY2025 financial figures.
- Study quoted and unquoted investments.
- Analyze investment valuation methods.
- Examine current and non-current loans.
- Present financial insights through interactive visualizations.

## Tools & Technologies

| Tool | Purpose |
|---|---|
| MySQL Workbench 8.0 | Database creation and SQL analysis |
| Python | Data processing |
| Pandas | Data manipulation |
| Plotly | Interactive charts |
| Google Colab | Python development environment |
| HTML & CSS | Dashboard presentation |

## Database Tables

The project uses five core analytical tables:

1. `non_current_investments`
2. `current_investments`
3. `investment_classification`
4. `non_current_loans`
5. `current_loans`

## Key Financial Findings

### Investments

| Metric | FY2026 (₹ Cr) | FY2025 (₹ Cr) |
|---|---:|---:|
| Total Investments | 21,880 | 23,541 |
| Current Investments | 12,950 | 12,482 |
| Non-Current Investments | 8,930 | 11,059 |

- Total investments decreased by approximately 7.06%.
- Current investments represented 59.19% of FY2026 investments.
- Non-current investments represented 40.81%.

### Loans

| Metric | FY2026 (₹ Cr) | FY2025 (₹ Cr) |
|---|---:|---:|
| Total Loans | 240 | 265 |
| Current Loans | 234 | 249 |
| Non-Current Loans | 6 | 16 |

- Total loans decreased by 9.43%.
- Current loans represented 97.50% of FY2026 total loans.

### Investment Classification

- Quoted investments: ₹9,339 Cr.
- Unquoted investments: ₹12,541 Cr.
- FVOCI represented 85.24% of total investments in FY2026.
- Investment-to-loan ratio increased from 88.83x to 91.17x.

## Python Dashboard Features

The interactive HTML dashboard includes:

- Financial KPI cards
- Current vs Non-Current Investment Analysis
- Quoted vs Unquoted Investment Distribution
- Investment Valuation Method Analysis
- Loan Portfolio Comparison
- Current Investment Category Analysis
- Non-Current Investment Category Analysis
- Key Financial Insights

## Project Files

| File | Description |
|---|---|
| `Infosys_Annual_Report_FY2026_SQL_Analysis.sql` | SQL analysis queries |
| `Infosys_FY2026_Financial_Dashboard.html` | Interactive financial dashboard |
| `infosys-ar-26.pdf` | Source annual report |
| `README.md` | Project documentation |

## How to View the Dashboard

1. Open `Infosys_FY2026_Financial_Dashboard.html`.
2. Download the file using GitHub's download option.
3. Open it in a modern web browser.
4. An internet connection is required to load Plotly charts from its CDN.

## Key Learning Outcomes

- Financial data extraction and preparation
- Relational database analysis using MySQL
- SQL aggregations and financial comparisons
- Data manipulation using Pandas
- Interactive data visualization using Plotly
- Communicating financial insights through dashboards

## Data Source

Infosys Integrated Annual Report FY2025–26.

**Note:** This is an independent educational and portfolio project. It is not an official Infosys product or publication.

---

**Developed as a Data Analytics Portfolio Project**

Technologies: MySQL | Python | Pandas | Plotly | Google Colab
