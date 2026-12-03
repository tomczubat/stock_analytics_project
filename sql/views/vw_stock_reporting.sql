CREATE OR ALTER VIEW dbo.vw_stock_reporting
AS
WITH base AS (

    SELECT
        date,
        ticker,
        open_price,
        high_price,
        low_price,
        close_price,
        volume
    FROM dbo.fact_daily_performance

),

price_analysis AS (

    SELECT
        *,
        close_price - open_price AS daily_price_change,

        ROUND(
            ((close_price - open_price) / NULLIF(open_price, 0)) * 100,
            2
        ) AS daily_percent_change
    FROM base

)

SELECT
    date,
    YEAR(date) AS year,
    DATENAME(MONTH, date) AS month,
    MONTH(date) AS month_num,
    DATEPART(QUARTER, date) AS quarter,
    ticker,
    open_price,
    high_price,
    low_price,
    close_price,
    volume,
    daily_price_change,
    daily_percent_change
FROM price_analysis;