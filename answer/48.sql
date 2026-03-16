SELECT time_id,
       response_time,
       MOD(time_id, 4) AS modulo
  FROM `ResponseTimes`
ORDER BY time_id;