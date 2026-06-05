-- PROBLEM 1
CREATE TABLE StudentScores (
    Sname VARCHAR(10),
    Sid VARCHAR(5),
    Marks INT
);

DELETE FROM STUDENTSCORES;

select * from studentscores;

INSERT INTO StudentScores (Sname, Sid, Marks) VALUES 
('A', 'X', 75),
('A', 'Y', 75),
('A', 'Z', 80),
('B', 'X', 90),
('B', 'Y', 91),
('B', 'Z', 75),
('A', 'W', 80),
('B', 'W', 91)

--- USING subqueries
select s.sname, sum(distinct 
	case when s.marks = (
		select max(marks) from studentscores group by sname having sname = s.sname
	) then s.marks
	when s.marks = (
		select max(marks) from studentscores s2 where marks < (
			select max(marks) from studentscores s3 group by s3.sname having s3.sname = s.sname
		) and s2.sname = s.sname
	) then s.marks
	else 0
	end
) as total_marks
from studentscores s
group by s.sname


--- SIR APPROACH
select s.sname, sum(distinct s.marks)
from studentscores s
where (
	select count(*)
	from studentscores s2
	where s2.sname = s.sname and s2.marks > s.marks
) < 2
group by s.sname;

--- USING WINDOW FUNCTIONS
SELECT SNAME, SUM(
	CASE 
		WHEN T.MRANK = 1 THEN T.MRANK
		WHEN T.MRANK = 2 THEN T.MRANK
		ELSE 0
	END
)
FROM (
	SELECT *,
		DENSE_RANK(S.MARKS) OVER(PARTITION BY S.SNAME ORDER BY S.MARKS) AS MRANK
	FROM StudentScores S
) T
GROUP BY SNAME











-- problem 2
CREATE TABLE tb_count (
    col1 INT,
    col2 VARCHAR(100)
);


INSERT INTO tb_count (col1, col2) VALUES 
(1, 'A, B, C'),
(2, 'A, B');

SELECT length(col2) - ((length(col2)+1)/2)
FROM TB_COUNT
---- using replace function as well



--- problem 3
CREATE TABLE ActorDirector (
    actor_id INT,
    director_id INT,
    video_timestamp INT PRIMARY KEY
);

INSERT INTO ActorDirector (actor_id, director_id, video_timestamp) VALUES 
(1, 1, 0),
(1, 1, 1),
(1, 1, 2),
(1, 2, 3),
(1, 2, 4),
(2, 1, 5),
(2, 1, 6);


select actor_id, director_id
from ActorDirector
group by actor_id, director_id
having count(*) >= 3;


--- problem 4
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
(6, 7)

select * from submissions

select t1.sub_id, count(distinct t2.sub_id)
from submissions t1 left join submissions t2
on t1.sub_id = t2.parent_id and t1.sub_id != t2.sub_id
where t1.parent_id is null
group by t1.sub_id












