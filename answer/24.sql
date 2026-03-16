WITH TMP AS(
  SELECT T1.start_date, T2.end_date
      FROM `Timesheets` T1, `Timesheets` T2, `Timesheets` T3
     WHERE T1.start_date <= T2.start_date
     GROUP BY T1.start_date, T2.end_date
     HAVING COUNT(
      CASE WHEN (T1.start_date > T3.start_date
                 AND T1.start_date <= T3.end_date) -- 条件(1) -a
                OR (T2.end_date >= T3.start_date
                    AND T2.end_date < T3.end_date) -- 条件(1) -b
            THEN 1 END) = 0
)
SELECT start_date,
       MIN(end_date) AS end_date
  FROM TMP
 GROUP BY start_date
