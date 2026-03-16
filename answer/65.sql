SELECT O.emp,
       COUNT(*) AS depth
  FROM `OrgChart` O
        INNER JOIN `Closure` C
          ON O.tree_id = C.child
 GROUP BY O.emp
 ORDER BY depth;