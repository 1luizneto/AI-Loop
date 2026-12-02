#!/usr/bin/env bash
# Gate Django/Python. Ajuste para o projeto.
set -euo pipefail

echo "== lint e formatação =="
ruff check .
ruff format --check .

echo "== checagem do Django =="
if [ -f manage.py ]; then python manage.py check; fi

echo "== tipos (opcional) =="
if command -v mypy >/dev/null && [ -f mypy.ini -o -f pyproject.toml ]; then mypy . || exit 1; fi

echo "== testes =="
pytest -q

echo "GATE OK"
