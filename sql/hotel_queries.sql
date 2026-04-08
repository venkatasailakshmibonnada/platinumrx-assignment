-- ============================================================
-- HOTEL MANAGEMENT SYSTEM QUERIES
-- ============================================================

-- Q1: For every user, get user_id and last booked room_no
SELECT
    u.user_id,
    b.room_no
FROM users u
JOIN bookings b
    ON u.user_id = b.user_id
JOIN (
    SELECT user_id, MAX(booking_date) AS last_booking_date
    FROM bookings
    GROUP BY user_id
) AS latest
    ON b.user_id = latest.user_id
    AND b.booking_date = latest.last_booking_date;


-- Q2: booking_id and total billing amount for November 2021
SELECT
    bc.booking_id,
    SUM(bc.item_quantity * i.item_rate) AS total_billing_amount
FROM booking_commercials bc
JOIN items i
    ON bc.item_id = i.item_id
WHERE DATE_FORMAT(bc.bill_date, '%Y-%m') = '2021-11'
GROUP BY bc.booking_id;


-- Q3: bill_id and bill amount for October 2021 where amount > 1000
SELECT
    bc.bill_id,
    SUM(bc.item_quantity * i.item_rate) AS bill_amount
FROM booking_commercials bc
JOIN items i
    ON bc.item_id = i.item_id
WHERE DATE_FORMAT(bc.bill_date, '%Y-%m') = '2021-10'
GROUP BY bc.bill_id
HAVING SUM(bc.item_quantity * i.item_rate) > 1000;


-- Q4: Most and least ordered item each month in 2021
WITH monthly_item_totals AS (
    SELECT
        DATE_FORMAT(bc.bill_date, '%Y-%m') AS month,
        i.item_name,
        SUM(bc.item_quantity) AS total_quantity,
        RANK() OVER (
            PARTITION BY DATE_FORMAT(bc.bill_date, '%Y-%m')
            ORDER BY SUM(bc.item_quantity) DESC
        ) AS rank_desc,
        RANK() OVER (
            PARTITION BY DATE_FORMAT(bc.bill_date, '%Y-%m')
            ORDER BY SUM(bc.item_quantity) ASC
        ) AS rank_asc
    FROM booking_commercials bc
    JOIN items i ON bc.item_id = i.item_id
    WHERE YEAR(bc.bill_date) = 2021
    GROUP BY month, i.item_name
)
SELECT
    month,
    MAX(CASE WHEN rank_desc = 1 THEN item_name END) AS most_ordered_item,
    MAX(CASE WHEN rank_asc  = 1 THEN item_name END) AS least_ordered_item
FROM monthly_item_totals
GROUP BY month
ORDER BY month;


-- Q5: Customers with second highest bill value each month in 2021
WITH monthly_bill AS (
    SELECT
        DATE_FORMAT(bc.bill_date, '%Y-%m') AS month,
        b.user_id,
        SUM(bc.item_quantity * i.item_rate) AS bill_amount
    FROM booking_commercials bc
    JOIN bookings b  ON bc.booking_id = b.booking_id
    JOIN items i     ON bc.item_id    = i.item_id
    WHERE YEAR(bc.bill_date) = 2021
    GROUP BY month, b.user_id
),
ranked AS (
    SELECT
        month,
        user_id,
        bill_amount,
        DENSE_RANK() OVER (
            PARTITION BY month
            ORDER BY bill_amount DESC
        ) AS rnk
    FROM monthly_bill
)
SELECT
    r.month,
    u.user_id,
    u.name,
    r.bill_amount AS second_highest_bill
FROM ranked r
JOIN users u ON r.user_id = u.user_id
WHERE r.rnk = 2
ORDER BY r.month;