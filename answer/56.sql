SELECT *
  FROM `OrgChartAdj` O1
 WHERE NOT EXISTS (
    SELECT 1
      FROM `OrgChartAdj` O2
     WHERE O2.boss = O1.emp
 )    