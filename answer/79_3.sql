SELECT customer_id,
       seq,
       ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY seq) AS first_seq,
       ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY seq DESC) AS last_seq
  FROM `Receipts`