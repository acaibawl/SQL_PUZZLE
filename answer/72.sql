SELECT col_id
  FROM `ArrayTblRow`
 WHERE val = 1
GROUP BY col_id
HAVING COUNT(*) = 2;