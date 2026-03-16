SELECT D1.digit + (D2.digit * 10) AS seq
  FROM `Digits` AS D1 CROSS JOIN `Digits` AS D2
WHERE D1.digit + (D2.digit * 10) <> 0
ORDER BY seq;