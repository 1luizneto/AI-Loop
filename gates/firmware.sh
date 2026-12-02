#!/usr/bin/env bash
# Gate de firmware (C/C++ embarcado). Ajuste para o projeto: toolchain, pastas, testes.
# Regra: sai com código != 0 se qualquer verificação falhar.
set -euo pipefail

SRC_DIRS=${SRC_DIRS:-"Core/Src src"}          # pastas com código próprio (não inclua HAL/CMSIS gerados)
BUILD_DIR=${BUILD_DIR:-build}
TOOLCHAIN=${TOOLCHAIN:-cmake/gcc-arm-none-eabi.cmake}

echo "== build (warnings viram erro) =="
if [ -f CMakeLists.txt ]; then
  TC_ARG=""
  [ -f "$TOOLCHAIN" ] && TC_ARG="-DCMAKE_TOOLCHAIN_FILE=$TOOLCHAIN"
  cmake -S . -B "$BUILD_DIR" $TC_ARG -DCMAKE_C_FLAGS="-Wall -Wextra -Werror" >/dev/null
  cmake --build "$BUILD_DIR" -j
elif [ -f Makefile ]; then
  make -j CFLAGS_EXTRA="-Wall -Wextra -Werror"
else
  echo "nenhum CMakeLists.txt/Makefile — ajuste o gate"; exit 1
fi

echo "== testes no host =="
if [ -f project.yml ]; then
  ceedling test:all                            # Unity/CMock via Ceedling
elif [ -d test ] && [ -f test/CMakeLists.txt ]; then
  cmake -S test -B build-test >/dev/null && cmake --build build-test -j && ctest --test-dir build-test --output-on-failure
else
  echo "(sem testes no host configurados)"
fi

echo "== análise estática =="
EXISTING=""
for d in $SRC_DIRS; do [ -d "$d" ] && EXISTING="$EXISTING $d"; done
if command -v cppcheck >/dev/null && [ -n "$EXISTING" ]; then
  cppcheck --enable=warning,style,performance,portability --error-exitcode=1 \
           --inline-suppr --suppress=missingIncludeSystem -q $EXISTING
else
  echo "(cppcheck ausente ou sem pastas de código — pulando)"
fi

echo "GATE OK"
