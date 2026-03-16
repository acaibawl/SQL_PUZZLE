SELECT *
  FROM `OrgChartPath` Parents
 WHERE NOT EXISTS (
    SELECT 1
      FROM `OrgChartPath` Children
     WHERE `Children`.path LIKE CONCAT(`Parents`.path, '_%')
 )