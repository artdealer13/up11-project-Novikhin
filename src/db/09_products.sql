-- Пара 12. Таблица товаров products, CHECK на цену, FK на categories.
-- Подключаться к products_db.

-- Задание 1. Справочник categories
CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);

INSERT INTO categories (name) VALUES
    ('Наручные'),
    ('Спорт'),
    ('Смарт-часы');

SELECT * FROM categories ORDER BY category_id;

-- Задание 2. products
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories (category_id),
    name VARCHAR(200) NOT NULL,
    manufacturer VARCHAR(100),
    description TEXT,
    composition TEXT,
    price NUMERIC(10, 2) CHECK (price > 0),
    image_path VARCHAR(255)
);

SELECT
    column_name,
    data_type,
    is_nullable
FROM information_schema.columns
WHERE table_schema = 'public' AND table_name = 'products'
ORDER BY ordinal_position;

SELECT conname, pg_get_constraintdef(oid) AS definition
FROM pg_constraint
WHERE conrelid = 'products'::regclass
ORDER BY conname;

-- Задание 3. Пять товаров
INSERT INTO products (category_id, name, manufacturer, price, image_path) VALUES
    (1, 'Часы наручные «Классика»', 'Восток', 15000.00, 'watch_1.png'),
    (2, 'Часы наручные «Спорт»', 'Casio', 5000.00, 'watch_2.png'),
    (3, 'Смарт-часы «Техно»', 'Samsung', 25000.00, 'watch_3.png'),
    (1, 'Часы наручные «Восток»', 'Восток', 12000.00, 'watch_4.png'),
    (2, 'Часы наручные «Casio»', 'Casio', 7000.00, 'watch_5.png');

SELECT product_id, category_id, name, manufacturer, price, image_path
FROM products
ORDER BY product_id;

-- Задание 4. CHECK на цену
DO $$
BEGIN
    INSERT INTO products (category_id, name, manufacturer, price)
    VALUES (1, 'Брак цена', 'Тест', -100);
    RAISE EXCEPTION 'CHECK price не сработал для -100';
EXCEPTION
    WHEN check_violation THEN
        RAISE NOTICE 'CHECK отклонил price=-100: %', SQLERRM;
END $$;

DO $$
BEGIN
    INSERT INTO products (category_id, name, manufacturer, price)
    VALUES (1, 'Брак ноль', 'Тест', 0);
    RAISE EXCEPTION 'CHECK price не сработал для 0';
EXCEPTION
    WHEN check_violation THEN
        RAISE NOTICE 'CHECK отклонил price=0: %', SQLERRM;
END $$;

INSERT INTO products (category_id, name, manufacturer, price, image_path)
VALUES (1, 'Ремешок кожа', 'Восток', 100.00, 'strap_1.png');

-- Задание 5. FOREIGN KEY
DO $$
BEGIN
    INSERT INTO products (category_id, name, manufacturer, price)
    VALUES (999, 'Нет категории', 'Тест', 1000);
    RAISE EXCEPTION 'FK не сработал';
EXCEPTION
    WHEN foreign_key_violation THEN
        RAISE NOTICE 'FK отклонил category_id=999: %', SQLERRM;
END $$;

INSERT INTO products (category_id, name, manufacturer, price, image_path)
VALUES (3, 'Galaxy Watch', 'Samsung', 18000.00, 'watch_6.png');

SELECT product_id, category_id, name, manufacturer, price
FROM products
ORDER BY product_id;

-- Задание 6. Книжный дом
CREATE SCHEMA bookshop;

CREATE TABLE bookshop.genres (
    genre_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);

INSERT INTO bookshop.genres (name) VALUES
    ('роман'),
    ('детектив'),
    ('фантастика'),
    ('поэзия'),
    ('детская');

CREATE TABLE bookshop.books (
    book_id SERIAL PRIMARY KEY,
    genre_id INTEGER REFERENCES bookshop.genres (genre_id),
    title VARCHAR(200) NOT NULL,
    author VARCHAR(100),
    description TEXT,
    binding TEXT,
    price NUMERIC(10, 2) CHECK (price > 0),
    image_path VARCHAR(255)
);

INSERT INTO bookshop.books (genre_id, title, author, binding, price, image_path) VALUES
    (1, 'Война и мир', 'Л. Толстой', 'твёрдый', 1500.00, 'war_peace.png'),
    (1, 'Мастер и Маргарита', 'М. Булгаков', 'твёрдый', 1200.50, 'master.png'),
    (2, 'Собака Баскервилей', 'А. Конан Дойл', 'мягкий', 450.00, 'hound.png'),
    (3, 'Пикник на обочине', 'Стругацкие', 'мягкий', 680.00, 'picnic.png'),
    (5, 'Айболит', 'К. Чуковский', 'подарочный', 400.00, 'aibolit.png');

SELECT book_id, genre_id, title, author, price
FROM bookshop.books
ORDER BY book_id;

DO $$
BEGIN
    INSERT INTO bookshop.books (genre_id, title, author, price)
    VALUES (1, 'Брак', 'Тест', 0);
    RAISE EXCEPTION 'CHECK books не сработал';
EXCEPTION
    WHEN check_violation THEN
        RAISE NOTICE 'CHECK отклонил книгу с price=0: %', SQLERRM;
END $$;

-- Уровень 1
CREATE SCHEMA level1;

CREATE TABLE level1.products (
    product_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    price NUMERIC(10, 2) CHECK (price > 0),
    image_path VARCHAR(255)
);

INSERT INTO level1.products (name, price, image_path) VALUES
    ('Будильник', 900.00, 'clock.png');

SELECT * FROM level1.products ORDER BY product_id;

-- Уровень 2
CREATE SCHEMA level2;

CREATE TABLE level2.products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES public.categories (category_id),
    name VARCHAR(200) NOT NULL,
    manufacturer VARCHAR(100),
    price NUMERIC(10, 2) CHECK (price > 0),
    image_path VARCHAR(255)
);

INSERT INTO level2.products (category_id, name, manufacturer, price, image_path) VALUES
    (2, 'Casio MQ-24', 'Casio', 3200.00, 'mq24.png');

SELECT * FROM level2.products ORDER BY product_id;

-- Уровень 3
CREATE SCHEMA level3;

CREATE TABLE level3.products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES public.categories (category_id),
    name VARCHAR(200) NOT NULL,
    manufacturer VARCHAR(100),
    description TEXT,
    composition TEXT,
    price NUMERIC(10, 2) CHECK (price > 0),
    quantity INTEGER CHECK (quantity >= 0),
    image_path VARCHAR(255)
);

INSERT INTO level3.products (
    category_id, name, manufacturer, description, composition, price, quantity, image_path
) VALUES
    (1, 'Командирские', 'Восток', 'Механика', 'сталь', 12500.00, 4, 'komandirskie.png');

SELECT product_id, name, price, quantity FROM level3.products ORDER BY product_id;

DO $$
BEGIN
    INSERT INTO level3.products (category_id, name, price, quantity)
    VALUES (1, 'Брак остаток', 100, -1);
    RAISE EXCEPTION 'CHECK quantity не сработал';
EXCEPTION
    WHEN check_violation THEN
        RAISE NOTICE 'CHECK отклонил quantity=-1: %', SQLERRM;
END $$;

-- Творческое. Учебники библиотеки колледжа
CREATE SCHEMA library;

CREATE TABLE library.textbooks (
    textbook_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    year INTEGER CHECK (year > 1900 AND year <= 2026),
    price NUMERIC(10, 2) CHECK (price > 0),
    copies INTEGER CHECK (copies >= 0)
);

INSERT INTO library.textbooks (title, year, price, copies) VALUES
    ('Основы проектирования баз данных', 2021, 890.00, 12),
    ('PostgreSQL. Основы', 2024, 1200.00, 8);

SELECT * FROM library.textbooks ORDER BY textbook_id;

DO $$
BEGIN
    INSERT INTO library.textbooks (title, year, price, copies)
    VALUES ('Старьё', 1850, 10, 1);
    RAISE EXCEPTION 'CHECK year не сработал';
EXCEPTION
    WHEN check_violation THEN
        RAISE NOTICE 'CHECK отклонил year=1850: %', SQLERRM;
END $$;
