"""PNG таблиц до и после нормализации — пара 7."""

from __future__ import annotations

from pathlib import Path

from PIL import Image, ImageDraw, ImageFont

OUT = Path(__file__).resolve().parent.parent / "screenshots" / "para-07"
FONT = Path(r"C:\Windows\Fonts\segoeui.ttf")


def draw_table(title: str, rows: list[list[str]], path: Path) -> None:
    font = ImageFont.truetype(str(FONT), 15)
    header_font = ImageFont.truetype(str(FONT), 18)
    pad = 10
    col_w = []
    for col in range(len(rows[0])):
        col_w.append(max(font.getlength(row[col]) for row in rows) + pad * 2)
    width = max(int(sum(col_w)) + 40, 420)
    row_h = 26
    height = 48 + row_h * len(rows) + 16
    image = Image.new("RGB", (width, height), "#f7f4ee")
    draw = ImageDraw.Draw(image)
    draw.text((20, 10), title, fill="#1f1f1f", font=header_font)
    y = 42
    for i, row in enumerate(rows):
        x = 20
        bg = "#e8e0d4" if i == 0 else "#ffffff"
        draw.rectangle([20, y, width - 20, y + row_h], fill=bg, outline="#c4b8a8")
        for w, cell in zip(col_w, row):
            draw.text((x + 6, y + 4), cell, fill="#1f1f1f", font=font)
            x += w
        y += row_h
    path.parent.mkdir(parents=True, exist_ok=True)
    image.save(path)
    print(path.name)


def main() -> None:
    OUT.mkdir(parents=True, exist_ok=True)
    draw_table(
        "1НФ: телефоны атомарно",
        [
            ["id", "name", "phone"],
            ["1", "Иванов", "123-45-67"],
            ["1", "Иванов", "890-12-34"],
            ["2", "Петров", "555-55-55"],
        ],
        OUT / "screenshot_07_1nf.png",
    )
    draw_table(
        "2НФ: товары отдельно от позиций",
        [
            ["product_id", "product_name"],
            ["10", "Часы"],
            ["20", "Браслет"],
        ],
        OUT / "screenshot_07_2nf.png",
    )
    draw_table(
        "3НФ: категория в своей таблице",
        [
            ["id", "name", "category_id"],
            ["1", "Часы", "10"],
            ["2", "Браслет", "20"],
            ["3", "Будильник", "30"],
        ],
        OUT / "screenshot_07_3nf_products.png",
    )
    draw_table(
        "3НФ: производитель и страна",
        [
            ["id", "name", "country"],
            ["1", "Восток", "Россия"],
            ["2", "Casio", "Япония"],
        ],
        OUT / "screenshot_07_3nf_mfr.png",
    )
    draw_table(
        "Книжный дом 3НФ: книги",
        [
            ["id", "title", "author_id", "genre_id", "price"],
            ["1", "Война и мир", "1", "1", "1500"],
            ["2", "Мастер и Маргарита", "2", "1", "1200"],
            ["3", "Айболит", "3", "2", "400"],
        ],
        OUT / "screenshot_07_books.png",
    )
    draw_table(
        "Проверка 3НФ, задание 5",
        [
            ["Таблица", "1НФ", "2НФ", "3НФ"],
            ["orders", "да", "да", "да"],
            ["clients", "да", "да", "да"],
            ["products", "да", "да", "да"],
            ["categories", "да", "да", "да"],
            ["manufacturers", "да", "да", "да"],
            ["order_items", "да", "да", "да"],
        ],
        OUT / "screenshot_07_check.png",
    )


if __name__ == "__main__":
    main()
