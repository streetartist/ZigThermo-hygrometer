#ifndef U8G2_MICROZIG_H
#define U8G2_MICROZIG_H

#include <stdint.h>
#include "u8g2.h"

uint8_t u8x8_byte_microzig_i2c(u8x8_t *u8x8, uint8_t msg, uint8_t arg_int, void *arg_ptr);
uint8_t u8x8_gpio_and_delay_microzig(u8x8_t *u8x8, uint8_t msg, uint8_t arg_int, void *arg_ptr);

void u8g2_microzig_init(void);
void u8g2_microzig_clear(void);
void u8g2_microzig_send(void);
void u8g2_microzig_set_draw_color(uint8_t color);
void u8g2_microzig_draw_frame(uint8_t x, uint8_t y, uint8_t w, uint8_t h);
void u8g2_microzig_draw_box(uint8_t x, uint8_t y, uint8_t w, uint8_t h);
void u8g2_microzig_draw_text(uint8_t x, uint8_t baseline_y, const char *text);
void u8g2_microzig_draw_u8(uint8_t x, uint8_t baseline_y, uint8_t value);

#endif
