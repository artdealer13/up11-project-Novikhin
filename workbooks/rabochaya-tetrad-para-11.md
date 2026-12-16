# РАБОЧАЯ ТЕТРАДЬ СТУДЕНТА (ЗАПОЛНЕННАЯ)
**УП.11. Пара 11. Создание справочников: categories, sizes. CHECK-ограничения**

**Дата:** 15.10.2026  
**ФИО:** Максим Новихин  
**Группа:** ЗИП-1-24  
**Вариант:** 13 — Книжный дом  

**Репозиторий:** https://github.com/artdealer13/up11-project-Novikhin  

SQL: `src/db/08_dictionaries.sql`  
Запуск: `python run_lab.py 11`  
База: `dictionaries_db`  
Скриншоты: `screenshots/para-11/`

---

## ЗАДАНИЕ 1. БАЗА

```sql
CREATE DATABASE dictionaries_db;
```

Файл создания: `src/db/08_create_db.sql`.

---

## ЗАДАНИЕ 2. CATEGORIES

UNIQUE только на `name` не даёт две строки «Наручные» с разными подкатегориями. Стоит составной UNIQUE `(name, subcategory)`.

```sql
CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    subcategory VARCHAR(100),
    UNIQUE (name, subcategory)
);
```

Вставлено 5 категорий. Повтор «Наручные / Механические» — unique_violation.

![categories](../screenshots/para-11/screenshot_11_categories.png)

---

## ЗАДАНИЕ 3. SIZES

```sql
CREATE TABLE sizes (
    size_id SERIAL PRIMARY KEY,
    value NUMERIC(4,1) NOT NULL UNIQUE CHECK (value > 0)
);
```

Вставлено 8 размеров: 18–25. `value = -5` — check_violation.

![sizes](../screenshots/para-11/screenshot_11_sizes.png)

---

## ЗАДАНИЕ 4. PRODUCTS И CHECK

```sql
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    price NUMERIC(10,2) CHECK (price > 0),
    quantity INTEGER CHECK (quantity >= 0),
    category_id INTEGER REFERENCES categories (category_id)
);
```

`price = -100` и `quantity = -5` отклонены. Вставлены три корректных товара. Неудачные INSERT съели номера SERIAL 1 и 2.

![products](../screenshots/para-11/screenshot_11_products.png)

---

## ЗАДАНИЕ 5. КНИЖНЫЙ ДОМ

**Справочник 1 — genres**

| Поле | Тип | Ограничение |
|------|-----|-------------|
| genre_id | SERIAL | PRIMARY KEY |
| name | VARCHAR(100) | NOT NULL UNIQUE |

Пять жанров: роман, детектив, фантастика, поэзия, детская.

**Справочник 2 — formats**

| Поле | Тип | Ограничение |
|------|-----|-------------|
| format_id | SERIAL | PRIMARY KEY |
| name | VARCHAR(50) | NOT NULL UNIQUE, CHECK IN ('твёрдый', 'мягкий', 'подарочный') |

«электронный» отклонён CHECK.

![genres](../screenshots/para-11/screenshot_11_genres.png)

![formats](../screenshots/para-11/screenshot_11_formats.png)

---

## ЗАДАНИЕ 6. УРОВНИ

**Уровень 1.** `statuses`: новый, оплачен, доставлен.

**Уровень 2.** `colors` с `CHECK (code LIKE '#%')`. Код без `#` отклонён.

**Уровень 3.** `brands` с `founded_year > 1800 AND <= 2026`; `units` (шт, мм, стр). Год 1700 отклонён.

![statuses](../screenshots/para-11/screenshot_11_statuses.png)

![colors](../screenshots/para-11/screenshot_11_colors.png)

![brands](../screenshots/para-11/screenshot_11_brands.png)

---

## ЗАДАНИЕ 7. БИБЛИОТЕКА КОЛЛЕДЖА

Три справочника с CHECK: `faculties` (длина имени ≥ 3), `copy_statuses` (`в зале` / `на руках` / `списан`), `age_ratings` (`min_age` от 0 до 18).

![age_ratings](../screenshots/para-11/screenshot_11_library.png)

![проверки](../screenshots/para-11/screenshot_11_checks.png)

---

## КОНТРОЛЬНЫЕ ВОПРОСЫ

1. Справочник — таблица однотипных значений для ссылок из других таблиц.  
2. Убирает дубли, даёт целостность и простое обновление.  
3. CHECK — ограничение-условие на значение.  
4. Некорректные данные не попадут в базу.  
5. categories, sizes, roles, manufacturers.  
6. `CREATE TABLE` с PK, NOT NULL, UNIQUE, CHECK.  
7. `INSERT INTO ... VALUES (...)`.  
8. CHECK — ошибка check_violation, строка не вставится.  
9. UNIQUE — unique_violation.  
10. NOT NULL — not_null_violation.  
11. SERIAL — целое с автоинкрементом.  
12. PRIMARY KEY — уникальный идентификатор строки.  
13. NOT NULL — пустое значение запрещено.  
14. UNIQUE — значение не повторяется.  
15. `CHECK (price > 0)`.

---

## РЕФЛЕКСИЯ

| Вопрос | Ответ |
|--------|--------|
| Что было легко? | INSERT пяти категорий |
| Что было сложно? | UNIQUE на name и две подкатегории «Наручные» |
| Что повторить? | CHECK и составной UNIQUE |
| Уровень | 3 |

Итого: 24 / 24. Оценка: отлично.
