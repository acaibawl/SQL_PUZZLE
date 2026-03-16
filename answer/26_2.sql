SELECT DISTINCT I1.sale_date, I2.flavor
  FROM `Icecreams` I1 CROSS JOIN `Icecreams` I2
 WHERE NOT EXISTS (
       SELECT 1
         FROM `Icecreams` I3
        WHERE I3.sale_date = I1.sale_date
          AND I3.flavor = I2.flavor
 )
ORDER BY I1.sale_date, I2.flavor