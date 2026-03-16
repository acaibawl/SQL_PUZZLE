-- 9-2をサブクエリからCTEに変更
WITH TMP AS (
  SELECT project_id,
        SUM(CASE WHEN work_nbr <> 0 AND work_status = 'W' THEN 1
                WHEN work_nbr = 0 AND work_status = 'C' THEN 1
                ELSE 0 END) OVER (PARTITION BY project_id) AS status_flag,
        COUNT(*) OVER (PARTITION BY project_id) AS cnt
  FROM `Projects`
)
SELECT DISTINCT project_id
  FROM TMP
WHERE status_flag = cnt;