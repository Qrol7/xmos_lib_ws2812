# lib_ws2812

A minimal XC library for controlling a single WS2812-compatible LED using an XMOS device.

## Overview

This library implements the WS2812 timing protocol for one LED. It uses a 100 MHz timer reference clock and generates the required bit timing for the WS2812 data line.

## Features

- Send a single 24-bit color value to one WS2812 LED
- Uses fixed timing constants for WS2812 "0" and "1" pulses
- Generates a reset pulse at the end of the frame

## API

Include the header and call the single function:

```c
#include "ws2812.h"

void ws2812_set_color(out port p, unsigned color);
```

### Parameters

- `p` — 1-bit port connected to the WS2812 `DIN` pin
- `color` — 24-bit color value in GRB order

## Color format

WS2812 data is sent in GRB order, not RGB. The 24-bit color layout is:

- bits 23..16 = Green
- bits 15..8  = Red
- bits 7..0   = Blue

Examples:

- Green  = `0xFF0000`
- Red    = `0x00FF00`
- Blue   = `0x0000FF`

## Notes

- This implementation assumes a 100 MHz timer reference clock.
- A reset pulse of at least 50 µs is generated after the pixel data.

## Files

- `lib_ws2812/api/ws2812.h` — public header file
- `lib_ws2812/src/ws2812.xc` — implementation
