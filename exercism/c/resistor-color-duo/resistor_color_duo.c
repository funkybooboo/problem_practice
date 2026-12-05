#include "resistor_color_duo.h"

static uint16_t biggest_place(uint16_t size) {
    uint32_t p = 1;
    while (--size) {
        p *= 10;
    }
    return p;
}

uint16_t color_code(resistor_band_t resistor_bands[]) {
    return color_code_with_size(resistor_bands, 2);
}

uint16_t color_code_with_size(resistor_band_t resistor_bands[], uint16_t size) {
    uint16_t cc = 0;
    uint16_t p = biggest_place(size);

    for (uint16_t i = 0; i < size; i++) {
        resistor_band_t resistor_band = resistor_bands[i];
        uint16_t rb = (uint16_t) resistor_band;
        cc += rb * p;
        p /= 10;
    }

    return cc;
}



