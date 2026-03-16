SELECT
  *
FROM `Class_A` A
WHERE A.birthday IN (SELECT B.birthday
                 FROM `Class_B` B
   )