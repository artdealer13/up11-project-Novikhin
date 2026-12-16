"""Сводная таблица шести схем — пара 8."""

from pathlib import Path

from PIL import Image, ImageDraw, ImageFont

OUT = Path(__file__).resolve().parent.parent / "screenshots" / "para-08"
FONT = Path(r"C:\Windows\Fonts\segoeui.ttf")


def draw_table(title: str, rows: list[list[str]], path: Path) -> None:
    font = ImageFont.truetype(str(FONT), 15)
    header_font = ImageFont.truetype(str(FONT), 18)
    pad = 10
    col_w = [max(font.getlength(row[c]) for row in rows) + pad * 2 for c in range(len(rows[0]))]
    width = int(sum(col_w)) + 40
    row_h = 28
    height = 50 + row_h * len(rows) + 16
    image = Image.new("RGB", (width, height), "#f7f4ee")
    draw = ImageDraw.Draw(image)
    draw.text((20, 10), title, fill="#1f1f1f", font=header_font)
    y = 42
    for i, row in enumerate(rows):
        x = 20
        bg = "#e8e0d4" if i == 0 else "#ffffff"
        draw.rectangle([20, y, width - 20, y + row_h], fill=bg, outline="#c4b8a8")
        for w, cell in zip(col_w, row):
            draw.text((x + 6, y + 5), cell, fill="#1f1f1f", font=font)
            x += w
        y += row_h
    path.parent.mkdir(parents=True, exist_ok=True)
    image.save(path)
    print(path.name)


def main() -> None:
    OUT.mkdir(parents=True, exist_ok=True)
    draw_table(
        "Шесть схем: подходит только 3",
        [
            ["№", "Схема", "3НФ магазина"],
            ["1", "orders_full", "нет"],
            ["2", "users + products + orders", "нет"],
            ["3", "роли, склад, состав", "да"],
            ["4", "имя товара в позиции", "нет"],
            ["5", "products + orders", "нет"],
            ["6", "без ролей и склада", "нет"],
        ],
        OUT / "screenshot_08_summary.png",
    )
    draw_table(
        "Схема 3 — сущности",
        [
            ["Таблица", "Ключ"],
            ["roles", "role_id"],
            ["users", "user_id → role_id"],
            ["products", "product_id"],
            ["sizes", "size_id"],
            ["stock_items", "product_id, size_id"],
            ["orders", "order_id → user_id"],
            ["order_items", "order_id, product_id, size_id"],
        ],
        OUT / "screenshot_08_schema3.png",
    )


if __name__ == "__main__":
    main()
