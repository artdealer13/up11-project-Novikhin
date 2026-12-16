-- Пара 4. Задания 2–5: PRIMARY KEY, NOT NULL, UNIQUE, DEFAULT.

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100)
);

INSERT INTO users (name, email) VALUES
    ('Иванов Иван', 'ivanov@mail.ru'),
    ('Петров Пётр', 'petrov@mail.ru'),
    ('Сидорова Анна', 'sidorova@mail.ru');

SELECT * FROM users ORDER BY id;

DO $$
BEGIN
    INSERT INTO users (id, name) VALUES (1, 'Тест');
    RAISE EXCEPTION 'PRIMARY KEY не сработал';
EXCEPTION
    WHEN unique_violation THEN
        RAISE NOTICE 'PRIMARY KEY отклонил дубликат id=1: %', SQLERRM;
END $$;

CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price NUMERIC(10, 2) NOT NULL
);

DO $$
BEGIN
    INSERT INTO products (price) VALUES (1000);
    RAISE EXCEPTION 'NOT NULL не сработал';
EXCEPTION
    WHEN not_null_violation THEN
        RAISE NOTICE 'NOT NULL отклонил INSERT без name: %', SQLERRM;
END $$;

INSERT INTO products (name, price) VALUES ('Война и мир', 1500.00);
SELECT * FROM products ORDER BY id;

CREATE TABLE clients (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE
);

INSERT INTO clients (name, email) VALUES
    ('Иванов Иван', 'ivanov@mail.ru'),
    ('Петров Пётр', 'petrov@mail.ru');

SELECT * FROM clients ORDER BY id;

DO $$
BEGIN
    INSERT INTO clients (name, email) VALUES ('Тест', 'ivanov@mail.ru');
    RAISE EXCEPTION 'UNIQUE не сработал';
EXCEPTION
    WHEN unique_violation THEN
        RAISE NOTICE 'UNIQUE отклонил повтор email: %', SQLERRM;
END $$;

CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    order_date DATE DEFAULT CURRENT_DATE,
    status VARCHAR(20) DEFAULT 'новый',
    total NUMERIC(10, 2) DEFAULT 0
);

INSERT INTO orders (id) VALUES (DEFAULT);
SELECT * FROM orders ORDER BY id;
