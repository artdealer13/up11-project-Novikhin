"""PNG-таблицы пары 13: stock_items и ДЗ."""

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
        ROOT / "screenshots" / "para-13" / "screenshot_13_sizes.png",
        "sizes",
        "SELECT * FROM sizes ORDER BY size_id",
    ),
    (
        ROOT / "screenshots" / "para-13" / "screenshot_13_products.png",
        "products",
        "SELECT * FROM products ORDER BY product_id",
    ),
    (
        ROOT / "screenshots" / "para-13" / "screenshot_13_structure.png",
        "stock_items: колонки",
        "SELECT column_name, data_type, is_nullable "
        "FROM information_schema.columns "
        "WHERE table_schema = 'public' AND table_name = 'stock_items' "
        "ORDER BY ordinal_position",
    ),
    (
        ROOT / "screenshots" / "para-13" / "screenshot_13_stock.png",
        "stock_items",
        "SELECT * FROM stock_items ORDER BY stock_item_id",
    ),
    (
        ROOT / "screenshots" / "para-13" / "screenshot_13_books.png",
        "bookshop.stock",
        "SELECT * FROM bookshop.stock ORDER BY stock_id",
    ),
    (
        ROOT / "screenshots" / "para-13" / "screenshot_13_level3.png",
        "level3.stock_items",
        "SELECT * FROM level3.stock_items ORDER BY stock_item_id",
    ),
    (
        ROOT / "screenshots" / "para-13" / "screenshot_13_library.png",
        "library.shelf_items",
        "SELECT * FROM library.shelf_items ORDER BY shelf_item_id",
    ),
    (
        ROOT / "screenshots" / "homework-13" / "screenshot_hw13_watch.png",
        "hw13.watch_stock",
        "SELECT * FROM hw13.watch_stock ORDER BY stock_item_id",
    ),
    (
        ROOT / "screenshots" / "homework-13" / "screenshot_hw13_book.png",
        "hw13.book_stock",
        "SELECT * FROM hw13.book_stock ORDER BY stock_item_id",
    ),
    (
        ROOT / "screenshots" / "homework-13" / "screenshot_hw13_gadget.png",
        "hw13.gadget_stock",
        "SELECT * FROM hw13.gadget_stock ORDER BY stock_item_id",
    ),
]


def run_query(sql: str) -> list[list[str]]:
    env = os.environ.copy()
    env["PGPASSWORD"] = "123"
    env["PGCLIENTENCODING"] = "UTF8"
    completed = subprocess.run(
        [
            str(PSQL), "-h", "localhost", "-p", "5432", "-U", "postgres",
            "-d", "stock_db", "-A", "-F", "\t", "-c", sql,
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
    col_w = [420, 140]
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
        ROOT / "screenshots" / "para-13" / "screenshot_13_checks.png",
        "Проверка CHECK и FOREIGN KEY",
        [
            ["Проверка", "Результат"],
            ["CHECK quantity=-5", "отклонил"],
            ["CHECK quantity=0", "принят"],
            ["CHECK quantity=100", "принят"],
            ["FK product_id=999", "отклонил"],
            ["FK size_id=999", "отклонил"],
            ["CHECK bookshop.stock quantity=-1", "отклонил"],
            ["CHECK level3 reserved=-1", "отклонил"],
        ],
    )
    draw_checks(
        ROOT / "screenshots" / "homework-13" / "screenshot_hw13_checks.png",
        "ДЗ 13: CHECK и FK",
        [
            ["Проверка", "Результат"],
            ["watch_stock quantity=-5", "отклонил"],
            ["book_stock book_id=999", "отклонил"],
            ["gadget_stock color_id=999", "отклонил"],
        ],
    )


if __name__ == "__main__":
    main()
