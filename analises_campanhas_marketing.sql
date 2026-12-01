```sql
-- ============================================================
-- PROJECT: Marketing Campaign Analysis and Customer Conversion
-- TOOL: PostgreSQL
-- DATASET: Bank Marketing - UCI Machine Learning Repository
--
-- OBJECTIVE:
-- Analyze factors associated with customer conversion
-- in a bank's direct marketing campaigns.
--
-- MAIN KPI:
-- Conversion rate = customers who accepted the offer /
--                    total contacts * 100
--
-- TABLE: campanhas_marketing
-- RECORDS: 41,188
-- ============================================================


-- ============================================================
-- 1. OVERALL CAMPAIGN INDICATORS
-- ============================================================

SELECT
    COUNT(*) AS total_records,
    COUNT(*) FILTER (WHERE y = 'yes') AS conversions,
    COUNT(*) FILTER (WHERE y = 'no') AS non_conversions,
    ROUND(
        COUNT(*) FILTER (WHERE y = 'yes') * 100.0 / COUNT(*),
        2
    ) AS conversion_rate
FROM campanhas_marketing;


-- ============================================================
-- 2. DATA QUALITY
-- ============================================================

-- 2.1 Check for missing values and unknown categories

SELECT
    COUNT(*) AS total_records,
    COUNT(*) FILTER (WHERE age IS NULL) AS missing_age,
    COUNT(*) FILTER (WHERE job = 'unknown') AS unknown_job,
    COUNT(*) FILTER (WHERE marital = 'unknown') AS unknown_marital_status,
    COUNT(*) FILTER (WHERE education = 'unknown') AS unknown_education,
    COUNT(*) FILTER (WHERE y IS NULL) AS missing_outcome
FROM campanhas_marketing;


-- 2.2 Check for duplicate records

SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT (
        age, job, marital, education, default_credit,
        housing, loan, contact, month, day_of_week,
        duration, campaign, pdays, previous, poutcome,
        emp_var_rate, cons_price_idx, cons_conf_idx,
        euribor3m, nr_employed, y
    )) AS unique_records
FROM campanhas_marketing;


-- ============================================================
-- 3. CUSTOMER PROFILE AND CONVERSION RATE
-- ============================================================

-- 3.1 Conversion rate by job

SELECT
    job AS job,
    COUNT(*) AS total_contacts,
    COUNT(*) FILTER (WHERE y = 'yes') AS conversions,
    ROUND(
        COUNT(*) FILTER (WHERE y = 'yes') * 100.0 / COUNT(*),
        2
    ) AS conversion_rate
FROM campanhas_marketing
GROUP BY job
ORDER BY conversion_rate DESC;


-- 3.2 Conversion rate by marital status

SELECT
    marital AS marital_status,
    COUNT(*) AS total_contacts,
    COUNT(*) FILTER (WHERE y = 'yes') AS conversions,
    ROUND(
        COUNT(*) FILTER (WHERE y = 'yes') * 100.0 / COUNT(*),
        2
    ) AS conversion_rate
FROM campanhas_marketing
GROUP BY marital
ORDER BY conversion_rate DESC;


-- 3.3 Conversion rate by education

SELECT
    education AS education,
    COUNT(*) AS total_contacts,
    COUNT(*) FILTER (WHERE y = 'yes') AS conversions,
    ROUND(
        COUNT(*) FILTER (WHERE y = 'yes') * 100.0 / COUNT(*),
        2
    ) AS conversion_rate
FROM campanhas_marketing
GROUP BY education
ORDER BY conversion_rate DESC;


-- 3.4 Conversion rate by age group

SELECT
    age_group,
    total_contacts,
    conversions,
    ROUND(
        conversions * 100.0 / total_contacts,
        2
    ) AS conversion_rate
FROM (
    SELECT
        CASE
            WHEN age <= 30 THEN 'Up to 30 years'
            WHEN age <= 45 THEN '31 to 45 years'
            WHEN age <= 60 THEN '46 to 60 years'
            ELSE 'Over 60 years'
        END AS age_group,
        COUNT(*) AS total_contacts,
        COUNT(*) FILTER (WHERE y = 'yes') AS conversions
    FROM campanhas_marketing
    GROUP BY 1
) AS result
ORDER BY
    CASE age_group
        WHEN 'Up to 30 years' THEN 1
        WHEN '31 to 45 years' THEN 2
        WHEN '46 to 60 years' THEN 3
        ELSE 4
    END;


-- ============================================================
-- 4. CONTACT AND CAMPAIGN CHARACTERISTICS
-- ============================================================

-- 4.1 Conversion rate by contact channel

SELECT
    contact AS contact_channel,
    COUNT(*) AS total_contacts,
    COUNT(*) FILTER (WHERE y = 'yes') AS conversions,
    ROUND(
        COUNT(*) FILTER (WHERE y = 'yes') * 100.0 / COUNT(*),
        2
    ) AS conversion_rate
FROM campanhas_marketing
GROUP BY contact
ORDER BY conversion_rate DESC;


-- 4.2 Conversion rate by month

SELECT
    month AS month,
    COUNT(*) AS total_contacts,
    COUNT(*) FILTER (WHERE y = 'yes') AS conversions,
    ROUND(
        COUNT(*) FILTER (WHERE y = 'yes') * 100.0 / COUNT(*),
        2
    ) AS conversion_rate
FROM campanhas_marketing
GROUP BY month
ORDER BY
    CASE month
        WHEN 'jan' THEN 1
        WHEN 'feb' THEN 2
        WHEN 'mar' THEN 3
        WHEN 'apr' THEN 4
        WHEN 'may' THEN 5
        WHEN 'jun' THEN 6
        WHEN 'jul' THEN 7
        WHEN 'aug' THEN 8
        WHEN 'sep' THEN 9
        WHEN 'oct' THEN 10
        WHEN 'nov' THEN 11
        WHEN 'dec' THEN 12
    END;


-- 4.3 Conversion rate by day of the week

SELECT
    day_of_week AS day_of_week,
    COUNT(*) AS total_contacts,
    COUNT(*) FILTER (WHERE y = 'yes') AS conversions,
    ROUND(
        COUNT(*) FILTER (WHERE y = 'yes') * 100.0 / COUNT(*),
        2
    ) AS conversion_rate
FROM campanhas_marketing
GROUP BY day_of_week
ORDER BY
    CASE day_of_week
        WHEN 'mon' THEN 1
        WHEN 'tue' THEN 2
        WHEN 'wed' THEN 3
        WHEN 'thu' THEN 4
        WHEN 'fri' THEN 5
    END;


-- 4.4 Conversion rate by number of contacts in the current campaign

SELECT
    contact_group,
    total_contacts,
    conversions,
    ROUND(
        conversions * 100.0 / total_contacts,
        2
    ) AS conversion_rate
FROM (
    SELECT
        CASE
            WHEN campaign = 1 THEN '1 contact'
            WHEN campaign = 2 THEN '2 contacts'
            WHEN campaign = 3 THEN '3 contacts'
            WHEN campaign = 4 THEN '4 contacts'
            ELSE '5 or more contacts'
        END AS contact_group,
        CASE
            WHEN campaign = 1 THEN 1
            WHEN campaign = 2 THEN 2
            WHEN campaign = 3 THEN 3
            WHEN campaign = 4 THEN 4
            ELSE 5
        END AS sort_order,
        COUNT(*) AS total_contacts,
        COUNT(*) FILTER (WHERE y = 'yes') AS conversions
    FROM campanhas_marketing
    GROUP BY 1, 2
) AS result
ORDER BY sort_order;


-- 4.5 Conversion rate by call duration

SELECT
    duration_group,
    total_contacts,
    conversions,
    ROUND(
        conversions * 100.0 / total_contacts,
        2
    ) AS conversion_rate
FROM (
    SELECT
        CASE
            WHEN duration <= 120 THEN 'Up to 2 minutes'
            WHEN duration <= 300 THEN '2 to 5 minutes'
            WHEN duration <= 600 THEN '5 to 10 minutes'
            ELSE 'Over 10 minutes'
        END AS duration_group,
        COUNT(*) AS total_contacts,
        COUNT(*) FILTER (WHERE y = 'yes') AS conversions
    FROM campanhas_marketing
    GROUP BY 1
) AS result
ORDER BY
    CASE duration_group
        WHEN 'Up to 2 minutes' THEN 1
        WHEN '2 to 5 minutes' THEN 2
        WHEN '5 to 10 minutes' THEN 3
        ELSE 4
    END;


-- ============================================================
-- 5. PREVIOUS CONTACT AND CAMPAIGN HISTORY
-- ============================================================

-- 5.1 Conversion rate by outcome of the previous campaign

SELECT
    poutcome AS previous_campaign_outcome,
    COUNT(*) AS total_contacts,
    COUNT(*) FILTER (WHERE y = 'yes') AS conversions,
    ROUND(
        COUNT(*) FILTER (WHERE y = 'yes') * 100.0 / COUNT(*),
        2
    ) AS conversion_rate
FROM campanhas_marketing
GROUP BY poutcome
ORDER BY conversion_rate DESC;


-- 5.2 Conversion rate by number of previous contacts

SELECT
    previous_contact_group,
    total_contacts,
    conversions,
    ROUND(
        conversions * 100.0 / total_contacts,
        2
    ) AS conversion_rate
FROM (
    SELECT
        CASE
            WHEN previous = 0 THEN 'No previous contacts'
            WHEN previous = 1 THEN '1 previous contact'
            WHEN previous = 2 THEN '2 previous contacts'
            WHEN previous = 3 THEN '3 previous contacts'
            ELSE '4 or more previous contacts'
        END AS previous_contact_group,
        CASE
            WHEN previous = 0 THEN 1
            WHEN previous = 1 THEN 2
            WHEN previous = 2 THEN 3
            WHEN previous = 3 THEN 4
            ELSE 5
        END AS sort_order,
        COUNT(*) AS total_contacts,
        COUNT(*) FILTER (WHERE y = 'yes') AS conversions
    FROM campanhas_marketing
    GROUP BY 1, 2
) AS result
ORDER BY sort_order;


-- 5.3 Conversion rate by days since the last contact

SELECT
    last_contact_period,
    total_contacts,
    conversions,
    ROUND(
        conversions * 100.0 / total_contacts,
        2
    ) AS conversion_rate
FROM (
    SELECT
        CASE
            WHEN pdays = 999 THEN 'Never contacted'
            WHEN pdays <= 30 THEN 'Up to 30 days'
            WHEN pdays <= 180 THEN '31 to 180 days'
            ELSE 'Over 180 days'
        END AS last_contact_period,
        COUNT(*) AS total_contacts,
        COUNT(*) FILTER (WHERE y = 'yes') AS conversions
    FROM campanhas_marketing
    GROUP BY 1
) AS result
ORDER BY
    CASE last_contact_period
        WHEN 'Never contacted' THEN 1
        WHEN 'Up to 30 days' THEN 2
        WHEN '31 to 180 days' THEN 3
        ELSE 4
    END;


-- ============================================================
-- 6. CUSTOMERS' FINANCIAL CHARACTERISTICS
-- ============================================================

-- 6.1 Conversion rate by housing loan status

SELECT
    housing AS housing_loan,
    COUNT(*) AS total_contacts,
    COUNT(*) FILTER (WHERE y = 'yes') AS conversions,
    ROUND(
        COUNT(*) FILTER (WHERE y = 'yes') * 100.0 / COUNT(*),
        2
    ) AS conversion_rate
FROM campanhas_marketing
GROUP BY housing
ORDER BY conversion_rate DESC;


-- 6.2 Conversion rate by personal loan status

SELECT
    loan AS personal_loan,
    COUNT(*) AS total_contacts,
    COUNT(*) FILTER (WHERE y = 'yes') AS conversions,
    ROUND(
        COUNT(*) FILTER (WHERE y = 'yes') * 100.0 / COUNT(*),
        2
    ) AS conversion_rate
FROM campanhas_marketing
GROUP BY loan
ORDER BY conversion_rate DESC;


-- 6.3 Conversion rate by credit default status

SELECT
    default_credit AS credit_default_status,
    COUNT(*) AS total_contacts,
    COUNT(*) FILTER (WHERE y = 'yes') AS conversions,
    ROUND(
        COUNT(*) FILTER (WHERE y = 'yes') * 100.0 / COUNT(*),
        2
    ) AS conversion_rate
FROM campanhas_marketing
GROUP BY default_credit
ORDER BY conversion_rate DESC;


-- ============================================================
-- 7. ECONOMIC INDICATORS AND CONVERSION RATE
-- ============================================================

-- 7.1 Conversion rate by employment variation rate

SELECT
    emp_var_rate AS employment_variation_rate,
    COUNT(*) AS total_contacts,
    COUNT(*) FILTER (WHERE y = 'yes') AS conversions,
    ROUND(
        COUNT(*) FILTER (WHERE y = 'yes') * 100.0 / COUNT(*),
        2
    ) AS conversion_rate
FROM campanhas_marketing
GROUP BY emp_var_rate
ORDER BY emp_var_rate;


-- 7.2 Conversion rate by consumer price index

SELECT
    cons_price_idx AS consumer_price_index,
    COUNT(*) AS total_contacts,
    COUNT(*) FILTER (WHERE y = 'yes') AS conversions,
    ROUND(
        COUNT(*) FILTER (WHERE y = 'yes') * 100.0 / COUNT(*),
        2
    ) AS conversion_rate
FROM campanhas_marketing
GROUP BY cons_price_idx
ORDER BY cons_price_idx;


-- 7.3 Conversion rate by consumer confidence index

SELECT
    cons_conf_idx AS consumer_confidence_index,
    COUNT(*) AS total_contacts,
    COUNT(*) FILTER (WHERE y = 'yes') AS conversions,
    ROUND(
        COUNT(*) FILTER (WHERE y = 'yes') * 100.0 / COUNT(*),
        2
    ) AS conversion_rate
FROM campanhas_marketing
GROUP BY cons_conf_idx
ORDER BY cons_conf_idx;


-- 7.4 Conversion rate by Euribor interest rate range

SELECT
    euribor_group,
    total_contacts,
    conversions,
    ROUND(
        conversions * 100.0 / total_contacts,
        2
    ) AS conversion_rate
FROM (
    SELECT
        CASE
            WHEN euribor3m <= 1.0 THEN 'Up to 1.0'
            WHEN euribor3m <= 2.0 THEN 'Above 1.0 up to 2.0'
            WHEN euribor3m <= 3.0 THEN 'Above 2.0 up to 3.0'
            WHEN euribor3m <= 4.0 THEN 'Above 3.0 up to 4.0'
            ELSE 'Above 4.0'
        END AS euribor_group,
        CASE
            WHEN euribor3m <= 1.0 THEN 1
            WHEN euribor3m <= 2.0 THEN 2
            WHEN euribor3m <= 3.0 THEN 3
            WHEN euribor3m <= 4.0 THEN 4
            ELSE 5
        END AS sort_order,
        COUNT(*) AS total_contacts,
        COUNT(*) FILTER (WHERE y = 'yes') AS conversions
    FROM campanhas_marketing
    GROUP BY 1, 2
) AS result
ORDER BY sort_order;


-- 7.5 Conversion rate by number of employees

SELECT
    nr_employed AS number_of_employees,
    COUNT(*) AS total_contacts,
    COUNT(*) FILTER (WHERE y = 'yes') AS conversions,
    ROUND(
        COUNT(*) FILTER (WHERE y = 'yes') * 100.0 / COUNT(*),
        2
    ) AS conversion_rate
FROM campanhas_marketing
GROUP BY nr_employed
ORDER BY nr_employed;
```
