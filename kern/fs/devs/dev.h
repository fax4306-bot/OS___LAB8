#ifndef __KERN_FS_DEVS_DEV_H__
#define __KERN_FS_DEVS_DEV_H__

#include <defs.h>

struct inode;
struct iobuf;

/*
 * 可在文件系统命名空间中访问的设备。
 * d_io 同时用于读和写；iobuf 会指示操作方向。
 */
// 这是对所有硬件设备的通用描述。不管你是键盘还是硬盘，只要你想被当作文件用，就得填这张表。
struct device {
    size_t d_blocks;        // 块数（硬盘有，键盘没有即为0）
    size_t d_blocksize;     // 块大小（硬盘通常512B）
    int (*d_open)(struct device *dev, uint32_t open_flags);          // 打开设备（初始化）
    int (*d_close)(struct device *dev);                              // 关闭设备
    int (*d_io)(struct device *dev, struct iobuf *iob, bool write);  // 读写数据（核心！）
    int (*d_ioctl)(struct device *dev, int op, void *data);          // 控制命令（比如清屏、改波特率）
};

#define dop_open(dev, open_flags)           ((dev)->d_open(dev, open_flags))
#define dop_close(dev)                      ((dev)->d_close(dev))
#define dop_io(dev, iob, write)             ((dev)->d_io(dev, iob, write))
#define dop_ioctl(dev, op, data)            ((dev)->d_ioctl(dev, op, data))

void dev_init(void);
struct inode *dev_create_inode(void);

#endif /* !__KERN_FS_DEVS_DEV_H__ */
