SELECT `Parents`.emp AS Boss
  FROM `OrgChartNestedSets` Parents
        INNER JOIN `OrgChartNestedSets` Chirdren
          ON `Chirdren`.lft BETWEEN Parents.lft AND Parents.rgt
  WHERE `Chirdren`.emp = '香川'
GROUP BY `Parents`.emp;