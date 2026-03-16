SELECT
  *
FROM `Class_A` A
WHERE NOT EXISTS (SELECT 1
                    FROM `Class_B` B
                   WHERE A.birthday = B.birthday)