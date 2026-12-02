#!/usr/bin/env bash
# Gate React/TypeScript. Ajuste para o projeto.
set -euo pipefail

echo "== lint =="
npm run lint --if-present

echo "== tipos =="
if [ -f tsconfig.json ]; then npx tsc --noEmit; fi

echo "== testes =="
CI=true npm test --if-present

echo "== build =="
npm run build --if-present

echo "GATE OK"
