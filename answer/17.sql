WITH TMP AS (
  SELECT customer_id,
         seq,
         price,
         FIRST_VALUE(seq) OVER (PARTITION BY customer_id ORDER BY seq ASC) AS min_seq
    FROM `Receipts`
) SELECT * 
   FROM `TMP`
  WHERE seq = min_seq;