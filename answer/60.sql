SELECT *
  FROM `OrgChartNestedSets` Children
  WHERE NOT EXISTS (
    SELECT 1
      FROM `OrgChartNestedSets` Parent
     WHERE `Parent`.lft < `Children`.lft
            AND `Parent`.rgt > `Children`.rgt
  )