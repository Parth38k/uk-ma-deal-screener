# UK M&A Deal Screener — SQL Portfolio Project

A SQL-based deal screening and analysis tool built on a database of 115 UK M&A transactions (2021–2025) across 6 sectors. Designed to demonstrate how a valuation or transaction advisory analyst would query deal data for client pitches, comparable transaction analysis, and market research.

## What This Project Does

This project simulates the kind of SQL work performed daily by analysts at valuation firms (Kroll, FTI Consulting, Houlihan Lokey), Big 4 transaction advisory teams (PwC Deals, EY SaT, KPMG Deal Advisory), and investment banks — screening deals, pulling comparable transactions, benchmarking multiples, and building league tables.

## Database Schema

| Column | Description | Example |
|--------|-------------|---------|
| `deal_id` | Unique deal identifier | 1 |
| `target_company` | Name of acquired company | CloudVault Technologies |
| `target_sector` | Sector classification | Technology |
| `target_subsector` | Subsector classification | SaaS |
| `acquirer` | Acquiring entity | Blackstone |
| `acquirer_type` | Financial Buyer / Strategic Buyer | Financial Buyer |
| `deal_date` | Date of transaction | 2024-06-03 |
| `deal_type` | Acquisition, LBO, MBO, etc. | Leveraged Buyout |
| `enterprise_value_mm` | Enterprise value (£M) | 5702.4 |
| `equity_value_mm` | Equity value (£M) | 4891.2 |
| `revenue_mm` | Target revenue (£M) | 214.4 |
| `ebitda_mm` | Target EBITDA (£M) | 82.1 |
| `ev_revenue` | EV / Revenue multiple | 26.6x |
| `ev_ebitda` | EV / EBITDA multiple | 69.5x |
| `stake_acquired` | Percentage acquired | 100.0 |
| `target_city` | Target HQ city | London |
| `advisor_sell_side` | Sell-side financial advisor | Rothschild & Co |
| `advisor_buy_side` | Buy-side financial advisor | Goldman Sachs |
| `payment_method` | Cash, Shares, Debt Financed, etc. | Cash |
| `deal_status` | Completed, Announced, Pending | Completed |
| `target_arr_mm` | Annual recurring revenue — tech only (£M) | 180.2 |
| `target_employees` | Number of employees | 850 |
| `target_stage` | Growth, Mature, Pre-IPO, etc. | Growth |

## Queries Included

The project contains 12 analyst-level queries, each with business context explaining when and why you'd run it:

| # | Query | Analyst Use Case |
|---|-------|-----------------|
| 1 | Sector overview — deal count and total EV by sector | Market sizing for MD briefing |
| 2 | Fintech comparable transaction screen | 409A / EMI valuation benchmarking |
| 3 | Most active acquirers league table | Buyer universe analysis |
| 4 | Technology subsector multiples benchmark | SaaS client valuation range |
| 5 | Sell-side advisor league table | Competitive intelligence |
| 6 | Financial buyer vs strategic buyer comparison | Sell-side pitch strategy |
| 7 | Top UK M&A hubs by city | Regional market analysis |
| 8 | Premium deal screen (EV/EBITDA > 20x) | Outlier and overpayment analysis |
| 9 | Year-over-year M&A trend analysis | Market commentary for pitch books |
| 10 | Full deal screen — Tech, 100% stake, £1B+ | Pitch book appendix |
| 11 | Payment method impact on multiples | Deal structuring advice |
| 12 | Peer comp table — Cybersecurity + AI/ML | Client pitch comparable transactions |

## Key Findings

- **Technology dominates UK M&A** — £76B in total completed deal value, more than double any other sector.
- **Strategic buyers pay higher multiples** — 42.7x average EV/EBITDA vs 30.1x for financial buyers, reflecting synergy-driven pricing.
- **AI/ML commands the highest revenue multiples** — 23.9x average EV/Revenue, followed by SaaS at 17.6x.
- **EV/EBITDA multiples are expanding** — from 20.9x in 2021 to 49.1x in 2025, suggesting a competitive buyer market.
- **Share-based deals carry higher multiples** — 72.3x average EV/EBITDA vs 18.8x for cash-and-shares structures.

## How to Use

1. Download `uk_ma_deals.db` and `uk_ma_deal_screener.sql`
2. Open the database in [DB Browser for SQLite](https://sqlitebrowser.org/) or any SQLite client
3. Run queries from the `.sql` file in the Execute SQL tab
4. Modify filters (sector, date range, EV range) to screen for different deal profiles

## Tools & Skills Demonstrated

- **SQL**: SELECT, WHERE, AND, IN, GROUP BY, ORDER BY, LIMIT, BETWEEN, aggregate functions (COUNT, SUM, AVG, MIN, MAX), date functions (strftime)
- **Finance**: Comparable transaction analysis, valuation multiples (EV/Revenue, EV/EBITDA, P/E), deal screening, league tables, buyer analysis
- **Domain Knowledge**: UK M&A market, financial vs strategic buyers, payment structures, advisor landscape

## About

Built by [Parth Kabrawala](https://linkedin.com/in/parthk38) — MSc Investments candidate at the University of Birmingham | CFA Level II | Valuation & Financial Modelling
