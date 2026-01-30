create database airlineroute;
use airlineroute;

select * from flightdatapr;




SELECT
    RouteCode,
    COUNT(*) AS total_flights
FROM flightdatapr
GROUP BY RouteCode
ORDER BY total_flights DESC
LIMIT 10;

SELECT
    RouteCode,
    AVG(Revenue) AS avg_revenue,
    AVG(OperationalCost) AS avg_cost,
    AVG(Revenue - OperationalCost) AS avg_profit
FROM flightdatapr
GROUP BY RouteCode;

SELECT
    RouteCode,
    AVG(Revenue - OperationalCost) AS avg_profit
FROM flightdatapr
GROUP BY RouteCode
HAVING AVG(Revenue - OperationalCost) < 0;

SELECT
    RouteCode,
    ROUND(
        (SUM(SeatsSold) * 100.0 / SUM(SeatsAvailable)),
        2
    ) AS seat_occupancy_percent
FROM flightdatapr
GROUP BY RouteCode;

SELECT
    RouteCode,
    EXTRACT(YEAR FROM FlightDate) AS year,
    EXTRACT(MONTH FROM FlightDate) AS month,
    SUM(Revenue - OperationalCost) AS monthly_profit
FROM flightdatapr
GROUP BY RouteCode, year, month
ORDER BY RouteCode, year, month;

SELECT
    CASE
        WHEN Origin IN ('BOM','DEL','BLR','MAA','HYD')
         AND Destination IN ('BOM','DEL','BLR','MAA','HYD')
        THEN 'Domestic'
        ELSE 'International'
    END AS route_type,
    SUM(Revenue - OperationalCost) AS total_profit,
    AVG(Revenue - OperationalCost) AS avg_profit
FROM flightdatapr
GROUP BY route_type;

SELECT
    RouteCode,
    ROUND(
        SUM(Revenue) / SUM(FlightDurationMins),
        2
    ) AS revenue_per_minute,
    RANK() OVER (
        ORDER BY SUM(Revenue) / SUM(FlightDurationMins) DESC
    ) AS route_rank
FROM flightdatapr
GROUP BY RouteCode;
