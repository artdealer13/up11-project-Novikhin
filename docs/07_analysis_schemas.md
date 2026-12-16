# Пара 8. Анализ схем данных (упражнение 1.4)

Студент: Максим Новихин, группа ЗИП-1-24, вариант 13.  
Критерии: атомарность, нет частичных зависимостей, нет транзитивных зависимостей, отдельные сущности, PK/FK.

Эталон по тетради — **схема 3**. Остальные для предметной области магазина не подходят.

---

## Схема 1. `orders_full`

```
orders_full(order_id, order_date, client_full_name, client_login,
            role_name, product_name, size_value, image_path, price, quantity)
```

| Критерий | Результат | Почему |
|----------|-----------|--------|
| Атомарность | да | Поля не списки |
| Частичные зависимости | есть | При ключе (заказ, товар) ФИО и логин зависят только от заказа |
| Транзитивные зависимости | есть | login → role_name; товар → цена, картинка |
| Отдельные сущности | нет | Всё в одной таблице |
| Ссылочная целостность | нет | Нет FK |

**Вывод:** не подходит. Классическая «куча».

---

## Схема 2. `users` + `products` + `orders`

```
users(user_id, full_name, login, role_name)
products(product_id, product_name, image_path, size_value, quantity_available, price)
orders(order_id, order_date, user_id, product_id, quantity)
```

| Критерий | Результат | Почему |
|----------|-----------|--------|
| Атомарность | спорно | `full_name` — ФИО целиком |
| Частичные зависимости | есть | В `orders` один товар на заказ: нет состава |
| Транзитивные зависимости | есть | `user_id → login → role_name` |
| Отдельные сущности | нет | Нет ролей, размеров, склада, состава |
| Ссылочная целостность | частично | Есть user_id и product_id, нет ролей и размеров |

**Вывод:** не подходит. Роль — строка, размер вшит в товар, заказ не держит несколько позиций.

---

## Схема 3. Полная декомпозиция

```
roles(role_id, role_name)
users(user_id, last_name, first_name, middle_name, login, role_id)
products(product_id, category, subcategory, image_path, product_name,
         manufacturer, description, composition, price)
sizes(size_id, size_value)
stock_items(stock_item_id, product_id, size_id, quantity_available)
orders(order_id, order_date, user_id)
order_items(order_item_id, order_id, product_id, size_id, quantity, price)
```

| Критерий | Результат | Почему |
|----------|-----------|--------|
| Атомарность | да | ФИО разбито |
| Частичные зависимости | нет | Составной смысл заказа вынесен в `order_items` |
| Транзитивные зависимости | нет | Роль и размер — свои таблицы |
| Отдельные сущности | да | Роли, пользователи, товары, размеры, остатки, заказы, состав |
| Ссылочная целостность | да | PK и FK |

**Вывод: подходит.** Это целевая 3НФ для упражнения.

Замечание: `category` и `manufacturer` — строки на товаре. Если позже появятся страна производителя или описание категории, их надо вынести (как в паре 7). Для данного упражнения этого достаточно.

---

## Схема 4. Состав заказа хранит имя товара

```
roles(role_id, role_name)
users(user_id, full_name, login, role_id)
orders(order_id, order_date, user_id)
order_items(..., product_id, product_name, size_value, price, quantity)
```

| Критерий | Результат | Почему |
|----------|-----------|--------|
| Атомарность | спорно | `full_name` |
| Частичные зависимости | есть | `product_name` зависит от `product_id`, не от позиции |
| Транзитивные зависимости | есть | размер и имя товара живут в позиции |
| Отдельные сущности | нет | Нет `products`, `sizes`, склада |
| Ссылочная целостность | частично | Роль и пользователь есть, товара нет |

**Вывод:** не подходит. 2НФ сломана в `order_items`.

---

## Схема 5. Две широкие таблицы

```
products(...)
orders(order_id, order_date, client_full_name, product_name, size_value, quantity, price)
```

| Критерий | Результат | Почему |
|----------|-----------|--------|
| Атомарность | спорно | ФИО целиком |
| Частичные зависимости | есть | Клиент и товар в строке заказа |
| Транзитивные зависимости | есть | Имя товара и цена дублируют `products` |
| Отдельные сущности | нет | Нет пользователей, ролей, состава |
| Ссылочная целостность | нет | Заказ ссылается на имя, не на id |

**Вывод:** не подходит.

---

## Схема 6. Почти 3НФ, но дыры в предметной области

```
users(user_id, last_name, first_name, middle_name, login)
products(product_id, product_name, price)
sizes(size_id, size_value)
orders(order_id, order_date, user_id)
order_items(..., order_id, product_id, size_id, quantity)
```

| Критерий | Результат | Почему |
|----------|-----------|--------|
| Атомарность | да | ФИО разбито |
| Частичные зависимости | нет | Состав вынесен |
| Транзитивные зависимости | нет | |
| Отдельные сущности | нет | Нет ролей и остатков, цена не фиксируется в позиции |
| Ссылочная целостность | частично | PK/FK есть, роли нет |

**Вывод:** формально близко к 3НФ, **как схема магазина не подходит** — потеряны роли, склад и цена на момент заказа.

---

## Итог

| № | Схема | Подходит? |
|---|-------|-----------|
| 1 | orders_full | нет |
| 2 | users + products + orders | нет |
| 3 | roles + users + products + sizes + stock + orders + items | **да** |
| 4 | roles + users + orders + items с именами | нет |
| 5 | products + orders | нет |
| 6 | users + products + sizes + orders + items | нет |

Неподходящие: **1, 2, 4, 5, 6**. Рабочая — **3**.

---

## Уровни

1. `orders_full(...)` — нет, одна таблица.  
2. Как схема 2 — нет, роль строкой, размер в товаре.  
3. Как схема 3 — да, 3НФ упражнения.

---

## Творческое. Плохая схема «Книжный дом»

```
sales_full(order_id, order_date, client_full_name, client_phone,
           book_title, author_name, author_country, genre_name,
           publisher_name, publisher_city, price, quantity)
```

Нарушено: одна таблица; `author_country` зависит от автора; `publisher_city` — от издательства; ФИО целиком; нет PK/FK между сущностями.

Правильный каркас — схема `books` из пары 7.

SQL эталона: `src/db/07_schemas.sql`, база `analysis_db`.
