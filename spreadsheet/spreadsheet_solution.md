# Spreadsheet Solutions

Assume: ticket data is in Sheet1, feedbacks data is in Sheet2.

---

## Q1 — Populate ticket_created_at in feedbacks table

In Sheet2, click the empty cell in the ticket_created_at column (say D2).
Type this formula and press Enter, then drag it down for all rows:

=IFERROR(INDEX(Sheet1!$A:$A, MATCH(A2, Sheet1!$E:$E, 0)), "")

Explanation:
- A2           = cms_id value in the current feedbacks row
- Sheet1!$E:$E = cms_id column in the ticket sheet
- Sheet1!$A:$A = created_at column in the ticket sheet
- MATCH finds which row in ticket has a matching cms_id
- INDEX fetches the created_at value from that row
- IFERROR returns blank if no match is found

---

## Q2a — Outlet-wise count of tickets created AND closed on the SAME DAY

In a summary sheet, put outlet_id values in column G.
In H2, type this formula and drag down:

=SUMPRODUCT(
  (Sheet1!$D:$D = G2) *
  (INT(Sheet1!$B:$B) = INT(Sheet1!$C:$C))
)

Explanation:
- G2                  = the outlet_id being checked
- Sheet1!$D:$D        = outlet_id column in ticket sheet
- INT(created_at)     = strips the time, keeps only the date
- INT(closed_at)      = same
- Multiplying both conditions works like AND logic
- SUMPRODUCT counts all rows where both conditions are TRUE

---

## Q2b — Outlet-wise count of tickets created AND closed in the SAME HOUR of the same day

=SUMPRODUCT(
  (Sheet1!$D:$D = G2) *
  (INT(Sheet1!$B:$B) = INT(Sheet1!$C:$C)) *
  (HOUR(Sheet1!$B:$B) = HOUR(Sheet1!$C:$C))
)

Explanation:
- Same as Q2a but adds a third condition
- HOUR(created_at) = HOUR(closed_at) checks both timestamps
  fall within the same clock hour (e.g. both between 16:00-16:59)
- All three conditions must be true for a row to be counted