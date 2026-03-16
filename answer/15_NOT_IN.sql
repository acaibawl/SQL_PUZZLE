SELECT
  *
FROM `Class_A` A
WHERE A.birthday NOT IN (SELECT B.birthday
                 FROM `Class_B` B
   )