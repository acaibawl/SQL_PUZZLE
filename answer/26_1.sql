SELECT I1.sale_date, I2.flavor
  FROM `Icecreams` I1 CROSS JOIN `Icecreams` I2
EXCEPT
SELECT sale_date, flavor
  FROM `Icecreams`
ORDER BY sale_date, flavor