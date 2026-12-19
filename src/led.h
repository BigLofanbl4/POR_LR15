#ifndef LED_H
#define LED_H
#include <stdint.h>

static inline uint8_t toggle_led(uint8_t port) {
    return port ^ (1u << 7);
}
#endif
