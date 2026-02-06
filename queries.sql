- TOTAL CUSTOMERS
SELECT COUNT(*) AS total_customers
FROM customer;

-- TOTAL BOOKINGS
SELECT COUNT(*) AS total_bookings
FROM booking;

-- TOTAL REVENUE
SELECT SUM(amount) AS total_revenue
FROM payment
WHERE status = 'PAID';

-- REVENUE PER CUSTOMER
SELECT 
    c.name,
    SUM(p.amount) AS total_spent
FROM customer c
JOIN booking b ON c.customerid = b.customerid
JOIN payment p ON b.bookingid = p.bookingid
WHERE p.status = 'PAID'
GROUP BY c.name
ORDER BY total_spent DESC;

-- BOOKINGS PER DESTINATION
SELECT 
    d.name AS destination,
    COUNT(b.bookingid) AS total_bookings
FROM booking b
JOIN booking_flight bf ON b.bookingid = bf.bookingid
JOIN flight f ON bf.flightid = f.flightid
JOIN destination d ON f.destinationid = d.destinationid
GROUP BY d.name
ORDER BY total_bookings DESC;

-- AVERAGE HOTEL RATING
SELECT 
    city,
    AVG(rating) AS avg_rating
FROM hotel
GROUP BY city;

-- LOYALTY POINTS
SELECT 
    c.name,
    l.points,
    l.tier
FROM customer c
JOIN loyalty l ON c.customerid = l.customerid
ORDER BY l.points DESC;

-- VIEW REPORT
SELECT * FROM bookingdetails;
* ===============================
   BUSINESS REPORT QUERIES
   =============================== */

-- 1. Total number of customers
SELECT COUNT(*) AS total_customers
FROM customer;

-- 2. Total number of bookings
SELECT COUNT(*) AS total_bookings
FROM booking;

-- 3. Total revenue from all payments
SELECT SUM(amount) AS total_revenue
FROM payment
WHERE status = 'PAID';

-- 4. Average payment value
SELECT AVG(amount) AS average_booking_value
FROM payment;

-- 5. Min and Max booking payment
SELECT MIN(amount) AS min_payment,
       MAX(amount) AS max_payment
FROM payment;

-- 6. Bookings per customer
SELECT c.customerid,
       c.name,
       COUNT(b.bookingid) AS bookings_count
FROM customer c
LEFT JOIN booking b ON c.customerid = b.customerid
GROUP BY c.customerid, c.name
ORDER BY bookings_count DESC;

-- 7. Revenue per customer
SELECT c.name,
       SUM(p.amount) AS total_spent
FROM customer c
JOIN booking b ON c.customerid = b.customerid
JOIN payment p ON b.bookingid = p.bookingid
GROUP BY c.name
ORDER BY total_spent DESC;

-- 8. Flights and destinations (JOIN)
SELECT f.flightnumber,
       d.name AS destination,
       d.country
FROM flight f
JOIN destination d ON f.destinationid = d.destinationid;

-- 9. Hotels per destination
SELECT d.name AS destination,
       COUNT(h.hotelid) AS total_hotels
FROM destination d
LEFT JOIN hotel h ON d.destinationid = h.destinationid
GROUP BY d.name;

-- 10. Booking full details (VIEW check)
SELECT *
FROM bookingdetails;

-- 11. Customer feedback overview
SELECT c.name,
       f.rating,
       f.comment
FROM feedback f
JOIN customer c ON f.customerid = c.customerid;

-- 12. Loyalty level using CASE
SELECT c.name,
       l.points,
       CASE
           WHEN l.points < 500 THEN 'Bronze'
           WHEN l.points BETWEEN 500 AND 1500 THEN 'Silver'
           WHEN l.points BETWEEN 1501 AND 2500 THEN 'Gold'
           ELSE 'Platinum'
       END AS loyalty_status
FROM loyalty l
JOIN customer c ON l.customerid = c.customerid;

-- 13. Campaign usage (customers in campaigns)
SELECT ca.name AS campaign_name,
       COUNT(cc.customerid) AS customer_count
FROM campaign ca
LEFT JOIN customercampaign cc ON ca.campaignid = cc.campaignid
GROUP BY ca.name;

-- 14. Refund report
SELECT r.refundid,
       r.refund_amount,
       r.reason,
       p.paymentid,
       p.amount
FROM refund r
JOIN payment p ON r.paymentid = p.paymentid;


/* ===============================
   TRANSACTION DEMO (TCL + ACID)
   =============================== */

BEGIN;

INSERT INTO payment (bookingid, amount, payment_method, payment_date, status)
VALUES (1, 900.00, 'Credit Card', CURRENT_DATE, 'PAID');

UPDATE loyalty
SET points = points + 90
WHERE customerid = 1;

COMMIT;


/* ===============================
   ROLE & ACCESS DEMO (DCL)
   =============================== */

-- Create roles
CREATE ROLE admin_user LOGIN PASSWORD 'admin123';
CREATE ROLE travel_agent LOGIN PASSWORD 'agent123';
CREATE ROLE customer_user LOGIN PASSWORD 'customer123';

-- ADMIN: full access
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO admin_user;

-- TRAVEL AGENT:
-- can read flights, hotels, destinations
GRANT SELECT ON flight, hotel, destination TO travel_agent;
GRANT SELECT ON flight, hotel, destination TO worker_user;

-- can create bookings and payments
GRANT INSERT, SELECT ON booking, payment TO travel_agent;

-- CUSTOMER:
-- read only own booking via RLS (already enabled)
GRANT SELECT ON booking TO customer_user;
GRANT SELECT ON loyalty TO customer_user;
GRANT SELECT ON bookingdetails TO customer_user;


-- RESET if error
ROLLBACK;

-- CREATE ROLES
CREATE ROLE admin_user LOGIN PASSWORD 'admin123';
CREATE ROLE travelagent_user LOGIN PASSWORD 'agent123';
CREATE ROLE customer_user LOGIN PASSWORD 'cust123';

-- ADMIN: FULL ACCESS
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO admin_user;

-- TRAVEL AGENT: MANAGE BOOKINGS
GRANT SELECT, INSERT, UPDATE ON
booking, booking_flight, booking_hotel, booking_addon, payment
TO travelagent_user;

GRANT SELECT ON
customer, flight, hotel, destination, addon
TO travelagent_user;

-- CUSTOMER: READ OWN DATA
GRANT SELECT ON
flight, hotel, destination, addon, campaign
TO customer_user;

GRANT SELECT, INSERT ON
booking, payment, feedback
TO customer_user;

SELECT
  b.bookingid,
  c.name AS customer,
  f.flightnumber,
  h.name AS hotel
FROM booking b
JOIN customer c ON b.customerid = c.customerid
JOIN booking_flight bf ON b.bookingid = bf.bookingid
JOIN flight f ON bf.flightid = f.flightid
JOIN booking_hotel bh ON b.bookingid = bh.bookingid
JOIN hotel h ON bh.hotelid = h.hotelid;

SET ROLE customer_user;
SELECT * FROM flight;        -- ✅ allowed
DELETE FROM booking;         -- ❌ not allowed

RESET ROLE;

SET ROLE admin_user;
DELETE FROM booking;         -- ✅ allowed
RESET ROLE;

-- Average hotel rating
SELECT AVG(rating) AS avg_rating FROM hotel;

-- Max payment
SELECT MAX(amount) AS max_payment FROM payment;

-- Min payment
SELECT MIN(amount) AS min_payment FROM payment;
- - joins

-- Customer + Booking
SELECT c.name, b.bookingid, b.date
FROM customer c
JOIN booking b ON c.customerid = b.customerid;

-- Booking + Flight
SELECT b.bookingid, f.flightnumber, f.departure, f.arrival
FROM booking b
JOIN booking_flight bf ON b.bookingid = bf.bookingid
JOIN flight f ON bf.flightid = f.flightid;

-- Booking + Hotel
SELECT b.bookingid, h.name AS hotel, h.city
FROM booking b
JOIN booking_hotel bh ON b.bookingid = bh.bookingid
JOIN hotel h ON bh.hotelid = h.hotelid;

UPDATE customer
SET phone = '600111111'
WHERE customerid = 1;

DELETE FROM customer
WHERE customerid = 999; -- example only

SET ROLE worker_user;
SELECT * FROM booking;
INSERT INTO booking (customerid, date)
VALUES (1, CURRENT_DATE);
RESET ROLE;