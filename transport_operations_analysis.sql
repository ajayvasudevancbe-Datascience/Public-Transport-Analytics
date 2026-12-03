-- =========================================================
-- TRANSPORT / BUS OPERATIONS SQL DATABASE
-- MYSQL COMPLETE SCRIPT
-- =========================================================

-- Safe setup: preserve any existing database.
CREATE DATABASE IF NOT EXISTS Transport_DB;

-- 3. USE DATABASE
USE Transport_DB;


-- =========================================================
-- 4. CREATE ROUTES TABLE
-- =========================================================

CREATE TABLE routes (
    route_id INT PRIMARY KEY,
    route_name VARCHAR(50) NOT NULL,
    source VARCHAR(100) NOT NULL,
    destination VARCHAR(100) NOT NULL,
    distance_km DECIMAL(6,2)
);


-- =========================================================
-- 5. CREATE BUSES TABLE
-- =========================================================

CREATE TABLE buses (
    bus_id INT PRIMARY KEY,
    bus_number VARCHAR(20) NOT NULL,
    bus_type VARCHAR(50),
    capacity INT
);


-- =========================================================
-- 6. CREATE DRIVERS TABLE
-- =========================================================

CREATE TABLE drivers (
    driver_id INT PRIMARY KEY,
    driver_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15),
    experience_years INT
);


-- =========================================================
-- 7. CREATE TRIPS TABLE
-- =========================================================

CREATE TABLE trips (
    trip_id INT PRIMARY KEY,
    route_id INT,
    bus_id INT,
    driver_id INT,
    start_time DATETIME,
    end_time DATETIME,

    FOREIGN KEY (route_id)
        REFERENCES routes(route_id),

    FOREIGN KEY (bus_id)
        REFERENCES buses(bus_id),

    FOREIGN KEY (driver_id)
        REFERENCES drivers(driver_id)
);


-- =========================================================
-- 8. CREATE PASSENGERS TABLE
-- =========================================================

CREATE TABLE passengers (
    passenger_id INT PRIMARY KEY,
    trip_id INT,
    passenger_count INT,
    ticket_revenue DECIMAL(10,2),
    boarding_stop VARCHAR(100),
    dropping_stop VARCHAR(100),

    FOREIGN KEY (trip_id)
        REFERENCES trips(trip_id)
);


-- =========================================================
-- 9. CREATE DELAYS TABLE
-- =========================================================

CREATE TABLE delays (
    delay_id INT PRIMARY KEY,
    trip_id INT,
    delay_minutes INT,
    delay_reason VARCHAR(100),

    FOREIGN KEY (trip_id)
        REFERENCES trips(trip_id)
);


-- =========================================================
-- 10. CREATE STOPS TABLE
-- =========================================================

CREATE TABLE stops (
    stop_id INT PRIMARY KEY,
    stop_name VARCHAR(100) NOT NULL,
    city VARCHAR(100)
);


-- =========================================================
-- 11. CREATE STOP_TIMES TABLE
-- =========================================================

CREATE TABLE stop_times (
    trip_id INT,
    stop_id INT,
    arrival_time DATETIME,
    departure_time DATETIME,

    PRIMARY KEY (trip_id, stop_id),

    FOREIGN KEY (trip_id)
        REFERENCES trips(trip_id),

    FOREIGN KEY (stop_id)
        REFERENCES stops(stop_id)
);


-- =========================================================
-- 12. INSERT ROUTES
-- =========================================================

INSERT INTO routes
(route_id, route_name, source, destination, distance_km)
VALUES
(1, 'Route 101', 'Coimbatore', 'Gandhipuram', 8.5),
(2, 'Route 102', 'Coimbatore', 'Ukkadam', 10.2),
(3, 'Route 103', 'Gandhipuram', 'Sulur', 16.8),
(4, 'Route 104', 'Coimbatore', 'Singanallur', 7.4),
(5, 'Route 105', 'Ukkadam', 'RS Puram', 6.9),
(6, 'Route 106', 'Coimbatore', 'Saravanampatti', 14.5),
(7, 'Route 107', 'Gandhipuram', 'Peelamedu', 9.8),
(8, 'Route 108', 'Ukkadam', 'Kuniyamuthur', 11.6),
(9, 'Route 109', 'Coimbatore', 'Kovaipudur', 13.2),
(10, 'Route 110', 'Gandhipuram', 'Vadavalli', 15.7);


-- =========================================================
-- 13. INSERT BUSES
-- =========================================================

INSERT INTO buses
(bus_id, bus_number, bus_type, capacity)
VALUES
(201, 'TN-38-1001', 'AC', 300),
(202, 'TN-38-1002', 'Non-AC', 300),
(203, 'TN-38-1003', 'AC', 350),
(204, 'TN-38-1004', 'Non-AC', 250),
(205, 'TN-38-1005', 'AC', 250),
(206, 'TN-38-1006', 'AC', 350),
(207, 'TN-38-1007', 'Non-AC', 300),
(208, 'TN-38-1008', 'AC', 300),
(209, 'TN-38-1009', 'Non-AC', 250),
(210, 'TN-38-1010', 'AC', 350);


-- =========================================================
-- 14. INSERT DRIVERS
-- =========================================================

INSERT INTO drivers
(driver_id, driver_name, phone, experience_years)
VALUES
(301, 'Arun Kumar', '9000000001', 8),
(302, 'Vijay Kumar', '9000000002', 6),
(303, 'Suresh Babu', '9000000003', 10),
(304, 'Ravi Kumar', '9000000004', 7),
(305, 'Manoj Raj', '9000000005', 5),
(306, 'Karthik S', '9000000006', 9),
(307, 'Prakash M', '9000000007', 11),
(308, 'Dinesh R', '9000000008', 4),
(309, 'Ganesh P', '9000000009', 8),
(310, 'Senthil K', '9000000010', 12);


-- =========================================================
-- 15. INSERT TRIPS
-- =========================================================

INSERT INTO trips
(trip_id, route_id, bus_id, driver_id, start_time, end_time)
VALUES
(1001, 1, 201, 301, '2026-08-01 06:30:00', '2026-08-01 07:10:00'),
(1002, 2, 202, 302, '2026-08-01 07:00:00', '2026-08-01 07:45:00'),
(1003, 3, 203, 303, '2026-08-01 07:30:00', '2026-08-01 08:25:00'),
(1004, 4, 204, 304, '2026-08-01 08:00:00', '2026-08-01 08:40:00'),
(1005, 5, 205, 305, '2026-08-01 08:30:00', '2026-08-01 09:05:00'),
(1006, 6, 206, 306, '2026-08-01 09:00:00', '2026-08-01 09:55:00'),
(1007, 7, 207, 307, '2026-08-01 09:30:00', '2026-08-01 10:15:00'),
(1008, 8, 208, 308, '2026-08-01 10:00:00', '2026-08-01 10:50:00'),
(1009, 9, 209, 309, '2026-08-01 10:30:00', '2026-08-01 11:20:00'),
(1010, 10, 210, 310, '2026-08-01 11:00:00', '2026-08-01 12:00:00'),
(1011, 1, 201, 301, '2026-08-01 12:00:00', '2026-08-01 12:40:00'),
(1012, 2, 202, 302, '2026-08-01 13:00:00', '2026-08-01 13:45:00'),
(1013, 3, 203, 303, '2026-08-01 14:00:00', '2026-08-01 14:55:00'),
(1014, 4, 204, 304, '2026-08-01 15:00:00', '2026-08-01 15:40:00'),
(1015, 5, 205, 305, '2026-08-01 16:00:00', '2026-08-01 16:35:00'),
(1016, 6, 206, 306, '2026-08-01 16:30:00', '2026-08-01 17:25:00'),
(1017, 7, 207, 307, '2026-08-01 17:00:00', '2026-08-01 17:45:00'),
(1018, 8, 208, 308, '2026-08-01 17:30:00', '2026-08-01 18:20:00'),
(1019, 9, 209, 309, '2026-08-01 18:00:00', '2026-08-01 18:50:00'),
(1020, 10, 210, 310, '2026-08-01 18:30:00', '2026-08-01 19:30:00');


-- =========================================================
-- 16. INSERT PASSENGERS
-- =========================================================

INSERT INTO passengers
(passenger_id, trip_id, passenger_count, ticket_revenue, boarding_stop, dropping_stop)
VALUES
(1, 1001, 145, 3625.00, 'Coimbatore', 'Gandhipuram'),
(2, 1002, 180, 4500.00, 'Coimbatore', 'Ukkadam'),
(3, 1003, 220, 6600.00, 'Gandhipuram', 'Sulur'),
(4, 1004, 125, 3125.00, 'Coimbatore', 'Singanallur'),
(5, 1005, 110, 2750.00, 'Ukkadam', 'RS Puram'),
(6, 1006, 205, 6150.00, 'Coimbatore', 'Saravanampatti'),
(7, 1007, 165, 4125.00, 'Gandhipuram', 'Peelamedu'),
(8, 1008, 190, 4750.00, 'Ukkadam', 'Kuniyamuthur'),
(9, 1009, 155, 4650.00, 'Coimbatore', 'Kovaipudur'),
(10, 1010, 240, 7200.00, 'Gandhipuram', 'Vadavalli'),
(11, 1011, 135, 3375.00, 'Coimbatore', 'Gandhipuram'),
(12, 1012, 175, 4375.00, 'Coimbatore', 'Ukkadam'),
(13, 1013, 230, 6900.00, 'Gandhipuram', 'Sulur'),
(14, 1014, 118, 2950.00, 'Coimbatore', 'Singanallur'),
(15, 1015, 105, 2625.00, 'Ukkadam', 'RS Puram'),
(16, 1016, 215, 6450.00, 'Coimbatore', 'Saravanampatti'),
(17, 1017, 170, 4250.00, 'Gandhipuram', 'Peelamedu'),
(18, 1018, 195, 4875.00, 'Ukkadam', 'Kuniyamuthur'),
(19, 1019, 160, 4800.00, 'Coimbatore', 'Kovaipudur'),
(20, 1020, 250, 7500.00, 'Gandhipuram', 'Vadavalli');


-- =========================================================
-- 17. INSERT DELAYS
-- =========================================================

INSERT INTO delays
(delay_id, trip_id, delay_minutes, delay_reason)
VALUES
(1, 1001, 5, 'Traffic'),
(2, 1002, 12, 'Traffic'),
(3, 1003, 25, 'Road Work'),
(4, 1004, 8, 'Traffic'),
(5, 1005, 3, 'Minor Delay'),
(6, 1006, 18, 'Heavy Traffic'),
(7, 1007, 10, 'Passenger Boarding'),
(8, 1008, 22, 'Traffic'),
(9, 1009, 7, 'Minor Delay'),
(10, 1010, 30, 'Road Work'),
(11, 1011, 4, 'Minor Delay'),
(12, 1012, 15, 'Traffic'),
(13, 1013, 28, 'Road Work'),
(14, 1014, 6, 'Traffic'),
(15, 1015, 2, 'Minor Delay'),
(16, 1016, 20, 'Heavy Traffic'),
(17, 1017, 11, 'Passenger Boarding'),
(18, 1018, 24, 'Traffic'),
(19, 1019, 9, 'Minor Delay'),
(20, 1020, 35, 'Road Work');


-- =========================================================
-- 18. INSERT STOPS
-- =========================================================

INSERT INTO stops
(stop_id, stop_name, city)
VALUES
(1, 'Coimbatore', 'Coimbatore'),
(2, 'Gandhipuram', 'Coimbatore'),
(3, 'RS Puram', 'Coimbatore'),
(4, 'Ukkadam', 'Coimbatore'),
(5, 'Kuniyamuthur', 'Coimbatore'),
(6, 'Sulur', 'Coimbatore'),
(7, 'Peelamedu', 'Coimbatore'),
(8, 'Singanallur', 'Coimbatore'),
(9, 'Vadavalli', 'Coimbatore'),
(10, 'Kovaipudur', 'Coimbatore'),
(11, 'Saravanampatti', 'Coimbatore');


-- =========================================================
-- 19. INSERT STOP TIMES
-- =========================================================

INSERT INTO stop_times
(trip_id, stop_id, arrival_time, departure_time)
VALUES
(1001, 1, '2026-08-01 06:30:00', '2026-08-01 06:32:00'),
(1001, 2, '2026-08-01 06:45:00', '2026-08-01 06:47:00'),
(1001, 3, '2026-08-01 07:00:00', '2026-08-01 07:02:00'),

(1002, 1, '2026-08-01 07:00:00', '2026-08-01 07:02:00'),
(1002, 4, '2026-08-01 07:20:00', '2026-08-01 07:22:00'),
(1002, 5, '2026-08-01 07:40:00', '2026-08-01 07:42:00'),

(1003, 2, '2026-08-01 07:30:00', '2026-08-01 07:32:00'),
(1003, 6, '2026-08-01 07:55:00', '2026-08-01 07:57:00'),
(1003, 7, '2026-08-01 08:20:00', '2026-08-01 08:22:00'),

(1004, 1, '2026-08-01 08:00:00', '2026-08-01 08:02:00'),
(1004, 8, '2026-08-01 08:20:00', '2026-08-01 08:22:00'),
(1004, 9, '2026-08-01 08:35:00', '2026-08-01 08:37:00'),

(1005, 4, '2026-08-01 08:30:00', '2026-08-01 08:32:00'),
(1005, 10, '2026-08-01 08:50:00', '2026-08-01 08:52:00'),
(1005, 11, '2026-08-01 09:00:00', '2026-08-01 09:02:00');

-- =========================================================
-- CURATED TRANSPORT OPERATIONS ANALYSIS (MySQL 8.0+)
-- 40 distinct practical queries; sample data is one-day only.
-- =========================================================

-- Q01. Table row counts
SELECT 'routes' AS table_name, COUNT(*) AS row_count FROM routes
UNION ALL SELECT 'buses', COUNT(*) FROM buses
UNION ALL SELECT 'drivers', COUNT(*) FROM drivers
UNION ALL SELECT 'trips', COUNT(*) FROM trips
UNION ALL SELECT 'passengers', COUNT(*) FROM passengers
UNION ALL SELECT 'delays', COUNT(*) FROM delays
UNION ALL SELECT 'stops', COUNT(*) FROM stops
UNION ALL SELECT 'stop_times', COUNT(*) FROM stop_times;

-- Q02. Routes from longest to shortest
SELECT route_id, route_name, source, destination, distance_km
FROM routes ORDER BY distance_km DESC;

-- Q03. Routes longer than average
SELECT route_name, distance_km
FROM routes
WHERE distance_km > (SELECT AVG(distance_km) FROM routes);

-- Q04. Trip count and passenger volume by route
SELECT r.route_name, COUNT(DISTINCT t.trip_id) AS trip_count,
       SUM(p.passenger_count) AS passengers
FROM routes r
JOIN trips t ON t.route_id = r.route_id
JOIN passengers p ON p.trip_id = t.trip_id
GROUP BY r.route_id, r.route_name
ORDER BY passengers DESC;

-- Q05. Revenue by route
SELECT r.route_name, SUM(p.ticket_revenue) AS total_revenue
FROM routes r
JOIN trips t ON t.route_id = r.route_id
JOIN passengers p ON p.trip_id = t.trip_id
GROUP BY r.route_id, r.route_name
ORDER BY total_revenue DESC;

-- Q06. Routes with at least two trips
SELECT r.route_name, COUNT(*) AS trip_count
FROM routes r JOIN trips t ON t.route_id = r.route_id
GROUP BY r.route_id, r.route_name
HAVING COUNT(*) >= 2;

-- Q07. Rank routes by passenger volume
SELECT r.route_name, SUM(p.passenger_count) AS passengers,
       DENSE_RANK() OVER (ORDER BY SUM(p.passenger_count) DESC) AS demand_rank
FROM routes r
JOIN trips t ON t.route_id = r.route_id
JOIN passengers p ON p.trip_id = t.trip_id
GROUP BY r.route_id, r.route_name;

-- Q08. Full trip schedule with bus, driver, and route
SELECT t.trip_id, r.route_name, b.bus_number, d.driver_name,
       t.start_time, t.end_time
FROM trips t
JOIN routes r ON r.route_id = t.route_id
JOIN buses b ON b.bus_id = t.bus_id
JOIN drivers d ON d.driver_id = t.driver_id
ORDER BY t.start_time;

-- Q09. Trip duration in minutes
SELECT trip_id, TIMESTAMPDIFF(MINUTE, start_time, end_time) AS duration_minutes
FROM trips ORDER BY duration_minutes DESC;

-- Q10. Morning trips starting before 10 AM
SELECT trip_id, start_time FROM trips
WHERE TIME(start_time) < '10:00:00'
ORDER BY start_time;

-- Q11. Trip count by starting hour
SELECT HOUR(start_time) AS start_hour, COUNT(*) AS trip_count
FROM trips GROUP BY HOUR(start_time) ORDER BY start_hour;

-- Q12. Find overlapping trips assigned to the same bus
SELECT a.bus_id, a.trip_id AS trip_a, b.trip_id AS trip_b
FROM trips a
JOIN trips b ON a.bus_id = b.bus_id AND a.trip_id < b.trip_id
WHERE a.start_time < b.end_time AND b.start_time < a.end_time;

-- Q13. Find overlapping trips assigned to the same driver
SELECT a.driver_id, a.trip_id AS trip_a, b.trip_id AS trip_b
FROM trips a
JOIN trips b ON a.driver_id = b.driver_id AND a.trip_id < b.trip_id
WHERE a.start_time < b.end_time AND b.start_time < a.end_time;

-- Q14. Overall passenger and revenue totals
SELECT SUM(passenger_count) AS total_passengers,
       SUM(ticket_revenue) AS total_revenue
FROM passengers;

-- Q15. Average passengers and revenue per trip record
SELECT ROUND(AVG(passenger_count), 2) AS avg_passengers,
       ROUND(AVG(ticket_revenue), 2) AS avg_revenue
FROM passengers;

-- Q16. Passenger volume by boarding stop
SELECT boarding_stop, SUM(passenger_count) AS passengers
FROM passengers GROUP BY boarding_stop ORDER BY passengers DESC;

-- Q17. Passenger volume by dropping stop
SELECT dropping_stop, SUM(passenger_count) AS passengers
FROM passengers GROUP BY dropping_stop ORDER BY passengers DESC;

-- Q18. Most popular recorded journey pairs
SELECT boarding_stop, dropping_stop, SUM(passenger_count) AS passengers
FROM passengers
GROUP BY boarding_stop, dropping_stop
ORDER BY passengers DESC;

-- Q19. Revenue contribution percentage by trip
SELECT trip_id, ticket_revenue,
       ROUND(ticket_revenue * 100 / SUM(ticket_revenue) OVER (), 2) AS revenue_pct
FROM passengers ORDER BY ticket_revenue DESC;

-- Q20. Rank trips by ticket revenue
SELECT trip_id, ticket_revenue,
       RANK() OVER (ORDER BY ticket_revenue DESC) AS revenue_rank
FROM passengers;

-- Q21. Revenue per passenger
SELECT trip_id, ROUND(ticket_revenue / NULLIF(passenger_count, 0), 2) AS revenue_per_passenger
FROM passengers ORDER BY revenue_per_passenger DESC;

-- Q22. Classify passenger demand
SELECT trip_id, passenger_count,
       CASE WHEN passenger_count >= 200 THEN 'High'
            WHEN passenger_count >= 150 THEN 'Medium'
            ELSE 'Low' END AS demand_level
FROM passengers ORDER BY passenger_count DESC;

-- Q23. Cumulative passengers by trip start time
SELECT t.trip_id, t.start_time, p.passenger_count,
       SUM(p.passenger_count) OVER (ORDER BY t.start_time, t.trip_id) AS running_passengers
FROM trips t JOIN passengers p ON p.trip_id = t.trip_id;

-- Q24. Bus usage and trip count
SELECT b.bus_number, b.bus_type, COUNT(t.trip_id) AS trip_count
FROM buses b LEFT JOIN trips t ON t.bus_id = b.bus_id
GROUP BY b.bus_id, b.bus_number, b.bus_type
ORDER BY trip_count DESC;

-- Q25. Passenger and revenue totals by bus type
SELECT b.bus_type, SUM(p.passenger_count) AS passengers,
       SUM(p.ticket_revenue) AS revenue
FROM buses b
JOIN trips t ON t.bus_id = b.bus_id
JOIN passengers p ON p.trip_id = t.trip_id
GROUP BY b.bus_type;

-- Q26. Estimated passenger-to-capacity percentage
SELECT t.trip_id, b.bus_number, b.capacity, p.passenger_count,
       ROUND(100 * p.passenger_count / NULLIF(b.capacity, 0), 2) AS estimated_capacity_pct
FROM trips t
JOIN buses b ON b.bus_id = t.bus_id
JOIN passengers p ON p.trip_id = t.trip_id
ORDER BY estimated_capacity_pct DESC;

-- Q27. Driver trip counts and experience
SELECT d.driver_name, d.experience_years, COUNT(t.trip_id) AS trip_count
FROM drivers d LEFT JOIN trips t ON t.driver_id = d.driver_id
GROUP BY d.driver_id, d.driver_name, d.experience_years
ORDER BY trip_count DESC;

-- Q28. Rank drivers by trip count
SELECT d.driver_name, COUNT(t.trip_id) AS trip_count,
       DENSE_RANK() OVER (ORDER BY COUNT(t.trip_id) DESC) AS driver_rank
FROM drivers d LEFT JOIN trips t ON t.driver_id = d.driver_id
GROUP BY d.driver_id, d.driver_name;

-- Q29. Drivers without assigned trips
SELECT d.driver_id, d.driver_name
FROM drivers d LEFT JOIN trips t ON t.driver_id = d.driver_id
WHERE t.trip_id IS NULL;

-- Q30. Delay incidents and average delay by reason
SELECT delay_reason, COUNT(*) AS incidents,
       ROUND(AVG(delay_minutes), 2) AS avg_delay_minutes
FROM delays GROUP BY delay_reason ORDER BY avg_delay_minutes DESC;

-- Q31. Total delay minutes by reason
SELECT delay_reason, SUM(delay_minutes) AS total_delay_minutes
FROM delays GROUP BY delay_reason ORDER BY total_delay_minutes DESC;

-- Q32. Trips delayed by more than 15 minutes
SELECT trip_id, delay_minutes, delay_reason
FROM delays WHERE delay_minutes > 15 ORDER BY delay_minutes DESC;

-- Q33. Route-wise average delay
SELECT r.route_name, ROUND(AVG(de.delay_minutes), 2) AS avg_delay_minutes
FROM routes r
JOIN trips t ON t.route_id = r.route_id
JOIN delays de ON de.trip_id = t.trip_id
GROUP BY r.route_id, r.route_name
ORDER BY avg_delay_minutes DESC;

-- Q34. Timetable with stop names
SELECT st.trip_id, s.stop_name, st.arrival_time, st.departure_time
FROM stop_times st JOIN stops s ON s.stop_id = st.stop_id
ORDER BY st.trip_id, st.arrival_time;

-- Q35. Stops with most timetable entries
SELECT s.stop_name, COUNT(*) AS timetable_entries
FROM stops s JOIN stop_times st ON st.stop_id = s.stop_id
GROUP BY s.stop_id, s.stop_name
ORDER BY timetable_entries DESC;

-- Q36. Stops absent from the timetable sample
SELECT s.stop_id, s.stop_name
FROM stops s LEFT JOIN stop_times st ON st.stop_id = s.stop_id
WHERE st.stop_id IS NULL;

-- Q37. Stop dwell time in minutes
SELECT trip_id, stop_id,
       TIMESTAMPDIFF(MINUTE, arrival_time, departure_time) AS dwell_minutes
FROM stop_times ORDER BY dwell_minutes DESC;

-- Q38. Route summary using a CTE
WITH route_summary AS (
    SELECT t.route_id, COUNT(*) AS trip_count,
           SUM(p.passenger_count) AS passengers,
           SUM(p.ticket_revenue) AS revenue
    FROM trips t JOIN passengers p ON p.trip_id = t.trip_id
    GROUP BY t.route_id
)
SELECT r.route_name, rs.trip_count, rs.passengers, rs.revenue
FROM route_summary rs JOIN routes r ON r.route_id = rs.route_id
ORDER BY rs.revenue DESC;

-- Q39. Best-revenue trip on each route
WITH ranked_trips AS (
    SELECT t.route_id, t.trip_id, p.ticket_revenue,
           ROW_NUMBER() OVER (
             PARTITION BY t.route_id ORDER BY p.ticket_revenue DESC, t.trip_id
           ) AS rn
    FROM trips t JOIN passengers p ON p.trip_id = t.trip_id
)
SELECT r.route_name, rt.trip_id, rt.ticket_revenue
FROM ranked_trips rt JOIN routes r ON r.route_id = rt.route_id
WHERE rt.rn = 1;

-- Q40. Overall operational KPI summary
SELECT
  (SELECT COUNT(*) FROM routes) AS total_routes,
  (SELECT COUNT(*) FROM trips) AS total_trips,
  (SELECT SUM(passenger_count) FROM passengers) AS total_passengers,
  (SELECT SUM(ticket_revenue) FROM passengers) AS total_revenue,
  (SELECT ROUND(AVG(delay_minutes), 2) FROM delays) AS average_delay_minutes;
