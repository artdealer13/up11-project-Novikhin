-- Пара 2. Базовые запросы без своей таблицы.
-- Подключение: psql -U postgres -h localhost -p 5432 -d postgres

SELECT version();

SELECT CURRENT_DATE;

SELECT CURRENT_TIME;

SELECT 2 + 2 AS result;

SELECT 'Hello' || ' ' || 'World' AS greeting;

CREATE DATABASE test_db;

SELECT datname FROM pg_database ORDER BY datname;
