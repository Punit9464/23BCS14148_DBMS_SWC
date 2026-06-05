CREATE TABLE tbl_happiness
(
    rankings INT,
    country VARCHAR(50)
);

INSERT INTO tbl_happiness (rankings, country)
VALUES
(1, 'Finland'),
(2, 'Denmark'),
(3, 'Iceland'),
(4, 'Israel'),
(5, 'Netherlands'),
(6, 'Sweden'),
(7, 'Norway'),
(126, 'India'),
(128, 'Sri Lanka');
  

-- approach 1
select rankings, country,
    case 
        when country = 'India' then 1
        when country = 'Sri Lanka' then 2
    else 3
	end as priority_hash
from tbl_happiness
order by priority_hash, rankings;

-- approach 2

select rankings, country
from tbl_happiness
order by case 
        when country = 'India' then 1
        when country = 'Sri Lanka' then 2
        else 3
    end, rankings;




-- question 2
CREATE TABLE student_tbl
(
    sno INT PRIMARY KEY,
    grades CHAR(1),
    marks INT
);
INSERT INTO student_tbl
VALUES
(1, 'A', 75),
(2, 'B', 30),
(3, 'C', 55),
(4, 'A', 60),
(5, 'D', 91),
(6, 'B', 19),
(7, 'G', 36),
(8, 'S', 65);


ALTER TABLE student_tbl
ADD COLUMN perf VARCHAR(10)
GENERATED ALWAYS AS (
    CASE
        WHEN marks >= 80 THEN 'Very Good'
        WHEN marks >= 70 THEN 'Good'
        ELSE 'Poor'
    END
) STORED;
select * from student_tbl;



-- question 3
select max(col2), max(col3)
from tbl;
