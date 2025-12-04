-- 04_Clinic_Queries.sql
-- Solutions for Part B (Questions 1-5)

-- 1. Find the revenue we got from each sales channel in a given year (parameterize year)
SELECT sales_channel, SUM(amount) AS total_revenue
FROM clinic_sales
WHERE EXTRACT(YEAR FROM datetime) = 2021
GROUP BY sales_channel
ORDER BY total_revenue DESC;

-- 2. Top 10 most valuable customers for a given year
SELECT uid, SUM(amount) AS total_spent
FROM clinic_sales
WHERE EXTRACT(YEAR FROM datetime) = 2021
GROUP BY uid
ORDER BY total_spent DESC
LIMIT 10;

-- 3. Month wise revenue, expense, profit, status (profitable / not-profitable) for a given year
WITH rev AS (
    SELECT DATE_TRUNC('month', datetime) AS month, SUM(amount) AS revenue
    FROM clinic_sales
    WHERE EXTRACT(YEAR FROM datetime)=2021
    GROUP BY month
),
exp AS (
    SELECT DATE_TRUNC('month', datetime) AS month, SUM(amount) AS expense
    FROM expenses
    WHERE EXTRACT(YEAR FROM datetime)=2021
    GROUP BY month
)
SELECT r.month, COALESCE(r.revenue,0) AS revenue, COALESCE(e.expense,0) AS expense,
       COALESCE(r.revenue,0) - COALESCE(e.expense,0) AS profit,
       CASE WHEN COALESCE(r.revenue,0) - COALESCE(e.expense,0) > 0 THEN 'profitable' ELSE 'not-profitable' END AS status
FROM rev r
FULL OUTER JOIN exp e ON r.month = e.month
ORDER BY r.month;

-- 4. For each city find the most profitable clinic for a given month
WITH profits AS (
    SELECT c.city, cs.cid, DATE_TRUNC('month', cs.datetime) AS month,
           SUM(cs.amount) - COALESCE(SUM(e.amount),0) AS profit
    FROM clinic_sales cs
    JOIN clinics c ON c.cid = cs.cid
    LEFT JOIN expenses e ON e.cid = cs.cid AND DATE_TRUNC('month', e.datetime) = DATE_TRUNC('month', cs.datetime)
    WHERE DATE_TRUNC('month', cs.datetime) = '2021-09-01'
    GROUP BY c.city, cs.cid, month
),
ranked AS (
    SELECT city, cid, profit, RANK() OVER (PARTITION BY city ORDER BY profit DESC) AS rnk
    FROM profits
)
SELECT city, cid, profit
FROM ranked WHERE rnk = 1
ORDER BY city;

-- 5. For each state find the second least profitable clinic for a given month
WITH profits AS (
    SELECT c.state, cs.cid, DATE_TRUNC('month', cs.datetime) AS month,
           SUM(cs.amount) - COALESCE(SUM(e.amount),0) AS profit
    FROM clinic_sales cs
    JOIN clinics c ON c.cid = cs.cid
    LEFT JOIN expenses e ON e.cid = cs.cid AND DATE_TRUNC('month', e.datetime) = DATE_TRUNC('month', cs.datetime)
    WHERE DATE_TRUNC('month', cs.datetime) = '2021-09-01'
    GROUP BY c.state, cs.cid, month
),
ranked AS (
    SELECT state, cid, profit, DENSE_RANK() OVER (PARTITION BY state ORDER BY profit ASC) AS rnk
    FROM profits
)
SELECT state, cid, profit
FROM ranked WHERE rnk = 2
ORDER BY state;
