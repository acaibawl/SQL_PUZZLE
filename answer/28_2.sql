(
  SELECT * FROM `tbl_A`
  EXCEPT
  SELECT * FROM `tbl_B`
) UNION ALL
(
  SELECT * FROM `tbl_B`
  EXCEPT
  SELECT * FROM `tbl_A`
)