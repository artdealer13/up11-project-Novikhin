"""PNG-схемы сущностей для пары 6."""

from __future__ import annotations

from pathlib import Path

from PIL import Image, ImageDraw, ImageFont

OUT = Path(__file__).resolve().parent.parent / "screenshots" / "para-06"
FONT = Path(r"C:\Windows\Fonts\segoeui.ttf")

WATCHES = {
    "boxes": {
        "Роль": (40, 40),
        "Категория": (280, 40),
        "Размер": (520, 40),
        "Пользователь": (40, 180),
        "Товар": (280, 180),
        "Остаток": (520, 180),
        "Заказ": (40, 320),
        "Состав заказа": (280, 320),
    },
    "edges": [
        ("Роль", "Пользователь", "1:N"),
        ("Категория", "Товар", "1:N"),
        ("Товар", "Остаток", "1:N"),
        ("Размер", "Остаток", "1:N"),
        ("Пользователь", "Заказ", "1:N"),
        ("Заказ", "Состав заказа", "1:N"),
        ("Товар", "Состав заказа", "1:N"),
    ],
}

BOOKS = {
    "boxes": {
        "Роль": (40, 40),
        "Жанр": (280, 40),
        "Формат": (520, 40),
        "Пользователь": (40, 180),
        "Книга": (280, 180),
        "Остаток": (520, 180),
        "Заказ": (40, 320),
        "Состав заказа": (280, 320),
    },
    "edges": [
        ("Роль", "Пользователь", "1:N"),
        ("Жанр", "Книга", "1:N"),
        ("Книга", "Остаток", "1:N"),
        ("Формат", "Остаток", "1:N"),
        ("Пользователь", "Заказ", "1:N"),
        ("Заказ", "Состав заказа", "1:N"),
        ("Книга", "Состав заказа", "1:N"),
    ],
}

FLOWERS = {
    "boxes": {
        "Категория": (40, 40),
        "Поставщик": (280, 40),
        "Клиент": (520, 40),
        "Букет": (160, 180),
        "Заказ": (520, 180),
        "Состав заказа": (320, 320),
    },
    "edges": [
        ("Категория", "Букет", "1:N"),
        ("Поставщик", "Букет", "1:N"),
        ("Клиент", "Заказ", "1:N"),
        ("Букет", "Состав заказа", "1:N"),
        ("Заказ", "Состав заказа", "1:N"),
    ],
}

W, H = 180, 56


def center(name: str, boxes: dict) -> tuple[int, int]:
    x, y = boxes[name]
    return x + W // 2, y + H // 2


def draw_model(title: str, model: dict, path: Path) -> None:
    font = ImageFont.truetype(str(FONT), 16)
    title_font = ImageFont.truetype(str(FONT), 20)
    boxes = model["boxes"]
    image = Image.new("RGB", (760, 440), "#f7f4ee")
    draw = ImageDraw.Draw(image)
    draw.text((20, 8), title, fill="#1f1f1f", font=title_font)
    for src, dst, label in model["edges"]:
        x1, y1 = center(src, boxes)
        x2, y2 = center(dst, boxes)
        draw.line((x1, y1, x2, y2), fill="#8a7a66", width=2)
        mx, my = (x1 + x2) // 2, (y1 + y2) // 2
        draw.text((mx + 6, my - 14), label, fill="#5c4a32", font=font)
    for name, (x, y) in boxes.items():
        draw.rounded_rectangle([x, y, x + W, y + H], radius=10, fill="#fff8e8", outline="#5c4a32", width=2)
        tw = font.getlength(name)
        draw.text((x + (W - tw) / 2, y + 16), name, fill="#1f1f1f", font=font)
    path.parent.mkdir(parents=True, exist_ok=True)
    image.save(path)
    print(path.name)


def draw_table(title: str, rows: list[list[str]], path: Path) -> None:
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
    OUT.mkdir(parents=True, exist_ok=True)
    draw_model("Мир часов", WATCHES, OUT / "screenshot_06_watches_er.png")
    draw_model("Книжный дом", BOOKS, OUT / "screenshot_06_bookshop_er.png")
    draw_model("Цветочный рай", FLOWERS, OUT / "screenshot_06_flowers_er.png")
    draw_table(
        "Сущности «Мир часов»",
        [
            ["№", "Сущность", "Что описывает"],
            ["1", "Категория", "Тип часов"],
            ["2", "Товар", "Модель часов"],
            ["3", "Размер", "Размер корпуса"],
            ["4", "Остаток", "Количество на складе"],
            ["5", "Пользователь", "Клиент или сотрудник"],
            ["6", "Роль", "Роль в системе"],
            ["7", "Заказ", "Заголовок заказа"],
            ["8", "Состав заказа", "Позиции заказа"],
        ],
        OUT / "screenshot_06_watches_entities.png",
    )
    draw_table(
        "Сущности «Книжный дом»",
        [
            ["№", "Сущность", "Что описывает"],
            ["1", "Жанр", "Раздел каталога"],
            ["2", "Книга", "Издание"],
            ["3", "Формат", "Переплёт"],
            ["4", "Остаток", "Экземпляры на складе"],
            ["5", "Пользователь", "Клиент или сотрудник"],
            ["6", "Роль", "Права"],
            ["7", "Заказ", "Заголовок заказа"],
            ["8", "Состав заказа", "Позиции"],
        ],
        OUT / "screenshot_06_bookshop_entities.png",
    )


if __name__ == "__main__":
    main()
