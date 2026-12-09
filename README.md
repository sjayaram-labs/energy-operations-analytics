# Energy Operations Analytics

A portfolio project demonstrating operational analysis using a **fictional energy-service dataset**. It explores case volumes, billing issue patterns, backlog, resolution performance and service-level adherence.

> **Data integrity note:** All 600 records are synthetic and were generated for this portfolio. They are not British Gas data and do not represent actual company performance.

## Business questions
1. What is the distribution of resolved, open and escalated cases?
2. Which billing issue categories occur most frequently?
3. How does case demand vary by month?
4. What proportion of resolved cases meet the illustrative SLA target?
5. Where could operational teams investigate process friction?

## Files
- `energy_operations_fictional_dataset.csv` — 600 synthetic case records.
- `energy_operations_analysis.xlsx` — Excel workbook with raw data, KPI summary and charts.
- `analysis_queries.sql` — example SQL queries for operational analysis.

## Illustrative headline findings
- Total cases analysed: **600**
- Resolved cases: **456** (76.0%)
- Open cases: **97**
- Escalated cases: **47**
- Cases with a billing issue other than "No Issue": **85.2%**
- SLA attainment among resolved cases: **75.0%**
- Average resolution time among resolved cases: **4.3 days**

These are descriptive results from synthetic data, not measured business outcomes.

## Suggested interpretation
Use the issue breakdown and monthly trend to identify where further investigation may be useful. For example, compare issue type with service type, priority, customer contacts and resolution duration before proposing a process change. Avoid assuming that correlation establishes the cause of delays.

## KPI definitions
- **Billing issue rate:** records where `Billing_Issue` is not `No Issue`, divided by all cases.
- **SLA attainment:** resolved cases marked `SLA_Met = Yes`, divided by all resolved cases.
- **Average resolution time:** mean `Resolution_Days` for resolved cases only.
- **Open backlog:** cases whose status is `Open`. Escalated cases are reported separately.

## Tools
Microsoft Excel, SQL (starter queries), and Power BI (optional next visualisation).

## Next improvements
- Build a Power BI report from the CSV.
- Add a root-cause analysis by issue type and service.
- Compare resolution performance by priority and region.
- Document recommendations with estimated impact only when supported by analysis.

## Author
Subhash Jayaram
