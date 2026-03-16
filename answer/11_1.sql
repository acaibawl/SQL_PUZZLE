SELECT
    ROW_NUMBER() OVER (ORDER BY letter) AS row_num
  FROM `Alphabet`