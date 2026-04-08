# PlatinumRx Data Analyst Assignment

## Candidate: Venkatasailakshmi
## Date: April 2026

---

## Project Structure

platinumrx_assignment/
├── sql/
│   ├── hotel_queries.sql       # SQL Part A - Hotel Management (5 queries)
│   └── clinic_queries.sql      # SQL Part B - Clinic Management (5 queries)
├── spreadsheet/
│   └── spreadsheet_solution.md # Spreadsheet solutions with Excel formulas
├── python/
│   ├── solutions.py            # Python solutions (Q1 + Q2)
│   └── test_solutions.py       # Test cases - All passed
└── README.md

---

## SQL Proficiency (Part A — Hotel Management)

### Q1 — Last booked room per user
Uses JOIN with a subquery to get MAX(booking_date) per user,
then matches it back to get the corresponding room_no.

### Q2 — Total billing amount per booking in November 2021
Uses JOIN between booking_commercials and items,
filters by DATE_FORMAT = '2021-11', groups by booking_id.

### Q3 — Bills in October 2021 with amount > 1000
Same approach as Q2 but filters by '2021-10' and uses
HAVING clause to filter bill amount > 1000.

### Q4 — Most and least ordered item each month in 2021
Uses CTE + two RANK() window functions partitioned by month —
one ordered DESC (most ordered) and one ASC (least ordered).

### Q5 — Second highest bill value customers each month
Uses two CTEs: first aggregates bill per user per month,
second applies DENSE_RANK() DESC, then filters WHERE rnk = 2.

---

## SQL Proficiency (Part B — Clinic Management)

### Q1 — Revenue per sales channel
Simple GROUP BY on sales_channel with SUM(amount),
filtered by YEAR(datetime).

### Q2 — Top 10 most valuable customers
JOIN clinic_sales with customer, GROUP BY uid,
ORDER BY SUM(amount) DESC, LIMIT 10.

### Q3 — Month-wise revenue, expense, profit, status
Two CTEs (monthly_revenue + monthly_expense),
LEFT JOINed by month. CASE statement for Profitable/Not-Profitable.

### Q4 — Most profitable clinic per city per month
CTE calculates profit = revenue - expense per clinic,
RANK() OVER (PARTITION BY city ORDER BY profit DESC), filter rnk=1.

### Q5 — Second least profitable clinic per state
Same as Q4 but DENSE_RANK() ORDER BY profit ASC, filter rnk=2.

---

## Spreadsheet Proficiency

### Q1 — Populate ticket_created_at in feedbacks
Formula used:
=IFERROR(INDEX(Sheet1!$A:$A, MATCH(A2, Sheet1!$E:$E, 0)), "")

- MATCH finds the row in ticket sheet where cms_id matches
- INDEX fetches the created_at value from that row
- Drag formula down for all rows in feedbacks sheet

### Q2a — Tickets created and closed on same day (outlet-wise)
Formula used:
=SUMPRODUCT((Sheet1!$D:$D=G2)*(INT(Sheet1!$B:$B)=INT(Sheet1!$C:$C)))

- INT() strips the time portion, keeps only the date
- Multiplying conditions works as AND logic

### Q2b — Tickets created and closed in same hour of same day
Formula used:
=SUMPRODUCT(
  (Sheet1!$D:$D=G2)*
  (INT(Sheet1!$B:$B)=INT(Sheet1!$C:$C))*
  (HOUR(Sheet1!$B:$B)=HOUR(Sheet1!$C:$C))
)

- Adds HOUR() check on top of the date check

---

## Python Proficiency

### Q1 — Minutes to Human Readable

def minutes_to_human_readable(total_minutes):
    hours = total_minutes // 60
    minutes = total_minutes % 60
    ...

Sample Output:
  130 minutes  ->  2 hrs 10 minutes
  110 minutes  ->  1 hr 50 minutes
   60 minutes  ->  1 hr
   45 minutes  ->  45 minutes

### Q2 — Remove Duplicates from String using Loop

def remove_duplicates(input_string):
    seen = []
    result = []
    for char in input_string:
        if char not in seen:
            seen.append(char)
            result.append(char)
    return "".join(result)

Sample Output:
  'programming'  ->  'progamin'
  'hello'        ->  'helo'

---

## Test Results

python test_solutions.py

All Q1 tests passed!
All Q2 tests passed!

---

## Tools Used
- VS Code
- Python 3.14
- MySQL (SQL queries)
- Microsoft Excel (Spreadsheet formulas)
