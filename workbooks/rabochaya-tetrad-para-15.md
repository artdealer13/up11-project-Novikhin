# РАБОЧАЯ ТЕТРАДЬ СТУДЕНТА (ЗАПОЛНЕННАЯ)
**УП.11. Пара 15. Создание таблиц users, roles, orders, order_items. FOREIGN KEY**

**Дата:** 16.10.2026  
**ФИО:** Максим Новихин  
**Группа:** ЗИП-1-24  
**Вариант:** 13 — Книжный дом  

**Репозиторий:** https://github.com/artdealer13/up11-project-Novikhin  

SQL: `src/db/12_users_orders.sql`  
ДЗ: `src/db/homework_15.sql`  
Запуск: `python run_lab.py 15`  
База: `orders_db`  
Скриншоты: `screenshots/para-15/`

---

## ЗАДАНИЕ 1. БАЗА, СПРАВОЧНИКИ, PRODUCTS

```sql
CREATE DATABASE orders_db;
```

`categories` (Наручные, Спорт), `sizes` (38, 39, 40), `products` — три товара: Классика 2190, Спорт 2790, Премиум 25000. Третий товар нужен: в позициях заказа есть `product_id = 3`.

![products](../screenshots/para-15/screenshot_15_products.png)

---

## ЗАДАНИЕ 2. ROLES И USERS

```sql
CREATE TABLE roles (
    role_id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    last_name VARCHAR(100) NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    middle_name VARCHAR(100),
    login VARCHAR(100) NOT NULL UNIQUE,
    role_id INTEGER REFERENCES roles (role_id)
);
```

Три роли: Администратор, Менеджер, Авторизованный пользователь.  
Три пользователя: Иванов / isivanov, Петров / papetrov, Сидорова / asidorova.

![роли](../screenshots/para-15/screenshot_15_roles.png)

![пользователи](../screenshots/para-15/screenshot_15_users.png)

---

## ЗАДАНИЕ 3. ORDERS И ORDER_ITEMS

```sql
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    order_date DATE NOT NULL DEFAULT CURRENT_DATE,
    user_id INTEGER REFERENCES users (user_id)
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders (order_id),
    product_id INTEGER REFERENCES products (product_id),
    size_id INTEGER REFERENCES sizes (size_id),
    quantity INTEGER CHECK (quantity > 0),
    price NUMERIC(10, 2) CHECK (price > 0)
);
```

Два заказа: 2026-04-02 (user 1), 2026-04-05 (user 2). Три позиции: (1,1,1,1,2190), (1,2,2,1,2790), (2,3,3,1,25000).

![структура](../screenshots/para-15/screenshot_15_structure.png)

![заказы](../screenshots/para-15/screenshot_15_orders.png)

![позиции](../screenshots/para-15/screenshot_15_order_items.png)

---

## ЗАДАНИЕ 4. FOREIGN KEY И CHECK

| Проверка | Результат |
|----------|-----------|
| `users.role_id = 999` | foreign_key_violation |
| `orders.user_id = 999` | foreign_key_violation |
| `order_items.order_id = 999` | foreign_key_violation |
| `quantity = -5` | check_violation |
| `quantity = 0` | check_violation |

У заказа количество строго больше нуля: пустая позиция бессмысленна. На складе (пара 13) ноль допустим.

![проверки](../screenshots/para-15/screenshot_15_checks.png)

---

## ЗАДАНИЕ 5. КНИЖНЫЙ ДОМ

Роли, покупатели, заказы книг по формату: `bookshop.order_items (order_id, book_id, format_id, quantity, price)`. Три позиции. `role_id = 999` и `quantity = -1` отклонены.

![книги](../screenshots/para-15/screenshot_15_books.png)

---

## ЗАДАНИЕ 6. УРОВНИ

Схемы `level1` / `level2` / `level3`, чтобы не пересечься с `public.roles` и `public.users`.

1. Два поля: `roles (role_id, name)`.  
2. `roles` + `users` с FK.  
3. Четыре таблицы: `roles`, `users`, `orders`, `order_items` с FK на `public.products`.

![уровень 3](../screenshots/para-15/screenshot_15_level3.png)

---

## ЗАДАНИЕ 7. ВЫДАЧА УЧЕБНИКОВ

`library.roles` → `readers` → `loans` → `loan_items`. Учебники — справочник для FK.

![выдача](../screenshots/para-15/screenshot_15_library.png)

---

## ДЗ. ТРИ ТЕМЫ СВЯЗАННЫХ ТАБЛИЦ

Схема `hw15`: часы, книги, гаджеты. В каждой теме 3 роли, 5 пользователей, 5 заказов, 5 позиций. Проверены FK: `role_id = 999`, `user_id = 999`, `order_id = 999`.

Скриншоты: `screenshots/homework-15/`.

---

## ПРОВЕРКА ПОНИМАНИЯ

1. Роли задают права: администратор, менеджер, покупатель.  
2. Пользователи — люди, которые входят в систему.  
3. Заказ хранит дату и клиента.  
4. Состав заказа хранит позиции: товар, количество, цена на момент покупки.  
5. FOREIGN KEY — ссылка на PRIMARY KEY другой таблицы.  
6. FK не пускает несуществующую роль, пользователя или заказ.  
7. Вставка `role_id = 999` даёт foreign_key_violation.  
8. Вставка `user_id = 999` в заказы даёт foreign_key_violation.  
9. REFERENCES указывает таблицу и столбец PK.  
10. Сначала родительские таблицы, потом дочерние с REFERENCES.

---

## КОНТРОЛЬНЫЕ ВОПРОСЫ

1. Названия ролей.  
2. Фамилия, имя, логин, роль пользователя.  
3. Дата заказа и кто заказал.  
4. Позиции: товар, размер, количество, цена.  
5. FOREIGN KEY — внешний ключ, ссылка на PK.  
6. Чтобы нельзя было сослаться на несуществующую строку.  
7. Строка не вставится: foreign_key_violation.  
8. Строка не вставится: foreign_key_violation.  
9. REFERENCES — указание таблицы и столбца PK.  
10. SERIAL — целое с автоинкрементом.  
11. NOT NULL — пустое значение запрещено.  
12. UNIQUE — значение не повторяется.  
13. PRIMARY KEY — уникальный ключ строки.  
14. CHECK — условие на значение, например `quantity > 0`.  
15. `roles` → `users` → `orders` → `order_items`; у «Книжного дома» то же с книгами и форматом.

---

## МИНИ-ДЭ

К 21.10: ER PDF, 3НФ, PK/FK, snake_case, скрипт CREATE+INSERT. Связанные таблицы users/orders уже есть.

---

## РЕФЛЕКСИЯ

| Вопрос | Ответ |
|--------|--------|
| Что было легко? | INSERT ролей и трёх пользователей |
| Что было сложно? | Цепочка из четырёх FK: роль → пользователь → заказ → позиция |
| Что повторить? | CHECK `quantity > 0` у заказа и `>= 0` у склада |
| Уровень | 3 |

Итого: 32 / 32. Оценка: отлично.
