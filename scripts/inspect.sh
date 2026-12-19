#!/usr/bin/env bash
set -euo pipefail
cd build
file firmware.bin firmware.elf
avr-objdump -f firmware.elf
avr-size firmware.elf | tee size.txt
read -r text data bss rest < <(tail -1 size.txt)
bytes=$(wc -c < firmware.bin)
echo "text=$text data=$data bss=$bss bin_bytes=$bytes"
test "$bytes" -gt 0
test "$((text + data))" -le 253952
test "$((data + bss))" -le 8192
avr-objcopy -I ihex -O binary firmware.hex from-hex.bin
cmp firmware.bin from-hex.bin
rm from-hex.bin
echo "PASS: BIN and HEX match"
