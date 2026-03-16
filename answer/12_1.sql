SELECT
   SUM(CASE WHEN dow = 'Mon' THEN cusomers ELSE 0 END) AS Mon
  ,SUM(CASE WHEN dow = 'Tue' THEN cusomers ELSE 0 END) AS Tue
  ,SUM(CASE WHEN dow = 'Wed' THEN cusomers ELSE 0 END) AS Wed
  ,SUM(CASE WHEN dow = 'Thr' THEN cusomers ELSE 0 END) AS Thr
  ,SUM(CASE WHEN dow = 'Fri' THEN cusomers ELSE 0 END) AS Fri
  ,SUM(CASE WHEN dow = 'Sat' THEN cusomers ELSE 0 END) AS Sat
  ,SUM(CASE WHEN dow = 'Sun' THEN cusomers ELSE 0 END) AS Sun
  FROM `CustomerCount`