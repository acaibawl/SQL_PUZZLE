WITH TMP AS (
  SELECT emp_id,
        issued_date,
        badge_status,
        COUNT(*) OVER (PARTITION BY emp_id) AS cnt
    FROM `Badges`
   WHERE badge_status = 'A'
)
SELECT *
  FROM TMP
 WHERE cnt >= 2;;