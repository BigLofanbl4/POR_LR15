#include <avr/io.h>
#include <util/delay.h>
#include "led.h"

int main(void) {
    DDRB |= _BV(PB7);
    UBRR0 = 103;
    UCSR0B = _BV(TXEN0);
    UCSR0C = _BV(UCSZ01) | _BV(UCSZ00);

    uint8_t state = 0;
    for (;;) {
        state = toggle_led(state);
        PORTB = state;
        while (!(UCSR0A & _BV(UDRE0))) {
        }
        UDR0 = (state & _BV(PB7)) ? '1' : '0';
        _delay_ms(500);
    }
}
