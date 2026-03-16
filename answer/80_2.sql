WITH TMP AS (
  SELECT MAX(product_id)
      FROM `Products`
     GROUP BY name, price
)
SELECT *
  FROM `Products`
  WHERE product_id NOT IN (
    SELECT * FROM TMP
  )