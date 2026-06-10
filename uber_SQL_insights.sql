--Trip Status Distribution
SELECT
    "Status",
    COUNT(*) AS total_requests
FROM uberrequest
GROUP BY "Status"
ORDER BY total_requests DESC;


--Demand Gap %
SELECT
    COUNT(*) AS total_requests,
    SUM(CASE
        WHEN "Status" IN ('Cancelled','No Cars Available')
        THEN 1 ELSE 0 END) AS failed_requests,
    ROUND(
        SUM(CASE
            WHEN "Status" IN ('Cancelled','No Cars Available')
            THEN 1 ELSE 0 END) * 100.0 / COUNT(*),2
    ) AS demand_gap_percentage
FROM uberrequest;

--Peak Demand Hours 
SELECT
    "Request_Hour" ,
    COUNT(*) AS total_requests
FROM uberrequest
GROUP BY "Request_Hour"
ORDER BY total_requests DESC;

--Hour-wise Cancellation Analysis
SELECT
    "Request_Hour",
    COUNT(*) AS cancelled_requests
FROM uberrequest
WHERE "Status" = 'Cancelled'
GROUP BY "Request_Hour"
ORDER BY cancelled_requests DESC;

--Pickup Point Performance
SELECT
    "Pickup point",
    "Status",
    COUNT(*) AS total_requests
FROM uberrequest
GROUP BY "Pickup point", "Status"
ORDER BY "Pickup point";

--No Cars Available
SELECT
    'Pickup point' ,
    COUNT(*) AS no_car_requests
FROM uberrequest
WHERE "Status" = 'No Cars Available'
GROUP BY "Pickup point"
ORDER BY no_car_requests DESC;

--Day-wise Demand
SELECT
    "Request_Day",
    COUNT(*) AS total_requests
FROM uberrequest
GROUP BY "Request_Day"
ORDER BY total_requests DESC;

--Top 10 Drivers by Completed Trip
SELECT
    "Driver id",
    COUNT(*) AS completed_trips
FROM uberrequest
WHERE "Status" = 'Trip Completed'
GROUP BY "Driver id"
ORDER BY completed_trips DESC
LIMIT 10;