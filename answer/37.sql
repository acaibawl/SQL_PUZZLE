SELECT `Dividend`.num AS perfect
  FROM `Numbers` Dividend
        INNER JOIN `Numbers` Divisor
          ON `Divisor`.num <= Dividend.num / 2
          AND MOD(`Dividend`.num, `Divisor`.num) = 0
GROUP BY `Dividend`.num
HAVING `Dividend`.num = SUM(`Divisor`.num)
ORDER BY perfect;