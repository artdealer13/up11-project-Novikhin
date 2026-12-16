-- Пара 2. Таблица students в test_db.
-- Запускать после 01_basics.sql, подключившись к test_db.

CREATE TABLE students (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    age INTEGER CHECK (age > 0),
    email VARCHAR(100) UNIQUE
);

INSERT INTO students (name, age, email) VALUES
    ('Иванов Иван', 20, 'ivanov@mail.ru'),
    ('Петров Пётр', 21, 'petrov@mail.ru'),
    ('Сидорова Анна', 19, 'sidorova@mail.ru');

SELECT * FROM students ORDER BY id;

SELECT * FROM students WHERE age > 20;

SELECT * FROM students ORDER BY age DESC;

UPDATE students SET age = 22 WHERE name = 'Иванов Иван';

SELECT * FROM students WHERE name = 'Иванов Иван';

DELETE FROM students WHERE name = 'Петров Пётр';

SELECT * FROM students ORDER BY id;
