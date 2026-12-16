-- Пара 4. Задание 8: книжный дом (вариант 13).

CREATE TABLE publishers (
    id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL UNIQUE,
    city VARCHAR(100) DEFAULT 'Москва'
);

CREATE TABLE catalog_books (
    id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    isbn VARCHAR(20) UNIQUE,
    year INTEGER CHECK (year > 1900),
    publisher_id INTEGER REFERENCES publishers (id)
);

CREATE TABLE copies (
    id SERIAL PRIMARY KEY,
    book_id INTEGER REFERENCES catalog_books (id),
    inventory_no VARCHAR(20) NOT NULL UNIQUE,
    status VARCHAR(30) DEFAULT 'в наличии'
);

INSERT INTO publishers (name, city) VALUES
    ('АСТ', 'Москва'),
    ('Эксмо', 'Москва'),
    ('Азбука', 'Санкт-Петербург'),
    ('Питер', 'Санкт-Петербург'),
    ('Дрофа', 'Москва');

INSERT INTO catalog_books (title, isbn, year, publisher_id) VALUES
    ('Мастер и Маргарита', '978-5-17-000001', 1967, 1),
    ('Властелин колец', '978-5-17-000002', 1954, 2),
    ('Айболит', '978-5-17-000003', 1929, 3),
    ('1984', '978-5-17-000004', 1949, 4),
    ('Код да Винчи', '978-5-17-000005', 2003, 5);

INSERT INTO copies (book_id, inventory_no) VALUES
    (1, 'INV-001'),
    (2, 'INV-002'),
    (3, 'INV-003'),
    (4, 'INV-004'),
    (5, 'INV-005');

SELECT * FROM publishers ORDER BY id;
SELECT * FROM catalog_books ORDER BY id;
SELECT * FROM copies ORDER BY id;

DO $$
BEGIN
    INSERT INTO publishers (id, name) VALUES (1, 'Дубль');
    RAISE EXCEPTION 'PK не сработал';
EXCEPTION
    WHEN unique_violation THEN
        RAISE NOTICE 'PK издателя: %', SQLERRM;
END $$;

DO $$
BEGIN
    INSERT INTO publishers (name) VALUES (NULL);
    RAISE EXCEPTION 'NOT NULL не сработал';
EXCEPTION
    WHEN not_null_violation THEN
        RAISE NOTICE 'NOT NULL издателя: %', SQLERRM;
END $$;

DO $$
BEGIN
    INSERT INTO publishers (name) VALUES ('АСТ');
    RAISE EXCEPTION 'UNIQUE не сработал';
EXCEPTION
    WHEN unique_violation THEN
        RAISE NOTICE 'UNIQUE издателя: %', SQLERRM;
END $$;

INSERT INTO copies (book_id, inventory_no) VALUES (1, 'INV-006');
SELECT inventory_no, status FROM copies WHERE inventory_no = 'INV-006';

DO $$
BEGIN
    INSERT INTO catalog_books (title, isbn, year, publisher_id)
    VALUES ('Тест', '978-9-99', 1800, 1);
    RAISE EXCEPTION 'CHECK не сработал';
EXCEPTION
    WHEN check_violation THEN
        RAISE NOTICE 'CHECK года: %', SQLERRM;
END $$;

DO $$
BEGIN
    INSERT INTO catalog_books (title, isbn, year, publisher_id)
    VALUES ('Тест', '978-9-98', 2000, 999);
    RAISE EXCEPTION 'FK не сработал';
EXCEPTION
    WHEN foreign_key_violation THEN
        RAISE NOTICE 'FK издателя 999: %', SQLERRM;
END $$;
