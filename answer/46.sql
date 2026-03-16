SELECT time_id,
       response_time,
       ROW_NUMBER() OVER (ORDER BY response_time) AS time_rank
  FROM `ResponseTimes`
ORDER BY time_rank