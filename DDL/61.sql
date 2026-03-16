CREATE TABLE OrgChartPath
(
  emp VARCHAR(32) PRIMARY KEY,
  path VARCHAR(255) NOT NULL,
    CHECK (REPLACE(emp, '/', '') = emp),
    UNIQUE (path)
)