# РАБОЧАЯ ТЕТРАДЬ СТУДЕНТА (ЗАПОЛНЕННАЯ)
**УП.11. Пара 9. Построение ER-диаграммы в Draw.io. Обозначение PK и FK**

**Дата:** 14.10.2026  
**ФИО:** Максим Новихин  
**Группа:** ЗИП-1-24  
**Вариант:** 13 — Книжный дом  

**Репозиторий:** https://github.com/artdealer13/up11-project-Novikhin  

Исходник: `docs/ERD_mir_chasov.drawio`  
PDF: `docs/ERD_mir_chasov.pdf`  
Своя тема: `docs/ERD_knizhny_dom.drawio`  
Скриншоты: `screenshots/para-09/`

Draw.io Desktop 32.8.8 (JGraph.Draw), путь: `%LOCALAPPDATA%\Programs\draw.io\draw.io.exe`.

---

## ЗАДАНИЕ 1. DRAW.IO

Установлен draw.io Desktop. Новый файл — шаблон Entity Relation: таблицы с PK/FK и связями «один ко многим» (`ERone` → `ERmany`).

---

## ЗАДАНИЕ 2–3. МИР ЧАСОВ — 8 ТАБЛИЦ, 7 СВЯЗЕЙ

| Таблица | PK | FK |
|---------|----|----|
| categories | category_id | — |
| products | product_id | category_id |
| sizes | size_id | — |
| stock_items | stock_item_id | product_id, size_id |
| roles | role_id | — |
| users | user_id | role_id |
| orders | order_id | user_id |
| order_items | order_item_id | order_id, product_id, size_id |

| Связь | Тип |
|-------|-----|
| categories → products | 1:N |
| products → stock_items | 1:N |
| sizes → stock_items | 1:N |
| roles → users | 1:N |
| users → orders | 1:N |
| orders → order_items | 1:N |
| products → order_items | 1:N |

PK в диаграмме помечен как `PK`, FK — как `FK`.

![Мир часов](../screenshots/para-09/screenshot_09_watches.png)

---

## ЗАДАНИЕ 4. СОХРАНЕНИЕ

- `docs/ERD_mir_chasov.drawio`
- `docs/ERD_mir_chasov.pdf` (экспорт draw.io Desktop: File → Export as → PDF)

---

## ЗАДАНИЕ 5. КНИЖНЫЙ ДОМ

**Тема:** Книжный дом (вариант 13).

| № | Таблица | PK | FK |
|---|---------|----|----|
| 1 | genres | genre_id | — |
| 2 | books | book_id | genre_id |
| 3 | formats | format_id | — |
| 4 | stock | stock_id | book_id, format_id |
| 5 | roles | role_id | — |
| 6 | users | user_id | role_id |
| 7 | orders | order_id | user_id |
| 8 | order_items | order_item_id | order_id, book_id, format_id |

| Связь | Тип |
|-------|-----|
| genres → books | 1:N |
| books → stock | 1:N |
| formats → stock | 1:N |
| roles → users | 1:N |
| users → orders | 1:N |
| orders → order_items | 1:N |
| books → order_items | 1:N |

Формат книги (твёрдый/мягкий) занимает место размера часов.

![Книжный дом](../screenshots/para-09/screenshot_09_books.png)

---

## ЗАДАНИЕ 6. УРОВНИ

1. categories — products. Файл: `docs/ERD_level1.drawio`.  
2. roles, users, products, orders, order_items. Файл: `docs/ERD_level2.drawio`.  
3. Полная схема «Мир часов» (8 таблиц) — задание 2.

![Уровень 1](../screenshots/para-09/screenshot_09_level1.png)

![Уровень 2](../screenshots/para-09/screenshot_09_level2.png)

---

## ЗАДАНИЕ 7. БИБЛИОТЕКА КОЛЛЕДЖА

Тема: выдача экземпляров книг читателям.

| № | Таблица | PK | FK |
|---|---------|----|----|
| 1 | books | book_id | — |
| 2 | copies | copy_id | book_id |
| 3 | readers | reader_id | — |
| 4 | staff | staff_id | — |
| 5 | loans | loan_id | copy_id, reader_id, staff_id |

Файл: `docs/ERD_library.drawio`.

![Библиотека](../screenshots/para-09/screenshot_09_library.png)

---

## КОНТРОЛЬНЫЕ ВОПРОСЫ

1. ER-диаграмма — графическое представление таблиц, полей и связей.  
2. Чтобы увидеть структуру до кода и показать заказчику.  
3. Сущность — таблица.  
4. Атрибут — поле.  
5. PK — первичный ключ, уникальный идентификатор строки.  
6. FK — внешний ключ, ссылка на PK другой таблицы.  
7. PK уникален, не NULL, один на таблицу.  
8. FK ссылается на PK, может повторяться, иногда NULL.  
9. 1:1, 1:N, M:N.  
10. 1:N — одна запись слева, много справа.  
11. M:N — многие ко многим, обычно через таблицу-связку.  
12. Префикс PK у поля или значок ключа.  
13. Префикс FK у поля.  
14. File → Save as → `.drawio`.  
15. File → Export as → PDF.

---

## РЕФЛЕКСИЯ

| Вопрос | Ответ |
|--------|--------|
| Что было легко? | Прямоугольники таблиц и поля PK/FK |
| Что было сложно? | Не пересечь линии 1:N |
| Что повторить? | Crow's foot: один и многие |
| Уровень | 3 |

Итого: 26 / 26. Оценка: отлично.
