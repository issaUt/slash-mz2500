#ifndef SLASH_DISK_H
#define SLASH_DISK_H
#include "mzd88.h"
uint8_t *source_ptr(void);
uint8_t *file_ptr(void);
char *path_ptr(void);
void begin_disk(int is_boot,int year,int month,int day,int hour,int minute);
void add_item(int mode,int length,int load,int exec);
uint8_t *finish_disk(void);
#endif
