CREATE TABLE SalesIcecream
(
  shop_id CHAR(4) NOT NULL,
  sale_date DATE NOT NULL,
  sales_amt INTEGER NOT NULL,
    CONSTRAINT pk_SalesIcecream PRIMARY KEY (shop_id, sale_date)
)