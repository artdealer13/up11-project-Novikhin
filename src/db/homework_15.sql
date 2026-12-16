-- ДЗ 15. Четыре связанные таблицы для трёх тем: часы, книги, гаджеты.
-- Подключаться к orders_db после 12_users_orders.sql.

CREATE SCHEMA hw15;

-- 1. Мир часов
CREATE TABLE hw15.watch_roles (
    role_id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE hw15.watch_users (
    user_id SERIAL PRIMARY KEY,
    last_name VARCHAR(100) NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    login VARCHAR(100) NOT NULL UNIQUE,
    role_id INTEGER REFERENCES hw15.watch_roles (role_id)
);

CREATE TABLE hw15.watch_products (
    product_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    price NUMERIC(10, 2) CHECK (price > 0)
);

CREATE TABLE hw15.watch_orders (
    order_id SERIAL PRIMARY KEY,
    order_date DATE NOT NULL DEFAULT CURRENT_DATE,
    user_id INTEGER REFERENCES hw15.watch_users (user_id)
);

CREATE TABLE hw15.watch_order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES hw15.watch_orders (order_id),
    product_id INTEGER REFERENCES hw15.watch_products (product_id),
    quantity INTEGER CHECK (quantity > 0),
    price NUMERIC(10, 2) CHECK (price > 0)
);

INSERT INTO hw15.watch_roles (name) VALUES
    ('Администратор'),
    ('Менеджер'),
    ('Авторизованный пользователь');

INSERT INTO hw15.watch_users (last_name, first_name, login, role_id) VALUES
    ('Иванов', 'Иван', 'isivanov', 1),
    ('Петров', 'Пётр', 'papetrov', 2),
    ('Сидорова', 'Анна', 'asidorova', 3),
    ('Козлов', 'Олег', 'okozlov', 3),
    ('Морозова', 'Елена', 'emorozova', 3);

INSERT INTO hw15.watch_products (name, price) VALUES
    ('Часы «Классика»', 2190.00),
    ('Часы «Спорт»', 2790.00),
    ('Часы «Премиум»', 25000.00);

INSERT INTO hw15.watch_orders (order_date, user_id) VALUES
    ('2026-04-02', 1),
    ('2026-04-05', 2),
    ('2026-04-07', 3),
    ('2026-04-08', 4),
    ('2026-04-09', 5);

INSERT INTO hw15.watch_order_items (order_id, product_id, quantity, price) VALUES
    (1, 1, 1, 2190.00),
    (2, 2, 1, 2790.00),
    (3, 3, 1, 25000.00),
    (4, 1, 2, 2190.00),
    (5, 2, 1, 2790.00);

-- 2. Книжный мир
CREATE TABLE hw15.book_roles (
    role_id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE hw15.book_users (
    user_id SERIAL PRIMARY KEY,
    last_name VARCHAR(100) NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    login VARCHAR(100) NOT NULL UNIQUE,
    role_id INTEGER REFERENCES hw15.book_roles (role_id)
);

CREATE TABLE hw15.book_products (
    product_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    price NUMERIC(10, 2) CHECK (price > 0)
);

CREATE TABLE hw15.book_orders (
    order_id SERIAL PRIMARY KEY,
    order_date DATE NOT NULL DEFAULT CURRENT_DATE,
    user_id INTEGER REFERENCES hw15.book_users (user_id)
);

CREATE TABLE hw15.book_order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES hw15.book_orders (order_id),
    product_id INTEGER REFERENCES hw15.book_products (product_id),
    quantity INTEGER CHECK (quantity > 0),
    price NUMERIC(10, 2) CHECK (price > 0)
);

INSERT INTO hw15.book_roles (name) VALUES
    ('Администратор'),
    ('Продавец'),
    ('Покупатель');

INSERT INTO hw15.book_users (last_name, first_name, login, role_id) VALUES
    ('Новихин', 'Максим', 'mnbook', 1),
    ('Кузнецова', 'Мария', 'mkbook', 2),
    ('Орлов', 'Артём', 'orlov', 3),
    ('Белова', 'Ольга', 'obelova', 3),
    ('Громов', 'Илья', 'igromov', 3);

INSERT INTO hw15.book_products (title, price) VALUES
    ('Война и мир', 1500.00),
    ('Мастер и Маргарита', 1200.50),
    ('Айболит', 400.00);

INSERT INTO hw15.book_orders (order_date, user_id) VALUES
    ('2026-04-10', 1),
    ('2026-04-11', 2),
    ('2026-04-12', 3),
    ('2026-04-13', 4),
    ('2026-04-14', 5);

INSERT INTO hw15.book_order_items (order_id, product_id, quantity, price) VALUES
    (1, 1, 1, 1500.00),
    (2, 2, 2, 1200.50),
    (3, 3, 1, 400.00),
    (4, 1, 1, 1500.00),
    (5, 2, 1, 1200.50);

-- 3. ТехноМир
CREATE TABLE hw15.gadget_roles (
    role_id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE hw15.gadget_users (
    user_id SERIAL PRIMARY KEY,
    last_name VARCHAR(100) NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    login VARCHAR(100) NOT NULL UNIQUE,
    role_id INTEGER REFERENCES hw15.gadget_roles (role_id)
);

CREATE TABLE hw15.gadget_products (
    product_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    price NUMERIC(10, 2) CHECK (price > 0)
);

CREATE TABLE hw15.gadget_orders (
    order_id SERIAL PRIMARY KEY,
    order_date DATE NOT NULL DEFAULT CURRENT_DATE,
    user_id INTEGER REFERENCES hw15.gadget_users (user_id)
);

CREATE TABLE hw15.gadget_order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES hw15.gadget_orders (order_id),
    product_id INTEGER REFERENCES hw15.gadget_products (product_id),
    quantity INTEGER CHECK (quantity > 0),
    price NUMERIC(10, 2) CHECK (price > 0)
);

INSERT INTO hw15.gadget_roles (name) VALUES
    ('Администратор'),
    ('Консультант'),
    ('Покупатель');

INSERT INTO hw15.gadget_users (last_name, first_name, login, role_id) VALUES
    ('Соколов', 'Павел', 'psokolov', 1),
    ('Лебедева', 'Анна', 'alebedeva', 2),
    ('Фролов', 'Денис', 'dfrolov', 3),
    ('Егорова', 'Светлана', 'segorova', 3),
    ('Павлов', 'Никита', 'npavlov', 3);

INSERT INTO hw15.gadget_products (name, price) VALUES
    ('Смартфон', 25000.00),
    ('Планшет', 18000.00),
    ('Наушники', 3500.00);

INSERT INTO hw15.gadget_orders (order_date, user_id) VALUES
    ('2026-04-16', 1),
    ('2026-04-17', 2),
    ('2026-04-18', 3),
    ('2026-04-19', 4),
    ('2026-04-20', 5);

INSERT INTO hw15.gadget_order_items (order_id, product_id, quantity, price) VALUES
    (1, 1, 1, 25000.00),
    (2, 2, 1, 18000.00),
    (3, 3, 2, 3500.00),
    (4, 1, 1, 25000.00),
    (5, 3, 1, 3500.00);

SELECT * FROM hw15.watch_roles ORDER BY role_id;
SELECT * FROM hw15.watch_users ORDER BY user_id;
SELECT * FROM hw15.watch_orders ORDER BY order_id;
SELECT * FROM hw15.watch_order_items ORDER BY order_item_id;

SELECT * FROM hw15.book_roles ORDER BY role_id;
SELECT * FROM hw15.book_users ORDER BY user_id;
SELECT * FROM hw15.book_orders ORDER BY order_id;
SELECT * FROM hw15.book_order_items ORDER BY order_item_id;

SELECT * FROM hw15.gadget_roles ORDER BY role_id;
SELECT * FROM hw15.gadget_users ORDER BY user_id;
SELECT * FROM hw15.gadget_orders ORDER BY order_id;
SELECT * FROM hw15.gadget_order_items ORDER BY order_item_id;

-- Проверка FOREIGN KEY: несуществующие role_id, user_id, order_id
DO $$
BEGIN
    INSERT INTO hw15.watch_users (last_name, first_name, login, role_id)
    VALUES ('Тестов', 'Тест', 'badwatch', 999);
    RAISE EXCEPTION 'FK watch_users.role_id не сработал';
EXCEPTION
    WHEN foreign_key_violation THEN
        RAISE NOTICE 'ДЗ FK отклонил watch_users.role_id=999: %', SQLERRM;
END $$;

DO $$
BEGIN
    INSERT INTO hw15.book_orders (order_date, user_id)
    VALUES ('2026-04-21', 999);
    RAISE EXCEPTION 'FK book_orders.user_id не сработал';
EXCEPTION
    WHEN foreign_key_violation THEN
        RAISE NOTICE 'ДЗ FK отклонил book_orders.user_id=999: %', SQLERRM;
END $$;

DO $$
BEGIN
    INSERT INTO hw15.gadget_order_items (order_id, product_id, quantity, price)
    VALUES (999, 1, 1, 3500.00);
    RAISE EXCEPTION 'FK gadget_order_items.order_id не сработал';
EXCEPTION
    WHEN foreign_key_violation THEN
        RAISE NOTICE 'ДЗ FK отклонил gadget_order_items.order_id=999: %', SQLERRM;
END $$;
