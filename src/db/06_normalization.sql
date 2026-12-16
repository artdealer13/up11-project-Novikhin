-- Пара 7. Нормализация до 3НФ.
-- Подключаться к normalization_db.

-- ===== 1НФ: телефоны атомарно =====
CREATE SCHEMA nf1;

CREATE TABLE nf1.contacts (
    id INTEGER NOT NULL,
    name VARCHAR(100) NOT NULL,
    phone VARCHAR(20) NOT NULL
);

INSERT INTO nf1.contacts (id, name, phone) VALUES
    (1, 'Иванов', '123-45-67'),
    (1, 'Иванов', '890-12-34'),
    (2, 'Петров', '555-55-55');

SELECT * FROM nf1.contacts ORDER BY id, phone;

-- ===== 2НФ: имя товара не зависит от части ключа =====
CREATE SCHEMA nf2;

CREATE TABLE nf2.products (
    product_id INTEGER PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL
);

CREATE TABLE nf2.order_items (
    order_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL REFERENCES nf2.products (product_id),
    quantity INTEGER CHECK (quantity > 0),
    PRIMARY KEY (order_id, product_id)
);

INSERT INTO nf2.products (product_id, product_name) VALUES
    (10, 'Часы'),
    (20, 'Браслет');

INSERT INTO nf2.order_items (order_id, product_id, quantity) VALUES
    (1, 10, 2),
    (1, 20, 1),
    (2, 10, 1);

SELECT i.order_id, i.product_id, p.product_name, i.quantity
FROM nf2.order_items AS i
JOIN nf2.products AS p ON p.product_id = i.product_id
ORDER BY i.order_id, i.product_id;

-- ===== 3НФ: категория не зависит транзитивно =====
CREATE SCHEMA nf3_cat;

CREATE TABLE nf3_cat.categories (
    id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

CREATE TABLE nf3_cat.products (
    id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    category_id INTEGER NOT NULL REFERENCES nf3_cat.categories (id)
);

INSERT INTO nf3_cat.categories (id, name) VALUES
    (10, 'Наручные'),
    (20, 'Аксессуары'),
    (30, 'Настенные');

INSERT INTO nf3_cat.products (id, name, category_id) VALUES
    (1, 'Часы', 10),
    (2, 'Браслет', 20),
    (3, 'Будильник', 30);

SELECT p.id, p.name, c.name AS category
FROM nf3_cat.products AS p
JOIN nf3_cat.categories AS c ON c.id = p.category_id
ORDER BY p.id;

-- ===== 3НФ: страна зависит от производителя =====
CREATE SCHEMA nf3_mfr;

CREATE TABLE nf3_mfr.manufacturers (
    id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    country VARCHAR(100) NOT NULL
);

CREATE TABLE nf3_mfr.products (
    id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    manufacturer_id INTEGER NOT NULL REFERENCES nf3_mfr.manufacturers (id)
);

INSERT INTO nf3_mfr.manufacturers (id, name, country) VALUES
    (1, 'Восток', 'Россия'),
    (2, 'Casio', 'Япония');

INSERT INTO nf3_mfr.products (id, name, manufacturer_id) VALUES
    (1, 'Часы', 1),
    (2, 'Браслет', 2),
    (3, 'Будильник', 1);

SELECT p.id, p.name, m.name AS manufacturer, m.country
FROM nf3_mfr.products AS p
JOIN nf3_mfr.manufacturers AS m ON m.id = p.manufacturer_id
ORDER BY p.id;

-- ===== Задание 5: плоская таблица заказов → 3НФ =====
CREATE SCHEMA shop;

CREATE TABLE shop.clients (
    client_id SERIAL PRIMARY KEY,
    client_name VARCHAR(100) NOT NULL,
    client_phone VARCHAR(20)
);

CREATE TABLE shop.categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL
);

CREATE TABLE shop.manufacturers (
    manufacturer_id SERIAL PRIMARY KEY,
    manufacturer_name VARCHAR(100) NOT NULL,
    country VARCHAR(100) NOT NULL
);

CREATE TABLE shop.products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category_id INTEGER NOT NULL REFERENCES shop.categories (category_id),
    manufacturer_id INTEGER NOT NULL REFERENCES shop.manufacturers (manufacturer_id),
    price NUMERIC(10, 2) CHECK (price > 0)
);

CREATE TABLE shop.orders (
    order_id SERIAL PRIMARY KEY,
    order_date DATE NOT NULL,
    client_id INTEGER NOT NULL REFERENCES shop.clients (client_id)
);

CREATE TABLE shop.order_items (
    order_id INTEGER NOT NULL REFERENCES shop.orders (order_id),
    product_id INTEGER NOT NULL REFERENCES shop.products (product_id),
    quantity INTEGER CHECK (quantity > 0),
    PRIMARY KEY (order_id, product_id)
);

INSERT INTO shop.clients (client_name, client_phone) VALUES
    ('Сидорова', '123-45-67'),
    ('Павлова', '555-55-55');
INSERT INTO shop.categories (category_name) VALUES ('Детская'), ('Женская');
INSERT INTO shop.manufacturers (manufacturer_name, country) VALUES
    ('Восток', 'Россия'),
    ('Casio', 'Япония');
INSERT INTO shop.products (product_name, category_id, manufacturer_id, price) VALUES
    ('Кроссовки', 1, 1, 2190),
    ('Сандалии', 1, 2, 2790),
    ('Сапоги', 2, 1, 25000);
INSERT INTO shop.orders (order_id, order_date, client_id) VALUES
    (1, '2026-04-02', 1),
    (2, '2026-04-05', 2);
SELECT setval(pg_get_serial_sequence('shop.orders', 'order_id'), 2);
INSERT INTO shop.order_items (order_id, product_id, quantity) VALUES
    (1, 1, 1),
    (1, 2, 1),
    (2, 3, 1);

SELECT o.order_id, o.order_date, c.client_name, p.product_name, cat.category_name,
       m.manufacturer_name, m.country, p.price, i.quantity
FROM shop.orders AS o
JOIN shop.clients AS c ON c.client_id = o.client_id
JOIN shop.order_items AS i ON i.order_id = o.order_id
JOIN shop.products AS p ON p.product_id = i.product_id
JOIN shop.categories AS cat ON cat.category_id = p.category_id
JOIN shop.manufacturers AS m ON m.manufacturer_id = p.manufacturer_id
ORDER BY o.order_id, p.product_id;

-- ===== Уровень 1: хобби =====
CREATE SCHEMA lvl1;

CREATE TABLE lvl1.hobbies (
    id INTEGER NOT NULL,
    name VARCHAR(100) NOT NULL,
    hobby VARCHAR(100) NOT NULL
);

INSERT INTO lvl1.hobbies (id, name, hobby) VALUES
    (1, 'Иванов', 'Футбол'),
    (1, 'Иванов', 'Шахматы'),
    (2, 'Петров', 'Плавание');

SELECT * FROM lvl1.hobbies ORDER BY id, hobby;

-- ===== Уровень 2: заказ + товар + категория =====
CREATE SCHEMA lvl2;

CREATE TABLE lvl2.categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL
);

CREATE TABLE lvl2.products (
    product_id INTEGER PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category_id INTEGER NOT NULL REFERENCES lvl2.categories (category_id)
);

CREATE TABLE lvl2.order_items (
    order_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL REFERENCES lvl2.products (product_id),
    quantity INTEGER CHECK (quantity > 0),
    PRIMARY KEY (order_id, product_id)
);

INSERT INTO lvl2.categories (category_name) VALUES ('Наручные'), ('Аксессуары');
INSERT INTO lvl2.products (product_id, product_name, category_id) VALUES
    (10, 'Часы', 1),
    (20, 'Браслет', 2);
INSERT INTO lvl2.order_items VALUES (1, 10, 2), (1, 20, 1), (2, 10, 1);

SELECT i.order_id, p.product_id, p.product_name, c.category_name, i.quantity
FROM lvl2.order_items AS i
JOIN lvl2.products AS p ON p.product_id = i.product_id
JOIN lvl2.categories AS c ON c.category_id = p.category_id
ORDER BY i.order_id, p.product_id;

-- ===== Уровень 3: клиент с email =====
CREATE SCHEMA lvl3;

CREATE TABLE lvl3.clients (
    client_id SERIAL PRIMARY KEY,
    client_name VARCHAR(100) NOT NULL,
    client_email VARCHAR(100) UNIQUE,
    client_phone VARCHAR(20)
);

CREATE TABLE lvl3.manufacturers (
    manufacturer_id SERIAL PRIMARY KEY,
    manufacturer_name VARCHAR(100) NOT NULL,
    country VARCHAR(100) NOT NULL
);

CREATE TABLE lvl3.products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    manufacturer_id INTEGER NOT NULL REFERENCES lvl3.manufacturers (manufacturer_id),
    price NUMERIC(10, 2) CHECK (price > 0)
);

CREATE TABLE lvl3.orders (
    order_id INTEGER PRIMARY KEY,
    order_date DATE NOT NULL,
    client_id INTEGER NOT NULL REFERENCES lvl3.clients (client_id)
);

CREATE TABLE lvl3.order_items (
    order_id INTEGER NOT NULL REFERENCES lvl3.orders (order_id),
    product_id INTEGER NOT NULL REFERENCES lvl3.products (product_id),
    quantity INTEGER CHECK (quantity > 0),
    PRIMARY KEY (order_id, product_id)
);

INSERT INTO lvl3.clients (client_name, client_email, client_phone) VALUES
    ('Сидорова', 'sidorova@mail.ru', '123-45-67'),
    ('Павлова', 'pavlova@mail.ru', '555-55-55');
INSERT INTO lvl3.manufacturers (manufacturer_name, country) VALUES
    ('Восток', 'Россия'),
    ('Casio', 'Япония');
INSERT INTO lvl3.products (product_name, manufacturer_id, price) VALUES
    ('Кроссовки', 1, 2190),
    ('Сандалии', 2, 2790),
    ('Сапоги', 1, 25000);
INSERT INTO lvl3.orders VALUES (1, '2026-04-02', 1), (2, '2026-04-05', 2);
INSERT INTO lvl3.order_items VALUES (1, 1, 1), (1, 2, 1), (2, 3, 1);

SELECT o.order_id, c.client_name, c.client_email, p.product_name, m.country, i.quantity
FROM lvl3.orders AS o
JOIN lvl3.clients AS c ON c.client_id = o.client_id
JOIN lvl3.order_items AS i ON i.order_id = o.order_id
JOIN lvl3.products AS p ON p.product_id = i.product_id
JOIN lvl3.manufacturers AS m ON m.manufacturer_id = p.manufacturer_id
ORDER BY o.order_id, p.product_id;

-- ===== Творческое: Книжный дом, вариант 13 =====
CREATE SCHEMA books;

CREATE TABLE books.clients (
    id SERIAL PRIMARY KEY,
    last_name VARCHAR(100) NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20)
);

CREATE TABLE books.authors (
    id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    country VARCHAR(80)
);

CREATE TABLE books.genres (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE books.publishers (
    id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    city VARCHAR(100)
);

CREATE TABLE books.books (
    id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    author_id INTEGER NOT NULL REFERENCES books.authors (id),
    genre_id INTEGER NOT NULL REFERENCES books.genres (id),
    publisher_id INTEGER NOT NULL REFERENCES books.publishers (id),
    price NUMERIC(10, 2) CHECK (price > 0)
);

CREATE TABLE books.orders (
    id SERIAL PRIMARY KEY,
    order_date DATE NOT NULL,
    client_id INTEGER NOT NULL REFERENCES books.clients (id)
);

CREATE TABLE books.order_items (
    order_id INTEGER NOT NULL REFERENCES books.orders (id),
    book_id INTEGER NOT NULL REFERENCES books.books (id),
    quantity INTEGER CHECK (quantity > 0),
    price NUMERIC(10, 2) CHECK (price > 0),
    PRIMARY KEY (order_id, book_id)
);

INSERT INTO books.clients (last_name, first_name, phone) VALUES
    ('Иванов', 'Иван', '111-11-11'),
    ('Петрова', 'Анна', '222-22-22');
INSERT INTO books.authors (name, country) VALUES
    ('Л. Н. Толстой', 'Россия'),
    ('М. А. Булгаков', 'Россия'),
    ('К. И. Чуковский', 'Россия');
INSERT INTO books.genres (name) VALUES ('Русская классика'), ('Детская');
INSERT INTO books.publishers (name, city) VALUES ('АСТ', 'Москва'), ('Эксмо', 'Москва');
INSERT INTO books.books (title, author_id, genre_id, publisher_id, price) VALUES
    ('Война и мир', 1, 1, 1, 1500),
    ('Мастер и Маргарита', 2, 1, 2, 1200),
    ('Айболит', 3, 2, 1, 400);
INSERT INTO books.orders (id, order_date, client_id) VALUES
    (1, '2026-09-15', 1),
    (2, '2026-09-20', 2);
SELECT setval(pg_get_serial_sequence('books.orders', 'id'), 2);
INSERT INTO books.order_items (order_id, book_id, quantity, price) VALUES
    (1, 1, 2, 1500),
    (2, 2, 1, 1200);

SELECT o.id, o.order_date, cl.last_name, b.title, a.name AS author, g.name AS genre, i.quantity
FROM books.orders AS o
JOIN books.clients AS cl ON cl.id = o.client_id
JOIN books.order_items AS i ON i.order_id = o.id
JOIN books.books AS b ON b.id = i.book_id
JOIN books.authors AS a ON a.id = b.author_id
JOIN books.genres AS g ON g.id = b.genre_id
ORDER BY o.id, b.id;
