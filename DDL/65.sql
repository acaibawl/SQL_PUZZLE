CREATE TABLE OrgChart
(
  emp VARCHAR(32) PRIMARY KEY,
  role VARCHAR(32) NOT NULL,
  tree_id INTEGER UNIQUE NOT NULL
);

CREATE TABLE Closure
(
  parent INTEGER NOT NULL,
  child INTEGER NOT NULL,
    CONSTRAINT PK_Closure PRIMARY KEY (parent, child),
    CONSTRAINT FK_Closure_Parent FOREIGN KEY (parent) REFERENCES OrgChart(tree_id),
    CONSTRAINT FK_Closure_Child FOREIGN KEY (child) REFERENCES OrgChart(tree_id)
);