#include "ws2812.h"
#include <xs1.h>
#include <timer.h>

// ─────────────────────────────────────────────────────────────────
// Timing constants – assuming a 100 MHz reference clock (1 tick = 10 ns)
// On XU316 the timer reference clock is always 100 MHz.
// ─────────────────────────────────────────────────────────────────
#define T0H    40     //  400 ns – HIGH for '0'
#define T0L    85     //  850 ns – LOW  for '0'
#define T1H    80     //  800 ns – HIGH for '1'
#define T1L    45     //  450 ns – LOW  for '1'
#define TRESET 6000   //   60 µs – RESET pulse (minimum 50 µs)


// ─────────────────────────────────────────────────────────────────
// Send a single WS2812 bit.
//
// Parameters:
//   p    – 1-bit port connected to the LED data line
//   t    – timer (passed by reference for accuracy)
//   time – current start time (IN/OUT – updated after each bit)
//   bit  – 0 or 1
// ─────────────────────────────────────────────────────────────────
static inline void send_bit(out port p,
                             timer t,
                             unsigned &time,
                             unsigned bit)
{
    p <: 1;  // Drive line HIGH to start the bit

    if (bit) {
        // ── '1' bit: long HIGH, short LOW ──────────────────────
        t when timerafter(time + T1H) :> time;
        p <: 0;
        t when timerafter(time + T1L) :> time;
    } else {
        // ── '0' bit: short HIGH, long LOW ──────────────────────
        t when timerafter(time + T0H) :> time;
        p <: 0;
        t when timerafter(time + T0L) :> time;
    }
}


// ─────────────────────────────────────────────────────────────────
// Set a WS2812 LED to a 24-bit color value in GRB order.
//
// Parameters:
//   p     – 1-bit port connected to WS2812 DIN
//   color – 24-bit GRB value
// WS2812 expects color data in GRB order (not RGB):
//   red   = G:0x00 | R:0xFF | B:0x00
//   24-bit word: [G7..G0][R7..R0][B7..B0] = 0x00FF00
// ─────────────────────────────────────────────────────────────────
void ws2812_set_color(out port p, unsigned color)
{
    timer t;
    unsigned time;
    
    // Capture the current timer value as the starting point
    t :> time;

    // Send 24 bits, starting from MSB
    for (int i = 23; i >= 0; i--) {
        send_bit(p, t, time, (color >> i) & 1u);
    }
    
    // Send RESET pulse – hold line LOW for >50 µs
    p <: 0;
    t when timerafter(time + TRESET) :> void;
}