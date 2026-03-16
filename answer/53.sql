WITH TMP AS (
  SELECT FIRST_VALUE(color) IGNORE NULLS OVER W_MATERIALS AS color_max,
         FIRST_VALUE(length) IGNORE NULLS OVER W_MATERIALS AS length_max,
         FIRST_VALUE(width) IGNORE NULLS OVER W_MATERIALS AS width_max,
         FIRST_VALUE(hgt) IGNORE NULLS OVER W_MATERIALS AS hgt_max
    FROM `Materials`
   WINDOW W_MATERIALS AS (ORDER BY lvl DESC)
)
SELECT MAX(color_max) AS color,
       MAX(length_max) AS length,
       MAX(width_max) AS width,
       MAX(hgt_max) AS hgt
  FROM TMP