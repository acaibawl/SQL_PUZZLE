CREATE TABLE `Lines`
(
  line_id CHAR(1) NOT NULL,
  dimension CHAR(1) NOT NULL,
  low INTEGER NOT NULL,
  high INTEGER NOT NULL,
    CONSTRAINT PK_Lines PRIMARY KEY (line_id, dimension),
    CHECK (low < high)
)