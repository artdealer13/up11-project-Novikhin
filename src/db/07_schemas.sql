-- Пара 8. Схема 1 (плохая) и схема 3 (эталон). Подключаться к analysis_db.

CREATE SCHEMA s1;
CREATE SCHEMA s3;

CREATE TABLE s1.orders_full (
    order_id INTEGER,
    order_date DATE,
    client_full_name VARCHAR(200),
    client_login VARCHAR(100),
    role_name VARCHAR(50),
    product_name VARCHAR(200),
    size_value NUMERIC(4, 1),
    image_path VARCHAR(255),
    price NUMERIC(10, 2),
    quantity INTEGER
);

INSERT INTO s1.orders_full VALUES
    (1, '2026-04-02', 'Сидорова Анна', 'client1', 'клиент',
     'Часы «Классика»', 42.0, 'watch_1.png', 15000, 1),
    (1, '2026-04-02', 'Сидорова Анна', 'client1', 'клиент',
     'Браслет', 18.0, 'br_1.png', 2790, 1);

CREATE TABLE s3.roles (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(50) UNIQUE NOT NULL
);

CREATE TABLE s3.users (
    user_id SERIAL PRIMARY KEY,
    last_name VARCHAR(100) NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    middle_name VARCHAR(100),
    login VARCHAR(100) UNIQUE NOT NULL,
    role_id INTEGER NOT NULL REFERENCES s3.roles (role_id)
);

CREATE TABLE s3.products (
    product_id SERIAL PRIMARY KEY,
    category VARCHAR(100),
    subcategory VARCHAR(100),
    image_path VARCHAR(255),
    product_name VARCHAR(200) NOT NULL,
    manufacturer VARCHAR(100),
    description TEXT,
    composition TEXT,
    price NUMERIC(10, 2) CHECK (price > 0)
);

CREATE TABLE s3.sizes (
    size_id SERIAL PRIMARY KEY,
    size_value NUMERIC(4, 1) NOT NULL
);

CREATE TABLE s3.stock_items (
    stock_item_id SERIAL PRIMARY KEY,
    product_id INTEGER NOT NULL REFERENCES s3.products (product_id),
    size_id INTEGER NOT NULL REFERENCES s3.sizes (size_id),
    quantity_available INTEGER CHECK (quantity_available >= 0)
);

CREATE TABLE s3.orders (
    order_id SERIAL PRIMARY KEY,
    order_date DATE DEFAULT CURRENT_DATE,
    user_id INTEGER NOT NULL REFERENCES s3.users (user_id)
);

CREATE TABLE s3.order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES s3.orders (order_id),
    product_id INTEGER NOT NULL REFERENCES s3.products (product_id),
    size_id INTEGER NOT NULL REFERENCES s3.sizes (size_id),
    quantity INTEGER CHECK (quantity > 0),
    price NUMERIC(10, 2) CHECK (price > 0)
);

INSERT INTO s3.roles (role_name) VALUES ('администратор'), ('менеджер'), ('клиент');
INSERT INTO s3.users (last_name, first_name, middle_name, login, role_id)
VALUES ('Сидорова', 'Анна', NULL, 'client1', 3);
INSERT INTO s3.products (category, subcategory, image_path, product_name, manufacturer, description, composition, price)
VALUES
    ('Наручные', 'Механические', 'watch_1.png', 'Часы «Классика»', 'Восток', 'Механика', 'Сталь, кожа', 15000),
    ('Аксессуары', 'Браслеты', 'br_1.png', 'Браслет', 'Casio', 'Стальной', 'Сталь', 2790);
INSERT INTO s3.sizes (size_value) VALUES (42.0), (18.0);
INSERT INTO s3.stock_items (product_id, size_id, quantity_available) VALUES (1, 1, 5), (2, 2, 8);
INSERT INTO s3.orders (user_id) VALUES (1);
INSERT INTO s3.order_items (order_id, product_id, size_id, quantity, price)
VALUES (1, 1, 1, 1, 15000), (1, 2, 2, 1, 2790);

SELECT table_schema, table_name
FROM information_schema.tables
WHERE table_schema IN ('s1', 's3')
ORDER BY table_schema, table_name;

SELECT COUNT(*) AS rows_s1 FROM s1.orders_full;
SELECT COUNT(*) AS users_s3 FROM s3.users;
SELECT o.order_id, u.login, p.product_name, i.quantity, i.price
FROM s3.order_items AS i
JOIN s3.orders AS o ON o.order_id = i.order_id
JOIN s3.users AS u ON u.user_id = o.user_id
JOIN s3.products AS p ON p.product_id = i.product_id
ORDER BY i.order_item_id;
