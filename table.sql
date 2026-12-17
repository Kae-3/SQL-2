-- 1. Create the table
CREATE TABLE students (
    id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    grade_level VARCHAR(10),
    score INT
);

-- 2. Insert sample records
INSERT INTO students (id, name, grade_level, score) VALUES
    (1, 'Adaeze Obi', 'SS1', 88),
    (2, 'Tunde Adeyemi', 'SS2', 74),
    (3, 'Chidi Nwosu', 'SS1', 92),
    (4, 'Zainab Musa', 'SS3', 65);

-- 3. Fetch all records
SELECT * FROM students;

-- 4. Fetch records matching a WHERE condition
SELECT id, name, grade_level, score
FROM students
WHERE score >= 80;
