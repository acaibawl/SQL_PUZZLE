CREATE TABLE Relation
(
  followee INTEGER,
  follower INTEGER,
    CONSTRAINT pk_Relation PRIMARY KEY (followee, follower)
)