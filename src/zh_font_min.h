#ifndef ZH_FONT_MIN_H
#define ZH_FONT_MIN_H

#include <stdint.h>

typedef struct {
  const char *utf8;
  const uint8_t *bitmap;
  uint8_t width;
  uint8_t height;
} zh_glyph_t;

const zh_glyph_t *zh_font_min_find(const char *text, uint8_t *len);

#endif
