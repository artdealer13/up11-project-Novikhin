# РАБОЧАЯ ТЕТРАДЬ СТУДЕНТА (ЗАПОЛНЕННАЯ)
**УП.11. Пара 5. Типы данных: INTEGER, VARCHAR, DATE, NUMERIC, BOOLEAN**

**Дата:** 13.10.2026  
**ФИО:** Максим Новихин  
**Группа:** ЗИП-1-24  
**Вариант:** 13  

**Репозиторий:** https://github.com/artdealer13/up11-project-Novikhin  
**Преподаватель:** mawr89-rgb  

Запуск: `python run_lab.py 5`  
SQL: `src/db/04_data_types.sql`  
Скриншоты: `screenshots/para-05/`

---

## ЗАДАНИЯ 1–6

База `types_db`. PostgreSQL 16.16 (в тетради указан 18.6; на машине стоит 16, синтаксис типов тот же).

```sql
CREATE TABLE students (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    age INTEGER,
    course INTEGER
);

CREATE TABLE clients (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(20),
    address TEXT
);

CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    order_date DATE DEFAULT CURRENT_DATE,
    delivery_date DATE,
    status VARCHAR(20) DEFAULT 'новый'
);

CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price NUMERIC(10, 2) CHECK (price > 0),
    quantity INTEGER CHECK (quantity >= 0)
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    login VARCHAR(50) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    is_admin BOOLEAN DEFAULT FALSE
);
```

Товары — книги варианта 13: «Война и мир» 1500, «Мастер и Маргарита» 1200.50, «Айболит» 400.  
Пользователи: `client1` (active), `admin1` (admin), `guest` (неактивен).  
`pg_typeof`: age → integer, price → numeric, is_admin → boolean, order_date → date, address → text.

---

## ЗАДАНИЕ 7. САМОСТОЯТЕЛЬНО

Таблицы `books`, `employees`, `articles` — все перечисленные типы.  
BOOLEAN в PostgreSQL печатается как `t`/`f`.

---

## ЗАДАНИЕ 8. УРОВНИ

Уровень 1: `categories`, `statuses`.  
Уровень 2: `invoices`, `tasks`.  
Уровень 3: схема `shop` (`customers`, `orders`, `order_items`), чтобы не пересечься с `orders` из задания 4.

Неверные значения:

| Попытка | Результат |
|---------|-----------|
| `age = 'двадцать'` | INTEGER отклонил |
| `price = -10` | CHECK отклонил |
| `is_active = 'maybe'` | BOOLEAN отклонил |

---

## ЗАДАНИЕ 9. КНИЖНЫЙ ДОМ

| Таблица | Типы |
|---------|------|
| authors | VARCHAR name/country, INTEGER birth_year, DATE birth_date, BOOLEAN is_alive |
| catalog_books | VARCHAR title/genre, INTEGER pages, NUMERIC price, DATE published, BOOLEAN in_stock, FK |
| sales | INTEGER quantity, VARCHAR customer, NUMERIC amount, DATE sale_date, FK |

INTEGER ≥ 3, VARCHAR ≥ 5, DATE ≥ 2, NUMERIC ≥ 2, BOOLEAN ≥ 2.

Домашнее: `genres`, `reviews` + выборки в том же скрипте.

---

## КОНТРОЛЬНЫЕ ВОПРОСЫ

1. Тип данных задаёт, что можно хранить в поле и какие операции допустимы.
2. INTEGER.
3. VARCHAR / TEXT.
4. DATE.
5. NUMERIC.
6. BOOLEAN.
7. NUMERIC(10,2) — до 10 цифр, 2 после запятой.
8. Для цены — NUMERIC(10,2).
9. Для возраста — INTEGER.
10. Для флага — BOOLEAN.

---

## РЕФЛЕКСИЯ

| Вопрос | Ответ |
|--------|--------|
| Что было легко? | SERIAL, VARCHAR, DATE |
| Что было сложно? | Одинаковые имена таблиц на разных заданиях |
| Уровень | 3 + творческое |

Итого: 24 / 24. Оценка: отлично.

Скриншоты таблиц: `screenshots/para-05/screenshot_05_*.png`.
