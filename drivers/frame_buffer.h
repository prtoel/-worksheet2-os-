#ifndef FRAME_BUFFER_H
#define FRAME_BUFFER_H

#include <stdint.h>

void fb_clear(void);
void fb_write_str(const char* s);

#endif
