SELECT I.sale_date, F.flavor
  FROM `Icecreams` I CROSS JOIN `Flavors` F
EXCEPT
SELECT sale_date, flavor
  FROM `Icecreams`