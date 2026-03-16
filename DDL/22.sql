CREATE TABLE PostalHistory
(
  name CHAR(1),
  pcode CHAR(7),
  new_pcode CHAR(7),
    CONSTRAINT pk_PostalHistory PRIMARY KEY (name, pcode)
);
CREATE INDEX idx_new_pcode ON PostalHistory (new_pcode);