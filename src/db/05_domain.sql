-- Пара 6. Сущности «Мир часов» и «Книжный дом» (вариант 13).

CREATE SCHEMA watches;
CREATE SCHEMA bookshop;

-- ===== Мир часов =====
CREATE TABLE watches.categories (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    subcategory VARCHAR(100)
);

CREATE TABLE watches.products (
    id SERIAL PRIMARY KEY,
    category_id INTEGER NOT NULL REFERENCES watches.categories (id),
    name VARCHAR(200) NOT NULL,
    manufacturer VARCHAR(100),
    description TEXT,
    composition TEXT,
    price NUMERIC(10, 2) CHECK (price > 0),
    image_path VARCHAR(255)
);

CREATE TABLE watches.sizes (
    id SERIAL PRIMARY KEY,
    value NUMERIC(4, 1) NOT NULL
);

CREATE TABLE watches.stock (
    id SERIAL PRIMARY KEY,
    product_id INTEGER NOT NULL REFERENCES watches.products (id),
    size_id INTEGER NOT NULL REFERENCES watches.sizes (id),
    quantity INTEGER CHECK (quantity >= 0)
);

CREATE TABLE watches.roles (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50) UNIQUE NOT NULL
);

CREATE TABLE watches.users (
    id SERIAL PRIMARY KEY,
    last_name VARCHAR(100) NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    middle_name VARCHAR(100),
    login VARCHAR(100) UNIQUE NOT NULL,
    role_id INTEGER NOT NULL REFERENCES watches.roles (id)
);

CREATE TABLE watches.orders (
    id SERIAL PRIMARY KEY,
    order_date DATE DEFAULT CURRENT_DATE,
    user_id INTEGER NOT NULL REFERENCES watches.users (id)
);

CREATE TABLE watches.order_items (
    id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES watches.orders (id),
    product_id INTEGER NOT NULL REFERENCES watches.products (id),
    size_id INTEGER NOT NULL REFERENCES watches.sizes (id),
    quantity INTEGER CHECK (quantity > 0),
    price NUMERIC(10, 2) CHECK (price > 0)
);

INSERT INTO watches.categories (name, subcategory) VALUES
    ('Наручные', 'Механические'),
    ('Наручные', 'Кварцевые');
INSERT INTO watches.products (category_id, name, manufacturer, description, composition, price, image_path)
VALUES (1, 'Часы наручные «Классика»', 'Восток', 'Механические часы', 'Сталь, кожа', 15000.00, 'watch_1.png');
INSERT INTO watches.sizes (value) VALUES (40.0), (42.0);
INSERT INTO watches.stock (product_id, size_id, quantity) VALUES (1, 1, 3), (1, 2, 5);
INSERT INTO watches.roles (name) VALUES ('администратор'), ('менеджер'), ('клиент');
INSERT INTO watches.users (last_name, first_name, middle_name, login, role_id)
VALUES ('Иванов', 'Иван', 'Иванович', 'client1', 3);
INSERT INTO watches.orders (user_id) VALUES (1);
INSERT INTO watches.order_items (order_id, product_id, size_id, quantity, price)
VALUES (1, 1, 2, 1, 15000.00);

-- ===== Книжный дом =====
CREATE TABLE bookshop.genres (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

CREATE TABLE bookshop.books (
    id SERIAL PRIMARY KEY,
    genre_id INTEGER NOT NULL REFERENCES bookshop.genres (id),
    title VARCHAR(200) NOT NULL,
    author VARCHAR(100) NOT NULL,
    description TEXT,
    price NUMERIC(10, 2) CHECK (price > 0),
    image_path VARCHAR(255)
);

CREATE TABLE bookshop.formats (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL
);

CREATE TABLE bookshop.stock (
    id SERIAL PRIMARY KEY,
    book_id INTEGER NOT NULL REFERENCES bookshop.books (id),
    format_id INTEGER NOT NULL REFERENCES bookshop.formats (id),
    quantity INTEGER CHECK (quantity >= 0)
);

CREATE TABLE bookshop.roles (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50) UNIQUE NOT NULL
);

CREATE TABLE bookshop.users (
    id SERIAL PRIMARY KEY,
    last_name VARCHAR(100) NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    middle_name VARCHAR(100),
    login VARCHAR(100) UNIQUE NOT NULL,
    role_id INTEGER NOT NULL REFERENCES bookshop.roles (id)
);

CREATE TABLE bookshop.orders (
    id SERIAL PRIMARY KEY,
    order_date DATE DEFAULT CURRENT_DATE,
    user_id INTEGER NOT NULL REFERENCES bookshop.users (id)
);

CREATE TABLE bookshop.order_items (
    id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES bookshop.orders (id),
    book_id INTEGER NOT NULL REFERENCES bookshop.books (id),
    format_id INTEGER NOT NULL REFERENCES bookshop.formats (id),
    quantity INTEGER CHECK (quantity > 0),
    price NUMERIC(10, 2) CHECK (price > 0)
);

INSERT INTO bookshop.genres (name) VALUES
    ('Русская классика'), ('Фэнтези'), ('Детская');
INSERT INTO bookshop.books (genre_id, title, author, description, price, image_path) VALUES
    (1, 'Война и мир', 'Л. Н. Толстой', 'Роман-эпопея', 1500.00, 'war.png'),
    (1, 'Мастер и Маргарита', 'М. А. Булгаков', 'Роман', 1200.00, 'master.png'),
    (3, 'Айболит', 'К. И. Чуковский', 'Сказка в стихах', 400.00, 'picture.png');
INSERT INTO bookshop.formats (name) VALUES ('твёрдый'), ('мягкий');
INSERT INTO bookshop.stock (book_id, format_id, quantity) VALUES
    (1, 1, 5), (2, 1, 8), (3, 2, 15);
INSERT INTO bookshop.roles (name) VALUES ('Администратор'), ('Менеджер'), ('Клиент');
INSERT INTO bookshop.users (last_name, first_name, middle_name, login, role_id) VALUES
    ('Иванов', 'Иван', 'Иванович', 'client1', 3),
    ('Кузнецова', 'Мария', 'Дмитриевна', 'admin1', 1);
INSERT INTO bookshop.orders (user_id) VALUES (1);
INSERT INTO bookshop.order_items (order_id, book_id, format_id, quantity, price)
VALUES (1, 1, 1, 2, 1500.00);

SELECT table_schema, table_name
FROM information_schema.tables
WHERE table_schema IN ('watches', 'bookshop')
ORDER BY table_schema, table_name;

SELECT b.title, g.name AS genre, b.author, s.quantity, f.name AS format
FROM bookshop.books AS b
JOIN bookshop.genres AS g ON g.id = b.genre_id
JOIN bookshop.stock AS s ON s.book_id = b.id
JOIN bookshop.formats AS f ON f.id = s.format_id
ORDER BY b.id;
