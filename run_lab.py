"""Запуск SQL лабораторных через psql. Пароль берётся из PGPASSWORD.

Примеры:
    python run_lab.py
    python run_lab.py 2
    python run_lab.py 3
"""

from __future__ import annotations

import os
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent
SQL_DIR = ROOT / "sql"
RESULTS_DIR = ROOT / "results"

HOST = "localhost"
PORT = "5432"
USER = "postgres"
PASSWORD = "123"

PSQL_CANDIDATES = [
    Path(r"C:\Program Files\PostgreSQL\16\bin\psql.exe"),
    Path(r"C:\Program Files\PostgreSQL\17\bin\psql.exe"),
    Path(r"C:\Program Files\PostgreSQL\18\bin\psql.exe"),
]


def find_psql() -> Path:
    for path in PSQL_CANDIDATES:
        if path.exists():
            return path
    found = shutil_which("psql")
    if found:
        return Path(found)
    raise FileNotFoundError("psql не найден. Установите PostgreSQL 16 и Command Line Tools.")


def shutil_which(name: str) -> str | None:
    from shutil import which
    return which(name)


def resolve_sql(filename: str) -> Path:
    """Файл из sql/ или путь от корня проекта (src/db/...)."""
    rooted = ROOT / filename
    if rooted.exists():
        return rooted
    return SQL_DIR / filename


def run_sql(psql: Path, database: str, sql_file: Path) -> str:
    env = os.environ.copy()
    env["PGPASSWORD"] = PASSWORD
    env["PGCLIENTENCODING"] = "UTF8"
    command = [
        str(psql),
        "-h", HOST,
        "-p", PORT,
        "-U", USER,
        "-d", database,
        "-v", "ON_ERROR_STOP=1",
        "-f", str(sql_file),
    ]
    completed = subprocess.run(
        command,
        env=env,
        capture_output=True,
        text=True,
        encoding="utf-8",
        errors="replace",
    )
    output = completed.stdout
    if completed.stderr:
        output = (output + completed.stderr).strip() + "\n"
    if completed.returncode != 0:
        raise RuntimeError(
            f"{sql_file.name} (БД {database}) завершился с ошибкой:\n"
            f"{completed.stderr or completed.stdout}"
        )
    return output


PAIRS = {
    "2": {
        "report": "pair02_output.txt",
        "steps": [
            ("postgres", "01_basics.sql"),
            ("test_db", "02_students.sql"),
            ("postgres", "06_cleanup_test.sql"),
            ("postgres", "03_shop.sql"),
            ("shop_db", "03_shop_tables.sql"),
            ("postgres", "04_library.sql"),
            ("library_db", "04_library_tables.sql"),
            ("postgres", "05_company.sql"),
            ("company_db", "05_company_tables.sql"),
        ],
    },
    "3": {
        "report": "pair03_output.txt",
        "steps": [
            ("postgres", "pair03_01_create_db.sql"),
            ("practice_db", "pair03_02_schema.sql"),
            ("practice_db", "pair03_03_queries.sql"),
            ("practice_db", "pair03_04_homework.sql"),
        ],
    },
    "4": {
        "report": "pair04_output.txt",
        "steps": [
            ("postgres", "pair04_01_create_db.sql"),
            ("constraints_db", "pair04_02_constraints.sql"),
            ("constraints_db", "pair04_03_independent.sql"),
            ("constraints_db", "pair04_04_levels.sql"),
            ("constraints_db", "pair04_05_library.sql"),
        ],
    },
    "5": {
        "report": "pair05_output.txt",
        "steps": [
            ("postgres", "src/db/04_create_db.sql"),
            ("types_db", "src/db/04_data_types.sql"),
        ],
    },
    "6": {
        "report": "pair06_output.txt",
        "steps": [
            ("postgres", "src/db/05_create_db.sql"),
            ("domain_db", "src/db/05_domain.sql"),
        ],
    },
    "7": {
        "report": "pair07_output.txt",
        "steps": [
            ("postgres", "src/db/06_create_db.sql"),
            ("normalization_db", "src/db/06_normalization.sql"),
        ],
    },
    "8": {
        "report": "pair08_output.txt",
        "steps": [
            ("postgres", "src/db/07_create_db.sql"),
            ("analysis_db", "src/db/07_schemas.sql"),
        ],
    },
    "11": {
        "report": "pair11_output.txt",
        "steps": [
            ("postgres", "src/db/08_create_db.sql"),
            ("dictionaries_db", "src/db/08_dictionaries.sql"),
        ],
    },
    "12": {
        "report": "pair12_output.txt",
        "steps": [
            ("postgres", "src/db/09_create_db.sql"),
            ("products_db", "src/db/09_products.sql"),
        ],
    },
    "13": {
        "report": "pair13_output.txt",
        "steps": [
            ("postgres", "src/db/10_create_db.sql"),
            ("stock_db", "src/db/10_stock_items.sql"),
            ("stock_db", "src/db/homework_13.sql"),
        ],
    },
    "15": {
        "report": "pair15_output.txt",
        "steps": [
            ("postgres", "src/db/12_create_db.sql"),
            ("orders_db", "src/db/12_users_orders.sql"),
            ("orders_db", "src/db/homework_15.sql"),
        ],
    },
}


def main() -> None:
    pair_id = sys.argv[1] if len(sys.argv) > 1 else "15"
    if pair_id not in PAIRS:
        known = ", ".join(sorted(PAIRS))
        raise SystemExit(f"Нет пары {pair_id}. Доступны: {known}")
    pair = PAIRS[pair_id]
    psql = find_psql()
    RESULTS_DIR.mkdir(exist_ok=True)
    print(f"psql: {psql}")
    print(f"пара {pair_id}, {USER}@{HOST}:{PORT}")
    chunks = []
    for database, filename in pair["steps"]:
        sql_file = resolve_sql(filename)
        print(f"— {sql_file.name} → {database}")
        text = run_sql(psql, database, sql_file)
        chunks.append(f"===== {sql_file.name} ({database}) =====\n{text}")
        print(text.rstrip())
    report = "\n".join(chunks)
    out_path = RESULTS_DIR / pair["report"]
    out_path.write_text(report, encoding="utf-8")
    print(f"Отчёт: {out_path}")


if __name__ == "__main__":
    try:
        main()
    except Exception as error:
        print(f"Ошибка: {error}", file=sys.stderr)
        raise SystemExit(1)
