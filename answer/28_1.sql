-- 一方にしかkeyが存在しない行はcntが1になるので抽出できない
WITH TMP AS (
  SELECT *
    FROM `tbl_A`
   UNION
  SELECT *
    FROM `tbl_B`
)
SELECT keycol,
       COUNT(*) AS cnt
  FROM `TMP`
GROUP BY keycol
HAVING COUNT(*) >= 2