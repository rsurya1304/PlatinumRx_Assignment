
USE assignment_db;

-- Q1: Last booked room per user
SELECT b.user_id, b.room_no
FROM bookings b
JOIN (
    SELECT user_id, MAX(booking_date) AS last_booking
    FROM bookings
    GROUP BY user_id
) t
ON b.user_id = t.user_id AND b.booking_date = t.last_booking;

-- Q2: Total billing in November 2021
SELECT 
    b.booking_id,
    SUM(bc.item_quantity * i.item_rate) AS total_amount
FROM bookings b
JOIN booking_commercials bc ON b.booking_id = bc.booking_id
JOIN items i ON bc.item_id = i.item_id
WHERE MONTH(b.booking_date) = 11 AND YEAR(b.booking_date) = 2021
GROUP BY b.booking_id;

-- Q3: Bills > 1000 in October
SELECT 
    bc.bill_id,
    SUM(bc.item_quantity * i.item_rate) AS bill_amount
FROM booking_commercials bc
JOIN items i ON bc.item_id = i.item_id
WHERE MONTH(bc.bill_date) = 10 AND YEAR(bc.bill_date) = 2021
GROUP BY bc.bill_id
HAVING bill_amount > 1000;

-- Q4: Most & least ordered items
WITH item_counts AS (
    SELECT 
        MONTH(bill_date) AS month,
        item_id,
        SUM(item_quantity) AS total_qty
    FROM booking_commercials
    GROUP BY MONTH(bill_date), item_id
)
SELECT * FROM item_counts;

-- Q5: Second highest bill per month
WITH bill_data AS (
    SELECT 
        MONTH(bill_date) AS month,
        bill_id,
        SUM(item_quantity * item_rate) AS total_bill
    FROM booking_commercials bc
    JOIN items i ON bc.item_id = i.item_id
    GROUP BY MONTH(bill_date), bill_id
),
ranked AS (
    SELECT *, RANK() OVER (PARTITION BY month ORDER BY total_bill DESC) AS rnk
    FROM bill_data
)
SELECT * FROM ranked WHERE rnk = 2;