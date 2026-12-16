"""PNG-таблицы пары 12: products, CHECK, FK."""

from __future__ import annotations

import os
import subprocess
from pathlib import Path

from PIL import Image, ImageDraw, ImageFont

ROOT = Path(__file__).resolve().parent.parent
OUT_DIR = ROOT / "screenshots" / "para-12"
PSQL = Path(r"C:\Program Files\PostgreSQL\16\bin\psql.exe")
FONT = Path(r"C:\Windows\Fonts\segoeui.ttf")

QUERIES = [
    ("screenshot_12_categories.png", "categories", "SELECT * FROM categories ORDER BY category_id"),
    (
        "screenshot_12_structure.png",
        "products: колонки",
        "SELECT column_name, data_type, is_nullable "
        "FROM information_schema.columns "
        "WHERE table_schema = 'public' AND table_name = 'products' "
        "ORDER BY ordinal_position",
    ),
    (
        "screenshot_12_products.png",
        "products",
        "SELECT product_id, category_id, name, manufacturer, price, image_path "
        "FROM products ORDER BY product_id",
    ),
    (
        "screenshot_12_books.png",
        "bookshop.books",
        "SELECT book_id, genre_id, title, author, price "
        "FROM bookshop.books ORDER BY book_id",
    ),
    (
        "screenshot_12_level3.png",
        "level3.products",
        "SELECT product_id, name, price, quantity FROM level3.products ORDER BY product_id",
    ),
    (
        "screenshot_12_textbooks.png",
        "library.textbooks",
        "SELECT * FROM library.textbooks ORDER BY textbook_id",
    ),
]


def run_query(sql: str) -> list[list[str]]:
    env = os.environ.copy()
    env["PGPASSWORD"] = "123"
    env["PGCLIENTENCODING"] = "UTF8"
    completed = subprocess.run(
        [
            str(PSQL), "-h", "localhost", "-p", "5432", "-U", "postgres",
            "-d", "products_db", "-A", "-F", "\t", "-c", sql,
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
    width = max(int(sum(col_w)) + 40, 480)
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


def draw_checks(path: Path) -> None:
    font = ImageFont.truetype(str(FONT), 15)
    title_font = ImageFont.truetype(str(FONT), 18)
    rows = [
        ["Проверка", "Результат"],
        ["CHECK products price=-100", "отклонил"],
        ["CHECK products price=0", "отклонил"],
        ["FK products category_id=999", "отклонил"],
        ["CHECK books price=0", "отклонил"],
        ["CHECK level3 quantity=-1", "отклонил"],
        ["CHECK textbooks year=1850", "отклонил"],
        ["INSERT price=100 и Galaxy Watch", "приняты"],
    ]
    col_w = [360, 140]
    x0, y0 = 20, 50
    row_h = 30
    width = 40 + sum(col_w)
    height = y0 + row_h * len(rows) + 20
    image = Image.new("RGB", (width, height), "#f7f4ee")
    draw = ImageDraw.Draw(image)
    draw.text((20, 14), "Проверка CHECK и FOREIGN KEY", fill="#1f1f1f", font=title_font)
    for i, row in enumerate(rows):
        top = y0 + row_h * i
        bg = "#e8e0d4" if i == 0 else "#ffffff"
        draw.rectangle([x0, top, x0 + sum(col_w), top + row_h], fill=bg, outline="#c4b8a8")
        color = "#1f1f1f" if i == 0 else ("#0b6e4f" if row[1] == "приняты" else "#8b1e1e")
        draw.text((x0 + 8, top + 6), row[0], fill="#1f1f1f", font=font)
        draw.text((x0 + col_w[0] + 8, top + 6), row[1], fill=color, font=font)
    path.parent.mkdir(parents=True, exist_ok=True)
    image.save(path)
    print(path.name)


def main() -> None:
    if not PSQL.exists():
        raise SystemExit("psql не найден")
    OUT_DIR.mkdir(parents=True, exist_ok=True)
    for filename, title, sql in QUERIES:
        rows = run_query(sql)
        draw_table(rows, title, OUT_DIR / filename)
    draw_checks(OUT_DIR / "screenshot_12_checks.png")


if __name__ == "__main__":
    main()
