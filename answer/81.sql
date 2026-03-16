SELECT month_id,
       month_name,
       cumulative_sales - COALESCE(LAG(cumulative_sales, 1) OVER (ORDER BY month_id), 0) AS monthly_sales
  FROM `MontylySales`