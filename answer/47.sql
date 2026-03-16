SELECT time_id,
       response_time,
       NTILE(4) OVER (ORDER BY response_time) AS tile
  FROM `ResponseTimes`
ORDER BY tile;