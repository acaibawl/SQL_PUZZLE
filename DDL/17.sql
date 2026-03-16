CREATE TABLE Receipts
(customer_id CHAR(4) NOT NULL,
 seq INTEGER NOT NULL,
 price INTEGER NOT NULL,
   CONSTRAINT pk_Receipts PRIMARY KEY (customer_id, seq)
)