-- 1. Revenue by channel
SELECT channel, SUM(amount) revenue
FROM sales
WHERE YEAR(txn_time)=2021
GROUP BY channel;

-- 2. Top 10 customers
SELECT uid, SUM(amount) total_spent
FROM sales
WHERE YEAR(txn_time)=2021
GROUP BY uid
ORDER BY total_spent DESC
LIMIT 10;

-- 3. Monthly revenue, expense, profit
WITH rev AS (
    SELECT MONTH(txn_time) mth, SUM(amount) revenue
    FROM sales
    GROUP BY mth
),
exp AS (
    SELECT MONTH(exp_time) mth, SUM(amount) expense
    FROM clinic_expenses
    GROUP BY mth
)
SELECT r.mth,
       r.revenue,
       e.expense,
       (r.revenue - e.expense) profit,
       CASE WHEN (r.revenue - e.expense)>0 
            THEN 'profitable' 
            ELSE 'loss' END status
FROM rev r
JOIN exp e ON r.mth=e.mth;

-- 4. Most profitable clinic per city
WITH profit_data AS (
    SELECT c.city, s.cid,
           SUM(s.amount)-COALESCE(SUM(e.amount),0) profit
    FROM sales s
    JOIN clinics c ON s.cid=c.cid
    LEFT JOIN clinic_expenses e ON s.cid=e.cid
    GROUP BY c.city, s.cid
)
SELECT *
FROM (
    SELECT *,
           RANK() OVER(PARTITION BY city ORDER BY profit DESC) rnk
    FROM profit_data
) t
WHERE rnk=1;

-- 5. Second least profitable clinic per state
WITH profit_data AS (
    SELECT c.state, s.cid,
           SUM(s.amount)-COALESCE(SUM(e.amount),0) profit
    FROM sales s
    JOIN clinics c ON s.cid=c.cid
    LEFT JOIN clinic_expenses e ON s.cid=e.cid
    GROUP BY c.state, s.cid
)
SELECT *
FROM (
    SELECT *,
           DENSE_RANK() OVER(PARTITION BY state ORDER BY profit ASC) rnk
    FROM profit_data
) t
WHERE rnk=2;