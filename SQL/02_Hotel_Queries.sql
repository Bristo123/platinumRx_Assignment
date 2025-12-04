-- 02_Hotel_Queries.sql
-- Solutions for Part A (Questions 1-5)

-- 1. For every user in the system, get the user_id and last booked room_no
SELECT 
    u.user_id,
    (
        SELECT b.room_no
        FROM bookings b
        WHERE b.user_id = u.user_id
        ORDER BY b.booking_date DESC
        LIMIT 1
    ) AS last_booked_room
FROM users u
ORDER BY u.user_id;

-- 2. Get booking_id and total billing amount of every booking created in November, 2021
SELECT 
    bc.booking_id,
    SUM(i.item_rate * bc.item_quantity) AS total_billing_amount
FROM booking_commercials bc
JOIN items i ON bc.item_id = i.item_id
WHERE bc.bill_date >= '2021-11-01'::date
  AND bc.bill_date <  '2021-12-01'::date
GROUP BY bc.booking_id
ORDER BY bc.booking_id;

-- 3. Get bill_id and bill amount of all the bills raised in October, 2021 having bill amount >1000
SELECT 
    bc.bill_id,
    SUM(i.item_rate * bc.item_quantity) AS bill_amount
FROM booking_commercials bc
JOIN items i ON bc.item_id = i.item_id
WHERE bc.bill_date >= '2021-10-01'::date
  AND bc.bill_date <  '2021-11-01'::date
GROUP BY bc.bill_id
HAVING SUM(i.item_rate * bc.item_quantity) > 1000;

-- 4. Determine the most ordered and least ordered item of each month of year 2021
WITH monthly AS (
    SELECT 
        DATE_TRUNC('month', bc.bill_date) AS month,
        bc.item_id,
        SUM(bc.item_quantity) AS total_qty
    FROM booking_commercials bc
    WHERE EXTRACT(YEAR FROM bc.bill_date) = 2021
    GROUP BY month, bc.item_id
),
ranked AS (
    SELECT 
        month,
        item_id,
        total_qty,
        RANK() OVER (PARTITION BY month ORDER BY total_qty DESC) AS most_rank,
        RANK() OVER (PARTITION BY month ORDER BY total_qty ASC) AS least_rank
    FROM monthly
)
SELECT month, item_id AS most_ordered_item, total_qty
FROM ranked
WHERE most_rank = 1
ORDER BY month
UNION ALL
SELECT month, item_id AS least_ordered_item, total_qty
FROM ranked
WHERE least_rank = 1
ORDER BY month;

-- 5. Find the customers with the second highest bill value of each month of year 2021
WITH bills AS (
    SELECT 
        DATE_TRUNC('month', bc.bill_date) AS month,
        b.user_id,
        SUM(i.item_rate * bc.item_quantity) AS bill_value
    FROM booking_commercials bc
    JOIN bookings b ON bc.booking_id = b.booking_id
    JOIN items i ON bc.item_id = i.item_id
    WHERE EXTRACT(YEAR FROM bc.bill_date) = 2021
    GROUP BY month, b.user_id
),
ranked AS (
    SELECT 
        month,
        user_id,
        bill_value,
        DENSE_RANK() OVER (PARTITION BY month ORDER BY bill_value DESC) AS rnk
    FROM bills
)
SELECT month, user_id, bill_value
FROM ranked
WHERE rnk = 2
ORDER BY month;
