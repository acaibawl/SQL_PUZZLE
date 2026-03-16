SELECT product_id
  FROM `Products`
EXCEPT
SELECT MAX(product_id)
  FROM `Products`
  GROUP BY name, price