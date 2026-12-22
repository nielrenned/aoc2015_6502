#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 || ! $1 =~ ^[0-9]+$ ]]; then
    echo "Usage: $0 <day-number>" >&2
    exit 1
fi

SRC_ROOT="/home/nielrenned/dev/6502/src"

# Zero-pad to two digits; 10# stops 08 and 09 being read as octal
DAY="$(printf 'day%02d' "$((10#$1))")"

mkdir -p build

FLAGS=(
    -Fbin               # output a raw binary, with no header
    -dotdir             # directives must start with a dot (.org, .macro, .byte)
    -wdc02              # enable the WDC 65C02 instruction set
    -ignore-mult-inc    # include each file only once
    -Ilib               # search lib/ for includes
)

vasm6502_oldstyle \
  "${FLAGS[@]}" \
  -L "build/$DAY.sym" \
  -o "build/$DAY.bin" \
  "solutions/$DAY.s"