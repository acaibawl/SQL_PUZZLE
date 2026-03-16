WITH RECURSIVE NumberGenerate (num) AS
(SELECT 1 AS num
UNION ALL
SELECT num + 1 AS num
  FROM NumberGenerate
 WHERE num < 99
) SELECT num
  FROM NumberGenerate;
