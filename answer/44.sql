SELECT deal_date,
       ticker_symbol,
       AVG(stock_price) OVER (PARTITION BY ticker_symbol
                        ORDER BY deal_date
                        ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) AS moving_avg
  FROM `StockPrice`