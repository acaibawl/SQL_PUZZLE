SELECT *
  FROM `OrgChartNestedSets` Parent
 WHERE NOT EXISTS (
    SELECT 1
      FROM `OrgChartNestedSets` Children
     WHERE `Children`.lft > Parent.lft
            AND `Children`.rgt < Parent.rgt
  )