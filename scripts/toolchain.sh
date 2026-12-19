#!/usr/bin/env bash
set -euo pipefail
version=7.3.0-atmel3.6.1-arduino7
archive=avr-gcc-$version-x86_64-pc-linux-gnu.tar.bz2
checksum=bd8c37f6952a2130ac9ee32c53f6a660feb79bee8353c8e289eb60fdcefed91e
file="$RUNNER_TEMP/avr.tar.bz2"
curl -fsSL --retry 3 "https://downloads.arduino.cc/tools/$archive" -o "$file"
echo "$checksum  $file" | sha256sum -c -
mkdir -p .tools
tar -xjf "$file" --strip-components=1 -C .tools
test -x .tools/bin/avr-gcc
