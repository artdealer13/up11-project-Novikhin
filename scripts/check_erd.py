"""Пара 10: диаграмма с ошибками и таблица проверки ER."""

from __future__ import annotations

import sys
from pathlib import Path

from PIL import Image, ImageDraw, ImageFont

SCRIPTS = Path(__file__).resolve().parent
sys.path.insert(0, str(SCRIPTS))
import build_erd as erd

ROOT = erd.ROOT
DOCS = erd.DOCS
SHOTS = ROOT / "screenshots" / "para-10"
FONT = erd.FONT

ERRORS = {
    "title": "Ошибки",
    "boxes": {
        "products": (40, 40, ["product_id", "name", "price"]),
        "orders": (360, 40, ["PK order_id", "order_date", "user_id"]),
        "замечания": (
            40,
            220,
            [
                "нет PK у products",
                "user_id без таблицы users",
                "таблицы изолированы",
                "нет FK и линии связи",
                "нужен order_items (M:N)",
            ],
        ),
    },
    "edges": [],
}


def draw_check_table(path: Path) -> None:
    font = ImageFont.truetype(str(FONT), 14)
    title_font = ImageFont.truetype(str(FONT), 20)
    bold = ImageFont.truetype(str(FONT), 15)
    headers = ["Критерий", "Мир часов", "Книжный дом", "Ур. 1", "Ур. 2"]
    rows = [
        ["Все таблицы есть", "да", "да", "да", "да"],
        ["PK у каждой", "да", "да", "да", "да"],
        ["FK обозначены", "да", "да", "—", "да"],
        ["Связи 1:N", "да, 7 шт.", "да, 7 шт.", "да, 1 шт.", "да, 4 шт."],
        ["Типы INTEGER", "да", "да", "да", "да"],
        ["Нет изолированных", "да", "да", "да", "да"],
        ["PDF читается", "да", "да", "да", "да"],
        ["Вывод", "верно", "верно", "верно", "верно"],
    ]
    col_w = [220, 130, 140, 110, 130]
    x0, y0 = 24, 56
    row_h = 32
    width = 24 + sum(col_w) + 24
    height = y0 + row_h * (1 + len(rows)) + 24
    image = Image.new("RGB", (width, height), "#f7f4ee")
    draw = ImageDraw.Draw(image)
    draw.text((24, 16), "Проверка ER-диаграмм, пара 10", fill="#1f1f1f", font=title_font)

    def col_x(index: int) -> int:
        return x0 + sum(col_w[:index])

    header_bottom = y0 + row_h
    draw.rectangle([x0, y0, x0 + sum(col_w), header_bottom], fill="#e8dcc8", outline="#5c4a32")
    for i, header in enumerate(headers):
        draw.text((col_x(i) + 8, y0 + 8), header, fill="#1f1f1f", font=bold)
    for r, row in enumerate(rows):
        top = header_bottom + r * row_h
        fill = "#fff8e8" if r % 2 == 0 else "#f7f4ee"
        draw.rectangle([x0, top, x0 + sum(col_w), top + row_h], fill=fill, outline="#5c4a32")
        for i, cell in enumerate(row):
            color = "#0b6e4f" if cell.startswith("да") or cell == "верно" else "#1f1f1f"
            draw.text((col_x(i) + 8, top + 8), cell, fill=color, font=font)
    path.parent.mkdir(parents=True, exist_ok=True)
    image.save(path)
    print(path.name)


def main() -> None:
    SHOTS.mkdir(parents=True, exist_ok=True)
    erd.write_drawio(ERRORS, DOCS / "ERD_errors.drawio")
    erd.draw_png(ERRORS, SHOTS / "screenshot_10_errors.png", (640, 480))
    draw_check_table(SHOTS / "screenshot_10_check.png")


if __name__ == "__main__":
    main()
