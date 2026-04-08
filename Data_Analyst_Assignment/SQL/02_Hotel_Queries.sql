-- 1. Last booked room per user
SELECT b.user_id, b.room_no
FROM bookings b
WHERE b.booking_date = (
    SELECT MAX(bx.booking_date)
    FROM bookings bx
    WHERE bx.user_id = b.user_id
);

-- 2. Total bill for Nov 2021
SELECT bd.booking_id,
       SUM(i.item_rate * bd.qty) AS total_amt
FROM booking_data bd
JOIN items i ON bd.item_code = i.item_id
WHERE MONTH(bd.bill_date)=11 AND YEAR(bd.bill_date)=2021
GROUP BY bd.booking_id;

-- 3. Bills > 1000 in Oct
SELECT bd.bill_id,
       SUM(i.item_rate * bd.qty) AS total_bill
FROM booking_data bd
JOIN items i ON bd.item_code = i.item_id
WHERE MONTH(bd.bill_date)=10 AND YEAR(bd.bill_date)=2021
GROUP BY bd.bill_id
HAVING total_bill > 1000;

-- 4. Most & least ordered items
WITH item_calc AS (
    SELECT MONTH(bill_date) AS mth,
           item_code,
           SUM(qty) AS total_qty
    FROM booking_data
    WHERE YEAR(bill_date)=2021
    GROUP BY mth, item_code
)
SELECT *
FROM (
    SELECT *,
           RANK() OVER (PARTITION BY mth ORDER BY total_qty DESC) r1,
           RANK() OVER (PARTITION BY mth ORDER BY total_qty ASC) r2
    FROM item_calc
) t
WHERE r1=1 OR r2=1;

-- 5. Second highest billing customer
WITH bill_summary AS (
    SELECT MONTH(bd.bill_date) mth,
           b.user_id,
           SUM(i.item_rate * bd.qty) total_amt
    FROM booking_data bd
    JOIN items i ON bd.item_code=i.item_id
    JOIN bookings b ON bd.booking_id=b.booking_id
    GROUP BY mth, b.user_id
)
SELECT *
FROM (
    SELECT *,
           DENSE_RANK() OVER(PARTITION BY mth ORDER BY total_amt DESC) rnk
    FROM bill_summary
) t
WHERE rnk=2;