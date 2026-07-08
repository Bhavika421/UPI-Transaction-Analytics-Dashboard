CREATE TABLE upi_monthly (
    month DATE,
    no_of_banks_live_on_upi INT,
    volume_in_mn FLOAT,
    value_in_cr FLOAT,
    year INT,
    month_number INT,
    month_name VARCHAR(20),
    quarter INT
);

SELECT *
FROM upi_monthly
LIMIT 10;

SELECT COUNT(*) AS total_records
FROM upi_monthly;

SELECT month_name, year, volume_in_mn
FROM upi_monthly
ORDER BY volume_in_mn DESC
LIMIT 1;

SELECT month_name, year, value_in_cr
FROM upi_monthly
ORDER BY value_in_cr DESC
LIMIT 1;

SELECT ROUND(AVG(volume_in_mn)::numeric, 2) AS avg_volume
FROM upi_monthly;

SELECT ROUND(AVG(value_in_cr)::numeric, 2) AS avg_value
FROM upi_monthly;

SELECT ROUND(SUM(volume_in_mn)::numeric,2) AS total_volume
FROM upi_monthly;

SELECT ROUND(SUM(value_in_cr)::numeric,2) AS total_value
FROM upi_monthly;

SELECT month_name, year, no_of_banks_live_on_upi
FROM upi_monthly
ORDER BY no_of_banks_live_on_upi DESC
LIMIT 1;

SELECT
    quarter,
    ROUND(AVG(value_in_cr)::numeric, 2) AS avg_value
FROM upi_monthly
GROUP BY quarter
ORDER BY quarter;
GROUP BY quarter

SELECT
    quarter,
    ROUND(AVG(volume_in_mn)::numeric, 2) AS avg_volume
FROM upi_monthly
GROUP BY quarter
ORDER BY quarter;


SELECT
    month_name,
    year,
    value_in_cr,
    RANK() OVER(ORDER BY value_in_cr DESC) AS ranking
FROM upi_monthly;

SELECT
    month,
    value_in_cr,
    LAG(value_in_cr) OVER(ORDER BY month) AS previous_month,
    value_in_cr -
    LAG(value_in_cr) OVER(ORDER BY month) AS growth
FROM upi_monthly;


SELECT
    month,
    value_in_cr,
    SUM(value_in_cr) OVER(ORDER BY month) AS running_total
FROM upi_monthly;


WITH growth AS (
    SELECT
        month,
        value_in_cr,
        value_in_cr - LAG(value_in_cr) OVER (ORDER BY month) AS growth
    FROM upi_monthly
)
SELECT *
FROM growth
WHERE growth IS NOT NULL
ORDER BY growth DESC
LIMIT 1;


SELECT
    month,
    value_in_cr,
    LAG(value_in_cr) OVER (ORDER BY month) AS previous_month,
    value_in_cr - LAG(value_in_cr) OVER (ORDER BY month) AS growth
FROM upi_monthly
ORDER BY month;


SELECT *
FROM upi_monthly
ORDER BY value_in_cr
LIMIT 1;