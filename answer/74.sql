WITH rnk AS (
  SELECT sale_date,
         sale_amt,
         RANK() OVER (ORDER BY sale_amt DESC) AS rnk
    FROM `PizzaSales`
)
SELECT sale_date,
       sale_amt,
       rnk
  FROM rnk
  WHERE rnk <= 3