SELECT *
  FROM `Products` P1
 WHERE P1.product_id < (
    SELECT MAX(P2.product_id)
      FROM `Products` P2
     WHERE P2.name = `P1`.name
           AND P2.price = P2.price
 )