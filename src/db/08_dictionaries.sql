-- Пара 11. Справочники categories, sizes и CHECK.
-- Подключаться к dictionaries_db.

-- Задание 2. categories
-- UNIQUE только на name ломает две подкатегории «Наручные» из задания 2.2.
CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    subcategory VARCHAR(100),
    UNIQUE (name, subcategory)
);

INSERT INTO categories (name, subcategory) VALUES
    ('Наручные', 'Механические'),
    ('Наручные', 'Кварцевые'),
    ('Настенные', 'Классические'),
    ('Аксессуары', 'Браслеты'),
    ('Аксессуары', 'Ремешки');

SELECT * FROM categories ORDER BY category_id;

DO $$
BEGIN
    INSERT INTO categories (name, subcategory) VALUES ('Наручные', 'Механические');
    RAISE EXCEPTION 'UNIQUE не сработал';
EXCEPTION
    WHEN unique_violation THEN
        RAISE NOTICE 'UNIQUE отклонил дубликат Наручные/Механические: %', SQLERRM;
END $$;

-- Задание 3. sizes
CREATE TABLE sizes (
    size_id SERIAL PRIMARY KEY,
    value NUMERIC(4, 1) NOT NULL UNIQUE CHECK (value > 0)
);

INSERT INTO sizes (value) VALUES
    (18), (19), (20), (21), (22), (23), (24), (25);

SELECT * FROM sizes ORDER BY size_id;

DO $$
BEGIN
    INSERT INTO sizes (value) VALUES (-5);
    RAISE EXCEPTION 'CHECK sizes не сработал';
EXCEPTION
    WHEN check_violation THEN
        RAISE NOTICE 'CHECK отклонил size value=-5: %', SQLERRM;
END $$;

-- Задание 4. products с CHECK и FK
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    price NUMERIC(10, 2) CHECK (price > 0),
    quantity INTEGER CHECK (quantity >= 0),
    category_id INTEGER REFERENCES categories (category_id)
);

DO $$
BEGIN
    INSERT INTO products (name, price, quantity, category_id)
    VALUES ('Брак', -100, 1, 1);
    RAISE EXCEPTION 'CHECK price не сработал';
EXCEPTION
    WHEN check_violation THEN
        RAISE NOTICE 'CHECK отклонил price=-100: %', SQLERRM;
END $$;

DO $$
BEGIN
    INSERT INTO products (name, price, quantity, category_id)
    VALUES ('Брак', 100, -5, 1);
    RAISE EXCEPTION 'CHECK quantity не сработал';
EXCEPTION
    WHEN check_violation THEN
        RAISE NOTICE 'CHECK отклонил quantity=-5: %', SQLERRM;
END $$;

INSERT INTO products (name, price, quantity, category_id) VALUES
    ('Командирские', 12500.00, 4, 1),
    ('Casio MQ-24', 3200.00, 10, 2),
    ('Настенные классика', 4500.00, 3, 3);

SELECT * FROM products ORDER BY product_id;

-- Задание 5. Книжный дом
CREATE TABLE genres (
    genre_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);

INSERT INTO genres (name) VALUES
    ('роман'),
    ('детектив'),
    ('фантастика'),
    ('поэзия'),
    ('детская');

SELECT * FROM genres ORDER BY genre_id;

CREATE TABLE formats (
    format_id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE,
    CHECK (name IN ('твёрдый', 'мягкий', 'подарочный'))
);

INSERT INTO formats (name) VALUES
    ('твёрдый'),
    ('мягкий'),
    ('подарочный');

SELECT * FROM formats ORDER BY format_id;

DO $$
BEGIN
    INSERT INTO formats (name) VALUES ('электронный');
    RAISE EXCEPTION 'CHECK formats не сработал';
EXCEPTION
    WHEN check_violation THEN
        RAISE NOTICE 'CHECK отклонил формат «электронный»: %', SQLERRM;
END $$;

-- Уровень 1. statuses
CREATE TABLE statuses (
    status_id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE
);

INSERT INTO statuses (name) VALUES
    ('новый'),
    ('оплачен'),
    ('доставлен');

SELECT * FROM statuses ORDER BY status_id;

-- Уровень 2. colors
CREATE TABLE colors (
    color_id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE,
    code VARCHAR(7) CHECK (code LIKE '#%')
);

INSERT INTO colors (name, code) VALUES
    ('чёрный', '#000000'),
    ('белый', '#FFFFFF'),
    ('синий', '#1D4E89'),
    ('зелёный', '#0B6E4F'),
    ('золотой', '#D6B656');

SELECT * FROM colors ORDER BY color_id;

DO $$
BEGIN
    INSERT INTO colors (name, code) VALUES ('брак', 'FF0000');
    RAISE EXCEPTION 'CHECK colors не сработал';
EXCEPTION
    WHEN check_violation THEN
        RAISE NOTICE 'CHECK отклонил code без #: %', SQLERRM;
END $$;

-- Уровень 3. brands и units
CREATE TABLE brands (
    brand_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    country VARCHAR(100) NOT NULL,
    founded_year INTEGER CHECK (founded_year > 1800 AND founded_year <= 2026)
);

CREATE TABLE units (
    unit_id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE,
    short_name VARCHAR(10) NOT NULL
);

INSERT INTO brands (name, country, founded_year) VALUES
    ('Восток', 'Россия', 1942),
    ('Casio', 'Япония', 1946),
    ('Эксмо', 'Россия', 1991);

INSERT INTO units (name, short_name) VALUES
    ('штука', 'шт'),
    ('миллиметр', 'мм'),
    ('страница', 'стр');

SELECT * FROM brands ORDER BY brand_id;
SELECT * FROM units ORDER BY unit_id;

DO $$
BEGIN
    INSERT INTO brands (name, country, founded_year)
    VALUES ('Антиквариат', 'Россия', 1700);
    RAISE EXCEPTION 'CHECK brands не сработал';
EXCEPTION
    WHEN check_violation THEN
        RAISE NOTICE 'CHECK отклонил founded_year=1700: %', SQLERRM;
END $$;

-- Творческое. Библиотека колледжа — три справочника с CHECK
CREATE TABLE faculties (
    faculty_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    CHECK (char_length(name) >= 3)
);

CREATE TABLE copy_statuses (
    copy_status_id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE,
    CHECK (name IN ('в зале', 'на руках', 'списан'))
);

CREATE TABLE age_ratings (
    age_rating_id SERIAL PRIMARY KEY,
    name VARCHAR(20) NOT NULL UNIQUE,
    min_age INTEGER NOT NULL CHECK (min_age >= 0 AND min_age <= 18)
);

INSERT INTO faculties (name) VALUES
    ('Информационные системы'),
    ('Экономика');

INSERT INTO copy_statuses (name) VALUES
    ('в зале'),
    ('на руках'),
    ('списан');

INSERT INTO age_ratings (name, min_age) VALUES
    ('0+', 0),
    ('12+', 12),
    ('18+', 18);

SELECT * FROM faculties ORDER BY faculty_id;
SELECT * FROM copy_statuses ORDER BY copy_status_id;
SELECT * FROM age_ratings ORDER BY age_rating_id;
