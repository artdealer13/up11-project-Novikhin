-- Пара 13. Таблица остатков stock_items, CHECK на количество, FK.
-- Подключаться к stock_db.

-- Задание 1. Справочники и товары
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
    (1, 'Часы «Классика»', 15000.00),
    (2, 'Часы «Спорт»', 5000.00);

SELECT * FROM categories ORDER BY category_id;
SELECT * FROM sizes ORDER BY size_id;
SELECT * FROM products ORDER BY product_id;

-- Задание 2. stock_items
CREATE TABLE stock_items (
    stock_item_id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES products (product_id),
    size_id INTEGER REFERENCES sizes (size_id),
    quantity INTEGER CHECK (quantity >= 0)
);

SELECT
    column_name,
    data_type,
    is_nullable
FROM information_schema.columns
WHERE table_schema = 'public' AND table_name = 'stock_items'
ORDER BY ordinal_position;

SELECT conname, pg_get_constraintdef(oid) AS definition
FROM pg_constraint
WHERE conrelid = 'stock_items'::regclass
ORDER BY conname;

-- Задание 3. Пять остатков
INSERT INTO stock_items (product_id, size_id, quantity) VALUES
    (1, 1, 5),
    (1, 2, 3),
    (1, 3, 7),
    (2, 1, 10),
    (2, 2, 0);

SELECT * FROM stock_items ORDER BY stock_item_id;

-- Задание 4. CHECK на количество
DO $$
BEGIN
    INSERT INTO stock_items (product_id, size_id, quantity)
    VALUES (1, 1, -5);
    RAISE EXCEPTION 'CHECK quantity не сработал';
EXCEPTION
    WHEN check_violation THEN
        RAISE NOTICE 'CHECK отклонил quantity=-5: %', SQLERRM;
END $$;

INSERT INTO stock_items (product_id, size_id, quantity) VALUES (2, 3, 0);
INSERT INTO stock_items (product_id, size_id, quantity) VALUES (1, 1, 100);

-- Задание 5. FOREIGN KEY
DO $$
BEGIN
    INSERT INTO stock_items (product_id, size_id, quantity)
    VALUES (999, 1, 1);
    RAISE EXCEPTION 'FK product_id не сработал';
EXCEPTION
    WHEN foreign_key_violation THEN
        RAISE NOTICE 'FK отклонил product_id=999: %', SQLERRM;
END $$;

DO $$
BEGIN
    INSERT INTO stock_items (product_id, size_id, quantity)
    VALUES (1, 999, 1);
    RAISE EXCEPTION 'FK size_id не сработал';
EXCEPTION
    WHEN foreign_key_violation THEN
        RAISE NOTICE 'FK отклонил size_id=999: %', SQLERRM;
END $$;

INSERT INTO stock_items (product_id, size_id, quantity) VALUES (2, 3, 4);

SELECT * FROM stock_items ORDER BY stock_item_id;

-- Задание 6. Книжный дом: остатки по формату
CREATE SCHEMA bookshop;

CREATE TABLE bookshop.formats (
    format_id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE bookshop.books (
    book_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    price NUMERIC(10, 2) CHECK (price > 0)
);

CREATE TABLE bookshop.stock (
    stock_id SERIAL PRIMARY KEY,
    book_id INTEGER REFERENCES bookshop.books (book_id),
    format_id INTEGER REFERENCES bookshop.formats (format_id),
    quantity INTEGER CHECK (quantity >= 0)
);

INSERT INTO bookshop.formats (name) VALUES
    ('твёрдый'),
    ('мягкий');

INSERT INTO bookshop.books (title, price) VALUES
    ('Война и мир', 1500.00),
    ('Мастер и Маргарита', 1200.50),
    ('Айболит', 400.00);

INSERT INTO bookshop.stock (book_id, format_id, quantity) VALUES
    (1, 1, 10),
    (1, 2, 5),
    (2, 1, 8),
    (2, 2, 3),
    (3, 1, 0);

SELECT * FROM bookshop.stock ORDER BY stock_id;

DO $$
BEGIN
    INSERT INTO bookshop.stock (book_id, format_id, quantity)
    VALUES (1, 1, -1);
    RAISE EXCEPTION 'CHECK bookshop.stock не сработал';
EXCEPTION
    WHEN check_violation THEN
        RAISE NOTICE 'CHECK отклонил bookshop.stock quantity=-1: %', SQLERRM;
END $$;

-- Уровень 1
CREATE SCHEMA level1;

CREATE TABLE level1.stock_items (
    stock_item_id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES public.products (product_id),
    quantity INTEGER CHECK (quantity >= 0)
);

INSERT INTO level1.stock_items (product_id, quantity) VALUES (1, 12);

SELECT * FROM level1.stock_items ORDER BY stock_item_id;

-- Уровень 2
CREATE SCHEMA level2;

CREATE TABLE level2.stock_items (
    stock_item_id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES public.products (product_id),
    size_id INTEGER REFERENCES public.sizes (size_id),
    quantity INTEGER CHECK (quantity >= 0)
);

INSERT INTO level2.stock_items (product_id, size_id, quantity) VALUES (2, 1, 6);

SELECT * FROM level2.stock_items ORDER BY stock_item_id;

-- Уровень 3
CREATE SCHEMA level3;

CREATE TABLE level3.stock_items (
    stock_item_id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES public.products (product_id),
    size_id INTEGER REFERENCES public.sizes (size_id),
    quantity INTEGER CHECK (quantity >= 0),
    reserved INTEGER CHECK (reserved >= 0)
);

INSERT INTO level3.stock_items (product_id, size_id, quantity, reserved)
VALUES (1, 2, 9, 2);

SELECT * FROM level3.stock_items ORDER BY stock_item_id;

DO $$
BEGIN
    INSERT INTO level3.stock_items (product_id, size_id, quantity, reserved)
    VALUES (1, 1, 5, -1);
    RAISE EXCEPTION 'CHECK reserved не сработал';
EXCEPTION
    WHEN check_violation THEN
        RAISE NOTICE 'CHECK отклонил reserved=-1: %', SQLERRM;
END $$;

-- Творческое. Полки библиотеки колледжа
CREATE SCHEMA library;

CREATE TABLE library.textbooks (
    textbook_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL
);

CREATE TABLE library.shelf_items (
    shelf_item_id SERIAL PRIMARY KEY,
    textbook_id INTEGER REFERENCES library.textbooks (textbook_id),
    quantity INTEGER CHECK (quantity >= 0),
    damaged INTEGER CHECK (damaged >= 0)
);

INSERT INTO library.textbooks (title) VALUES
    ('Основы проектирования баз данных'),
    ('PostgreSQL. Основы');

INSERT INTO library.shelf_items (textbook_id, quantity, damaged) VALUES
    (1, 12, 1),
    (2, 8, 0);

SELECT * FROM library.shelf_items ORDER BY shelf_item_id;
