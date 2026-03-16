CREATE TABLE DateRanges
(
  start_date DATE NOT NULL,
  end_date DATE NOT NULL,
    CHECK(start_date <= end_date),
    CONSTRAINT pk_DateRanges PRIMARY KEY (start_date, end_date)
)