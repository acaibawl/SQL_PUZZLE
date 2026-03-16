WITH RECURSIVE Traversal (emp, boss, depth) AS (
  SELECT O1.emp, O1.boss, 1 AS depth
    FROM `OrgChartAdj` O1
   WHERE O1.boss IS NULL
  UNION ALL
  SELECT O2.emp, O2.boss, T.depth + 1
    FROM `OrgChartAdj` O2
          INNER JOIN Traversal T
            ON O2.boss = T.emp
)
SELECT emp, boss, depth
  FROM Traversal;