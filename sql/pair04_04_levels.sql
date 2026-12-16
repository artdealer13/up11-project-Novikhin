-- Пара 4. Уровни 1–3. Уровень 2 в схеме level2, уровень 3 в схеме shop.

CREATE TABLE categories (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

CREATE TABLE sizes (
    id SERIAL PRIMARY KEY,
    value NUMERIC(4, 1) NOT NULL
);

CREATE TABLE statuses (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE
);

INSERT INTO categories (name) VALUES ('Художественная'), ('Учебная');
INSERT INTO sizes (value) VALUES (13.0), (21.0);
INSERT INTO statuses (name) VALUES ('новый'), ('закрыт');

CREATE SCHEMA level2;

CREATE TABLE level2.users (
    id SERIAL PRIMARY KEY,
    login VARCHAR(50) UNIQUE NOT NULL,
    role VARCHAR(20) DEFAULT 'user',
    created_at DATE DEFAULT CURRENT_DATE
);

CREATE TABLE level2.products (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price NUMERIC(10, 2) CHECK (price > 0),
    quantity INTEGER CHECK (quantity >= 0)
);

CREATE TABLE level2.clients (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20) UNIQUE,
    city VARCHAR(100) DEFAULT 'Москва'
);

CREATE TABLE level2.orders (
    id SERIAL PRIMARY KEY,
    order_date DATE DEFAULT CURRENT_DATE,
    status VARCHAR(20) DEFAULT 'новый',
    total NUMERIC(10, 2) CHECK (total >= 0)
);

CREATE TABLE level2.books (
    id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    author VARCHAR(100) NOT NULL,
    year INTEGER CHECK (year > 1900),
    price NUMERIC(10, 2) DEFAULT 0
);

INSERT INTO level2.users (login) VALUES ('client1');
INSERT INTO level2.products (name, price, quantity) VALUES ('Айболит', 400, 15);
INSERT INTO level2.clients (name, email, phone) VALUES
    ('Иванов Иван', 'ivanov@mail.ru', '+79001112233');
INSERT INTO level2.orders DEFAULT VALUES;
INSERT INTO level2.books (title, author, year) VALUES
    ('1984', 'Дж. Оруэлл', 1949);

CREATE SCHEMA shop;

CREATE TABLE shop.customers (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE shop.orders (
    id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES shop.customers (id),
    order_date DATE DEFAULT CURRENT_DATE,
    status VARCHAR(20) DEFAULT 'новый',
    total NUMERIC(10, 2) CHECK (total >= 0)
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

INSERT INTO shop.orders (customer_id, total) VALUES (1, 3000.00);
INSERT INTO shop.order_items (order_id, product_name, quantity, price)
VALUES (1, 'Война и мир', 2, 1500.00);

SELECT * FROM shop.customers ORDER BY id;
SELECT * FROM shop.orders ORDER BY id;
SELECT * FROM shop.order_items ORDER BY id;

DO $$
BEGIN
    INSERT INTO shop.orders (customer_id, total) VALUES (999, 100);
    RAISE EXCEPTION 'FOREIGN KEY не сработал';
EXCEPTION
    WHEN foreign_key_violation THEN
        RAISE NOTICE 'FK отклонил customer_id=999: %', SQLERRM;
END $$;

DO $$
BEGIN
    INSERT INTO shop.customers (name, email) VALUES ('Тест', 'ivanov@mail.ru');
    RAISE EXCEPTION 'UNIQUE не сработал';
EXCEPTION
    WHEN unique_violation THEN
        RAISE NOTICE 'UNIQUE отклонил email: %', SQLERRM;
END $$;

DO $$
BEGIN
    INSERT INTO shop.order_items (order_id, product_name, quantity, price)
    VALUES (1, 'Тест', 1, -10);
    RAISE EXCEPTION 'CHECK не сработал';
EXCEPTION
    WHEN check_violation THEN
        RAISE NOTICE 'CHECK отклонил отрицательную цену: %', SQLERRM;
END $$;

DO $$
BEGIN
    INSERT INTO shop.customers (name, email) VALUES (NULL, 'null@mail.ru');
    RAISE EXCEPTION 'NOT NULL не сработал';
EXCEPTION
    WHEN not_null_violation THEN
        RAISE NOTICE 'NOT NULL отклонил name=NULL: %', SQLERRM;
END $$;

INSERT INTO shop.orders (customer_id, total) VALUES (2, 0);
SELECT * FROM shop.orders ORDER BY id;
