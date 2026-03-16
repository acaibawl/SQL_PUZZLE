SELECT
  project_id
FROM
  `Projects`
GROUP BY
  project_id
HAVING
  SUM(CASE WHEN work_nbr = 0 AND work_status = 'C' THEN 1
           WHEN work_nbr <> 0 AND work_status = 'W' THEN 1
           ELSE 0 END) = COUNT(*);