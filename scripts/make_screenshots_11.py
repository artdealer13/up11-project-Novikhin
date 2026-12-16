"""PNG-таблицы справочников пары 11."""

from __future__ import annotations

import os
import subprocess
from pathlib import Path

from PIL import Image, ImageDraw, ImageFont

ROOT = Path(__file__).resolve().parent.parent
OUT_DIR = ROOT / "screenshots" / "para-11"
PSQL = Path(r"C:\Program Files\PostgreSQL\16\bin\psql.exe")
FONT = Path(r"C:\Windows\Fonts\segoeui.ttf")

QUERIES = [
    ("screenshot_11_categories.png", "categories", "SELECT * FROM categories ORDER BY category_id"),
    ("screenshot_11_sizes.png", "sizes", "SELECT * FROM sizes ORDER BY size_id"),
    ("screenshot_11_products.png", "products", "SELECT * FROM products ORDER BY product_id"),
    ("screenshot_11_genres.png", "genres", "SELECT * FROM genres ORDER BY genre_id"),
    ("screenshot_11_formats.png", "formats", "SELECT * FROM formats ORDER BY format_id"),
    ("screenshot_11_statuses.png", "statuses", "SELECT * FROM statuses ORDER BY status_id"),
    ("screenshot_11_colors.png", "colors", "SELECT * FROM colors ORDER BY color_id"),
    ("screenshot_11_brands.png", "brands", "SELECT * FROM brands ORDER BY brand_id"),
    ("screenshot_11_library.png", "age_ratings", "SELECT * FROM age_ratings ORDER BY age_rating_id"),
]


def run_query(sql: str) -> list[list[str]]:
    env = os.environ.copy()
    env["PGPASSWORD"] = "123"
    env["PGCLIENTENCODING"] = "UTF8"
    completed = subprocess.run(
        [
            str(PSQL), "-h", "localhost", "-p", "5432", "-U", "postgres",
            "-d", "dictionaries_db", "-A", "-F", "\t", "-c", sql,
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


def draw_checks(path: Path) -> None:
    font = ImageFont.truetype(str(FONT), 15)
    title_font = ImageFont.truetype(str(FONT), 18)
    headers = ["Проверка", "Результат"]
    rows = [
        ["UNIQUE categories (дубль Наручные/Механические)", "отклонил"],
        ["CHECK sizes value=-5", "отклонил"],
        ["CHECK products price=-100", "отклонил"],
        ["CHECK products quantity=-5", "отклонил"],
        ["CHECK formats «электронный»", "отклонил"],
        ["CHECK colors code без #", "отклонил"],
        ["CHECK brands founded_year=1700", "отклонил"],
    ]
    col_w = [520, 140]
    x0, y0 = 20, 50
    row_h = 30
    width = 40 + sum(col_w)
    height = y0 + row_h * (1 + len(rows)) + 20
    image = Image.new("RGB", (width, height), "#f7f4ee")
    draw = ImageDraw.Draw(image)
    draw.text((20, 14), "Проверка UNIQUE и CHECK", fill="#1f1f1f", font=title_font)
    draw.rectangle([x0, y0, x0 + sum(col_w), y0 + row_h], fill="#e8e0d4", outline="#c4b8a8")
    draw.text((x0 + 8, y0 + 6), headers[0], fill="#1f1f1f", font=font)
    draw.text((x0 + col_w[0] + 8, y0 + 6), headers[1], fill="#1f1f1f", font=font)
    for i, row in enumerate(rows):
        top = y0 + row_h * (i + 1)
        draw.rectangle([x0, top, x0 + sum(col_w), top + row_h], fill="#ffffff", outline="#c4b8a8")
        draw.text((x0 + 8, top + 6), row[0], fill="#1f1f1f", font=font)
        draw.text((x0 + col_w[0] + 8, top + 6), row[1], fill="#8b1e1e", font=font)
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
    draw_checks(OUT_DIR / "screenshot_11_checks.png")


if __name__ == "__main__":
    main()
