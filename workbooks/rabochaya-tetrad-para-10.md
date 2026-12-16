# РАБОЧАЯ ТЕТРАДЬ СТУДЕНТА (ЗАПОЛНЕННАЯ)
**УП.11. Пара 10. Сохранение ER-диаграммы в PDF. Проверка ключей и связей**

**Дата:** 15.10.2026  
**ФИО:** Максим Новихин  
**Группа:** ЗИП-1-24  
**Вариант:** 13 — Книжный дом  

**Репозиторий:** https://github.com/artdealer13/up11-project-Novikhin  

Протокол: `docs/08_erd_check.md`  
Исходник: `docs/ERD_mir_chasov.drawio`  
PDF: `docs/ERD_mir_chasov.pdf`  
Своя тема: `docs/ERD_knizhny_dom.drawio`  
Скриншоты: `screenshots/para-10/`

---

## ЗАДАНИЕ 1. ПОДГОТОВКА

Открыт draw.io Desktop 32.8.8, файл `docs/ERD_mir_chasov.drawio`. Восемь таблиц на месте.

![Мир часов](../screenshots/para-10/screenshot_10_watches.png)

---

## ЗАДАНИЕ 2. ТАБЛИЦЫ

| № | Таблица | Есть | Имя верно |
|---|---------|------|-----------|
| 1 | categories | да | да |
| 2 | products | да | да |
| 3 | sizes | да | да |
| 4 | stock_items | да | да |
| 5 | users | да | да |
| 6 | roles | да | да |
| 7 | orders | да | да |
| 8 | order_items | да | да |

Все восемь таблиц есть, имена в snake_case.

---

## ЗАДАНИЕ 3. PK

| № | Таблица | PK | Обозначен | Уникальный | Не NULL | Один |
|---|---------|----|-----------|------------|---------|------|
| 1 | categories | category_id | да | да | да | да |
| 2 | products | product_id | да | да | да | да |
| 3 | sizes | size_id | да | да | да | да |
| 4 | stock_items | stock_item_id | да | да | да | да |
| 5 | users | user_id | да | да | да | да |
| 6 | roles | role_id | да | да | да | да |
| 7 | orders | order_id | да | да | да | да |
| 8 | order_items | order_item_id | да | да | да | да |

---

## ЗАДАНИЕ 4. FK

| № | Таблица | FK | Обозначен | Ссылается на PK | Тип INTEGER | Связь есть |
|---|---------|----|-----------|-----------------|-------------|------------|
| 1 | products | category_id | да | categories.category_id | да | да |
| 2 | stock_items | product_id | да | products.product_id | да | да |
| 3 | stock_items | size_id | да | sizes.size_id | да | да |
| 4 | users | role_id | да | roles.role_id | да | да |
| 5 | orders | user_id | да | users.user_id | да | да |
| 6 | order_items | order_id | да | orders.order_id | да | да |
| 7 | order_items | product_id | да | products.product_id | да | да |
| 8 | order_items | size_id | да | sizes.size_id | да | через склад |

`order_items.size_id` — FK. В списке семи обязательных связей линии `sizes → order_items` нет: размер позиции согласован с размером на складе.

---

## ЗАДАНИЕ 5. СВЯЗИ

| № | Связь | Тип | Направление | Корректно |
|---|-------|-----|-------------|-----------|
| 1 | categories → products | 1:N | → | да |
| 2 | products → stock_items | 1:N | → | да |
| 3 | sizes → stock_items | 1:N | → | да |
| 4 | roles → users | 1:N | → | да |
| 5 | users → orders | 1:N | → | да |
| 6 | orders → order_items | 1:N | → | да |
| 7 | products → order_items | 1:N | → | да |

Изолированных таблиц нет.

---

## ЗАДАНИЕ 6. PDF

- File → Save as → `docs/ERD_mir_chasov.drawio`
- File → Export as → PDF → `docs/ERD_mir_chasov.pdf`

| Что проверить | Результат |
|---------------|-----------|
| Все таблицы видны | да |
| PK обозначены | да |
| FK обозначены | да |
| Связи видны | да |
| Читаемость | да |

PDF экспортирован из draw.io Desktop.

---

## ЗАДАНИЕ 7. КНИЖНЫЙ ДОМ

**Тема:** Книжный дом.

| Критерий | Результат |
|----------|-----------|
| Все таблицы есть | да |
| PK у каждой | да |
| FK обозначены | да |
| Связи корректны | да |
| Типы совпадают | да |
| Нет изолированных | да |

Сохранены `docs/ERD_knizhny_dom.drawio` и `docs/ERD_knizhny_dom.pdf`.

![Книжный дом](../screenshots/para-10/screenshot_10_books.png)

---

## ЗАДАНИЕ 8. УРОВНИ

**Уровень 1.** categories → products (1:N). PK и FK на месте.

![Уровень 1](../screenshots/para-10/screenshot_10_level1.png)

**Уровень 2.** roles, users, products, orders, order_items. Четыре связи 1:N.

![Уровень 2](../screenshots/para-10/screenshot_10_level2.png)

**Уровень 3.** Полная схема «Мир часов»: 8 таблиц, 7 связей, PDF читается.

![Сводка проверки](../screenshots/para-10/screenshot_10_check.png)

---

## ЗАДАНИЕ 9. ДИАГРАММА С ОШИБКАМИ

```
products(product_id, name, price)
orders(order_id, order_date, user_id)
```

Что не так: у `products` нет PK; `user_id` ссылается в никуда; таблицы изолированы; нет `order_items`, хотя заказ и товар — M:N.

Файл: `docs/ERD_errors.drawio`.

![Ошибки](../screenshots/para-10/screenshot_10_errors.png)

---

## КОНТРОЛЬНЫЕ ВОПРОСЫ

1. PDF — формат документа, который одинаково открывается на разных устройствах.  
2. Для сдачи, печати и документации: схема не «поплывёт».  
3. PK — первичный ключ, уникальный идентификатор строки.  
4. FK — внешний ключ, ссылка на PK другой таблицы.  
5. PK уникален, не NULL, один на таблицу, обозначен в ER.  
6. FK ссылается на PK, тип совпадает, связь нарисована.  
7. Таблицы, PK, FK, связи, типы, изолированные сущности.  
8. Таблица без линии к другим — изолированная.  
9. Нет PK/FK, нет связи, неверный тип, дубль PK, таблица без связи.  
10. File → Export as → PDF, сохранить в `docs/`.

---

## РЕФЛЕКСИЯ

| Вопрос | Ответ |
|--------|--------|
| Что было легко? | Отметить PK по префиксу в таблице |
| Что было сложно? | Не пропустить FK без линии |
| Что повторить? | M:N только через таблицу-связку |
| Уровень | 3 |

Итого: 24 / 24. Оценка: отлично.
