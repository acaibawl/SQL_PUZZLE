-- 既設の別の問題と同じテーブル設計・データなので、DMLは省略します。
CREATE TABLE Receipts
(
  customer_id CHAR(4) NOT NULL,
  seq INTEGER NOT NULL,
  price INTEGER NOT NULL,
    CONSTRAINT PK_Receipts PRIMARY KEY (customer_id, seq)
)