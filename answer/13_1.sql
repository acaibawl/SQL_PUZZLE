SELECT
  order_nbr,
  MAX(CASE WHEN sch_seq = 1 THEN sch_date END) AS processed,
  MAX(CASE WHEN sch_seq = 2 THEN sch_date END) AS completed,
  MAX(CASE WHEN sch_seq = 3 THEN sch_date END) AS confirmed
FROM `ServiceSchedule`
GROUP BY order_nbr