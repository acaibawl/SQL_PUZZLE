CREATE TABLE Products
(
  product_id INTEGER NOT NULL,
  name VARCHAR(32) NOT NULL,
  price INTEGER NOT NULL,
    CONSTRAINT pk_Products PRIMARY KEY (product_id)
)