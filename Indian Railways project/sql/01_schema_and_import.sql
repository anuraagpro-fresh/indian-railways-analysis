-- Create our project database
CREATE DATABASE IF NOT EXISTS indian_railways;

-- Tell MySQL to use this database for all following commands
USE indian_railways;

CREATE TABLE IF NOT EXISTS stations (
    station_id      VARCHAR(10)  PRIMARY KEY,
    station_code    VARCHAR(10)  NOT NULL,
    station_name    VARCHAR(100) NOT NULL,
    city            VARCHAR(50)  NOT NULL,
    state           VARCHAR(50)  NOT NULL,
    zone            VARCHAR(60)  NOT NULL
);

CREATE TABLE IF NOT EXISTS trains (
    train_id         VARCHAR(10)  PRIMARY KEY,
    train_number     VARCHAR(10)  NOT NULL,
    train_name       VARCHAR(100) NOT NULL,
    train_type       VARCHAR(30)  NOT NULL,
    origin_code      VARCHAR(10)  NOT NULL,
    destination_code VARCHAR(10)  NOT NULL,
    total_seats      INT          NOT NULL,
    departure_time   VARCHAR(10)  NOT NULL
);


CREATE TABLE IF NOT EXISTS bookings (
    booking_id      VARCHAR(10)  PRIMARY KEY,
    train_id        VARCHAR(10)  NOT NULL,
    station_from    VARCHAR(10)  NOT NULL,
    station_to      VARCHAR(10)  NOT NULL,
    passenger_name  VARCHAR(100) NOT NULL,
    travel_class    VARCHAR(20)  NOT NULL,
    journey_date    DATE         NOT NULL,
    booking_date    DATE         NOT NULL,
    fare            DECIMAL(10,2) NOT NULL,
    booking_status  VARCHAR(20)  NOT NULL,
    payment_mode    VARCHAR(30)  NOT NULL
);


CREATE TABLE IF NOT EXISTS delays (
    delay_id        VARCHAR(10)  PRIMARY KEY,
    train_id        VARCHAR(10)  NOT NULL,
    delay_date      DATE         NOT NULL,
    delay_minutes   INT          NOT NULL,
    delay_cause     VARCHAR(60)  NOT NULL,
    arrival_status  VARCHAR(20)  NOT NULL
);


SHOW TABLES;


SELECT COUNT(*) AS stations_count FROM stations;
SELECT COUNT(*) AS trains_count   FROM trains;
SELECT COUNT(*) AS bookings_count FROM bookings;
SELECT COUNT(*) AS delays_count   FROM delays;


SELECT * FROM stations LIMIT 5;


select travel_class, count(booking_id) as total_bookings, sum(fare) as revenue_generated
from bookings
group by travel_class
order by sum(fare) desc;

-- Q1: Revenue and bookings by travel class
SELECT
    travel_class,
    COUNT(*)                                    AS total_bookings,
    SUM(CASE WHEN booking_status = 'Confirmed' 
        THEN 1 ELSE 0 END)                      AS confirmed_bookings,
    ROUND(SUM(fare), 2)                         AS total_revenue,
    ROUND(AVG(fare), 2)                         AS avg_fare,
    ROUND(SUM(fare) * 100.0 / 
        SUM(SUM(fare)) OVER(), 2)               AS revenue_share_pct
FROM bookings
GROUP BY travel_class
ORDER BY total_revenue DESC;



-- Q1: Total revenue and bookings per travel class
SELECT
    travel_class,
    COUNT(*)                                    AS total_bookings,
    SUM(CASE WHEN booking_status = 'Confirmed'
             THEN 1 ELSE 0 END)                 AS confirmed_bookings,
    ROUND(SUM(fare), 0)                         AS total_revenue_inr,
    ROUND(AVG(fare), 0)                         AS avg_fare_inr
FROM bookings
GROUP BY travel_class
ORDER BY total_revenue_inr DESC;



-- Q2: Top 10 trains by total revenue
SELECT
    t.train_id,
    t.train_number,
    t.train_name,
    t.train_type,
    COUNT(b.booking_id)        AS total_bookings,
    ROUND(SUM(b.fare), 0)      AS total_revenue_inr
FROM bookings b
JOIN trains t ON b.train_id = t.train_id
WHERE b.booking_status != 'Cancelled'
GROUP BY t.train_id, t.train_number, t.train_name, t.train_type
ORDER BY total_revenue_inr DESC
LIMIT 10;


-- Q3: Monthly bookings and revenue trend
SELECT
    MONTH(journey_date)             AS month_number,
    MONTHNAME(journey_date)         AS month_name,
    COUNT(*)                        AS total_bookings,
    SUM(CASE WHEN booking_status = 'Confirmed'
             THEN 1 ELSE 0 END)     AS confirmed_bookings,
    ROUND(SUM(fare), 0)             AS total_revenue_inr
FROM bookings
GROUP BY MONTH(journey_date), MONTHNAME(journey_date)
ORDER BY month_number;


-- Q4: Cancellation rate per travel class
SELECT
    travel_class,
    COUNT(*)                                        AS total_bookings,
    SUM(CASE WHEN booking_status = 'Cancelled'
             THEN 1 ELSE 0 END)                     AS cancelled_bookings,
    ROUND(SUM(CASE WHEN booking_status = 'Cancelled'
                 THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2)     AS cancellation_rate_pct
FROM bookings
GROUP BY travel_class
ORDER BY cancellation_rate_pct DESC;



-- Q5: Top 10 busiest stations by departing bookings
SELECT
    s.station_code,
    s.station_name,
    s.city,
    s.state,
    COUNT(b.booking_id)     AS total_departures
FROM bookings b
JOIN stations s ON b.station_from = s.station_code
WHERE b.booking_status != 'Cancelled'
GROUP BY s.station_code, s.station_name, s.city, s.state
ORDER BY total_departures DESC
LIMIT 10;



-- Q6: Average occupancy rate by train type
-- Occupancy = confirmed bookings per train / total seats
SELECT
    t.train_type,
    COUNT(DISTINCT t.train_id)              AS number_of_trains,
    SUM(CASE WHEN b.booking_status = 'Confirmed'
             THEN 1 ELSE 0 END)             AS total_confirmed_bookings,
    ROUND(AVG(t.total_seats), 0)            AS avg_seat_capacity,
    ROUND(
        SUM(CASE WHEN b.booking_status = 'Confirmed'
                 THEN 1 ELSE 0 END) * 100.0
        / SUM(t.total_seats), 2
    )                                       AS occupancy_rate_pct
FROM bookings b
JOIN trains t ON b.train_id = t.train_id
GROUP BY t.train_type
ORDER BY occupancy_rate_pct DESC;




-- Q7: Top 10 most delayed trains (minimum 10 delay records)
SELECT
    t.train_id,
    t.train_number,
    t.train_name,
    t.train_type,
    COUNT(d.delay_id)                   AS total_records,
    SUM(CASE WHEN d.arrival_status = 'Delayed'
             THEN 1 ELSE 0 END)         AS delayed_count,
    ROUND(AVG(CASE WHEN d.arrival_status = 'Delayed'
                   THEN d.delay_minutes END), 1)  AS avg_delay_minutes
FROM delays d
JOIN trains t ON d.train_id = t.train_id
WHERE d.arrival_status = 'Delayed'
GROUP BY t.train_id, t.train_number, t.train_name, t.train_type
HAVING COUNT(d.delay_id) >= 10
ORDER BY avg_delay_minutes DESC
LIMIT 10;



-- Q8: Most common delay causes by season
SELECT
    CASE
        WHEN MONTH(delay_date) IN (12, 1, 2)  THEN 'Winter (Dec-Feb)'
        WHEN MONTH(delay_date) IN (3, 4, 5)   THEN 'Summer (Mar-May)'
        WHEN MONTH(delay_date) IN (6, 7, 8, 9) THEN 'Monsoon (Jun-Sep)'
        WHEN MONTH(delay_date) IN (10, 11)    THEN 'Post-Monsoon (Oct-Nov)'
    END                             AS season,
    delay_cause,
    COUNT(*)                        AS occurrence_count
FROM delays
WHERE arrival_status = 'Delayed'
GROUP BY season, delay_cause
ORDER BY season, occurrence_count DESC;



-- Q9: Revenue and transaction count by payment mode
SELECT
    payment_mode,
    COUNT(*)                    AS total_transactions,
    ROUND(SUM(fare), 0)         AS total_revenue_inr,
    ROUND(AVG(fare), 0)         AS avg_transaction_value
FROM bookings
WHERE booking_status != 'Cancelled'
GROUP BY payment_mode
ORDER BY total_revenue_inr DESC;


-- Q10: Top 15 routes by revenue
SELECT
    b.station_from,
    s1.city                     AS origin_city,
    b.station_to,
    s2.city                     AS destination_city,
    COUNT(b.booking_id)         AS total_bookings,
    ROUND(SUM(b.fare), 0)       AS total_revenue_inr
FROM bookings b
JOIN stations s1 ON b.station_from = s1.station_code
JOIN stations s2 ON b.station_to   = s2.station_code
WHERE b.booking_status != 'Cancelled'
GROUP BY b.station_from, s1.city, b.station_to, s2.city
ORDER BY total_revenue_inr DESC
LIMIT 15;

