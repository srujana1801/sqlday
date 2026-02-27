
-- -- -- -- create
-- -- -- CREATE TABLE EMPLOYEE (
-- -- --   empId INTEGER PRIMARY KEY,
-- -- --   name TEXT NOT NULL,
-- -- --   dept TEXT NOT NULL
-- -- -- );

-- -- -- -- insert
-- -- -- INSERT INTO EMPLOYEE VALUES (0001, 'Clark', 'Sales');
-- -- -- INSERT INTO EMPLOYEE VALUES (0002, 'Dave', 'Accounting');
-- -- -- INSERT INTO EMPLOYEE VALUES (0003, 'Ava', 'Sales');

-- -- -- -- fetch 
-- -- -- SELECT * FROM EMPLOYEE WHERE dept = 'Sales';
-- -- CREATE TABLE employee (
-- --     eid INT,
-- --     fname VARCHAR(50),
-- --     lname VARCHAR(50),
-- --     age INT,
-- --     salary INT NULL,
-- --     dept VARCHAR(20),
-- --     doj DATE
-- -- );
-- -- INSERT INTO employee (eid, fname, lname, age, salary, dept, doj) VALUES
-- -- (1, 'rajeev', 'sukla', 23, 12000, '.net', '2011-10-23'),
-- -- (2, 'sowmya', 'kumari', 23, 19000, 'db', '2010-11-13'),
-- -- (3, 'kishore', 'kumar', 27, 36000, 'android', '2011-10-16'),
-- -- (4, 'abimanyu', 'biswal', 22, NULL, 'android', '2010-02-20'),
-- -- (5, 'soni', 'kumar', 24, 21800, '.net', '2009-06-21'),
-- -- (6, 'anu', '_singh', 22, 12000, 'db', '2010-10-23'),
-- -- (7, '_dinesh', 'moh%anty', 23, 15000, '.net', '2009-08-26'),
-- -- (8, 'nishala', '_kumari', 22, 18000, 'db', '2008-07-19’),
-- -- (1, 'rajeev', 'sukla', 23, 12000, '.net', '2011-10-23');

-- CREATE TABLE patient (
--     pid INT,
--     fname VARCHAR(50),
--     lname VARCHAR(50),
--     age INT,
--     bg VARCHAR(10)
-- );
-- INSERT INTO patient (pid, fname, lname, age, bg) VALUES
-- (1, 'madhava', 'reddy', 45, 'o+ve'),
-- (2, 'abhinav', 'bandra', 45, 'o-ve'),
-- (4, 'hari', 'kiran', 60, 'b-ve'),
-- (3, 'madhava', 'kiran', 52, 'o+ve'),
-- (5, 'veena', 'kumari', 42, NULL),
-- (6, 'k_iran', 'kumar', 39, 'b-ve'),
-- (2, 'abhinav', 'bandra', 45, 'o-ve'),
-- (7, 'mahes%h', 'nambootri', 36, 'b+ve'),
-- (8, 'rahul', 'kumar', 46, 'b-ve'),
-- (9, 'bharat', 'kumar', 56, 'b-ve');

-- -- 1)
-- SELECT CONCAT(fname, lname) AS `full name`, age
-- FROM patient
-- ORDER BY age;

-- -- 2)
-- SELECT fname, lname, bg
-- FROM patient
-- ORDER BY bg DESC;

-- -- 3)
-- SELECT fname, lname, pid
-- FROM patient
-- ORDER BY lname, fname DESC;


-- -- 1) Identify the result set
-- SELECT fname, age
-- FROM patient
-- ORDER BY CONCAT('Hello', fname, lname) DESC;


-- -- 2) Display all patients data in descending order of their ages
-- SELECT *
-- FROM patient
-- ORDER BY age DESC;


-- Create the patients table
-- CREATE TABLE patients (
--     P_id INT PRIMARY KEY,
--     Fname VARCHAR(50),
--     Lname VARCHAR(50),
--     age INT,
--     bg VARCHAR(10)   -- blood group
-- );

-- -- Insert sample data
-- INSERT INTO patients (P_id, Fname, Lname, age, bg) VALUES
-- (1, 'Madhava', 'Reddy', 45, 'o+ve'),
-- (2, 'Abhinav', 'bandra', 45, 'o-ve'),
-- (3, 'Hari', 'kiran', 60, 'b-ve'),
-- (4, 'Mahadeva', 'kiran', 52, 'o+ve'),
-- (5, 'K_iran', 'kumar', 39, 'b-ve'),
-- (6, 'Abhinav', 'bandra', 45, 'o-ve'),
-- (7, 'Mahes%h', 'nambotri', 36, 'b+ve'),
-- (8, 'Rahul', 'kumar', 46, 'b-ve'),
-- (9, 'Bharat', 'kumar', 56, 'b-ve');
-- select* from patients;

-- select bg, count(*) as‘count’ from patients group by bg
-- select bg, count(*) as‘count’ from patients group by bg
-- select max(age) as 'max age',bg from patients group by bg
-- select lname,MIN(age) from patients group by bg,lname
-- select bg,max(age) as 'max age',bg from patients group by bg having max(age)>40

-- Create table
CREATE TABLE patient (
    P_id INT,
    Fname VARCHAR(50),
    Lname VARCHAR(50),
    age INT,
    bg VARCHAR(5)
);

-- Insert data
INSERT INTO patient VALUES (1, 'Madhava', 'Reddy', 45, 'o+ve');
INSERT INTO patient VALUES (2, 'Abhinav', 'bandra', 45, 'o-ve');
INSERT INTO patient VALUES (3, 'Hari', 'kiran', 60, 'b-ve');
INSERT INTO patient VALUES (4, 'Mahadeva', 'kiran', 52, 'o+ve');
INSERT INTO patient VALUES (6, 'K_iran', 'kumar', 39, 'b-ve');
INSERT INTO patient VALUES (2, 'Abhinav', 'bandra', 45, 'o-ve');
INSERT INTO patient VALUES (7, 'Mahes%h', 'nambotri', 36, 'b+ve');
INSERT INTO patient VALUES (8, 'Rahul', 'kumar', 46, 'b-ve');
INSERT INTO patient VALUES (9, 'Bharat', 'kumar', 56, 'b-ve');

-- HAVING clause example
SELECT bg
FROM patient
GROUP BY bg
HAVING AVG(age) > 45;
-- select p1.* from patient p1 where 3=( select count(distinct(p2.pid)) from patient p2 where p2.age>p1.age)
-- Corrected query
SELECT p1.*
FROM patient p1
WHERE 3 = (
    SELECT COUNT(DISTINCT p2.P_id)
    FROM patient p2
    WHERE p2.age > p1.age
);