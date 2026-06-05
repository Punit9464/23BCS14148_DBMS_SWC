-- SESSION 05: TEST


-- question 1
CREATE TABLE transactions
(
 transaction_id INT PRIMARY KEY,
 merchant_id INT,
 credit_card_id INT,
 amount INT,
 transaction_timestamp TIMESTAMP
);
INSERT INTO transactions
VALUES
(1, 101, 1, 100, '2022-09-25 12:00:00'),
(2, 101, 1, 100, '2022-09-25 12:08:00'),
(3, 101, 1, 100, '2022-09-25 12:28:00'),
(4, 102, 2, 300, '2022-09-25 12:00:00'),
(6, 102, 2, 400, '2022-09-25 14:00:00');


SELECT count(*) as payment_count
FROM TRANSACTIONS T1 JOIN TRANSACTIONS T2 
ON T1.MERCHANT_ID = T2.MERCHANT_ID 
AND T1.CREDIT_CARD_ID = T2.CREDIT_CARD_ID 
AND T1.AMOUNT = T2.AMOUNT
AND T1.TRANSACTION_ID != T2.TRANSACTION_ID
AND SPLIT_PART(T1.TRANSACTION_TIMESTAMP::text, ' ', 1) = SPLIT_PART(T2.TRANSACTION_TIMESTAMP::text, ' ', 1)
AND SPLIT_PART(SPLIT_PART(T1.TRANSACTION_TIMESTAMP::TEXT, ' ', 2)::TEXT, ':', 1) = SPLIT_PART(SPLIT_PART(T2.TRANSACTION_TIMESTAMP::TEXT, ' ', 2)::TEXT, ':', 1)
WHERE SPLIT_PART(SPLIT_PART(T1.TRANSACTION_TIMESTAMP::TEXT, ' ', 2)::TEXT, ':', 2)::NUMERIC - SPLIT_PART(SPLIT_PART(T2.TRANSACTION_TIMESTAMP::TEXT, ' ', 2)::TEXT, ':', 2)::NUMERIC <= 10
AND SPLIT_PART(SPLIT_PART(T1.TRANSACTION_TIMESTAMP::TEXT, ' ', 2)::TEXT, ':', 2)::NUMERIC - SPLIT_PART(SPLIT_PART(T2.TRANSACTION_TIMESTAMP::TEXT, ' ', 2)::TEXT, ':', 2)::NUMERIC > 0










-- QUESTION 2
CREATE TABLE user_actions
(
 user_id INT,
 event_id INT,
 event_type VARCHAR(20),
 event_date TIMESTAMP
);
INSERT INTO user_actions
VALUES
(445, 7765, 'sign-in', '2022-06-05 12:00:00'),
(742, 6458, 'sign-in', '2022-06-10 12:00:00'),
(648, 3124, 'like', '2022-06-18 12:00:00'),
(445, 3634, 'like', '2022-07-05 12:00:00'),
(742, 1374, 'comment', '2022-07-15 12:00:00'),
(999, 5555, 'sign-in', '2022-07-20 12:00:00');


-- 7 for july
SELECT 7, count(*) as monthly_active_users
FROM USER_ACTIONS U1 JOIN USER_ACTIONS U2
ON U1.USER_ID = U2.USER_ID
AND split_part(u2.event_date::text, '-', 2)::numeric - split_part(u1.event_date::text, '-', 2)::numeric = 1
where split_part(u2.event_date::text, '-', 2)::numeric = 7;






-- question 3
CREATE TABLE Submissions (
 sub_id INT,
 parent_id INT
);
INSERT INTO Submissions (sub_id, parent_id) VALUES
(1, NULL),
(2, NULL),
(1, NULL),
(12, NULL),
(3, 1),
(5, 2),
(3, 1),
(4, 1),
(9, 1),
(10, 2),
(6, 7);


select t1.sub_id, count(distinct t2.sub_id)
from submissions t1 left join submissions t2
on t1.sub_id = t2.parent_id and t1.sub_id != t2.sub_id
where t1.parent_id is null
group by t1.sub_id