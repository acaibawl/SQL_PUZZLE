WITH TMP AS (
  SELECT MAX(CASE WHEN color IS NOT NULL THEN lvl END) AS lc,
         MAX(CASE WHEN length IS NOT NULL THEN lvl END) AS ll,
         MAX(CASE WHEN width IS NOT NULL THEN lvl END) AS lw,
         MAX(CASE WHEN hgt IS NOT NULL THEN lvl END) AS lh
    FROM `Materials`
)
SELECT (SELECT color FROM `Materials` WHERE lvl = lc) AS color,
       (SELECT length FROM `Materials` WHERE lvl = ll) AS length,
       (SELECT width FROM `Materials` WHERE lvl = lw) AS width,
       (SELECT hgt FROM `Materials` WHERE lvl = lh) AS hgt
  FROM TMP