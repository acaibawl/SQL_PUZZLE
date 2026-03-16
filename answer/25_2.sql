SELECT *
  FROM `Reservations`
 WHERE '2026-01-09' BETWEEN start_date AND end_date
    OR '2026-01-11' BETWEEN start_date AND end_date
      OR ('2026-01-09' <= start_date AND '2026-01-11' >= end_date)