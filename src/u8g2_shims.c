#include <stddef.h>

void *memset(void *dest, int value, size_t count)
{
  unsigned char *d = (unsigned char *)dest;
  while (count-- != 0) {
    *d++ = (unsigned char)value;
  }
  return dest;
}

void *memcpy(void *dest, const void *src, size_t count)
{
  unsigned char *d = (unsigned char *)dest;
  const unsigned char *s = (const unsigned char *)src;
  while (count-- != 0) {
    *d++ = *s++;
  }
  return dest;
}

void *memmove(void *dest, const void *src, size_t count)
{
  unsigned char *d = (unsigned char *)dest;
  const unsigned char *s = (const unsigned char *)src;

  if (d == s || count == 0) {
    return dest;
  }

  if (d < s) {
    while (count-- != 0) {
      *d++ = *s++;
    }
  } else {
    d += count;
    s += count;
    while (count-- != 0) {
      *--d = *--s;
    }
  }

  return dest;
}

int memcmp(const void *left, const void *right, size_t count)
{
  const unsigned char *l = (const unsigned char *)left;
  const unsigned char *r = (const unsigned char *)right;
  while (count-- != 0) {
    if (*l != *r) {
      return (int)*l - (int)*r;
    }
    l++;
    r++;
  }
  return 0;
}
