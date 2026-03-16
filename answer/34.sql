SELECT *
  FROM `Items` A
        INNER JOIN `Items` B
          ON A.i <> B.i
ORDER BY A.i, B.i;