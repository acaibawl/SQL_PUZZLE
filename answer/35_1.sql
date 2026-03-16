SELECT *
  FROM `Items` A
        INNER JOIN `Items` B
          ON A.i <> B.i
        INNER JOIN `Items` C
          ON B.i <> C.i AND A.i <> C.i
ORDER BY A.i, B.i, C.i;