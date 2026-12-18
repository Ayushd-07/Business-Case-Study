create database skyroutes;
use skyroutes;

CREATE TABLE flights (
    FlightID VARCHAR(10),
    RouteCode VARCHAR(10),
    Origin VARCHAR(5),
    Destination VARCHAR(5),
    FlightDate DATE,
    FlightDurationMins INT,
    AircraftType VARCHAR(50),
    SeatsAvailable INT,
    SeatsSold INT,
    Revenue DECIMAL(12, 2),
    OperationalCost DECIMAL(12, 2)
);

SET GLOBAL local_infile = 1;

LOAD DATA LOCAL INFILE 'E:/Bsc/Practical_Project/files/AirlineRoutesData.csv'
INTO TABLE flights
FIELDS TERMINATED BY ','
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;
-- Query OK, 360 rows affected (0.766 sec)
-- Records: 360  Deleted: 0  Skipped: 0  Warnings: 0




-- 1. Top 10 most frequent routes
select RouteCode, COUNT(*) as total_flights from flights
group by RouteCode
order by total_flights desc limit 10;
-- +-----------+---------------+
-- | RouteCode | total_flights |
-- +-----------+---------------+
-- | BOM-DEL   |            40 |
-- | BOM-DXB   |            34 |
-- | DEL-CCU   |            34 |
-- | DEL-BLR   |            33 |
-- | BOM-MAA   |            27 |
-- | BOM-BLR   |            23 |
-- | DEL-DXB   |            22 |
-- | BLR-HYD   |            21 |
-- | BOM-SIN   |            21 |
-- | DEL-AMD   |            19 |
-- +-----------+---------------+



-- 2. Average revenue, cost, and profit per route
select RouteCode, AVG(Revenue) as avg_revenue, AVG(OperationalCost) as avg_cost, AVG(Revenue - OperationalCost) as avg_profit from flights
group by RouteCode
order by avg_profit desc;
-- +-----------+-----------------+-----------------+-----------------+
-- | RouteCode | avg_revenue     | avg_cost        | avg_profit      |
-- +-----------+-----------------+-----------------+-----------------+
-- | BOM-SIN   |  5018972.481429 |  3476694.900476 |  1542277.580952 |
-- | BOM-DXB   |  3216024.468824 |  1917399.898529 |  1298624.570294 |
-- | DEL-DXB   |  3583677.116818 |  2404830.934545 |  1178846.182273 |
-- | DEL-BKK   |  2910230.974444 |  1886478.637778 |  1023752.336667 |
-- | DEL-LHR   | 13697743.620000 | 13218179.260000 |   479564.360000 |
-- | DEL-BLR   |  1180066.572121 |   773929.906061 |   406136.666061 |
-- | BOM-DEL   |   931740.482000 |   648361.549000 |   283378.933000 |
-- | DEL-CCU   |   959842.930882 |   679797.887941 |   280045.042941 |
-- | BOM-GOI   |   670280.580588 |   425106.608235 |   245173.972353 |
-- | BOM-MAA   |   783317.068148 |   540091.299630 |   243225.768519 |
-- | BOM-BLR   |   706310.163043 |   520370.921739 |   185939.241304 |
-- | DEL-AMD   |   657984.780526 |   508923.991053 |   149060.789474 |
-- | BLR-HYD   |   538962.895714 |   405026.823333 |   133936.072381 |
-- | MAA-CCU   |   506749.329474 |   695139.062105 |  -188389.732632 |
-- | BOM-LHR   |  9893682.027143 | 18916347.115000 | -9022665.087857 |
-- +-----------+-----------------+-----------------+-----------------+



-- 3. Routes where average profit is negative
select RouteCode, AVG(Revenue - OperationalCost) as avg_profit from flights
group by RouteCode having AVG(Revenue - OperationalCost) < 0;
-- +-----------+-----------------+
-- | RouteCode | avg_profit      |
-- +-----------+-----------------+
-- | BOM-LHR   | -9022665.087857 |
-- | MAA-CCU   |  -188389.732632 |
-- +-----------+-----------------+



-- 4. Seat occupancy % for each route
select RouteCode, ROUND(SUM(SeatsSold) * 100.0 / SUM(SeatsAvailable), 2) as occupancy_pct from flights
group by RouteCode
order by occupancy_pct desc;
-- +-----------+---------------+
-- | RouteCode | occupancy_pct |
-- +-----------+---------------+
-- | BOM-DXB   |         85.14 |
-- | DEL-LHR   |         83.50 |
-- | BOM-DEL   |         82.90 |
-- | DEL-AMD   |         82.85 |
-- | BOM-GOI   |         82.27 |
-- | BOM-SIN   |         81.71 |
-- | DEL-BLR   |         81.67 |
-- | DEL-BKK   |         81.42 |
-- | BOM-MAA   |         80.74 |
-- | BLR-HYD   |         80.32 |
-- | DEL-CCU   |         79.54 |
-- | DEL-DXB   |         78.66 |
-- | BOM-BLR   |         76.01 |
-- | MAA-CCU   |         61.13 |
-- | BOM-LHR   |         60.62 |
-- +-----------+---------------+



-- 5. Monthly profit trend per route
select DATE_FORMAT(FlightDate, '%Y-%m') as Month,
       COUNT(*) as total_flights,
       ROUND(SUM(Revenue - OperationalCost), 2) as total_profit from flights
group by Month
order by Month;
-- +---------+---------------+--------------+
-- | Month   | total_flights | total_profit |
-- +---------+---------------+--------------+
-- | 2026-01 |            36 |   4676130.28 |
-- | 2026-02 |            25 |   4742025.64 |
-- | 2026-03 |            38 |  12741160.81 |
-- | 2026-04 |            25 |   1729728.51 |
-- | 2026-05 |            30 |  21784156.11 |
-- | 2026-06 |            39 |   3836654.73 |
-- | 2026-07 |            27 |  -3734166.64 |
-- | 2026-08 |            37 |  -3689020.57 |
-- | 2026-09 |            37 |   3641956.75 |
-- | 2026-10 |            30 |   8668348.42 |
-- | 2026-11 |            24 |   1150825.64 |
-- | 2026-12 |            12 |   -993467.58 |
-- +---------+---------------+--------------+



-- 6. Domestic vs International profitability
select 
    case when Origin in ('BOM', 'DEL', 'BLR', 'CCU', 'MAA', 'HYD', 'AMD', 'GOI') and Destination in ('BOM', 'DEL', 'BLR', 'CCU', 'MAA', 'HYD', 'AMD', 'GOI') then 'Domestic' 
    else 'International' end as route_type, COUNT(*) as total_flights, AVG(Revenue - OperationalCost) as avg_profit, SUM(Revenue - OperationalCost) as total_profit from flights
group by route_type;
+---------------+---------------+---------------+--------------+
-- | route_type    | total_flights | avg_profit    | total_profit |
-- +---------------+---------------+---------------+--------------+
-- | International |           127 |  25339.133150 |   3218069.91 |
-- | Domestic      |           233 | 220327.305536 |  51336262.19 |
-- +---------------+---------------+---------------+--------------+



-- 7. Rank routes by revenue per minute
select RouteCode, ROUND(SUM(Revenue) / SUM(FlightDurationMins), 2) as rev_per_min from flights
group by RouteCode
order by rev_per_min desc;
-- +-----------+-------------+
-- | RouteCode | rev_per_min |
-- +-----------+-------------+
-- | DEL-LHR   |    24787.31 |
-- | BOM-LHR   |    17223.52 |
-- | BOM-DXB   |    16132.32 |
-- | DEL-DXB   |    15655.46 |
-- | BOM-SIN   |    14687.63 |
-- | DEL-BKK   |    11294.56 |
-- | BOM-GOI   |     9000.61 |
-- | BLR-HYD   |     7535.43 |
-- | DEL-AMD   |     7238.98 |
-- | DEL-BLR   |     7157.18 |
-- | BOM-DEL   |     7094.92 |
-- | BOM-BLR   |     6963.19 |
-- | DEL-CCU   |     6863.23 |
-- | BOM-MAA   |     6709.89 |
-- | MAA-CCU   |     3512.67 |
-- +-----------+-------------+