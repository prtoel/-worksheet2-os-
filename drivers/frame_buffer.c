#include "frame_buffer.h"

static volatile uint16_t* const FB = (uint16_t*)0xB8000;
static unsigned int cursor = 0;
static const uint8_t ATTR = 0x0F;  // white on black

void fb_clear(void) {
    for (int i = 0; i < 80 * 25; i++) {
        FB[i] = ((uint16_t)ATTR << 8) | ' ';
    }
    cursor = 0;
}

void fb_write_str(const char* s) {
    while (*s) {
        FB[cursor++] = ((uint16_t)ATTR << 8) | (uint8_t)(*s++);
    }
}
