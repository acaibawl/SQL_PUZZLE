CREATE TABLE StockPrice
(
  deal_date DATE,
  ticker_symbol CHAR(4),
  stock_price INTEGER,
    CONSTRAINT pk_StockPrice PRIMARY KEY (deal_date, ticker_symbol)
)