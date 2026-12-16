# УП.11 — PostgreSQL и SQL

Студент: Максим Новихин, группа ЗИП-1-24, вариант 13 (книги).  
Репозиторий: https://github.com/artdealer13/up11-project-Novikhin

## СУБД

- PostgreSQL 16, порт 5432
- Пользователь `postgres`, пароль `123` (как в рабочей тетради)
- Инструмент: pgAdmin 4, сервер Local / localhost

Точка входа в GUI: меню «Пуск» → pgAdmin 4.  
Точка входа в скрипты: `python run_lab.py 15`  
ER-диаграммы: `docs/ERD_mir_chasov.drawio`, `docs/ERD_knizhny_dom.drawio`  
Проверка ER (пара 10): `docs/08_erd_check.md`  
Сопоставление требований (пара 14): `docs/11_mapping.md`, файлы `data/import/`

## Как прогнать лабораторную

1. PostgreSQL должен слушать `localhost:5432`.
2. Из этой папки:

```
python run_lab.py 15
```

| Пара | База | Тема |
|------|------|------|
| 2 | shop_db, library_db, company_db | установка PostgreSQL, базовый SQL |
| 3 | practice_db | SELECT, WHERE, ORDER BY |
| 4 | constraints_db | CREATE TABLE и ограничения |
| 5 | types_db | типы данных |
| 6 | domain_db | анализ предметной области |
| 7 | normalization_db | нормализация до 3НФ |
| 8 | analysis_db | анализ шести схем |
| 9 | — | ER-диаграмма Draw.io, PK и FK |
| 10 | — | сохранение ER в PDF, проверка PK/FK |
| 11 | dictionaries_db | справочники, CHECK |
| 12 | products_db | таблица товаров, CHECK цены, FK |
| 13 | stock_db | таблица остатков, CHECK количества, FK |
| 14 | — | сопоставление требований и файлов импорта |
| 15 | orders_db | роли, пользователи, заказы, FOREIGN KEY |

С пары 5 тетради — `workbooks/`, SQL — `src/db/`, скриншоты — `screenshots/`. Пара 6: `docs/05_analysis.md` и Draw.io в `docs/diagrams/`.

## Файлы SQL

| Файл | База | Содержание |
|------|------|------------|
| `sql/01_basics.sql` | postgres | version, дата, время, 2+2, Hello World, CREATE DATABASE test_db |
| `sql/02_students.sql` | test_db | таблица students, INSERT/SELECT/WHERE/ORDER/UPDATE/DELETE |
| `sql/06_cleanup_test.sql` | postgres | DROP DATABASE test_db |
| `sql/03_shop.sql` | postgres | CREATE DATABASE shop_db |
| `sql/03_shop_tables.sql` | shop_db | товары-книги |
| `sql/04_library.sql` | postgres | CREATE DATABASE library_db |
| `sql/04_library_tables.sql` | library_db | книги, WHERE, ORDER BY |
| `sql/05_company.sql` | postgres | CREATE DATABASE company_db |
| `sql/05_company_tables.sql` | company_db | departments + employees, JOIN, AVG, UPDATE, DELETE |
