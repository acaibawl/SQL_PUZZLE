WITH TMP AS (
  SELECT parent
    FROM `Closure`
   GROUP BY parent
  HAVING COUNT(*) = 1
)
SELECT O.emp
  FROM `OrgChart` O
        INNER JOIN `TMP`
          ON O.tree_id = TMP.parent