-- Таблицы и данные shop_db. Подключаться к shop_db.

CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price NUMERIC(10, 2) CHECK (price > 0)
);

INSERT INTO products (name, price) VALUES
    ('Война и мир', 1500.00),
    ('Мастер и Маргарита', 1200.00),
    ('Айболит', 400.00);

SELECT * FROM products ORDER BY id;
