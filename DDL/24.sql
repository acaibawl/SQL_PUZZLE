CREATE TABLE Timesheets
(
  job_id CHAR(4),
  start_date DATE NOT NULL,
  end_date DATE NOT NULL,
    CHECK(start_date <= end_date),
    CONSTRAINT pk_Timesheets PRIMARY KEY (job_id)
)