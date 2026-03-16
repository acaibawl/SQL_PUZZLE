SELECT project_id
  FROM `Projects` AS P1
 WHERE work_nbr = 0
   AND work_status = 'C'
   AND 'W' = ALL (SELECT work_status
                    FROM `Projects` AS P2
                   WHERE `P2`.work_nbr <> 0
                     AND P1.project_id = P2.project_id
   )