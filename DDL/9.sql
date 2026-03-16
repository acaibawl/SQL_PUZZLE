CREATE TABLE Projects
(project_id CHAR(5) NOT NULL,
 work_nbr INTEGER NOT NULL
  CHECK (work_nbr BETWEEN 0 AND 1000),
 work_status CHAR(1) NOT NULL
   CHECK (work_status IN ('C', 'W')), -- Cは完了、Wは待機
  CONSTRAINT pk_Projects PRIMARY KEY (project_id, work_nbr)
);
