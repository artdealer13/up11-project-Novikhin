# Пара 10. Проверка ER-диаграммы: PK, FK, связи, PDF

Студент: Максим Новихин, группа ЗИП-1-24, вариант 13 — Книжный дом.  
Исходник: `docs/ERD_mir_chasov.drawio`  
PDF: `docs/ERD_mir_chasov.pdf`  
Своя тема: `docs/ERD_knizhny_dom.drawio`, `docs/ERD_knizhny_dom.pdf`

Алгоритм: таблицы → PK → FK → связи → типы → обозначения → вывод.

---

## Мир часов

| № | Таблица | PK | FK | Связи | Изолирована? |
|---|---------|----|----|-------|--------------|
| 1 | categories | category_id | — | → products (1:N) | нет |
| 2 | products | product_id | category_id | → stock_items, → order_items | нет |
| 3 | sizes | size_id | — | → stock_items (1:N) | нет |
| 4 | stock_items | stock_item_id | product_id, size_id | ← products, ← sizes | нет |
| 5 | roles | role_id | — | → users (1:N) | нет |
| 6 | users | user_id | role_id | → orders (1:N) | нет |
| 7 | orders | order_id | user_id | → order_items (1:N) | нет |
| 8 | order_items | order_item_id | order_id, product_id, size_id | ← orders, ← products | нет |

Семь связей из задания: categories→products, products→stock_items, sizes→stock_items, roles→users, users→orders, orders→order_items, products→order_items.

`order_items.size_id` — FK. Линия `sizes → order_items` в обязательный список семи связей не входит: размер в позиции заказа согласован с размером на складе.

| Критерий | Результат |
|----------|-----------|
| Все 8 таблиц есть, имена snake_case | да |
| PK у каждой, один, уникальный, не NULL | да |
| Все FK обозначены и ссылаются на PK | да |
| Типы совпадают: INTEGER → INTEGER | да |
| Семь связей 1:N, crow's foot, нет изолированных | да |
| PDF: таблицы, PK, FK и связи читаются | да |

**Вывод:** ER-диаграмма «Мир часов» правильная. PDF годен к сдаче.

---

## Книжный дом (вариант 13)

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

Связи 1:N: genres→books, books→stock, formats→stock, roles→users, users→orders, orders→order_items, books→order_items.

| Критерий | Результат |
|----------|-----------|
| Все таблицы есть | да |
| PK у каждой | да |
| FK обозначены | да |
| Связи корректны | да |
| Типы совпадают | да |
| Нет изолированных | да |

**Вывод:** схема «Книжный дом» проходит ту же проверку.

---

## Уровни

| Уровень | Таблицы | PK | FK | Связи | Вывод |
|---------|---------|----|----|-------|-------|
| 1 | categories, products | да | category_id | 1:N | верно |
| 2 | roles, users, products, orders, order_items | да | role_id, user_id, order_id, product_id | четыре 1:N | верно |
| 3 | восемь таблиц «Мир часов» | да | все FK | семь 1:N | верно |

---

## Творческое: диаграмма с ошибками

Файл: `docs/ERD_errors.drawio`

```
products(product_id, name, price)
orders(order_id, order_date, user_id)
```

| Ошибка | Почему это ошибка |
|--------|-------------------|
| У `products` нет PK | `product_id` не обозначен, строку нельзя однозначно найти |
| `orders.user_id` без таблицы `users` | поле выглядит как FK, ссылаться некуда |
| Таблицы изолированы | нет линии, нет FK между заказом и товаром |
| Нет `order_items` | заказ и товар — M:N, без состава связи не выразить |
| Нет обозначения связи | нельзя понять 1:1, 1:N или M:N |

Как исправить: PK у каждой таблицы, сущность `users`, FK `orders.user_id`, таблица `order_items(order_item_id, order_id, product_id, quantity, price)` со связями 1:N.
