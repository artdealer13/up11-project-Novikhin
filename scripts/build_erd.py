"""ER-диаграммы пары 9: drawio XML, PNG и PDF."""

from __future__ import annotations

import html
from pathlib import Path

from PIL import Image, ImageDraw, ImageFont

ROOT = Path(__file__).resolve().parent.parent
DOCS = ROOT / "docs"
SHOTS = ROOT / "screenshots" / "para-09"
FONT = Path(r"C:\Windows\Fonts\segoeui.ttf")

WATCHES = {
    "title": "Мир часов",
    "boxes": {
        "roles": (40, 40, ["PK role_id", "name"]),
        "categories": (340, 40, ["PK category_id", "name"]),
        "sizes": (640, 40, ["PK size_id", "value"]),
        "users": (40, 220, ["PK user_id", "last_name", "first_name", "login", "FK role_id"]),
        "products": (340, 220, ["PK product_id", "name", "price", "image_path", "FK category_id"]),
        "stock_items": (640, 220, ["PK stock_item_id", "FK product_id", "FK size_id", "quantity"]),
        "orders": (40, 460, ["PK order_id", "order_date", "FK user_id"]),
        "order_items": (340, 460, ["PK order_item_id", "FK order_id", "FK product_id", "FK size_id", "quantity", "price"]),
    },
    "edges": [
        ("roles", "users", "1:N"),
        ("categories", "products", "1:N"),
        ("products", "stock_items", "1:N"),
        ("sizes", "stock_items", "1:N"),
        ("users", "orders", "1:N"),
        ("orders", "order_items", "1:N"),
        ("products", "order_items", "1:N"),
    ],
}

BOOKS = {
    "title": "Книжный дом",
    "boxes": {
        "roles": (40, 40, ["PK role_id", "name"]),
        "genres": (340, 40, ["PK genre_id", "name"]),
        "formats": (640, 40, ["PK format_id", "name"]),
        "users": (40, 220, ["PK user_id", "last_name", "first_name", "login", "FK role_id"]),
        "books": (340, 220, ["PK book_id", "title", "author", "price", "FK genre_id"]),
        "stock": (640, 220, ["PK stock_id", "FK book_id", "FK format_id", "quantity"]),
        "orders": (40, 460, ["PK order_id", "order_date", "FK user_id"]),
        "order_items": (340, 460, ["PK order_item_id", "FK order_id", "FK book_id", "FK format_id", "quantity", "price"]),
    },
    "edges": [
        ("roles", "users", "1:N"),
        ("genres", "books", "1:N"),
        ("books", "stock", "1:N"),
        ("formats", "stock", "1:N"),
        ("users", "orders", "1:N"),
        ("orders", "order_items", "1:N"),
        ("books", "order_items", "1:N"),
    ],
}

LEVEL1 = {
    "title": "Уровень 1",
    "boxes": {
        "categories": (40, 40, ["PK category_id", "name"]),
        "products": (320, 40, ["PK product_id", "name", "price", "FK category_id"]),
    },
    "edges": [("categories", "products", "1:N")],
}

LEVEL2 = {
    "title": "Уровень 2",
    "boxes": {
        "roles": (40, 40, ["PK role_id", "name"]),
        "users": (40, 180, ["PK user_id", "name", "login", "FK role_id"]),
        "products": (320, 40, ["PK product_id", "name", "price"]),
        "orders": (40, 360, ["PK order_id", "order_date", "FK user_id"]),
        "order_items": (320, 200, ["PK order_item_id", "FK order_id", "FK product_id", "quantity", "price"]),
    },
    "edges": [
        ("roles", "users", "1:N"),
        ("users", "orders", "1:N"),
        ("orders", "order_items", "1:N"),
        ("products", "order_items", "1:N"),
    ],
}

LIBRARY = {
    "title": "Библиотека колледжа",
    "boxes": {
        "books": (40, 40, ["PK book_id", "title", "author", "year"]),
        "copies": (340, 40, ["PK copy_id", "inventory_no", "status", "FK book_id"]),
        "readers": (40, 280, ["PK reader_id", "last_name", "first_name", "group_name"]),
        "loans": (340, 260, ["PK loan_id", "FK copy_id", "FK reader_id", "FK staff_id", "loan_date", "due_date"]),
        "staff": (640, 280, ["PK staff_id", "name", "login"]),
    },
    "edges": [
        ("books", "copies", "1:N"),
        ("copies", "loans", "1:N"),
        ("readers", "loans", "1:N"),
        ("staff", "loans", "1:N"),
    ],
}

BOX_W = 220


def box_h(fields: list[str]) -> int:
    return 36 + 18 * len(fields) + 12


def center(name: str, boxes: dict) -> tuple[int, int]:
    x, y, fields = boxes[name]
    return x + BOX_W // 2, y + box_h(fields) // 2


def draw_png(model: dict, path: Path, size: tuple[int, int] = (800, 640)) -> None:
    font = ImageFont.truetype(str(FONT), 14)
    title_font = ImageFont.truetype(str(FONT), 20)
    bold = ImageFont.truetype(str(FONT), 15)
    image = Image.new("RGB", size, "#f7f4ee")
    draw = ImageDraw.Draw(image)
    draw.text((20, 10), model["title"], fill="#1f1f1f", font=title_font)
    boxes = model["boxes"]
    for src, dst, label in model["edges"]:
        x1, y1 = center(src, boxes)
        x2, y2 = center(dst, boxes)
        draw.line((x1, y1, x2, y2), fill="#8a7a66", width=2)
        mx, my = (x1 + x2) // 2, (y1 + y2) // 2
        draw.text((mx + 4, my - 14), label, fill="#5c4a32", font=font)
    for name, (x, y, fields) in boxes.items():
        h = box_h(fields)
        draw.rounded_rectangle([x, y, x + BOX_W, y + h], radius=6, fill="#fff8e8", outline="#5c4a32", width=2)
        draw.rectangle([x, y, x + BOX_W, y + 28], fill="#e8dcc8")
        tw = bold.getlength(name)
        draw.text((x + (BOX_W - tw) / 2, y + 5), name, fill="#1f1f1f", font=bold)
        fy = y + 34
        for field in fields:
            color = "#0b6e4f" if field.startswith("PK") else ("#1d4e89" if field.startswith("FK") else "#1f1f1f")
            draw.text((x + 10, fy), field, fill=color, font=font)
            fy += 18
    path.parent.mkdir(parents=True, exist_ok=True)
    image.save(path)
    print(path.name)


def drawio_box(cell_id: str, name: str, x: int, y: int, fields: list[str]) -> str:
    h = box_h(fields)
    inner = f"<b>{name}</b><hr>" + "".join(f"{field}<br>" for field in fields)
    value = html.escape(inner, quote=True)
    return (
        f'<mxCell id="{cell_id}" value="{value}" '
        'style="rounded=0;whiteSpace=wrap;html=1;align=left;verticalAlign=top;'
        'spacingLeft=8;spacingTop=4;fillColor=#fff2cc;strokeColor=#d6b656;fontSize=12;" '
        f'vertex="1" parent="1"><mxGeometry x="{x}" y="{y}" width="{BOX_W}" height="{h}" as="geometry"/>'
        "</mxCell>"
    )


def edge_ports(src: str, dst: str, boxes: dict) -> tuple[float, float, float, float]:
    sx, sy, sf = boxes[src]
    dx, dy, df = boxes[dst]
    src_cx, src_cy = sx + BOX_W / 2, sy + box_h(sf) / 2
    dst_cx, dst_cy = dx + BOX_W / 2, dy + box_h(df) / 2
    if abs(src_cx - dst_cx) >= abs(src_cy - dst_cy):
        if src_cx < dst_cx:
            return 1, 0.5, 0, 0.5
        return 0, 0.5, 1, 0.5
    if src_cy < dst_cy:
        return 0.5, 1, 0.5, 0
    return 0.5, 0, 0.5, 1


def drawio_edge(edge_id: str, src: str, dst: str, label: str, boxes: dict) -> str:
    # src = сторона «один», dst = сторона «многие».
    # Draw.io стабильнее рисует стрелки слева направо, поэтому RTL-ребро разворачиваем.
    sx, sy, sf = boxes[src]
    dx, dy, df = boxes[dst]
    src_cx, src_cy = sx + BOX_W / 2, sy + box_h(sf) / 2
    dst_cx, dst_cy = dx + BOX_W / 2, dy + box_h(df) / 2
    start, end, source, target = "ERone", "ERmany", src, dst
    if abs(src_cx - dst_cx) >= abs(src_cy - dst_cy) and sx > dx:
        start, end, source, target = "ERmany", "ERone", dst, src
    exit_x, exit_y, entry_x, entry_y = edge_ports(source, target, boxes)
    return (
        f'<mxCell id="{edge_id}" value="{html.escape(label)}" '
        f'style="endArrow={end};startArrow={start};html=1;rounded=0;'
        f'labelBackgroundColor=#ffffff;'
        f'exitX={exit_x};exitY={exit_y};entryX={entry_x};entryY={entry_y};" '
        f'edge="1" parent="1" source="{source}" target="{target}">'
        '<mxGeometry relative="1" as="geometry"/></mxCell>'
    )


def write_drawio(model: dict, path: Path) -> None:
    cells = ['<mxCell id="0"/>', '<mxCell id="1" parent="0"/>']
    for name, (x, y, fields) in model["boxes"].items():
        cells.append(drawio_box(name, name, x, y, fields))
    for i, (src, dst, label) in enumerate(model["edges"], start=1):
        cells.append(drawio_edge(f"e{i}", src, dst, label, model["boxes"]))
    body = "\n        ".join(cells)
    xml = f"""<mxfile host="app.diagrams.net" type="device">
  <diagram id="erd" name="{html.escape(model['title'])}">
    <mxGraphModel dx="1100" dy="700" grid="1" gridSize="10" guides="1" tooltips="1" connect="1" arrows="1" fold="1" page="1" pageScale="1" pageWidth="1169" pageHeight="827">
      <root>
        {body}
      </root>
    </mxGraphModel>
  </diagram>
</mxfile>
"""
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(xml, encoding="utf-8")
    print(path.name)


def pngs_to_pdf(pngs: list[Path], pdf_path: Path) -> None:
    pages = [Image.open(p).convert("RGB") for p in pngs]
    pages[0].save(pdf_path, save_all=True, append_images=pages[1:])
    print(pdf_path.name)


def main() -> None:
    DOCS.mkdir(exist_ok=True)
    SHOTS.mkdir(parents=True, exist_ok=True)
    write_drawio(WATCHES, DOCS / "ERD_mir_chasov.drawio")
    write_drawio(BOOKS, DOCS / "ERD_knizhny_dom.drawio")
    write_drawio(LIBRARY, DOCS / "ERD_library.drawio")
    write_drawio(LEVEL1, DOCS / "ERD_level1.drawio")
    write_drawio(LEVEL2, DOCS / "ERD_level2.drawio")
    pairs = [
        (WATCHES, SHOTS / "screenshot_09_watches.png", (920, 720)),
        (BOOKS, SHOTS / "screenshot_09_books.png", (920, 720)),
        (LEVEL1, SHOTS / "screenshot_09_level1.png", (640, 280)),
        (LEVEL2, SHOTS / "screenshot_09_level2.png", (640, 560)),
        (LIBRARY, SHOTS / "screenshot_09_library.png", (920, 480)),
    ]
    for model, png, size in pairs:
        draw_png(model, png, size)


if __name__ == "__main__":
    main()
