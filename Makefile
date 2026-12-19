MCU = atmega2560
CC = avr-gcc
CFLAGS = -mmcu=$(MCU) -DF_CPU=16000000UL -Os -Wall -Wextra -Werror
LDFLAGS = -Wl,-Map=build/firmware.map
OUT = build/firmware

.PHONY: all test
all: $(OUT).bin $(OUT).hex

build:
	mkdir -p build

$(OUT).elf: src/main.c src/led.h Makefile | build
	$(CC) $(CFLAGS) $< $(LDFLAGS) -o $@

$(OUT).bin: $(OUT).elf
	avr-objcopy -O binary -R .eeprom $< $@

$(OUT).hex: $(OUT).elf
	avr-objcopy -O ihex -R .eeprom $< $@

test: | build
	cc -std=c11 -Wall -Wextra -Werror -Isrc tests/test_led.c -o build/test_led
	./build/test_led
