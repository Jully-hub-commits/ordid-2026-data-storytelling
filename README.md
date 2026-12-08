ORDID 2026 — Multi-Source Data Cleaning, Quality Audit & Data Storytelling
Portfolio Case Study  |  Jully-Arcelle DONFACK — Junior Data Analyst
1. Context & Objective
This project consolidates and audits 10 monthly activity tracking files (January–October 2026) from ORDID (Cameroon) to produce reliable partner KPIs, demographic disaggregation, and actionable reporting recommendations.
2. Tools & Stack
Data Cleaning & Consolidation: Python (Pandas), Google Sheets / Microsoft Excel
Querying & Analysis: SQL (Google BigQuery)
Visualization: Matplotlib / Excel Charts
3. Key Findings
Total Reach: 18,975 beneficiaries reached across 129 logged activities (Jan–Oct 2026).
Peak & Low Months: Peak in August (6,243) and May (3,224); lowest reach in April (267) and February (366).
Demographic Disaggregation: 8,664 women (45.7%), 7,933 men (41.8%), 777 girls (4.1%), 559 boys (2.9%), and 6 persons with disabilities (PVH).
Channel Trade-off (Digital vs. Field): Online / Digital represents 69.7% of total reach (13,234 people across 37 activities), while In-Person / Field accounts for 71.3% of activities (92 activities reaching 5,741 people) and drives stronger youth engagement (637 girls and 444 boys).
4. Data Quality Audit
60 anomalies were identified and documented in ORDID_2026_Audit_Anomalies.csv:
16 mismatches between reported totals and demographic sums (Men + Women + Girls + Boys)
13 raw summary rows mixed into activity logs
11 missing activity titles & 11 missing dates
8 missing total reach values & 1 blank row
5. Recommendations
1. Standardize the monthly schema: Lock consistent column names across all months.
2. Separate summary rows from daily logs: Prevent aggregation errors during exports.
3. Validate totals before reporting: Ensure Total = Men + Women + Girls + Boys.
6. Repository Structure
ORDID_2026_Nettoye_Master.csv — Cleaned & standardized dataset (129 activities)
ORDID_2026_Audit_Anomalies.csv — Data quality audit log (60 anomalies)
ordid_2026_queries.sql — Google BigQuery SQL queries
ordid_2026_analyse_portfolio.png — Summary visualization
