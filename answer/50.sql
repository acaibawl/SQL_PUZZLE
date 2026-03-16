SELECT shop_id,
       sale_date,
       sales_amt,
       SUM(sales_amt) OVER (PARTITION BY shop_id ORDER BY sale_date) AS cumulative_sales
  FROM `SalesIcecream`