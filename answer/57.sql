SELECT `Chirdren`.emp, COUNT(`Parents`.emp) AS depth
  FROM `OrgChartNestedSets` Parents
        INNER JOIN `OrgChartNestedSets` Chirdren
          ON `Chirdren`.lft BETWEEN Parents.lft AND Parents.rgt
GROUP BY `Chirdren`.emp