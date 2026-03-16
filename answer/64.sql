SELECT *
  FROM `OrgChartPath`
 WHERE emp = REPLACE(path, '/', '');