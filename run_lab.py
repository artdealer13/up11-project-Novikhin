"""Запуск SQL пары 2 через psql. Пароль берётся из переменной PGPASSWORD."""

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
    if completed.returncode != 0:
        raise RuntimeError(
            f"{sql_file.name} (БД {database}) завершился с ошибкой:\n"
            f"{completed.stderr or completed.stdout}"
        )
    return output


def main() -> None:
    psql = find_psql()
    RESULTS_DIR.mkdir(exist_ok=True)
    steps = [
        ("postgres", SQL_DIR / "01_basics.sql"),
        ("test_db", SQL_DIR / "02_students.sql"),
        ("postgres", SQL_DIR / "06_cleanup_test.sql"),
        ("postgres", SQL_DIR / "03_shop.sql"),
        ("shop_db", SQL_DIR / "03_shop_tables.sql"),
        ("postgres", SQL_DIR / "04_library.sql"),
        ("library_db", SQL_DIR / "04_library_tables.sql"),
        ("postgres", SQL_DIR / "05_company.sql"),
        ("company_db", SQL_DIR / "05_company_tables.sql"),
    ]
    print(f"psql: {psql}")
    print(f"подключение: {USER}@{HOST}:{PORT}, пароль из тетради")
    chunks = []
    for database, sql_file in steps:
        print(f"— {sql_file.name} → {database}")
        text = run_sql(psql, database, sql_file)
        chunks.append(f"===== {sql_file.name} ({database}) =====\n{text}")
        print(text.rstrip())
    report = "\n".join(chunks)
    out_path = RESULTS_DIR / "pair02_output.txt"
    out_path.write_text(report, encoding="utf-8")
    print(f"Отчёт: {out_path}")


if __name__ == "__main__":
    try:
        main()
    except Exception as error:
        print(f"Ошибка: {error}", file=sys.stderr)
        raise SystemExit(1)
