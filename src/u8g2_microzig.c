#include "u8g2_microzig.h"
#include "zh_font_min.h"

static u8g2_t u8g2;
static uint8_t is_ready;

void u8g2_microzig_init(void)
{
  uint8_t tile_buf_height;
  uint8_t *buf;

  if (is_ready != 0) return;

  u8g2_SetupDisplay(
      &u8g2,
      u8x8_d_ssd1306_128x64_noname,
      u8x8_cad_ssd13xx_fast_i2c,
      u8x8_byte_microzig_i2c,
      u8x8_gpio_and_delay_microzig);
  buf = u8g2_m_16_8_f(&tile_buf_height);
  u8g2_SetupBuffer(&u8g2, buf, tile_buf_height, u8g2_ll_hvline_vertical_top_lsb, U8G2_R0);

  u8g2_InitDisplay(&u8g2);
  u8g2_SetPowerSave(&u8g2, 0);
  u8g2_SetFont(&u8g2, u8g2_font_6x10_tr);
  is_ready = 1;
}

void u8g2_microzig_clear(void)
{
  u8g2_microzig_init();
  u8g2_ClearBuffer(&u8g2);
}

void u8g2_microzig_send(void)
{
  u8g2_SendBuffer(&u8g2);
}

void u8g2_microzig_set_draw_color(uint8_t color)
{
  u8g2_SetDrawColor(&u8g2, color);
}

void u8g2_microzig_draw_frame(uint8_t x, uint8_t y, uint8_t w, uint8_t h)
{
  u8g2_DrawFrame(&u8g2, x, y, w, h);
}

void u8g2_microzig_draw_box(uint8_t x, uint8_t y, uint8_t w, uint8_t h)
{
  u8g2_DrawBox(&u8g2, x, y, w, h);
}

void u8g2_microzig_draw_text(uint8_t x, uint8_t baseline_y, const char *text)
{
  uint8_t cursor = x;
  u8g2_microzig_init();

  while (*text != 0) {
    if (((uint8_t)*text & 0x80u) == 0u) {
      cursor = (uint8_t)(cursor + u8g2_DrawGlyph(&u8g2, cursor, baseline_y, (uint8_t)*text));
      text++;
    } else {
      uint8_t len;
      const zh_glyph_t *glyph = zh_font_min_find(text, &len);
      if (glyph != 0) {
        u8g2_DrawXBMP(&u8g2, cursor, (uint8_t)(baseline_y - 15u), glyph->width, glyph->height, glyph->bitmap);
        cursor = (uint8_t)(cursor + glyph->width + 1u);
      }
      text += len;
    }
  }
}

void u8g2_microzig_draw_u8(uint8_t x, uint8_t baseline_y, uint8_t value)
{
  char buf[4];
  uint8_t pos = 0;

  if (value >= 100) {
    buf[pos++] = (char)('0' + value / 100);
    value %= 100;
    buf[pos++] = (char)('0' + value / 10);
    buf[pos++] = (char)('0' + value % 10);
  } else if (value >= 10) {
    buf[pos++] = (char)('0' + value / 10);
    buf[pos++] = (char)('0' + value % 10);
  } else {
    buf[pos++] = (char)('0' + value);
  }

  buf[pos] = 0;
  u8g2_DrawStr(&u8g2, x, baseline_y, buf);
}
