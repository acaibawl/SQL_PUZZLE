WITH TMP AS (
  SELECT customer_id,
         seq,
         FIRST_VALUE(price) OVER (PARTITION BY customer_id ORDER BY seq ASC) AS first_price,
         FIRST_VALUE(price) OVER (PARTITION BY customer_id ORDER BY seq DESC) AS last_price
    FROM `Receipts`
)
SELECT customer_id,
       seq,
       last_price - first_price AS price_diff
  FROM `TMP`