-- MySQLでは、GREATEST関数はNULLを含むとNULLを返すため、NULLを0に置き換える必要がある
SELECT key_col,
       GREATEST(x, y) AS result
  FROM `Variables`