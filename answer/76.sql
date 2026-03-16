SELECT CASE WHEN height BETWEEN 150 AND 159 THEN '150cm台'
            WHEN height BETWEEN 160 AND 169 THEN '160cm台'
            WHEN height BETWEEN 170 AND 179 THEN '170cm台'
            WHEN height >= 180 THEN '180cm以上'
       END AS height_range
       , COUNT(*) AS count
  FROM `Heights`
GROUP BY height_range
ORDER BY height_range;