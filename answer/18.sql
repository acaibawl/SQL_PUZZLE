WITH TMP AS (
  SELECT customer_id,
         seq,
         price,
         NTH_VALUE(seq, 3) OVER (PARTITION BY customer_id ORDER BY seq ASC) AS third_seq
    FROM `Receipts`
) SELECT *
    FROM `TMP`
   WHERE seq = third_seq;