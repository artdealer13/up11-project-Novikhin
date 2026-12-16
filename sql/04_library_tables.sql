-- Таблицы и запросы library_db. Подключаться к library_db.
-- year > 1900 по CHECK из тетради, поэтому без изданий XIX века.

CREATE TABLE books (
    id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    author VARCHAR(100) NOT NULL,
    year INTEGER CHECK (year > 1900),
    price NUMERIC(10, 2) CHECK (price > 0)
);

INSERT INTO books (title, author, year, price) VALUES
    ('Мастер и Маргарита', 'М. А. Булгаков', 1967, 1200.00),
    ('Властелин колец', 'Дж. Р. Р. Толкин', 1954, 2500.00),
    ('Айболит', 'К. И. Чуковский', 1929, 400.00),
    ('1984', 'Дж. Оруэлл', 1949, 900.00),
    ('Код да Винчи', 'Дэн Браун', 2003, 750.00);

SELECT * FROM books ORDER BY id;

SELECT * FROM books WHERE year > 2000;

SELECT * FROM books ORDER BY price;

SELECT * FROM books WHERE price > 500;
