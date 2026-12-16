-- Таблицы и запросы company_db. Подключаться к company_db.

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    salary NUMERIC(10, 2) CHECK (salary > 0),
    department_id INTEGER REFERENCES departments (id)
);

INSERT INTO departments (name) VALUES
    ('IT'),
    ('HR');

INSERT INTO employees (name, salary, department_id) VALUES
    ('Иванов', 80000.00, 1),
    ('Петров', 90000.00, 1),
    ('Сидорова', 70000.00, 2);

SELECT * FROM employees ORDER BY id;

SELECT * FROM employees WHERE salary > 80000;

SELECT * FROM employees ORDER BY salary DESC;

SELECT e.id, e.name, e.salary, d.name AS department
FROM employees AS e
JOIN departments AS d ON e.department_id = d.id
WHERE d.name = 'IT'
ORDER BY e.id;

SELECT ROUND(AVG(salary), 2) AS avg_salary FROM employees;

UPDATE employees SET salary = salary + 5000 WHERE name = 'Иванов';

SELECT * FROM employees WHERE name = 'Иванов';

DELETE FROM employees WHERE name = 'Сидорова';

SELECT e.id, e.name, e.salary, d.name AS department
FROM employees AS e
JOIN departments AS d ON e.department_id = d.id
ORDER BY e.id;
