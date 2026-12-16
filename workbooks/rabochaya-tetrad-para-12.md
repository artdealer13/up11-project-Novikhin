# РАБОЧАЯ ТЕТРАДЬ СТУДЕНТА (ЗАПОЛНЕННАЯ)
**УП.11. Пара 12. Создание таблицы товаров products. CHECK на цену > 0**

**Дата:** 15.10.2026  
**ФИО:** Максим Новихин  
**Группа:** ЗИП-1-24  
**Вариант:** 13 — Книжный дом  

**Репозиторий:** https://github.com/artdealer13/up11-project-Novikhin  

SQL: `src/db/09_products.sql`  
Запуск: `python run_lab.py 12`  
База: `products_db`  
Скриншоты: `screenshots/para-12/`

---

## ЗАДАНИЕ 1. БАЗА И CATEGORIES

```sql
CREATE DATABASE products_db;

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);
INSERT INTO categories (name) VALUES
    ('Наручные'), ('Спорт'), ('Смарт-часы');
```

![categories](../screenshots/para-12/screenshot_12_categories.png)

---

## ЗАДАНИЕ 2. PRODUCTS

```sql
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories (category_id),
    name VARCHAR(200) NOT NULL,
    manufacturer VARCHAR(100),
    description TEXT,
    composition TEXT,
    price NUMERIC(10,2) CHECK (price > 0),
    image_path VARCHAR(255)
);
```

![структура](../screenshots/para-12/screenshot_12_structure.png)

---

## ЗАДАНИЕ 3. ПЯТЬ ТОВАРОВ

Вставлены «Классика», «Спорт», «Техно», «Восток», «Casio».

---

## ЗАДАНИЕ 4–5. CHECK И FK

| Проверка | Что произошло |
|----------|----------------|
| `price = -100` | check_violation |
| `price = 0` | check_violation (`>` 0, ноль тоже нельзя) |
| `price = 100` | вставлена строка «Ремешок кожа» |
| `category_id = 999` | foreign_key_violation |
| категория 3 | вставлена «Galaxy Watch» |

Неудачные INSERT съели номера SERIAL.

![products](../screenshots/para-12/screenshot_12_products.png)

![проверки](../screenshots/para-12/screenshot_12_checks.png)

---

## ЗАДАНИЕ 6. КНИЖНЫЙ ДОМ

Таблица `bookshop.books`: FK на `genres`, CHECK `(price > 0)`. Пять книг. `price = 0` отклонён.

![books](../screenshots/para-12/screenshot_12_books.png)

---

## ЗАДАНИЕ 7. УРОВНИ

Схемы `level1` / `level2` / `level3`, чтобы не пересечься с `public.products`.

1. Четыре поля: id, name, price, image_path.  
2. Шесть полей плюс FK на `categories`.  
3. Все поля задания 2 и `quantity CHECK (quantity >= 0)`.

![уровень 3](../screenshots/para-12/screenshot_12_level3.png)

---

## ЗАДАНИЕ 8. УЧЕБНИКИ БИБЛИОТЕКИ

`library.textbooks`: CHECK на год (1900–2026), цену и число экземпляров. Год 1850 отклонён.

![учебники](../screenshots/para-12/screenshot_12_textbooks.png)

---

## ПРОВЕРКА ПОНИМАНИЯ

1. PRIMARY KEY задаёт уникальный идентификатор строки.  
2. NOT NULL запрещает пустое значение.  
3. CHECK (price > 0) не пускает цену ≤ 0.  
4. FOREIGN KEY ссылается на PK другой таблицы.  
5. Цена ≤ 0 — ошибка check_violation.  
6. Несуществующая категория — foreign_key_violation.  
7. SERIAL — целое с автоинкрементом.  
8. NUMERIC(10,2) — число из 10 цифр, 2 после запятой.  
9. REFERENCES — синтаксис внешнего ключа.  
10. CREATE TABLE products с PK, FK, CHECK.

---

## КОНТРОЛЬНЫЕ ВОПРОСЫ

1. products хранит товары каталога.  
2. product_id, category_id, name, manufacturer, description, composition, price, image_path.  
3. CHECK на цену — условие `price > 0`.  
4. Чтобы в каталоге не было нулевой и отрицательной цены.  
5. FK — ссылка на PK другой таблицы.  
6. Нельзя указать категорию, которой нет.  
7. Строка не вставится, check_violation.  
8. Строка не вставится, foreign_key_violation.  
9. SERIAL — автоинкремент.  
10. NUMERIC(10,2) — цена с копейками.  
11. NOT NULL — поле обязательно.  
12. PRIMARY KEY — уникальный ключ таблицы.  
13. REFERENCES указывает таблицу и столбец PK.  
14. Удаление категории с товарами не пройдёт: FK держит ссылку.  
15. `products` «Мир часов» и `bookshop.books` «Книжный дом».

---

## МИНИ-ДЭ

К 21.10: ER PDF, 3НФ, PK/FK, snake_case, скрипт CREATE+INSERT. Уже есть `docs/ERD_knizhny_dom.pdf` и справочники пары 11.

---

## РЕФЛЕКСИЯ

| Вопрос | Ответ |
|--------|--------|
| Что было легко? | INSERT пяти часов |
| Что было сложно? | Ноль тоже режет CHECK (price > 0) |
| Что повторить? | FK и SERIAL после неудачного INSERT |
| Уровень | 3 |

Итого: 28 / 28. Оценка: отлично.
