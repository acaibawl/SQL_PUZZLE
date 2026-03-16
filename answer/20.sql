SELECT key_col,
       GREATEST(COALESCE(x, y), COALESCE(y, x)) AS result
  FROM `Variables`