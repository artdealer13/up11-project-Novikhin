-- Пара 4. Задание 6: свои таблицы с ограничениями.
-- 6.4: staff вместо второго employees, чтобы не затереть таблицу из 6.3.

CREATE TABLE students (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    age INTEGER CHECK (age > 0),
    email VARCHAR(100) UNIQUE,
    city VARCHAR(100) DEFAULT 'Москва'
);

CREATE TABLE books (
    id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    author VARCHAR(100) NOT NULL,
    year INTEGER CHECK (year > 1900),
    price NUMERIC(10, 2) DEFAULT 0
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    position VARCHAR(100) NOT NULL,
    salary NUMERIC(10, 2) CHECK (salary > 0),
    hire_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

CREATE TABLE staff (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    department_id INTEGER REFERENCES departments (id)
);

INSERT INTO students (name, age, email) VALUES
    ('Новихин Максим', 20, 'novikhin@mail.ru');
INSERT INTO books (title, author, year, price) VALUES
    ('Мастер и Маргарита', 'М. А. Булгаков', 1967, 1200);
INSERT INTO employees (name, position, salary) VALUES
    ('Орлова Е. П.', 'преподаватель', 80000);
INSERT INTO departments (name) VALUES ('ИТ');
INSERT INTO staff (name, department_id) VALUES ('Иванов', 1);

SELECT * FROM students;
SELECT * FROM books;
SELECT * FROM employees;
SELECT * FROM departments;
SELECT * FROM staff;
