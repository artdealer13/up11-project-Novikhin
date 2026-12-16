-- Пара 3. SELECT, WHERE, ORDER BY, LIMIT, самостоятельные и уровневые запросы.

-- 2.1 все данные
SELECT * FROM students ORDER BY id;

-- 2.2 имя и возраст
SELECT name, age FROM students ORDER BY id;

-- 2.3 имя, город, курс
SELECT name, city, course FROM students ORDER BY id;

-- 2.4 псевдонимы
SELECT name AS student_name, age AS student_age FROM students ORDER BY id;

-- 3.1 старше 20
SELECT * FROM students WHERE age > 20 ORDER BY id;

-- 3.2 из Москвы
SELECT * FROM students WHERE city = 'Москва' ORDER BY id;

-- 3.3 2 курс
SELECT * FROM students WHERE course = 2 ORDER BY id;

-- 3.4 старше 20 и Москва
SELECT * FROM students WHERE age > 20 AND city = 'Москва' ORDER BY id;

-- 3.5 Москва или Казань
SELECT * FROM students WHERE city = 'Москва' OR city = 'Казань' ORDER BY id;

-- 3.6 не Москва
SELECT * FROM students WHERE NOT city = 'Москва' ORDER BY id;

-- 3.7 имя на «И»
SELECT * FROM students WHERE name LIKE 'И%' ORDER BY id;

-- 3.8 курс 1, 2 или 3
SELECT * FROM students WHERE course IN (1, 2, 3) ORDER BY id;

-- 3.9 возраст от 20 до 22
SELECT * FROM students WHERE age BETWEEN 20 AND 22 ORDER BY id;

-- 4.1 по возрасту возрастание
SELECT * FROM students ORDER BY age ASC;

-- 4.2 по возрасту убывание
SELECT * FROM students ORDER BY age DESC;

-- 4.3 по имени
SELECT * FROM students ORDER BY name ASC;

-- 4.4 город возр., возраст убыв.
SELECT * FROM students ORDER BY city ASC, age DESC;

-- 5.1 Москва, возраст убыв.
SELECT * FROM students WHERE city = 'Москва' ORDER BY age DESC;

-- 5.2 старше 20, возраст убыв., 3 строки
SELECT * FROM students WHERE age > 20 ORDER BY age DESC LIMIT 3;

-- 6.1 Казань
SELECT * FROM students WHERE city = 'Казань' ORDER BY id;

-- 6.2 4 курс
SELECT * FROM students WHERE course = 4 ORDER BY id;

-- 6.3 возраст 20
SELECT * FROM students WHERE age = 20 ORDER BY id;

-- 6.4 Новосибирск
SELECT * FROM students WHERE city = 'Новосибирск' ORDER BY id;

-- 6.5 1 курс и Москва
SELECT * FROM students WHERE course = 1 AND city = 'Москва' ORDER BY id;

-- 6.6 старше 21, по возрасту
SELECT * FROM students WHERE age > 21 ORDER BY age;

-- 6.7 имя на «П»
SELECT * FROM students WHERE name LIKE 'П%' ORDER BY id;

-- 6.8 Москва или Казань, возраст убыв.
SELECT * FROM students WHERE city IN ('Москва', 'Казань') ORDER BY age DESC;

-- 6.9 возраст 19–21, по имени
SELECT * FROM students WHERE age BETWEEN 19 AND 21 ORDER BY name;

-- 6.10 трое самых старших
SELECT * FROM students ORDER BY age DESC LIMIT 3;

-- уровень 1
SELECT * FROM students ORDER BY id;
SELECT * FROM students WHERE age > 21 ORDER BY id;
SELECT * FROM students ORDER BY age ASC;

-- уровень 2
SELECT * FROM students WHERE course = 3 AND city = 'Санкт-Петербург' ORDER BY id;
SELECT * FROM students WHERE name LIKE 'С%' ORDER BY id;
SELECT * FROM students ORDER BY city ASC, age DESC;
SELECT * FROM students WHERE age BETWEEN 19 AND 21 ORDER BY id;

-- уровень 3
SELECT * FROM students WHERE city <> 'Москва' AND age > 20 ORDER BY age DESC;
SELECT * FROM students WHERE course IN (1, 2) AND city = 'Москва' ORDER BY id;
SELECT * FROM students WHERE email IS NOT NULL ORDER BY email;
SELECT * FROM students WHERE name LIKE '%ов%' ORDER BY id;
SELECT * FROM students ORDER BY age ASC LIMIT 5;
