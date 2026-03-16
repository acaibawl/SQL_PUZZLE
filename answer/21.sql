SELECT key_col,
       GREATEST(
        COALESCE(x, y, z),
        COALESCE(x, z, y),
        COALESCE(y, x, z),
        COALESCE(y, z, x),
        COALESCE(z, x, y),
        COALESCE(z, y, x)
        ) AS result
  FROM `Variables`