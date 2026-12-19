#include <assert.h>
#include <stdio.h>
#include "led.h"

int main(void) {
    for (unsigned i = 0; i < 256; ++i) {
        uint8_t result = toggle_led(i);
        assert((result & 127) == (i & 127));
        assert((result >> 7) != (i >> 7));
        assert(toggle_led(result) == i);
    }
    puts("PASS: 256 port values");
    return 0;
}
