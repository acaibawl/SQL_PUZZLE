SELECT followee, follower
  FROM `Relation`
INTERSECT
SELECT follower, followee
  FROM `Relation`