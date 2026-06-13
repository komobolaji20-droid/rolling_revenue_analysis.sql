WITH DateCalender AS (
    SELECT
        MIN(order_date) AS CalenderDate,
        MAX(order_date) AS EndDate
    FROM retail_ecommerce_final
    UNION ALL
    SELECT
        DATEADD(day,1,CalenderDate),
        EndDate
    FROM DateCalender
    WHERE CalenderDate < EndDate
),
DailyRevenue AS (
    SELECT
        c.CalenderDate,
        SUM(ISNULL(r.net_revenue,0)) AS Dailytotal
    FROM DateCalender AS c
    LEFT JOIN retail_ecommerce_final r
        ON c.CalenderDate = r.order_date
    GROUP BY c.CalenderDate
),
FinalCal AS (
    SELECT
        CalenderDate,
        AVG(Dailytotal) OVER(ORDER BY CalenderDate
        ROWS BETWEEN 6 PRECEDING AND CURRENT ROW) AS Rollingavg
    FROM DailyRevenue
)
SELECT
    CalenderDate,
    FORMAT(Rollingavg, 'N2') AS [7_Day_Avg],
    FORMAT(Rollingavg/NULLIF(LAG(Rollingavg,7) OVER(
    ORDER BY CalenderDate),0) -1,'P2') AS [Wow_Change],
    DATENAME(WEEKDAY,CalenderDate) AS Day_of_the_week
FROM FinalCal
ORDER BY CalenderDate DESC
OPTION (MAXRECURSION 0);
