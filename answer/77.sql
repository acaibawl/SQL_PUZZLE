SELECT L1.line_id,
       L2.line_id
  FROM `Lines` L1
       INNER JOIN `Lines` L2
          ON `L1`.line_id < `L2`.line_id
          AND ((L1.high BETWEEN L2.low AND L2.high)
               OR (L2.high BETWEEN L1.low AND L1.high))