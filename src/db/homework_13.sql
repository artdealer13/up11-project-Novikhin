-- ДЗ 13. Три таблицы остатков: часы, книги, гаджеты.
-- Подключаться к stock_db после 10_stock_items.sql.

CREATE SCHEMA hw13;

CREATE TABLE hw13.watches (
    watch_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL
);

CREATE TABLE hw13.watch_sizes (
    size_id SERIAL PRIMARY KEY,
    value NUMERIC(4, 1) NOT NULL UNIQUE CHECK (value > 0)
);

CREATE TABLE hw13.watch_stock (
    stock_item_id SERIAL PRIMARY KEY,
    watch_id INTEGER REFERENCES hw13.watches (watch_id),
    size_id INTEGER REFERENCES hw13.watch_sizes (size_id),
    quantity INTEGER CHECK (quantity >= 0)
);

INSERT INTO hw13.watches (name) VALUES
    ('Классика'),
    ('Спорт');

INSERT INTO hw13.watch_sizes (value) VALUES
    (38), (39), (40);

INSERT INTO hw13.watch_stock (watch_id, size_id, quantity) VALUES
    (1, 1, 5),
    (1, 2, 3),
    (1, 3, 7),
    (2, 1, 10),
    (2, 2, 0);

CREATE TABLE hw13.books (
    book_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL
);

CREATE TABLE hw13.book_formats (
    format_id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE hw13.book_stock (
    stock_item_id SERIAL PRIMARY KEY,
    book_id INTEGER REFERENCES hw13.books (book_id),
    format_id INTEGER REFERENCES hw13.book_formats (format_id),
    quantity INTEGER CHECK (quantity >= 0)
);

INSERT INTO hw13.books (title) VALUES
    ('Война и мир'),
    ('Мастер и Маргарита'),
    ('Айболит');

INSERT INTO hw13.book_formats (name) VALUES
    ('твёрдый'),
    ('мягкий');

INSERT INTO hw13.book_stock (book_id, format_id, quantity) VALUES
    (1, 1, 10),
    (1, 2, 5),
    (2, 1, 8),
    (2, 2, 3),
    (3, 1, 0);

CREATE TABLE hw13.gadgets (
    gadget_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL
);

CREATE TABLE hw13.colors (
    color_id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE hw13.gadget_stock (
    stock_item_id SERIAL PRIMARY KEY,
    gadget_id INTEGER REFERENCES hw13.gadgets (gadget_id),
    color_id INTEGER REFERENCES hw13.colors (color_id),
    quantity INTEGER CHECK (quantity >= 0)
);

INSERT INTO hw13.gadgets (name) VALUES
    ('Смартфон'),
    ('Планшет'),
    ('Наушники');

INSERT INTO hw13.colors (name) VALUES
    ('чёрный'),
    ('белый');

INSERT INTO hw13.gadget_stock (gadget_id, color_id, quantity) VALUES
    (1, 1, 15),
    (1, 2, 10),
    (2, 1, 5),
    (2, 2, 8),
    (3, 1, 0);

SELECT * FROM hw13.watch_stock ORDER BY stock_item_id;
SELECT * FROM hw13.book_stock ORDER BY stock_item_id;
SELECT * FROM hw13.gadget_stock ORDER BY stock_item_id;

DO $$
BEGIN
    INSERT INTO hw13.watch_stock (watch_id, size_id, quantity)
    VALUES (1, 1, -5);
    RAISE EXCEPTION 'CHECK hw13 не сработал';
EXCEPTION
    WHEN check_violation THEN
        RAISE NOTICE 'ДЗ CHECK отклонил quantity=-5: %', SQLERRM;
END $$;

DO $$
BEGIN
    INSERT INTO hw13.book_stock (book_id, format_id, quantity)
    VALUES (999, 1, 1);
    RAISE EXCEPTION 'FK book_id не сработал';
EXCEPTION
    WHEN foreign_key_violation THEN
        RAISE NOTICE 'ДЗ FK отклонил book_id=999: %', SQLERRM;
END $$;

DO $$
BEGIN
    INSERT INTO hw13.gadget_stock (gadget_id, color_id, quantity)
    VALUES (1, 999, 1);
    RAISE EXCEPTION 'FK color_id не сработал';
EXCEPTION
    WHEN foreign_key_violation THEN
        RAISE NOTICE 'ДЗ FK отклонил color_id=999: %', SQLERRM;
END $$;
