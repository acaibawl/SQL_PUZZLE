WITH TMP AS (
  SELECT *,
         CASE WHEN pref_name IN ('徳島', '香川', '愛媛', '高知') THEN '四国'
              WHEN pref_name IN ('福岡', '佐賀', '長崎') THEN '九州'
              ELSE 'その他'
         END AS 'region'
    FROM `PopTbl`
)
SELECT region, SUM(population) AS population
  FROM `TMP`
GROUP BY region;

-- 生成したラベル列を同じクエリ内のGROUP BYで使用することもできます。
SELECT 
         CASE WHEN pref_name IN ('徳島', '香川', '愛媛', '高知') THEN '四国'
              WHEN pref_name IN ('福岡', '佐賀', '長崎') THEN '九州'
              ELSE 'その他'
         END AS 'region'
         , SUM(population) AS population
    FROM `PopTbl`
GROUP BY region;