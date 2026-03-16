CREATE TABLE CustomerCount
(record_date DATE,
 dow CHAR(3),
 cusomers INTEGER,
   CONSTRAINT pk_CustomerCount PRIMARY KEY (record_date)
)