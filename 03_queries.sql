-- Dry Port Booking & Logistics Management System (MySQL 8)
-- Queries Q1-Q16 | Kartik Surana
USE dryport_db;

-- Q1. Which 20-foot containers do we handle, listed alphabetically?
-- Category: SELECT with WHERE + ORDER BY
SELECT container_no, size, ctype
FROM Container
WHERE size = '20FT'
ORDER BY container_no;

-- Q2. List customers based in our key North/West cities.
-- Category: SELECT with IN + ORDER BY
SELECT cust_name, city
FROM Customer
WHERE city IN ('Jodhpur','Jaipur','Ahmedabad')
ORDER BY city;

-- Q3. Bookings whose dwell time is between 4 and 7 days (storage-risk watchlist).
-- Category: SELECT with BETWEEN + ORDER BY
SELECT booking_id, booking_date, dwell_days
FROM Booking
WHERE dwell_days BETWEEN 4 AND 7
ORDER BY dwell_days DESC;

-- Q4. What is the total booking workload and average dwell time?
-- Category: Aggregate (COUNT / SUM / AVG)
SELECT COUNT(*) AS total_bookings,
SUM(dwell_days) AS total_dwell_days,
ROUND(AVG(dwell_days),2) AS avg_dwell_days
FROM Booking;

-- Q5. What is the spread of our service rate card?
-- Category: Aggregate (MIN / MAX / AVG)
SELECT MIN(unit_rate) AS cheapest_rate,
MAX(unit_rate) AS costliest_rate,
ROUND(AVG(unit_rate),2) AS avg_rate
FROM Service;

-- Q6. Which customers are repeat clients (2 or more bookings)?
-- Category: GROUP BY + HAVING
SELECT c.cust_name, COUNT(b.booking_id) AS num_bookings
FROM Customer c
JOIN Booking b ON c.customer_id = b.customer_id
GROUP BY c.cust_name
HAVING COUNT(b.booking_id) >= 2
ORDER BY num_bookings DESC;

-- Q7. Which services earn more than Rs 2,500 in total revenue?
-- Category: GROUP BY + HAVING
SELECT s.service_name, SUM(bs.amount) AS revenue
FROM Service s
JOIN Booking_Service bs ON s.service_id = bs.service_id
GROUP BY s.service_name
HAVING SUM(bs.amount) > 2500
ORDER BY revenue DESC;

-- Q8. Booking register: who booked which container, and the movement type.
-- Category: INNER JOIN (3 tables)
SELECT b.booking_id, cu.cust_name, co.container_no, b.movement_type
FROM Booking b
INNER JOIN Customer cu ON b.customer_id = cu.customer_id
INNER JOIN Container co ON b.container_id = co.container_id
ORDER BY b.booking_id;

-- Q9. Closed bookings with the yard used and the employee who handled it.
-- Category: INNER JOIN (3 tables) + filter
SELECT b.booking_id, y.yard_name, e.emp_name AS handled_by
FROM Booking b
INNER JOIN Yard y ON b.yard_id = y.yard_id
INNER JOIN Employee e ON b.employee_id = e.employee_id
WHERE b.status = 'Closed'
ORDER BY b.booking_id;

-- Q10. Every booking with its payment(s), including bookings that have none.
-- Category: LEFT JOIN
SELECT b.booking_id, b.status,
p.amount AS payment_amount, p.status AS pay_status
FROM Booking b
LEFT JOIN Payment p ON b.booking_id = p.booking_id
ORDER BY b.booking_id;

-- Q11. Which customers have at least one export booking?
-- Category: Subquery with IN
SELECT cust_name, city
FROM Customer
WHERE customer_id IN (
SELECT customer_id FROM Booking WHERE movement_type = 'Export');

-- Q12. Bookings billed above the average line-item amount, with each booking's total bill.
-- Category: Subquery (correlated + scalar)
SELECT b.booking_id,
(SELECT SUM(amount) FROM Booking_Service bs
WHERE bs.booking_id = b.booking_id) AS total_billed
FROM Booking b
WHERE (SELECT SUM(amount) FROM Booking_Service bs
WHERE bs.booking_id = b.booking_id) >
(SELECT AVG(amount) FROM Booking_Service)
ORDER BY total_billed DESC;

-- Q13. Which containers have an ISO number starting with 'M'?
-- Category: Filter with LIKE (pattern match)
SELECT container_no, size, ctype
FROM Container
WHERE container_no LIKE 'M%'
ORDER BY container_no;

-- Q14. Which equipment did each booking use, and for how many hours?
-- Category: Second many-to-many (JOIN across junction)
SELECT b.booking_id, e.equip_name, be.hours_used
FROM Booking b
INNER JOIN Booking_Equipment be ON b.booking_id = be.booking_id
INNER JOIN Equipment e ON be.equipment_id = e.equipment_id
ORDER BY b.booking_id, e.equip_name;

-- Q15. Billing summary for every booking, read directly from the view v_booking_bill.
-- Category: VIEW (reading from a stored view)
SELECT * FROM v_booking_bill
ORDER BY total_billed DESC;

-- Q16. The audit log the trigger filled automatically when the 10 bookings were inserted.
-- Category: TRIGGER proof (auto-generated audit log)
SELECT * FROM Booking_Audit
ORDER BY audit_id;
