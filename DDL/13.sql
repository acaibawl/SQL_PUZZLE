CREATE TABLE ServiceSchedule
(order_nbr CHAR(10) NOT NULL,
 sch_seq INTEGER NOT NULL CHECK (sch_seq IN (1, 2, 3)),
 sch_date DATE,
   CONSTRAINT pk_ServiceSchedule PRIMARY KEY (order_nbr, sch_seq)
)