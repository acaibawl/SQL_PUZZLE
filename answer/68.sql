WITH TMP AS (
  SELECT parent,
         COUNT(*) AS cnt,
         ROW_NUMBER() OVER (ORDER BY COUNT(*) DESC) AS rnk
    FROM `Closure`
   GROUP BY parent
)
SELECT O.emp
  FROM `OrgChart` O
        INNER JOIN `TMP`
          ON O.tree_id = TMP.parent
  WHERE TMP.rnk = 1;