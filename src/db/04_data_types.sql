-- Пара 5. Типы данных INTEGER, VARCHAR, DATE, NUMERIC, BOOLEAN.
-- Подключаться к types_db.

-- Задание 2. INTEGER / SERIAL
CREATE TABLE students (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    age INTEGER,
    course INTEGER
);

INSERT INTO students (name, age, course) VALUES
    ('Иванов Иван', 20, 2),
    ('Петров Пётр', 21, 3),
    ('Сидорова Анна', 19, 1);

SELECT * FROM students ORDER BY id;

-- Задание 3. VARCHAR / TEXT
CREATE TABLE clients (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(20),
    address TEXT
);

INSERT INTO clients (name, email, phone, address) VALUES
    ('Иванов Иван', 'ivanov@mail.ru', '+79001112233', 'Москва, ул. Тверская, д. 1'),
    ('Петров Пётр', 'petrov@mail.ru', '+79002223344', 'Санкт-Петербург, Невский пр., д. 10'),
    ('Сидорова Анна', 'sidorova@mail.ru', '+79003334455', 'Москва, Арбат, д. 15, кв. 7');

SELECT * FROM clients ORDER BY id;

-- Задание 4. DATE
CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    order_date DATE DEFAULT CURRENT_DATE,
    delivery_date DATE,
    status VARCHAR(20) DEFAULT 'новый'
);

INSERT INTO orders (delivery_date) VALUES
    ('2026-12-20'),
    ('2026-12-22'),
    ('2026-12-25');

SELECT * FROM orders ORDER BY id;

-- Задание 5. NUMERIC. Вариант 13 — книги.
CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price NUMERIC(10, 2) CHECK (price > 0),
    quantity INTEGER CHECK (quantity >= 0)
);

INSERT INTO products (name, price, quantity) VALUES
    ('Война и мир', 1500.00, 5),
    ('Мастер и Маргарита', 1200.50, 8),
    ('Айболит', 400.00, 15);

SELECT * FROM products ORDER BY id;

-- Задание 6. BOOLEAN
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    login VARCHAR(50) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    is_admin BOOLEAN DEFAULT FALSE
);

INSERT INTO users (login) VALUES ('client1');
INSERT INTO users (login, is_admin) VALUES ('admin1', TRUE);
INSERT INTO users (login, is_active) VALUES ('guest', FALSE);

SELECT * FROM users ORDER BY id;

-- Задание 7. Самостоятельно
CREATE TABLE books (
    id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    author VARCHAR(100) NOT NULL,
    year INTEGER CHECK (year > 1900),
    price NUMERIC(10, 2) CHECK (price > 0),
    publish_date DATE,
    is_available BOOLEAN DEFAULT TRUE
);

INSERT INTO books (title, author, year, price, publish_date) VALUES
    ('Мастер и Маргарита', 'М. А. Булгаков', 1967, 1200.00, '1967-01-01'),
    ('Властелин колец', 'Дж. Р. Р. Толкин', 1954, 2500.00, '1954-07-29'),
    ('1984', 'Дж. Оруэлл', 1949, 900.00, '1949-06-08');

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    position VARCHAR(100) NOT NULL,
    salary NUMERIC(10, 2) CHECK (salary > 0),
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE
);

INSERT INTO employees (name, position, salary) VALUES
    ('Орлова Е. П.', 'преподаватель', 80000.00),
    ('Козлов И. С.', 'администратор', 65000.00);

CREATE TABLE articles (
    id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    content TEXT,
    views INTEGER DEFAULT 0,
    rating NUMERIC(3, 1) CHECK (rating >= 0 AND rating <= 5),
    publish_date DATE,
    is_published BOOLEAN DEFAULT FALSE
);

INSERT INTO articles (title, content, views, rating, publish_date, is_published) VALUES
    ('Как выбрать книгу', 'Короткий гид по каталогу книжного дома.', 120, 4.5, '2026-10-01', TRUE),
    ('Черновик', 'Текст ещё не готов.', 0, 0.0, NULL, FALSE);

SELECT * FROM books ORDER BY id;
SELECT * FROM employees ORDER BY id;
SELECT * FROM articles ORDER BY id;

-- Уровень 1
CREATE TABLE categories (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

CREATE TABLE statuses (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE
);

INSERT INTO categories (name) VALUES ('Художественная'), ('Детская');
INSERT INTO statuses (name) VALUES ('новый'), ('доставлен');

-- Уровень 2
CREATE TABLE invoices (
    id SERIAL PRIMARY KEY,
    number VARCHAR(50) UNIQUE NOT NULL,
    invoice_date DATE DEFAULT CURRENT_DATE,
    amount NUMERIC(10, 2) CHECK (amount > 0),
    is_paid BOOLEAN DEFAULT FALSE
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    priority INTEGER CHECK (priority BETWEEN 1 AND 5),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

INSERT INTO invoices (number, amount, is_paid) VALUES
    ('INV-001', 3000.00, TRUE),
    ('INV-002', 400.00, FALSE);

INSERT INTO tasks (title, description, priority, due_date) VALUES
    ('Принять поставку', 'Коробки с новинками', 2, '2026-12-18'),
    ('Обновить витрину', 'Выставить «Айболит»', 3, '2026-12-19');

SELECT * FROM invoices ORDER BY id;
SELECT * FROM tasks ORDER BY id;

-- Уровень 3: схема shop, чтобы не пересечься с orders из задания 4
CREATE SCHEMA shop;

CREATE TABLE shop.customers (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    registration_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE shop.orders (
    id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES shop.customers (id),
    order_date DATE DEFAULT CURRENT_DATE,
    total NUMERIC(10, 2) CHECK (total >= 0),
    is_paid BOOLEAN DEFAULT FALSE
);

CREATE TABLE shop.order_items (
    id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES shop.orders (id),
    product_name VARCHAR(100) NOT NULL,
    quantity INTEGER CHECK (quantity > 0),
    price NUMERIC(10, 2) CHECK (price > 0)
);

INSERT INTO shop.customers (name, email) VALUES
    ('Иванов Иван', 'ivanov@mail.ru'),
    ('Петрова Анна', 'petrova@mail.ru');

INSERT INTO shop.orders (customer_id, total, is_paid) VALUES (1, 3000.00, TRUE);
INSERT INTO shop.order_items (order_id, product_name, quantity, price) VALUES
    (1, 'Война и мир', 2, 1500.00);

SELECT * FROM shop.customers ORDER BY id;
SELECT * FROM shop.orders ORDER BY id;
SELECT * FROM shop.order_items ORDER BY id;

DO $$
BEGIN
    INSERT INTO students (name, age) VALUES ('Тест', 'двадцать');
    RAISE EXCEPTION 'INTEGER не проверил тип';
EXCEPTION
    WHEN invalid_text_representation THEN
        RAISE NOTICE 'INTEGER отклонил строку в age: %', SQLERRM;
END $$;

DO $$
BEGIN
    INSERT INTO products (name, price, quantity) VALUES ('Брак', -10, 1);
    RAISE EXCEPTION 'NUMERIC CHECK не сработал';
EXCEPTION
    WHEN check_violation THEN
        RAISE NOTICE 'NUMERIC отклонил отрицательную цену: %', SQLERRM;
END $$;

DO $$
BEGIN
    INSERT INTO users (login, is_active) VALUES ('bad', 'maybe');
    RAISE EXCEPTION 'BOOLEAN не проверил тип';
EXCEPTION
    WHEN invalid_text_representation THEN
        RAISE NOTICE 'BOOLEAN отклонил maybe: %', SQLERRM;
END $$;

-- Задание 9. Книжный дом: все типы данных
CREATE TABLE authors (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    country VARCHAR(80) NOT NULL,
    birth_year INTEGER,
    birth_date DATE,
    is_alive BOOLEAN DEFAULT TRUE
);

CREATE TABLE catalog_books (
    id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    genre VARCHAR(80) NOT NULL,
    pages INTEGER CHECK (pages > 0),
    price NUMERIC(10, 2) CHECK (price > 0),
    published DATE,
    in_stock BOOLEAN DEFAULT TRUE,
    author_id INTEGER REFERENCES authors (id)
);

CREATE TABLE sales (
    id SERIAL PRIMARY KEY,
    book_id INTEGER REFERENCES catalog_books (id),
    customer VARCHAR(100) NOT NULL,
    quantity INTEGER CHECK (quantity > 0),
    amount NUMERIC(10, 2) CHECK (amount > 0),
    sale_date DATE DEFAULT CURRENT_DATE
);

INSERT INTO authors (name, country, birth_year, birth_date, is_alive) VALUES
    ('М. А. Булгаков', 'Россия', 1891, '1891-05-15', FALSE),
    ('Дж. Р. Р. Толкин', 'Великобритания', 1892, '1892-01-03', FALSE),
    ('К. И. Чуковский', 'Россия', 1882, '1882-03-31', FALSE),
    ('Дж. Оруэлл', 'Великобритания', 1903, '1903-06-25', FALSE),
    ('Дэн Браун', 'США', 1964, '1964-06-22', TRUE);

INSERT INTO catalog_books (title, genre, pages, price, published, author_id) VALUES
    ('Мастер и Маргарита', 'роман', 480, 1200.00, '1967-01-01', 1),
    ('Властелин колец', 'фэнтези', 1200, 2500.00, '1954-07-29', 2),
    ('Айболит', 'сказка', 64, 400.00, '1929-01-01', 3),
    ('1984', 'антиутопия', 320, 900.00, '1949-06-08', 4),
    ('Код да Винчи', 'детектив', 560, 750.00, '2003-03-18', 5);

INSERT INTO sales (book_id, customer, quantity, amount, sale_date) VALUES
    (1, 'Иванов Иван', 1, 1200.00, '2026-09-15'),
    (2, 'Петрова Анна', 1, 2500.00, '2026-09-20'),
    (3, 'Иванов Иван', 2, 800.00, '2026-09-25'),
    (4, 'Сидоров Пётр', 1, 900.00, '2026-10-01'),
    (5, 'Кузнецова Мария', 1, 750.00, '2026-10-05');

SELECT * FROM authors ORDER BY id;
SELECT * FROM catalog_books ORDER BY id;
SELECT * FROM sales ORDER BY id;

-- Домашнее: ещё две таблицы, добор записей и выборок
CREATE TABLE genres (
    id SERIAL PRIMARY KEY,
    name VARCHAR(80) NOT NULL UNIQUE
);

CREATE TABLE reviews (
    id SERIAL PRIMARY KEY,
    book_id INTEGER REFERENCES catalog_books (id),
    author VARCHAR(100) NOT NULL,
    score INTEGER CHECK (score BETWEEN 1 AND 5),
    created DATE DEFAULT CURRENT_DATE
);

INSERT INTO genres (name) VALUES
    ('роман'), ('фэнтези'), ('сказка'), ('антиутопия'), ('детектив');

INSERT INTO reviews (book_id, author, score) VALUES
    (1, 'Иванов', 5),
    (1, 'Петрова', 4),
    (2, 'Сидоров', 5),
    (3, 'Кузнецова', 5),
    (4, 'Иванов', 5);

SELECT pg_typeof(age) AS type_age FROM students LIMIT 1;
SELECT pg_typeof(price) AS type_price FROM products LIMIT 1;
SELECT pg_typeof(is_admin) AS type_flag FROM users LIMIT 1;
SELECT pg_typeof(order_date) AS type_date FROM orders LIMIT 1;
SELECT pg_typeof(address) AS type_text FROM clients LIMIT 1;
SELECT * FROM catalog_books WHERE price > 1000;
SELECT * FROM authors WHERE is_alive = TRUE;
SELECT * FROM sales ORDER BY amount DESC;
SELECT genre, COUNT(*) FROM catalog_books GROUP BY genre;
SELECT title, price FROM catalog_books WHERE in_stock = TRUE ORDER BY price;
SELECT * FROM reviews WHERE score = 5;
SELECT customer, SUM(amount) FROM sales GROUP BY customer;
SELECT * FROM employees WHERE salary >= 70000;
SELECT login, is_admin FROM users WHERE is_active = TRUE;
SELECT number, amount FROM invoices WHERE is_paid = FALSE;
