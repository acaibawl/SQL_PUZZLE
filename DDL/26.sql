CREATE TABLE Icecreams
(
  sale_date DATE NOT NULL,
  flavor CHAR(32) NOT NULL,
  sata_amt INTEGER NOT NULL,
    CONSTRAINT pk_Icecreams PRIMARY KEY (sale_date, flavor)
)