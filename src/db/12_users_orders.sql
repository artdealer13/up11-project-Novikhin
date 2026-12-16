-- Пара 15. Таблицы roles, users, orders, order_items и FOREIGN KEY.
-- Подключаться к orders_db.

-- Задание 1. Справочники и товары (нужны 3 товара: в позициях есть product_id = 3)
CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE sizes (
    size_id SERIAL PRIMARY KEY,
    value NUMERIC(4, 1) NOT NULL UNIQUE CHECK (value > 0)
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories (category_id),
    name VARCHAR(200) NOT NULL,
    price NUMERIC(10, 2) CHECK (price > 0)
);

INSERT INTO categories (name) VALUES
    ('Наручные'),
    ('Спорт');

INSERT INTO sizes (value) VALUES
    (38), (39), (40);

INSERT INTO products (category_id, name, price) VALUES
    (1, 'Часы «Классика»', 2190.00),
    (1, 'Часы «Спорт»', 2790.00),
    (2, 'Часы «Премиум»', 25000.00);

SELECT * FROM categories ORDER BY category_id;
SELECT * FROM sizes ORDER BY size_id;
SELECT * FROM products ORDER BY product_id;

-- Задание 2. roles и users
CREATE TABLE roles (
    role_id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE
);

INSERT INTO roles (name) VALUES
    ('Администратор'),
    ('Менеджер'),
    ('Авторизованный пользователь');

SELECT * FROM roles ORDER BY role_id;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    last_name VARCHAR(100) NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    middle_name VARCHAR(100),
    login VARCHAR(100) NOT NULL UNIQUE,
    role_id INTEGER REFERENCES roles (role_id)
);

INSERT INTO users (last_name, first_name, login, role_id) VALUES
    ('Иванов', 'Иван', 'isivanov', 1),
    ('Петров', 'Пётр', 'papetrov', 2),
    ('Сидорова', 'Анна', 'asidorova', 3);

SELECT * FROM users ORDER BY user_id;

-- Задание 3. orders и order_items
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    order_date DATE NOT NULL DEFAULT CURRENT_DATE,
    user_id INTEGER REFERENCES users (user_id)
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders (order_id),
    product_id INTEGER REFERENCES products (product_id),
    size_id INTEGER REFERENCES sizes (size_id),
    quantity INTEGER CHECK (quantity > 0),
    price NUMERIC(10, 2) CHECK (price > 0)
);

SELECT
    column_name,
    data_type,
    is_nullable
FROM information_schema.columns
WHERE table_schema = 'public' AND table_name = 'order_items'
ORDER BY ordinal_position;

SELECT conname, pg_get_constraintdef(oid) AS definition
FROM pg_constraint
WHERE conrelid = 'order_items'::regclass
ORDER BY conname;

INSERT INTO orders (order_date, user_id) VALUES
    ('2026-04-02', 1),
    ('2026-04-05', 2);

INSERT INTO order_items (order_id, product_id, size_id, quantity, price) VALUES
    (1, 1, 1, 1, 2190.00),
    (1, 2, 2, 1, 2790.00),
    (2, 3, 3, 1, 25000.00);

SELECT * FROM orders ORDER BY order_id;
SELECT * FROM order_items ORDER BY order_item_id;

-- Задание 4. FOREIGN KEY и CHECK
DO $$
BEGIN
    INSERT INTO users (last_name, first_name, login, role_id)
    VALUES ('Тестов', 'Тест', 'badrole', 999);
    RAISE EXCEPTION 'FK users.role_id не сработал';
EXCEPTION
    WHEN foreign_key_violation THEN
        RAISE NOTICE 'FK отклонил users.role_id=999: %', SQLERRM;
END $$;

DO $$
BEGIN
    INSERT INTO orders (order_date, user_id)
    VALUES ('2026-04-10', 999);
    RAISE EXCEPTION 'FK orders.user_id не сработал';
EXCEPTION
    WHEN foreign_key_violation THEN
        RAISE NOTICE 'FK отклонил orders.user_id=999: %', SQLERRM;
END $$;

DO $$
BEGIN
    INSERT INTO order_items (order_id, product_id, size_id, quantity, price)
    VALUES (999, 1, 1, 1, 100.00);
    RAISE EXCEPTION 'FK order_items.order_id не сработал';
EXCEPTION
    WHEN foreign_key_violation THEN
        RAISE NOTICE 'FK отклонил order_items.order_id=999: %', SQLERRM;
END $$;

DO $$
BEGIN
    INSERT INTO order_items (order_id, product_id, size_id, quantity, price)
    VALUES (1, 1, 1, -5, 2190.00);
    RAISE EXCEPTION 'CHECK quantity не сработал';
EXCEPTION
    WHEN check_violation THEN
        RAISE NOTICE 'CHECK отклонил quantity=-5: %', SQLERRM;
END $$;

DO $$
BEGIN
    INSERT INTO order_items (order_id, product_id, size_id, quantity, price)
    VALUES (1, 1, 1, 0, 2190.00);
    RAISE EXCEPTION 'CHECK quantity=0 не сработал';
EXCEPTION
    WHEN check_violation THEN
        RAISE NOTICE 'CHECK отклонил quantity=0: %', SQLERRM;
END $$;

-- Задание 5. Книжный дом: роли, покупатели, заказы по формату
CREATE SCHEMA bookshop;

CREATE TABLE bookshop.roles (
    role_id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE bookshop.users (
    user_id SERIAL PRIMARY KEY,
    last_name VARCHAR(100) NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    login VARCHAR(100) NOT NULL UNIQUE,
    role_id INTEGER REFERENCES bookshop.roles (role_id)
);

CREATE TABLE bookshop.formats (
    format_id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE bookshop.books (
    book_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    price NUMERIC(10, 2) CHECK (price > 0)
);

CREATE TABLE bookshop.orders (
    order_id SERIAL PRIMARY KEY,
    order_date DATE NOT NULL DEFAULT CURRENT_DATE,
    user_id INTEGER REFERENCES bookshop.users (user_id)
);

CREATE TABLE bookshop.order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES bookshop.orders (order_id),
    book_id INTEGER REFERENCES bookshop.books (book_id),
    format_id INTEGER REFERENCES bookshop.formats (format_id),
    quantity INTEGER CHECK (quantity > 0),
    price NUMERIC(10, 2) CHECK (price > 0)
);

INSERT INTO bookshop.roles (name) VALUES
    ('Администратор'),
    ('Менеджер'),
    ('Покупатель');

INSERT INTO bookshop.users (last_name, first_name, login, role_id) VALUES
    ('Новихин', 'Максим', 'mnbook', 1),
    ('Кузнецова', 'Мария', 'mkbook', 2),
    ('Орлов', 'Артём', 'orlov', 3);

INSERT INTO bookshop.formats (name) VALUES
    ('твёрдый'),
    ('мягкий');

INSERT INTO bookshop.books (title, price) VALUES
    ('Война и мир', 1500.00),
    ('Мастер и Маргарита', 1200.50),
    ('Айболит', 400.00);

INSERT INTO bookshop.orders (order_date, user_id) VALUES
    ('2026-04-10', 1),
    ('2026-04-12', 3);

INSERT INTO bookshop.order_items (order_id, book_id, format_id, quantity, price) VALUES
    (1, 1, 1, 1, 1500.00),
    (1, 2, 2, 2, 1200.50),
    (2, 3, 1, 1, 400.00);

SELECT * FROM bookshop.roles ORDER BY role_id;
SELECT * FROM bookshop.users ORDER BY user_id;
SELECT * FROM bookshop.orders ORDER BY order_id;
SELECT * FROM bookshop.order_items ORDER BY order_item_id;

DO $$
BEGIN
    INSERT INTO bookshop.users (last_name, first_name, login, role_id)
    VALUES ('Гость', 'Гость', 'badbook', 999);
    RAISE EXCEPTION 'FK bookshop.users не сработал';
EXCEPTION
    WHEN foreign_key_violation THEN
        RAISE NOTICE 'FK отклонил bookshop.users.role_id=999: %', SQLERRM;
END $$;

DO $$
BEGIN
    INSERT INTO bookshop.order_items (order_id, book_id, format_id, quantity, price)
    VALUES (1, 1, 1, -1, 1500.00);
    RAISE EXCEPTION 'CHECK bookshop.order_items не сработал';
EXCEPTION
    WHEN check_violation THEN
        RAISE NOTICE 'CHECK отклонил bookshop.order_items quantity=-1: %', SQLERRM;
END $$;

-- Уровень 1. Только roles
CREATE SCHEMA level1;

CREATE TABLE level1.roles (
    role_id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE
);

INSERT INTO level1.roles (name) VALUES
    ('Гость'),
    ('Клиент');

SELECT * FROM level1.roles ORDER BY role_id;

-- Уровень 2. roles + users
CREATE SCHEMA level2;

CREATE TABLE level2.roles (
    role_id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE level2.users (
    user_id SERIAL PRIMARY KEY,
    last_name VARCHAR(100) NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    login VARCHAR(100) NOT NULL UNIQUE,
    role_id INTEGER REFERENCES level2.roles (role_id)
);

INSERT INTO level2.roles (name) VALUES
    ('Администратор'),
    ('Менеджер');

INSERT INTO level2.users (last_name, first_name, login, role_id) VALUES
    ('Смирнов', 'Олег', 'osmirnov', 1);

SELECT * FROM level2.users ORDER BY user_id;

-- Уровень 3. Четыре связанные таблицы
CREATE SCHEMA level3;

CREATE TABLE level3.roles (
    role_id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE level3.users (
    user_id SERIAL PRIMARY KEY,
    last_name VARCHAR(100) NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    login VARCHAR(100) NOT NULL UNIQUE,
    role_id INTEGER REFERENCES level3.roles (role_id)
);

CREATE TABLE level3.orders (
    order_id SERIAL PRIMARY KEY,
    order_date DATE NOT NULL DEFAULT CURRENT_DATE,
    user_id INTEGER REFERENCES level3.users (user_id)
);

CREATE TABLE level3.order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES level3.orders (order_id),
    product_id INTEGER REFERENCES public.products (product_id),
    quantity INTEGER CHECK (quantity > 0),
    price NUMERIC(10, 2) CHECK (price > 0)
);

INSERT INTO level3.roles (name) VALUES
    ('Администратор'),
    ('Покупатель');

INSERT INTO level3.users (last_name, first_name, login, role_id) VALUES
    ('Волкова', 'Елена', 'evolkova', 2);

INSERT INTO level3.orders (order_date, user_id) VALUES
    ('2026-04-15', 1);

INSERT INTO level3.order_items (order_id, product_id, quantity, price) VALUES
    (1, 1, 2, 2190.00);

SELECT * FROM level3.orders ORDER BY order_id;
SELECT * FROM level3.order_items ORDER BY order_item_id;

DO $$
BEGIN
    INSERT INTO level3.order_items (order_id, product_id, quantity, price)
    VALUES (1, 1, 0, 2190.00);
    RAISE EXCEPTION 'CHECK level3 quantity не сработал';
EXCEPTION
    WHEN check_violation THEN
        RAISE NOTICE 'CHECK отклонил level3.order_items quantity=0: %', SQLERRM;
END $$;

-- Творческое. Выдача учебников в библиотеке колледжа
CREATE SCHEMA library;

CREATE TABLE library.roles (
    role_id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE library.readers (
    reader_id SERIAL PRIMARY KEY,
    last_name VARCHAR(100) NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    login VARCHAR(100) NOT NULL UNIQUE,
    role_id INTEGER REFERENCES library.roles (role_id)
);

CREATE TABLE library.textbooks (
    textbook_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL
);

CREATE TABLE library.loans (
    loan_id SERIAL PRIMARY KEY,
    loan_date DATE NOT NULL DEFAULT CURRENT_DATE,
    reader_id INTEGER REFERENCES library.readers (reader_id)
);

CREATE TABLE library.loan_items (
    loan_item_id SERIAL PRIMARY KEY,
    loan_id INTEGER REFERENCES library.loans (loan_id),
    textbook_id INTEGER REFERENCES library.textbooks (textbook_id),
    quantity INTEGER CHECK (quantity > 0)
);

INSERT INTO library.roles (name) VALUES
    ('Библиотекарь'),
    ('Преподаватель'),
    ('Студент');

INSERT INTO library.readers (last_name, first_name, login, role_id) VALUES
    ('Новихин', 'Максим', 'mnovikhin', 3),
    ('Соколова', 'Ирина', 'isokolova', 2);

INSERT INTO library.textbooks (title) VALUES
    ('Основы проектирования баз данных'),
    ('PostgreSQL. Основы');

INSERT INTO library.loans (loan_date, reader_id) VALUES
    ('2026-04-08', 1),
    ('2026-04-09', 2);

INSERT INTO library.loan_items (loan_id, textbook_id, quantity) VALUES
    (1, 1, 1),
    (2, 2, 1);

SELECT * FROM library.loans ORDER BY loan_id;
SELECT * FROM library.loan_items ORDER BY loan_item_id;
