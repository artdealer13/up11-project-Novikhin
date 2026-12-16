# РАБОЧАЯ ТЕТРАДЬ СТУДЕНТА (ЗАПОЛНЕННАЯ)
**УП.11. Пара 13. Создание таблицы остатков stock_items. CHECK на количество ≥ 0**

**Дата:** 16.10.2026  
**ФИО:** Максим Новихин  
**Группа:** ЗИП-1-24  
**Вариант:** 13 — Книжный дом  

**Репозиторий:** https://github.com/artdealer13/up11-project-Novikhin  

SQL: `src/db/10_stock_items.sql`  
ДЗ: `src/db/homework_13.sql`  
Запуск: `python run_lab.py 13`  
База: `stock_db`  
Скриншоты: `screenshots/para-13/`

---

## ЗАДАНИЕ 1. БАЗА, СПРАВОЧНИКИ, PRODUCTS

```sql
CREATE DATABASE stock_db;
```

`categories` (Наручные, Спорт), `sizes` (38, 39, 40), `products` (Классика, Спорт).

![products](../screenshots/para-13/screenshot_13_products.png)

![sizes](../screenshots/para-13/screenshot_13_sizes.png)

---

## ЗАДАНИЕ 2. STOCK_ITEMS

```sql
CREATE TABLE stock_items (
    stock_item_id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES products (product_id),
    size_id INTEGER REFERENCES sizes (size_id),
    quantity INTEGER CHECK (quantity >= 0)
);
```

![структура](../screenshots/para-13/screenshot_13_structure.png)

---

## ЗАДАНИЕ 3. ПЯТЬ ОСТАТКОВ

| product_id | size_id | quantity |
|------------|---------|----------|
| 1 | 1 | 5 |
| 1 | 2 | 3 |
| 1 | 3 | 7 |
| 2 | 1 | 10 |
| 2 | 2 | 0 |

Ноль допустим: товар есть в каталоге, на складе пусто.

---

## ЗАДАНИЕ 4–5. CHECK И FK

| Проверка | Результат |
|----------|-----------|
| `quantity = -5` | check_violation |
| `quantity = 0` | вставлено |
| `quantity = 100` | вставлено |
| `product_id = 999` | foreign_key_violation |
| `size_id = 999` | foreign_key_violation |
| корректная строка (2, 3, 4) | вставлено |

Неудачные INSERT съели номера SERIAL.

![stock](../screenshots/para-13/screenshot_13_stock.png)

![проверки](../screenshots/para-13/screenshot_13_checks.png)

---

## ЗАДАНИЕ 6. КНИЖНЫЙ ДОМ

Остатки по формату: `bookshop.stock (book_id, format_id, quantity)`. Пять строк. `quantity = -1` отклонён.

![книги](../screenshots/para-13/screenshot_13_books.png)

---

## ЗАДАНИЕ 7. УРОВНИ

Схемы `level1` / `level2` / `level3`, чтобы не пересечься с `public.stock_items`.

1. Три поля: id, product_id, quantity.  
2. Четыре поля: плюс size_id.  
3. Пять полей: плюс `reserved CHECK (reserved >= 0)`.

![уровень 3](../screenshots/para-13/screenshot_13_level3.png)

---

## ЗАДАНИЕ 8. ПОЛКИ БИБЛИОТЕКИ

`library.shelf_items`: количество и брак, оба CHECK ≥ 0.

![полки](../screenshots/para-13/screenshot_13_library.png)

---

## ДЗ. ТРИ ТАБЛИЦЫ ОСТАТКОВ

Схема `hw13`: `watch_stock`, `book_stock`, `gadget_stock` — по 5 строк. CHECK и FK проверены.

Скриншоты: `screenshots/homework-13/`.

---

## ПРОВЕРКА ПОНИМАНИЯ

1. stock_items хранит количество товара по размеру.  
2. Отдельная таблица: у одного товара много размеров, у каждого свой остаток.  
3. PRIMARY KEY — уникальный идентификатор строки.  
4. FOREIGN KEY ссылается на товар и размер.  
5. CHECK (quantity ≥ 0) не пускает отрицательный остаток.  
6. Количество < 0 — check_violation.  
7. Несуществующий товар — foreign_key_violation.  
8. SERIAL — автоинкремент.  
9. INTEGER — целое число.  
10. CREATE TABLE stock_items с PK, двумя FK и CHECK.

---

## КОНТРОЛЬНЫЕ ВОПРОСЫ

1. Остаток каждого товара по каждому размеру.  
2. stock_item_id, product_id, size_id, quantity.  
3. CHECK на количество — условие `quantity >= 0`.  
4. На складе не бывает «минус пять» часов.  
5. FK — ссылка на PK другой таблицы.  
6. Нельзя указать товар или размер, которых нет.  
7. Строка не вставится.  
8. Строка не вставится.  
9. SERIAL — целое с автоинкрементом.  
10. INTEGER — целое.  
11. NOT NULL — пустое значение запрещено.  
12. PRIMARY KEY — уникальный ключ.  
13. REFERENCES указывает таблицу и столбец PK.  
14. Удаление товара с остатками не пройдёт: FK держит ссылку.  
15. `stock_items` часов и `bookshop.stock` книг.

---

## МИНИ-ДЭ

К 21.10: ER PDF, 3НФ, PK/FK, snake_case, скрипт CREATE+INSERT. Уже есть диаграмма «Книжный дом» и таблицы товаров/остатков.

---

## РЕФЛЕКСИЯ

| Вопрос | Ответ |
|--------|--------|
| Что было легко? | INSERT пяти остатков, ноль проходит |
| Что было сложно? | Два FK сразу: товар и размер |
| Что повторить? | CHECK ≥ 0 и удаление родителя при FK |
| Уровень | 3 |

Итого: 30 / 30. Оценка: отлично.
