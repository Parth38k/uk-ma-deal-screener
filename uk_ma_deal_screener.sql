-- ============================================================
-- UK M&A Deal Screener — SQL Portfolio Project
-- Author: Parth Kabrawala
-- Date: March 2026
-- Database: uk_ma_deals.db (115 UK M&A transactions, 2021-2025)
-- Tools: SQLite, DB Browser for SQLite
-- ============================================================
-- This project demonstrates SQL skills applied to real-world
-- M&A transaction analysis — the kind of queries a valuation
-- analyst at Kroll, FTI Consulting, or a Big 4 transaction
-- advisory team would run daily.
-- ============================================================


-- ============================================================
-- QUERY 1: Sector Overview
-- Business Context: MD requests a quick market overview —
-- how many completed deals in each sector and total deal value.
-- Use Case: Market sizing, sector prioritisation for coverage.
-- ============================================================

SELECT target_sector,
       COUNT(*) AS deal_count,
       SUM(enterprise_value_mm) AS total_ev
FROM deals
WHERE deal_status = 'Completed'
GROUP BY target_sector
ORDER BY total_ev DESC;


-- ============================================================
-- QUERY 2: Comparable Transaction Screen (Fintech)
-- Business Context: Client is a Series B fintech with £8M ARR.
-- Pull comparable transactions to benchmark valuation multiples.
-- Use Case: 409A/EMI valuation, pitch book appendix.
-- ============================================================

SELECT target_company,
       deal_date,
       enterprise_value_mm,
       revenue_mm,
       ev_revenue
FROM deals
WHERE target_subsector = 'Fintech'
AND enterprise_value_mm BETWEEN 500 AND 3000
AND deal_date >= '2022-01-01'
ORDER BY deal_date DESC;


-- ============================================================
-- QUERY 3: Most Active Acquirers (League Table)
-- Business Context: VP wants to know which acquirers are most
-- active in UK M&A and what multiples they're paying.
-- Use Case: Buyer universe analysis, target marketing.
-- ============================================================

SELECT acquirer,
       COUNT(*) AS deal_count,
       AVG(ev_ebitda) AS average_ev_ebitda,
       acquirer_type
FROM deals
WHERE deal_status = 'Completed'
GROUP BY acquirer, acquirer_type
ORDER BY deal_count DESC
LIMIT 10;


-- ============================================================
-- QUERY 4: Technology Subsector Multiples Benchmark
-- Business Context: Benchmarking a SaaS client — need average,
-- min, and max EV/Revenue multiples across tech subsectors.
-- Use Case: Valuation range analysis, fairness opinions.
-- ============================================================

SELECT target_subsector,
       COUNT(*) AS deal_count,
       AVG(ev_revenue) AS avg_ev_revenue,
       MIN(ev_revenue) AS min_ev_revenue,
       MAX(ev_revenue) AS max_ev_revenue
FROM deals
WHERE deal_status = 'Completed'
AND target_sector = 'Technology'
GROUP BY target_subsector
ORDER BY avg_ev_revenue DESC;


-- ============================================================
-- QUERY 5: Sell-Side Advisor League Table
-- Business Context: Director wants to identify which advisors
-- are winning the most sell-side mandates and average deal size.
-- Use Case: Competitive intelligence, advisor selection.
-- ============================================================

SELECT advisor_sell_side,
       COUNT(*) AS number_deals,
       AVG(enterprise_value_mm) AS avg_deal_size
FROM deals
WHERE deal_status = 'Completed'
GROUP BY advisor_sell_side
ORDER BY number_deals DESC
LIMIT 10;


-- ============================================================
-- QUERY 6: Financial Buyer vs Strategic Buyer Analysis
-- Business Context: Compare PE firms vs corporates — who pays
-- higher multiples and what's the average deal size?
-- Use Case: Buyer positioning, sell-side pitch strategy.
-- ============================================================

SELECT acquirer_type,
       COUNT(*) AS deal_count,
       AVG(ev_ebitda) AS avg_ev_ebitda,
       AVG(ev_revenue) AS avg_ev_revenue,
       AVG(enterprise_value_mm) AS avg_deal_size
FROM deals
WHERE deal_status = 'Completed'
GROUP BY acquirer_type;


-- ============================================================
-- QUERY 7: Top M&A Hubs by City
-- Business Context: Identify which UK cities have the most
-- active M&A markets and largest average deal sizes.
-- Use Case: Regional market analysis, office coverage strategy.
-- ============================================================

SELECT target_city AS Cities,
       COUNT(*) AS deal_count,
       AVG(enterprise_value_mm) AS avg_deal_size
FROM deals
WHERE deal_status = 'Completed'
GROUP BY target_city
ORDER BY deal_count DESC
LIMIT 5;


-- ============================================================
-- QUERY 8: Premium Deal Screen (EV/EBITDA > 20x)
-- Business Context: MD wants to identify deals where acquirers
-- paid above-market multiples — potential overpayment analysis.
-- Use Case: Valuation benchmarking, outlier identification.
-- ============================================================

SELECT target_company,
       acquirer,
       target_sector,
       ev_ebitda,
       deal_date,
       enterprise_value_mm
FROM deals
WHERE ev_ebitda >= 20
ORDER BY ev_ebitda DESC;


-- ============================================================
-- QUERY 9: Year-over-Year M&A Trend Analysis
-- Business Context: Track annual deal volume, total value, and
-- average multiples to identify market trends and cycles.
-- Use Case: Market commentary, pitch book macro section.
-- ============================================================

SELECT strftime('%Y', deal_date) AS Year,
       COUNT(*) AS numberDeals,
       SUM(enterprise_value_mm) AS total_deal_value,
       AVG(ev_ebitda) AS average_evebitda
FROM deals
WHERE deal_status = 'Completed'
GROUP BY Year
ORDER BY Year;


-- ============================================================
-- QUERY 10: Full Deal Screen (Technology, 100% Stake, £1B+ EV)
-- Business Context: Pitch book appendix — all large completed
-- technology acquisitions with full details for client review.
-- Use Case: Comparable transactions page in pitch books.
-- ============================================================

SELECT strftime('%Y', deal_date) AS Year,
       target_company,
       target_subsector,
       acquirer,
       acquirer_type,
       deal_date,
       enterprise_value_mm,
       ev_revenue,
       ev_ebitda,
       advisor_sell_side
FROM deals
WHERE deal_date >= '2023-01-01'
AND stake_acquired = 100.0
AND deal_status = 'Completed'
AND enterprise_value_mm >= 1000
ORDER BY enterprise_value_mm DESC;


-- ============================================================
-- QUERY 11: Payment Method Impact on Multiples
-- Business Context: Analyse how deal structure affects pricing.
-- Do share-based deals command higher multiples than cash deals?
-- Use Case: Deal structuring advice, negotiation strategy.
-- ============================================================

SELECT payment_method,
       COUNT(*) AS deal_count,
       AVG(ev_ebitda) AS avg_ev_ebitda,
       AVG(enterprise_value_mm) AS avg_deal_size
FROM deals
WHERE deal_status = 'Completed'
AND enterprise_value_mm >= 500
GROUP BY payment_method
ORDER BY avg_deal_size DESC;


-- ============================================================
-- QUERY 12: Peer Comp Table (Cybersecurity + AI/ML)
-- Business Context: Client is a Cybersecurity company. Pull
-- completed deals in Cybersecurity and AI/ML as peer comps
-- for the appendix of a valuation pitch book.
-- Use Case: Comparable transactions analysis, client pitch.
-- ============================================================

SELECT target_subsector,
       target_company,
       acquirer,
       deal_date,
       enterprise_value_mm,
       revenue_mm,
       ev_revenue,
       ev_ebitda,
       payment_method
FROM deals
WHERE target_subsector IN ('Cybersecurity', 'AI/ML')
AND deal_status = 'Completed'
ORDER BY deal_date DESC;
