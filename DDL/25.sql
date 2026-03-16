CREATE TABLE Reservations
(
  rsv_id CHAR(4),
  start_date DATE NOT NULL,
  end_date DATE NOT NULL,
    CHECK(start_date <= end_date),
    CONSTRAINT pk_Reservations PRIMARY KEY (rsv_id)
)