SELECT B1.box_id,
        B2.box_id
  FROM `Boxes` B1
        INNER JOIN `Boxes` B2
          ON `B1`.box_id < `B2`.box_id
          AND `B1`.dimension = `B2`.dimension
          AND ((B1.high BETWEEN B2.low AND B2.high)
               OR (B2.high BETWEEN B1.low AND B1.high))
GROUP BY `B1`.box_id, `B2`.box_id
HAVING COUNT(*) = 2