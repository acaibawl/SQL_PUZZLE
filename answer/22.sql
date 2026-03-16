WITH RECURSIVE Explosion (name, pcode, new_pcode, depth)
AS
(
  SELECT name, pcode, new_pcode, 1 As depth
    FROM `PostalHistory`
   WHERE name = 'A'
   AND new_pcode IS NULL -- 探索の開始点
   UNION ALL
   SELECT Child.name, Child.pcode, Child.new_pcode, Parent.depth + 1
     FROM Explosion Parent
       INNER JOIN `PostalHistory` Child
         ON `Parent`.pcode = `Child`.new_pcode
         AND `Parent`.name = `Child`.name 
) SELECT name, pcode, new_pcode
  FROM Explosion
 WHERE depth = (SELECT MAX(depth)
                  FROM Explosion);