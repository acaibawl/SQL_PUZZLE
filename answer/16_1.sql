-- MySQLでは UPDATE 対象のテーブルを、同じ文のサブクエリの FROM 句で直接参照できないという制約があるた
UPDATE `Badges`
   SET badge_status = CASE WHEN issued_date = (
        SELECT max_date FROM (
            SELECT emp_id, MAX(issued_date) AS max_date
              FROM `Badges`
             GROUP BY emp_id
        ) AS T
        WHERE T.emp_id = Badges.emp_id
   ) THEN 'A' ELSE 'I' END;