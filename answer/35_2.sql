SELECT I1.i AS i1,
       I2.i AS i2,
       I3.i AS i3
  FROM `Items` I1, Items I2, `Items` I3
 WHERE I2.i NOT IN (I1.i)
   AND I3.i NOT IN (I1.i, I2.i)
ORDER BY I1.i, I2.i, I3.i;