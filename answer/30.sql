SELECT C.id AS id,
       COALESCE(C.name, D.name) AS name
  FROM `Class_C` C LEFT OUTER JOIN `Class_D` D
    ON C.id = D.id
UNION
SELECT D.id AS id,
       COALESCE(D.name, C.name) AS name
  FROM `Class_D` D LEFT OUTER JOIN `Class_C` C
    ON D.id = C.id