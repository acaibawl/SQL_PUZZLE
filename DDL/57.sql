CREATE TABLE OrgChartNestedSets
(
  emp VARCHAR(32) PRIMARY KEY,
  lft INTEGER NOT NULL,
  rgt INTEGER NOT NULL,
    CHECK (lft < rgt)
)