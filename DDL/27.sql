CREATE TABLE tbl_A
(
  keycol CHAR(1) NOT NULL,
  c1 INTEGER,
  c2 INTEGER,
  c3 INTEGER,
    CONSTRAINT pk_tbl_A PRIMARY KEY (keycol)
);

CREATE TABLE tbl_B
(
  keycol CHAR(1) NOT NULL,
  c1 INTEGER,
  c2 INTEGER,
  c3 INTEGER,
    CONSTRAINT pk_tbl_B PRIMARY KEY (keycol)
);

