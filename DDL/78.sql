CREATE TABLE Boxes
(
  box_id CHAR(1) NOT NULL,
  dimension CHAR(1) NOT NULL,
  low INTEGER NOT NULL,
  high INTEGER NOT NULL,
    CHECK (low < high),
    CONSTRAINT PK_Boxes PRIMARY KEY (box_id, dimension)
)