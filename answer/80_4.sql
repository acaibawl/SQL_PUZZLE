WITH TMP AS (
  SELECT product_id,
         name,
         price,
         ROW_NUMBER() OVER (PARTITION BY name, price ORDER BY product_id ASC) AS row_num
    FROM `Products`
)
SELECT product_id
  FROM `TMP`
 WHERE row_num > 1