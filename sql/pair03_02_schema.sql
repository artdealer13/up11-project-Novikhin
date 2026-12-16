-- Пара 3. Таблица students и 10 записей из тетради.

CREATE TABLE students (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    age INTEGER CHECK (age > 0),
    email VARCHAR(100),
    city VARCHAR(100),
    course INTEGER CHECK (course > 0)
);

INSERT INTO students (name, age, email, city, course) VALUES
    ('Иванов Иван', 20, 'ivanov@mail.ru', 'Москва', 2),
    ('Петров Пётр', 21, 'petrov@mail.ru', 'Санкт-Петербург', 3),
    ('Сидорова Анна', 19, 'sidorova@mail.ru', 'Москва', 1),
    ('Кузнецова Екатерина', 22, 'kuznetsova@mail.ru', 'Казань', 4),
    ('Смирнов Дмитрий', 20, 'smirnov@mail.ru', 'Москва', 2),
    ('Попов Алексей', 23, 'popov@mail.ru', 'Новосибирск', 4),
    ('Васильева Ольга', 19, 'vasileva@mail.ru', 'Москва', 1),
    ('Соколов Павел', 21, 'sokolov@mail.ru', 'Санкт-Петербург', 3),
    ('Михайлова Татьяна', 20, 'mikhailova@mail.ru', 'Казань', 2),
    ('Новикова Наталья', 22, 'novikova@mail.ru', 'Москва', 4);
