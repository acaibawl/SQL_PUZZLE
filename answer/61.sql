SELECT emp, LENGTH(path) - LENGTH(REPLACE(path, '/', '')) -1 AS depth
  FROM `OrgChartPath`