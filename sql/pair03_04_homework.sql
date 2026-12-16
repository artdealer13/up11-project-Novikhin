-- Пара 3. Домашнее задание: 3 таблицы, 15 записей, выборки.

CREATE TABLE groups (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    course INTEGER CHECK (course > 0)
);

CREATE TABLE teachers (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    subject VARCHAR(100) NOT NULL
);

CREATE TABLE grades (
    id SERIAL PRIMARY KEY,
    student_id INTEGER REFERENCES students (id),
    subject VARCHAR(100) NOT NULL,
    score INTEGER CHECK (score BETWEEN 2 AND 5)
);

INSERT INTO groups (name, course) VALUES
    ('ЗИП-1-24', 2),
    ('ЗИП-2-24', 1),
    ('ЗИП-1-23', 3);

INSERT INTO teachers (name, subject) VALUES
    ('Орлова Е. П.', 'Базы данных'),
    ('Козлов И. С.', 'Программирование'),
    ('Белова Н. А.', 'Сети');

INSERT INTO grades (student_id, subject, score) VALUES
    (1, 'Базы данных', 5),
    (2, 'Базы данных', 4),
    (3, 'Базы данных', 5),
    (4, 'Программирование', 5),
    (5, 'Программирование', 4),
    (6, 'Сети', 3),
    (7, 'Сети', 5),
    (8, 'Базы данных', 4),
    (9, 'Программирование', 5);

SELECT * FROM groups ORDER BY id;
SELECT * FROM teachers ORDER BY id;
SELECT * FROM grades ORDER BY id;
SELECT * FROM students WHERE course = 2;
SELECT name, city FROM students WHERE city <> 'Москва' ORDER BY name;
SELECT * FROM grades WHERE score = 5;
SELECT * FROM grades WHERE score BETWEEN 4 AND 5 ORDER BY score DESC;
SELECT * FROM teachers WHERE subject LIKE '%данн%';
SELECT COUNT(*) AS student_count FROM students;
SELECT city, COUNT(*) AS n FROM students GROUP BY city ORDER BY n DESC;
