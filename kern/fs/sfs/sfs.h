#ifndef __KERN_FS_SFS_SFS_H__
#define __KERN_FS_SFS_SFS_H__

#include <defs.h>
#include <mmu.h>
#include <list.h>
#include <sem.h>
#include <unistd.h>

/*
 * ucore 可见的简单文件系统（SFS）定义。这部分覆盖磁盘上的格式，
 * 并被处理 SFS 卷的工具使用，例如 mksfs。
 */

#define SFS_MAGIC                                   0x2f8dbe2a              /* sfs 的魔数 */
#define SFS_BLKSIZE                                 PGSIZE                  /* 块大小 */
#define SFS_NDIRECT                                 12                      /* inode 中直接块的数量 */
#define SFS_MAX_INFO_LEN                            31                      /* 信息的最大长度 */
#define SFS_MAX_FNAME_LEN                           FS_MAX_FNAME_LEN        /* 文件名的最大长度 */
#define SFS_MAX_FILE_SIZE                           (1024UL * 1024 * 128)   /* 最大文件大小（128M） */
#define SFS_BLKN_SUPER                              0                       /* 超级块所在的块号 */
#define SFS_BLKN_ROOT                               1                       /* 根目录 inode 的位置 */
#define SFS_BLKN_FREEMAP                            2                       /* freemap 的第一个块 */

/* 一个块中的比特数 */
#define SFS_BLKBITS                                 (SFS_BLKSIZE * CHAR_BIT)

/* 一个块中的表项数 */
#define SFS_BLK_NENTRY                              (SFS_BLKSIZE / sizeof(uint32_t))

/* 文件类型 */
#define SFS_TYPE_INVAL                              0       /* 不应出现在磁盘上 */
#define SFS_TYPE_FILE                               1
#define SFS_TYPE_DIR                                2
#define SFS_TYPE_LINK                               3

/*
 * 磁盘上的超级块
 */
struct sfs_super {
    uint32_t magic;                                 /* 魔数，应为 SFS_MAGIC */
    uint32_t blocks;                                /* 文件系统中的块总数 */
    uint32_t unused_blocks;                         /* 文件系统中未使用的块数 */
    char info[SFS_MAX_INFO_LEN + 1];                /* sfs 的信息 */
};

/* inode（磁盘上） */
struct sfs_disk_inode {
    uint32_t size;                                  /* 文件大小（字节） */
    uint16_t type;                                  /* 上面 SYS_TYPE_* 中的一个 */
    uint16_t nlinks;                                /* 指向该文件的硬链接数量 */
    uint32_t blocks;                                // 块数量 该文件或者目录占用的磁盘的 block 的个数
    uint32_t direct[SFS_NDIRECT];                   /* 直接块 */
    uint32_t indirect;                              /* 间接块 */
//    uint32_t db_indirect;                           /* 二级间接块 */
//   unused
};

/* 文件目录项（磁盘上） */
struct sfs_disk_entry {
    uint32_t ino;                                   /* inode 号 */
    char name[SFS_MAX_FNAME_LEN + 1];               /* 文件名 */
};

#define sfs_dentry_size                             \
    sizeof(((struct sfs_disk_entry *)0)->name)

/* sfs 的 inode */
struct sfs_inode {
    // 1. 硬盘数据的副本
    struct sfs_disk_inode *din;                     /* 磁盘上的 inode */
    // 2. 磁盘块号
    uint32_t ino;                                   /* inode 号 */
    bool dirty;                                     /* 若 inode 被修改则为 true */
    int reclaim_count;                              /* 降到 0 时销毁 inode */
    semaphore_t sem;                                /* din 的信号量 */
    list_entry_t inode_link;                        /* sfs_fs 中链表的表项 */
    list_entry_t hash_link;                         /* sfs_fs 中哈希链表的表项 */
};

#define le2sin(le, member)                          \
    to_struct((le), struct sfs_inode, member)

/* sfs 的文件系统结构 */
struct sfs_fs {
    struct sfs_super super;                         /* 磁盘上的超级块 */
    struct device *dev;                             /* 挂载到的设备 */
    struct bitmap *freemap;                         /* 使用中的块标记为 0 */
    bool super_dirty;                               /* 若 super/freemap 被修改则为 true */
    void *sfs_buffer;                               /* 用于非块对齐 IO 的缓冲区 */
    semaphore_t fs_sem;                             /* fs 的信号量 */
    semaphore_t io_sem;                             /* io 的信号量 */
    semaphore_t mutex_sem;                          /* 用于 link/unlink 和 rename 的互斥信号量 */
    list_entry_t inode_list;                        /* inode 链表 */
    list_entry_t *hash_list;                        /* inode 哈希链表 */
};

/* sfs 的哈希 */
#define SFS_HLIST_SHIFT                             10
#define SFS_HLIST_SIZE                              (1 << SFS_HLIST_SHIFT)
#define sin_hashfn(x)                               (hash32(x, SFS_HLIST_SHIFT))

/* freemap 大小（按 bit 计） */
#define sfs_freemap_bits(super)                     ROUNDUP((super)->blocks, SFS_BLKBITS)

/* freemap 大小（按 block 计） */
#define sfs_freemap_blocks(super)                   ROUNDUP_DIV((super)->blocks, SFS_BLKBITS)

struct fs;
struct inode;

void sfs_init(void);
int sfs_mount(const char *devname);

void lock_sfs_fs(struct sfs_fs *sfs);
void lock_sfs_io(struct sfs_fs *sfs);
void unlock_sfs_fs(struct sfs_fs *sfs);
void unlock_sfs_io(struct sfs_fs *sfs);

int sfs_rblock(struct sfs_fs *sfs, void *buf, uint32_t blkno, uint32_t nblks);
int sfs_wblock(struct sfs_fs *sfs, void *buf, uint32_t blkno, uint32_t nblks);
int sfs_rbuf(struct sfs_fs *sfs, void *buf, size_t len, uint32_t blkno, off_t offset);
int sfs_wbuf(struct sfs_fs *sfs, void *buf, size_t len, uint32_t blkno, off_t offset);
int sfs_sync_super(struct sfs_fs *sfs);
int sfs_sync_freemap(struct sfs_fs *sfs);
int sfs_clear_block(struct sfs_fs *sfs, uint32_t blkno, uint32_t nblks);

int sfs_load_inode(struct sfs_fs *sfs, struct inode **node_store, uint32_t ino);

#endif /* !__KERN_FS_SFS_SFS_H__ */
