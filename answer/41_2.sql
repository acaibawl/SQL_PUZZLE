SELECT num,
       CASE WHEN num + 1 <> LEAD(num, 1) OVER (ORDER BY num)
            THEN '歯抜けあり'
            ELSE '歯抜けなし' END result
  FROM `Gaps`