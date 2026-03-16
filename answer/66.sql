WITH TMP AS (
  SELECT *
    FROM `OrgChart` O
          INNER JOIN `Closure` C
            ON O.tree_id = C.child
    WHERE O.emp = '香川'
)
SELECT O.emp
  FROM `OrgChart` O
        INNER JOIN TMP
          ON O.tree_id = TMP.parent