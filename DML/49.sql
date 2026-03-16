-- レコード数が奇数
INSERT INTO Weights (student_id, weight) VALUES
('A100', 50),
('A101', 55),
('A124', 55),
('B343', 60),
('B346', 72),
('C563', 72),
('C345', 72);

-- レコード数が偶数
INSERT INTO Weights (student_id, weight) VALUES
('A100', 50),
('A101', 55),
('A124', 55),
('B343', 60),
('B346', 72),
('C563', 72);

-- レコード削除
DELETE FROM Weights;