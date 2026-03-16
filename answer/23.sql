SELECT D1.start_date AS start_date,
       D2.start_date AS start_date2
  FROM `DateRanges` D1, `DateRanges` D2
 WHERE D1.start_date <= D2.start_date