"""Простые PNG-таблицы по результатам psql — для папки screenshots/."""

from __future__ import annotations

import os
import subprocess
import sys
from pathlib import Path

from PIL import Image, ImageDraw, ImageFont

ROOT = Path(__file__).resolve().parent.parent
OUT_DIR = ROOT / "screenshots" / "para-05"
PSQL = Path(r"C:\Program Files\PostgreSQL\16\bin\psql.exe")
FONT = Path(r"C:\Windows\Fonts\segoeui.ttf")

QUERIES = [
    ("screenshot_05_students.png", "students", "SELECT * FROM students ORDER BY id"),
    ("screenshot_05_products.png", "products", "SELECT * FROM products ORDER BY id"),
    ("screenshot_05_users.png", "users", "SELECT * FROM users ORDER BY id"),
    ("screenshot_05_books.png", "books", "SELECT id, title, year, price, is_available FROM books ORDER BY id"),
    ("screenshot_05_shop.png", "shop.orders", "SELECT * FROM shop.orders ORDER BY id"),
    ("screenshot_05_catalog.png", "catalog_books", "SELECT id, title, genre, pages, price FROM catalog_books ORDER BY id"),
]


def run_query(sql: str) -> list[list[str]]:
    env = os.environ.copy()
    env["PGPASSWORD"] = "123"
    env["PGCLIENTENCODING"] = "UTF8"
    completed = subprocess.run(
        [
            str(PSQL), "-h", "localhost", "-p", "5432", "-U", "postgres",
            "-d", "types_db", "-A", "-F", "\t", "-c", sql,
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
    width = int(sum(col_w)) + 40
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


def main() -> None:
    if not PSQL.exists():
        raise SystemExit("psql не найден")
    OUT_DIR.mkdir(parents=True, exist_ok=True)
    for filename, title, sql in QUERIES:
        rows = run_query(sql)
        draw_table(rows, title, OUT_DIR / filename)


if __name__ == "__main__":
    try:
        main()
    except Exception as error:
        print(f"Ошибка: {error}", file=sys.stderr)
        raise SystemExit(1)
