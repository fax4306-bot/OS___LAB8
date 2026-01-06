#ifndef __KERN_FS_SFS_BITMAP_H__
#define __KERN_FS_SFS_BITMAP_H__

#include <defs.h>


/*
 * 固定大小的位数组。（用于存储管理。）
 *
 * 函数：
 *     bitmap_create  - 分配一个新的 bitmap 对象。
 *                      出错时返回 NULL。
 *     bitmap_getdata - 返回原始位数据的指针（用于 I/O）。
 *     bitmap_alloc   - 查找一个为 0 的位，将其置 1，并返回其索引。
 *     bitmap_mark    - 根据索引将一个为 0 的位设为 1。
 *     bitmap_unmark  - 根据索引将一个为 1 的位清零。
 *     bitmap_isset   - 返回指定的位是否被设置。
 *     bitmap_destroy - 销毁 bitmap。
 */


struct bitmap;

struct bitmap *bitmap_create(uint32_t nbits);                     // 分配一个新的 bitmap 对象
int bitmap_alloc(struct bitmap *bitmap, uint32_t *index_store);   // 查找一个为 0 的位，将其置 1，并返回其索引
bool bitmap_test(struct bitmap *bitmap, uint32_t index);          // 返回指定的位是否被设置
void bitmap_free(struct bitmap *bitmap, uint32_t index);          // 根据索引，将对应的位设为 1
void bitmap_destroy(struct bitmap *bitmap);                       // 释放 bitmap 占用的内存
void *bitmap_getdata(struct bitmap *bitmap, size_t *len_store);   // 返回原始位数据的指针（用于 I/O）

#endif /* !__KERN_FS_SFS_BITMAP_H__ */
