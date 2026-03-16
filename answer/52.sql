WITH TMP AS (
  SELECT income,
         COUNT(*) AS cnt,
         MAX(COUNT(*)) OVER () AS max_cnt
  FROM `Graduates`
  GROUP BY income
)
SELECT *
  FROM TMP
WHERE cnt = max_cnt