#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 || ! $1 =~ ^[0-9]+$ ]]; then
    echo "Usage: $0 <day-number>" >&2
    exit 1
fi

BUILD_ROOT="/home/nielrenned/dev/6502"

# Zero-pad to two digits; 10# stops 08 and 09 being read as octal
DAY="$(printf 'day%02d' "$((10#$1))")"

python "$BUILD_ROOT/arduino6502/eeprom_sender.py" "build/$DAY.bin"