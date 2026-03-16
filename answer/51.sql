SELECT shop_id,
       sale_date,
       sales_amt,
       SUM(sales_amt) OVER (PARTITION BY shop_id ORDER BY sale_date) AS cumlative_amt,
       COUNT(*) OVER () AS cnt,
       AVG(sales_amt) OVER () AS avg_amt
  FROM `SalesIcecream`