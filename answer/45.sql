SELECT deal_date,
       ticker_symbol,
       stock_price,
       CASE WHEN stock_price > LAG(stock_price, 1) OVER W_TREND THEN 'up'
            WHEN stock_price < LAG(stock_price, 1) OVER W_TREND THEN 'down'
            ELSE '-' END AS trend
    FROM `StockPrice`
WINDOW W_TREND AS (PARTITION BY ticker_symbol ORDER BY deal_date);