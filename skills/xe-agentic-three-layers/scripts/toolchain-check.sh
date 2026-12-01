#!/usr/bin/env bash
# xe-agentic-three-layers / v2.3.1 toolchain readiness check
# Read-only: checks binaries and versions. Does not install, network, or spend.
set -u

MODE=${1:-all}
FAILED=0

check_bin() {
  local bin="$1"
  if command -v "$bin" >/dev/null 2>&1; then
    local ver
    ver=$({ "$bin" --version 2>&1 || "$bin" version 2>&1 || true; } | tr '\n' ' ' | cut -c1-160)
    printf 'PASS %s :: %s\n' "$bin" "${ver:-available}"
  else
    printf 'BLOCKED %s :: missing\n' "$bin"
    FAILED=1
  fi
}

check_optional() {
  local bin="$1"
  if command -v "$bin" >/dev/null 2>&1; then
    printf 'PASS %s :: available\n' "$bin"
  else
    printf 'INFO %s :: optional, not installed\n' "$bin"
  fi
}

printf 'MODE=%s\n' "$MODE"
case "$MODE" in
  evm)
    check_bin forge; check_bin cast; check_bin anvil
    check_optional echidna; check_optional medusa
    if ! command -v echidna >/dev/null 2>&1 && ! command -v medusa >/dev/null 2>&1; then
      printf 'BLOCKED fuzz-backend :: need echidna or medusa\n'
      FAILED=1
    fi
    ;;
  solana)
    check_bin cargo; check_bin anchor
    check_optional cargo-build-sbf
    ;;
  all)
    check_bin forge; check_bin cast; check_bin anvil
    check_bin cargo; check_bin anchor
    check_optional echidna; check_optional medusa
    check_optional cargo-build-sbf
    ;;
  *)
    printf 'USAGE: toolchain-check.sh [evm|solana|all]\n'
    exit 2
    ;;
esac

if [ "$FAILED" -eq 0 ]; then
  printf 'RESULT=READY\n'
  exit 0
fi
printf 'RESULT=BLOCKED\n'
printf 'Catat di NOTES §Toolchain: Fase 2 BLOCKED. Jangan sebut ini metode, jangan pura-pura fuzz jalan.\n'
exit 1
