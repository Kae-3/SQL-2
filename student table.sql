CREATE TABLE IF NOT EXISTS Student (
    student_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    age INTEGER NOT NULL,
    address TEXT NOT NULL
);

INSERT OR REPLACE INTO Student (student_id, name, age, address) VALUES
(1, 'Ram', 18, 'Delhi'),
(2, 'Ram', 19, 'Mumbai'),
(3, 'Sujit', 18, 'Delhi'),
(4, 'Ramesh', 18, 'Chennai'),
(5, 'Anita', 20, 'Delhi'),
(6, 'Ramesh', 20, 'Mumbai');

-- 1. Students who are 18 and live in Delhi.
SELECT * FROM Student
WHERE age = 18 AND address = 'Delhi';

-- 2. Students named Ram who are 18.
SELECT * FROM Student
WHERE name = 'Ram' AND age = 18;

-- 3. Students named Ram or Sujit.
SELECT * FROM Student
WHERE name = 'Ram' OR name = 'Sujit';

-- 4. Students named Ram or students who are 20.
SELECT * FROM Student
WHERE name = 'Ram' OR age = 20;

-- 5. Students who are 18 and are named Ram or Ramesh.
SELECT * FROM Student
WHERE age = 18 AND (name = 'Ram' OR name = 'Ramesh');
