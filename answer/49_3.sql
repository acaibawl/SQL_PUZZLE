WITH TMP AS(
  SELECT weight,
         2 * ROW_NUMBER() OVER (ORDER BY weight) - COUNT(*) OVER () AS diff
    FROM `Weights`
)SELECT * FROM TMP