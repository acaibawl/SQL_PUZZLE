WITH TMP AS (
  SELECT num,
         MAX(num) OVER (ORDER BY num ROWS BETWEEN 2 FOLLOWING AND 2 FOLLOWING) AS end_num
    FROM `Line`
)
SELECT num, '~', num + 2 AS end_seq
  FROM TMP
 WHERE end_num - num = 2