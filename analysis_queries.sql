-- Energy Operations Analytics: example SQL queries
-- Dataset is fictional and intended for portfolio demonstration.

-- 1. Case volumes by status
SELECT Case_Status, COUNT(*) AS total_cases
FROM energy_operations
GROUP BY Case_Status
ORDER BY total_cases DESC;

-- 2. Billing issue mix
SELECT Billing_Issue, COUNT(*) AS cases
FROM energy_operations
GROUP BY Billing_Issue
ORDER BY cases DESC;

-- 3. Monthly case volumes
SELECT Month, COUNT(*) AS cases
FROM energy_operations
GROUP BY Month
ORDER BY MIN(Opened_Date);

-- 4. Average resolution time for resolved cases
SELECT AVG(Resolution_Days) AS avg_resolution_days
FROM energy_operations
WHERE Case_Status = 'Resolved';

-- 5. SLA performance for resolved cases
SELECT
  SUM(CASE WHEN SLA_Met = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*) AS sla_met_pct
FROM energy_operations
WHERE Case_Status = 'Resolved';

-- 6. Operational areas with the most billing exceptions
SELECT Service_Type, COUNT(*) AS billing_exception_cases
FROM energy_operations
WHERE Billing_Issue <> 'No Issue'
GROUP BY Service_Type
ORDER BY billing_exception_cases DESC;
