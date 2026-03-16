WITH TMP AS(
  SELECT num AS data_val,
         ROW_NUMBER() OVER (ORDER BY num) AS data_seq,
         num - ROW_NUMBER() OVER (ORDER BY num) AS absent_data_grp
    FROM `Line`
)
SELECT MIN(data_val) AS start_num,
        MAX(data_val) AS end_num,
        COUNT(*) AS length
  FROM `TMP`
 GROUP BY absent_data_grp