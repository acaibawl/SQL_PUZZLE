SELECT O1.emp,
       (
        SELECT emp
          FROM `OrgChartPath`
         WHERE path = MAX(O2.path)
       ) AS level_0,
       (
        SELECT emp
          FROM `OrgChartPath`
         WHERE path = MAX(O3.path)
       ) AS level_1,
       (
        SELECT emp
          FROM `OrgChartPath`
         WHERE path = MAX(O4.path)
       ) AS level_2
  FROM `OrgChartPath` O1
        LEFT OUTER JOIN `OrgChartPath` O2
          ON O1.path LIKE CONCAT(O2.path, '_%')
        LEFT OUTER JOIN `OrgChartPath` O3
          ON O2.path LIKE CONCAT(O3.path, '_%')
        LEFT OUTER JOIN `OrgChartPath` O4
          ON O3.path LIKE CONCAT(O4.path, '_%')
GROUP BY O1.emp