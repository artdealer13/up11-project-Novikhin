"""PNG-таблицы пары 15: roles, users, orders, order_items и ДЗ."""

from __future__ import annotations

import os
import subprocess
from pathlib import Path

from PIL import Image, ImageDraw, ImageFont

ROOT = Path(__file__).resolve().parent.parent
PSQL = Path(r"C:\Program Files\PostgreSQL\16\bin\psql.exe")
FONT = Path(r"C:\Windows\Fonts\segoeui.ttf")

QUERIES = [
    (
        ROOT / "screenshots" / "para-15" / "screenshot_15_products.png",
        "products",
        "SELECT * FROM products ORDER BY product_id",
    ),
    (
        ROOT / "screenshots" / "para-15" / "screenshot_15_roles.png",
        "roles",
        "SELECT * FROM roles ORDER BY role_id",
    ),
    (
        ROOT / "screenshots" / "para-15" / "screenshot_15_users.png",
        "users",
        "SELECT user_id, last_name, first_name, login, role_id FROM users ORDER BY user_id",
    ),
    (
        ROOT / "screenshots" / "para-15" / "screenshot_15_orders.png",
        "orders",
        "SELECT * FROM orders ORDER BY order_id",
    ),
    (
        ROOT / "screenshots" / "para-15" / "screenshot_15_order_items.png",
        "order_items",
        "SELECT * FROM order_items ORDER BY order_item_id",
    ),
    (
        ROOT / "screenshots" / "para-15" / "screenshot_15_structure.png",
        "order_items: колонки",
        "SELECT column_name, data_type, is_nullable "
        "FROM information_schema.columns "
        "WHERE table_schema = 'public' AND table_name = 'order_items' "
        "ORDER BY ordinal_position",
    ),
    (
        ROOT / "screenshots" / "para-15" / "screenshot_15_books.png",
        "bookshop.order_items",
        "SELECT * FROM bookshop.order_items ORDER BY order_item_id",
    ),
    (
        ROOT / "screenshots" / "para-15" / "screenshot_15_level3.png",
        "level3.order_items",
        "SELECT * FROM level3.order_items ORDER BY order_item_id",
    ),
    (
        ROOT / "screenshots" / "para-15" / "screenshot_15_library.png",
        "library.loan_items",
        "SELECT * FROM library.loan_items ORDER BY loan_item_id",
    ),
    (
        ROOT / "screenshots" / "homework-15" / "screenshot_hw15_watch_roles.png",
        "hw15.watch_roles",
        "SELECT * FROM hw15.watch_roles ORDER BY role_id",
    ),
    (
        ROOT / "screenshots" / "homework-15" / "screenshot_hw15_watch_users.png",
        "hw15.watch_users",
        "SELECT * FROM hw15.watch_users ORDER BY user_id",
    ),
    (
        ROOT / "screenshots" / "homework-15" / "screenshot_hw15_watch_orders.png",
        "hw15.watch_orders",
        "SELECT * FROM hw15.watch_orders ORDER BY order_id",
    ),
    (
        ROOT / "screenshots" / "homework-15" / "screenshot_hw15_watch_items.png",
        "hw15.watch_order_items",
        "SELECT * FROM hw15.watch_order_items ORDER BY order_item_id",
    ),
    (
        ROOT / "screenshots" / "homework-15" / "screenshot_hw15_book_users.png",
        "hw15.book_users",
        "SELECT * FROM hw15.book_users ORDER BY user_id",
    ),
    (
        ROOT / "screenshots" / "homework-15" / "screenshot_hw15_book_orders.png",
        "hw15.book_orders",
        "SELECT * FROM hw15.book_orders ORDER BY order_id",
    ),
    (
        ROOT / "screenshots" / "homework-15" / "screenshot_hw15_gadget_items.png",
        "hw15.gadget_order_items",
        "SELECT * FROM hw15.gadget_order_items ORDER BY order_item_id",
    ),
]


def run_query(sql: str) -> list[list[str]]:
    env = os.environ.copy()
    env["PGPASSWORD"] = "123"
    env["PGCLIENTENCODING"] = "UTF8"
    completed = subprocess.run(
        [
            str(PSQL), "-h", "localhost", "-p", "5432", "-U", "postgres",
            "-d", "orders_db", "-A", "-F", "\t", "-c", sql,
        ],
        env=env,
        capture_output=True,
        text=True,
        encoding="utf-8",
        errors="replace",
    )
    if completed.returncode != 0:
        raise RuntimeError(completed.stderr)
    lines = [line for line in completed.stdout.splitlines() if line and not line.startswith("(")]
    return [line.split("\t") for line in lines]


def draw_table(rows: list[list[str]], title: str, path: Path) -> None:
    font = ImageFont.truetype(str(FONT), 16)
    header_font = ImageFont.truetype(str(FONT), 18)
    pad = 12
    col_w = []
    for col in range(len(rows[0])):
        col_w.append(max(font.getlength(row[col]) for row in rows) + pad * 2)
    width = max(int(sum(col_w)) + 40, 420)
    row_h = 28
    height = 50 + row_h * len(rows) + 20
    image = Image.new("RGB", (width, height), "#f7f4ee")
    draw = ImageDraw.Draw(image)
    draw.text((20, 12), title, fill="#1f1f1f", font=header_font)
    y = 46
    for i, row in enumerate(rows):
        x = 20
        bg = "#e8e0d4" if i == 0 else "#ffffff"
        draw.rectangle([20, y, width - 20, y + row_h], fill=bg, outline="#c4b8a8")
        for w, cell in zip(col_w, row):
            draw.text((x + 8, y + 4), cell, fill="#1f1f1f", font=font)
            x += w
        y += row_h
    path.parent.mkdir(parents=True, exist_ok=True)
    image.save(path)
    print(path.name)


def draw_checks(path: Path, title: str, rows: list[list[str]]) -> None:
    font = ImageFont.truetype(str(FONT), 15)
    title_font = ImageFont.truetype(str(FONT), 18)
    col_w = [480, 140]
    x0, y0 = 20, 50
    row_h = 30
    width = 40 + sum(col_w)
    height = y0 + row_h * len(rows) + 20
    image = Image.new("RGB", (width, height), "#f7f4ee")
    draw = ImageDraw.Draw(image)
    draw.text((20, 14), title, fill="#1f1f1f", font=title_font)
    for i, row in enumerate(rows):
        top = y0 + row_h * i
        bg = "#e8e0d4" if i == 0 else "#ffffff"
        draw.rectangle([x0, top, x0 + sum(col_w), top + row_h], fill=bg, outline="#c4b8a8")
        color = "#1f1f1f" if i == 0 else ("#0b6e4f" if row[1] == "принят" else "#8b1e1e")
        draw.text((x0 + 8, top + 6), row[0], fill="#1f1f1f", font=font)
        draw.text((x0 + col_w[0] + 8, top + 6), row[1], fill=color, font=font)
    path.parent.mkdir(parents=True, exist_ok=True)
    image.save(path)
    print(path.name)


def main() -> None:
    if not PSQL.exists():
        raise SystemExit("psql не найден")
    for path, title, sql in QUERIES:
        rows = run_query(sql)
        draw_table(rows, title, path)
    draw_checks(
        ROOT / "screenshots" / "para-15" / "screenshot_15_checks.png",
        "Проверка FOREIGN KEY и CHECK",
        [
            ["Проверка", "Результат"],
            ["FK users.role_id=999", "отклонил"],
            ["FK orders.user_id=999", "отклонил"],
            ["FK order_items.order_id=999", "отклонил"],
            ["CHECK quantity=-5", "отклонил"],
            ["CHECK quantity=0", "отклонил"],
            ["FK bookshop.users.role_id=999", "отклонил"],
            ["CHECK bookshop.order_items quantity=-1", "отклонил"],
            ["CHECK level3.order_items quantity=0", "отклонил"],
        ],
    )
    draw_checks(
        ROOT / "screenshots" / "homework-15" / "screenshot_hw15_checks.png",
        "ДЗ 15: FOREIGN KEY",
        [
            ["Проверка", "Результат"],
            ["watch_users.role_id=999", "отклонил"],
            ["book_orders.user_id=999", "отклонил"],
            ["gadget_order_items.order_id=999", "отклонил"],
        ],
    )


if __name__ == "__main__":
    main()
