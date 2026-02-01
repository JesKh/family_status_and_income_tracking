USE `mis_analytics`;

-- Active beneficiaries by Block
SELECT block_name, COUNT(*) AS active_households
FROM beneficiaries
WHERE status = 'Active'
GROUP BY block_name;

-- Households that receive asset transfer
SELECT DISTINCT b.household_id, b.block_name
FROM beneficiaries b
JOIN household_interventions hi ON b.household_id = hi.household_id
JOIN interventions i ON hi.intervention_id = i.intervention_id
WHERE i.intervention_name = 'Asset Transfer';

-- Baseline vs latest income
SELECT b.household_id,
       MIN(i.monthly_income) AS baseline_income,
       MAX(i.monthly_income) AS latest_income,
       (MAX(i.monthly_income) - MIN(i.monthly_income)) AS income_change
FROM beneficiaries b
JOIN income_tracking i ON b.household_id = i.household_id
GROUP BY b.household_id;

-- Households crossing income threshold => Graduation readiness
SELECT household_id
FROM income_tracking
GROUP BY household_id
HAVING MAX(monthly_income) >= 4500;

-- Duplicate income entries same day
SELECT household_id, recorded_date, COUNT(*)
FROM income_tracking
GROUP BY household_id, recorded_date
HAVING COUNT(*) > 1;
