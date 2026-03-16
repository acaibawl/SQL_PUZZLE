CREATE TABLE Badges
(badge_nbr INTEGER NOT NULL,
 emp_id INTEGER NOT NULL,
 issued_date DATE NOT NULL,
 badge_status CHAR(1) NOT NULL CHECK (badge_status IN ('A', 'I')), -- Aは有効、Iは無効
  CONSTRAINT pk_Badges PRIMARY KEY (badge_nbr)
);