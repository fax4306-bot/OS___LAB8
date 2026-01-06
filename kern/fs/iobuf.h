#ifndef __KERN_FS_IOBUF_H__
#define __KERN_FS_IOBUF_H__

#include <defs.h>

/*
 * iobuf 是一个用于记录缓冲区读/写状态的结构
 */
struct iobuf {
    void *io_base;     // 缓冲区的起始地址（用于读/写）
    off_t io_offset;   // 当前在缓冲区中的读/写位置，会随着已传输的数据量而递增
    size_t io_len;     // 缓冲区的总长度（用于读/写）
    size_t io_resid;   // 当前仍需读/写的剩余长度，会随着已传输的数据量而递减
};

#define iobuf_used(iob)                         ((size_t)((iob)->io_len - (iob)->io_resid))

struct iobuf *iobuf_init(struct iobuf *iob, void *base, size_t len, off_t offset);
int iobuf_move(struct iobuf *iob, void *data, size_t len, bool m2b, size_t *copiedp);
int iobuf_move_zeros(struct iobuf *iob, size_t len, size_t *copiedp);
void iobuf_skip(struct iobuf *iob, size_t n);

#endif /* !__KERN_FS_IOBUF_H__ */
