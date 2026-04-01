#ifndef WS2812_H
#define WS2812_H

#include <xs1.h>

// Set a single WS2812 LED to the specified 24-bit color value.
void ws2812_set_color(out port p, unsigned color);

#endif