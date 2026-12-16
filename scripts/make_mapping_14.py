"""Пара 14: Excel заказчика и PNG сопоставления требований."""

from __future__ import annotations

from pathlib import Path

from openpyxl import Workbook
from PIL import Image, ImageDraw, ImageFont

ROOT = Path(__file__).resolve().parent.parent
FONT = Path(r"C:\Windows\Fonts\segoeui.ttf")
IMPORT = ROOT / "data" / "import"
SHOTS = ROOT / "screenshots" / "para-14"
HW_SHOTS = ROOT / "screenshots" / "homework-14"


def write_xlsx(path: Path, headers: list[str], rows: list[list[object]]) -> None:
    book = Workbook()
    sheet = book.active
    sheet.title = "import"
    sheet.append(headers)
    for row in rows:
        sheet.append(row)
    path.parent.mkdir(parents=True, exist_ok=True)
    book.save(path)
    print(path.relative_to(ROOT))


def watches_files() -> None:
    folder = IMPORT / "mir-chasov"
    write_xlsx(
        folder / "Products_import.xlsx",
        ["Категория", "Подкатегория", "Изображение", "Наименование", "Производство", "Описание", "Состав", "Цена"],
        [
            ["Наручные", "Механические", "watch_1.png", "Классика", "Восток", "Механика", "сталь", 15000],
            ["Наручные", "Кварцевые", "watch_2.png", "Спорт", "Casio", "Кварц", "пластик", 5000],
            ["Смарт-часы", "Гаджеты", "watch_3.png", "Техно", "Samsung", "AMOLED", "алюминий", 25000],
        ],
    )
    write_xlsx(folder / "Sizes_import.xlsx", ["Размер"], [[38], [39], [40]])
    write_xlsx(
        folder / "Stock_Items_import.xlsx",
        ["Наименование", "Производство", "Размер", "Количество"],
        [
            ["Классика", "Восток", 38, 5],
            ["Классика", "Восток", 39, 3],
            ["Классика", "Восток", 40, 7],
            ["Спорт", "Casio", 38, 10],
            ["Спорт", "Casio", 39, 0],
        ],
    )
    write_xlsx(
        folder / "Orders_import.xlsx",
        ["Номер заказа", "Дата", "ФИО", "Категория", "Наименование", "Производство", "Размер", "Количество", "Цена"],
        [
            [1, "2026-10-01", "Иванов Иван Иванович", "Наручные", "Классика", "Восток", 40, 1, 15000],
            [2, "2026-10-02", "Петрова Анна Сергеевна", "Наручные", "Спорт", "Casio", 38, 1, 5000],
        ],
    )
    write_xlsx(
        folder / "Users_import.xlsx",
        ["Фамилия", "Имя", "Отчество", "Логин", "Роль"],
        [
            ["Иванов", "Иван", "Иванович", "ivanov", "Клиент"],
            ["Петрова", "Анна", "Сергеевна", "petrova", "Клиент"],
            ["Сидоров", "Пётр", "Олегович", "admin", "Администратор"],
        ],
    )


def books_files() -> None:
    folder = IMPORT / "knizhny-dom"
    write_xlsx(
        folder / "Books_import.xlsx",
        ["Жанр", "Изображение", "Наименование", "Автор", "Описание", "Переплёт", "Цена"],
        [
            ["роман", "war_peace.png", "Война и мир", "Л. Толстой", "Эпопея", "твёрдый", 1500],
            ["роман", "master.png", "Мастер и Маргарита", "М. Булгаков", "Роман", "твёрдый", 1200.5],
            ["детская", "aibolit.png", "Айболит", "К. Чуковский", "Сказка", "подарочный", 400],
        ],
    )
    write_xlsx(folder / "Formats_import.xlsx", ["Формат"], [["твёрдый"], ["мягкий"], ["подарочный"]])
    write_xlsx(
        folder / "Stock_Items_import.xlsx",
        ["Наименование", "Автор", "Формат", "Количество"],
        [
            ["Война и мир", "Л. Толстой", "твёрдый", 10],
            ["Война и мир", "Л. Толстой", "мягкий", 5],
            ["Мастер и Маргарита", "М. Булгаков", "твёрдый", 8],
            ["Айболит", "К. Чуковский", "подарочный", 0],
        ],
    )
    write_xlsx(
        folder / "Orders_import.xlsx",
        ["Номер заказа", "Дата", "ФИО", "Жанр", "Наименование", "Автор", "Формат", "Количество", "Цена"],
        [
            [1, "2026-10-03", "Новихин Максим Сергеевич", "роман", "Война и мир", "Л. Толстой", "твёрдый", 1, 1500],
            [2, "2026-10-04", "Сидорова Анна Петровна", "детская", "Айболит", "К. Чуковский", "подарочный", 2, 400],
        ],
    )
    write_xlsx(
        folder / "Users_import.xlsx",
        ["Фамилия", "Имя", "Отчество", "Логин", "Роль"],
        [
            ["Новихин", "Максим", "Сергеевич", "novikhin", "Клиент"],
            ["Сидорова", "Анна", "Петровна", "sidorova", "Клиент"],
            ["Орлова", "Мария", "Игоревна", "manager", "Менеджер"],
        ],
    )


def draw_table(path: Path, title: str, rows: list[list[str]], col_w: list[int] | None = None) -> None:
    font = ImageFont.truetype(str(FONT), 15)
    title_font = ImageFont.truetype(str(FONT), 18)
    if col_w is None:
        col_w = []
        for col in range(len(rows[0])):
            col_w.append(int(max(font.getlength(row[col]) for row in rows) + 24))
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
        x = x0
        for w, cell in zip(col_w, row):
            draw.text((x + 8, top + 6), cell, fill="#1f1f1f", font=font)
            x += w
    path.parent.mkdir(parents=True, exist_ok=True)
    image.save(path)
    print(path.name)


def screenshots() -> None:
    SHOTS.mkdir(parents=True, exist_ok=True)
    HW_SHOTS.mkdir(parents=True, exist_ok=True)
    draw_table(
        SHOTS / "screenshot_14_files.png",
        "Файлы заказчика «Мир часов»",
        [
            ["№", "Файл", "Что внутри"],
            ["1", "Products_import.xlsx", "модели, цена, изображение"],
            ["2", "Sizes_import.xlsx", "размеры"],
            ["3", "Stock_Items_import.xlsx", "остатки модели+размер"],
            ["4", "Orders_import.xlsx", "заказы, дата, ФИО"],
            ["5", "Users_import.xlsx", "пользователи, роли"],
        ],
        [40, 260, 280],
    )
    draw_table(
        SHOTS / "screenshot_14_columns.png",
        "Колонки файлов",
        [
            ["Файл", "Колонки"],
            ["Products_import.xlsx", "Категория, Подкатегория, Изображение, Наименование, Производство, Описание, Состав, Цена"],
            ["Sizes_import.xlsx", "Размер"],
            ["Stock_Items_import.xlsx", "Наименование, Производство, Размер, Количество"],
            ["Orders_import.xlsx", "Номер заказа, Дата, ФИО, Категория, Наименование, Производство, Размер, Количество, Цена"],
            ["Users_import.xlsx", "Фамилия, Имя, Отчество, Логин, Роль"],
        ],
        [240, 780],
    )
    draw_table(
        SHOTS / "screenshot_14_mapping.png",
        "Сопоставление: А-1,2,3; Б-1; В-1,2,3; Г-4,5; Д-4,5",
        [
            ["Требование", "Что нужно", "Файлы"],
            ["А", "количество позиций модель+размер", "1, 2, 3"],
            ["Б", "изображение модели", "1"],
            ["В", "выбор доступного размера", "1, 2, 3"],
            ["Г", "список заказов: дата, ФИО", "4, 5"],
            ["Д", "управление заказами", "4, 5"],
        ],
        [130, 340, 120],
    )
    draw_table(
        SHOTS / "screenshot_14_books.png",
        "Книжный дом: те же номера файлов",
        [
            ["№", "Файл", "Аналог часов"],
            ["1", "Books_import.xlsx", "Products"],
            ["2", "Formats_import.xlsx", "Sizes"],
            ["3", "Stock_Items_import.xlsx", "Stock_Items"],
            ["4", "Orders_import.xlsx", "Orders"],
            ["5", "Users_import.xlsx", "Users"],
        ],
        [40, 260, 160],
    )
    draw_table(
        SHOTS / "screenshot_14_products.png",
        "Products_import.xlsx",
        [
            ["Категория", "Подкатегория", "Изображение", "Наименование", "Производство", "Цена"],
            ["Наручные", "Механические", "watch_1.png", "Классика", "Восток", "15000"],
            ["Наручные", "Кварцевые", "watch_2.png", "Спорт", "Casio", "5000"],
            ["Смарт-часы", "Гаджеты", "watch_3.png", "Техно", "Samsung", "25000"],
        ],
        [130, 150, 140, 150, 150, 90],
    )
    draw_table(
        HW_SHOTS / "screenshot_hw14_watches.png",
        "ДЗ. Мир часов",
        [
            ["Требование", "Файлы"],
            ["А количество позиций", "1, 2, 3"],
            ["Б изображение", "1"],
            ["В выбор размера", "1, 2, 3"],
            ["Г просмотр заказов", "4, 5"],
            ["Д управление заказами", "4, 5"],
        ],
        [280, 120],
    )
    draw_table(
        HW_SHOTS / "screenshot_hw14_books.png",
        "ДЗ. Книжный мир",
        [
            ["Требование", "Файлы"],
            ["А остаток книга+формат", "1, 2, 3"],
            ["Б обложка", "1"],
            ["В выбор формата", "1, 2, 3"],
            ["Г список заказов", "4, 5"],
            ["Д управление заказами", "4, 5"],
        ],
        [280, 120],
    )
    draw_table(
        HW_SHOTS / "screenshot_hw14_gadgets.png",
        "ДЗ. ТехноМир",
        [
            ["Требование", "Файлы"],
            ["А остаток гаджет+цвет", "1, 2, 3"],
            ["Б фото", "1"],
            ["В выбор цвета", "1, 2, 3"],
            ["Г список заказов", "4, 5"],
            ["Д управление заказами", "4, 5"],
        ],
        [280, 120],
    )


def main() -> None:
    watches_files()
    books_files()
    screenshots()


if __name__ == "__main__":
    main()
