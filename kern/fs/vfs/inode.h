#ifndef __KERN_FS_VFS_INODE_H__
#define __KERN_FS_VFS_INODE_H__

#include <defs.h>
#include <dev.h>
#include <sfs.h>
#include <atomic.h>
#include <assert.h>

struct stat;
struct iobuf;

/*
 * struct inode 是对文件的抽象表示。
 *
 * 它是一个接口，使内核中与文件系统无关的代码
 * 能够与多套文件系统代码进行有效交互。
 */

/*
 * 抽象的底层文件。
 *
 * 注意：in_info 是与具体文件系统相关的数据，in_type 是 inode 的类型
 *
 * open_count 由 vfs_open() 和 vfs_close() 通过
 * VOP_INCOPEN 和 VOP_DECOPEN 来管理。
 * 位于 VFS 层之上的代码不需要关心它。
 */
struct inode {
    union {
        struct device __device_info;        // 若是设备文件，存 device 结构
        struct sfs_inode __sfs_inode_info;  // 若是SFS文件，存 sfs_inode 结构
    } in_info;                              // 包含特定文件系统数据的联合体（实现数据的多态）
    enum {
        inode_type_device_info = 0x1234,    // 标识符常量：表示当前是设备文件
        inode_type_sfs_inode_info,          // 标识符常量：表示当前是SFS文件
    } in_type;                              // 类型标签：指明 union in_info 中当前有效的是哪一种数据
    int ref_count;                          // 引用计数：记录有多少个指针指向这个inode（为0时可释放内存）
    int open_count;                         // 打开计数：记录这个文件当前被 open 打开了多少次
    struct fs *in_fs;                       // 指向所属的文件系统实例（如指向 disk0 上的那个 SFS 实例）
    const struct inode_ops *in_ops;         // 指向操作函数表（VTable）：包含 read, write 等具体实现函数的指针
};

#define __in_type(type)                                             inode_type_##type##_info

#define check_inode_type(node, type)                                ((node)->in_type == __in_type(type))

#define __vop_info(node, type)                                      \
    ({                                                              \
        struct inode *__node = (node);                              \
        assert(__node != NULL && check_inode_type(__node, type));   \
        &(__node->in_info.__##type##_info);                         \  
     })

#define vop_info(node, type)                                        __vop_info(node, type)

#define info2node(info, type)                                       \
    to_struct((info), struct inode, in_info.__##type##_info)

struct inode *__alloc_inode(int type);

#define alloc_inode(type)                                           __alloc_inode(__in_type(type))

#define MAX_INODE_COUNT                     0x10000

int inode_ref_inc(struct inode *node);
int inode_ref_dec(struct inode *node);
int inode_open_inc(struct inode *node);
int inode_open_dec(struct inode *node);

void inode_init(struct inode *node, const struct inode_ops *ops, struct fs *fs);
void inode_kill(struct inode *node);

#define VOP_MAGIC                           0x8c4ba476

/*
 * inode 上的抽象操作。
 *
 * 这些操作以 VOP_FOO(inode, args) 的形式使用，它们是宏，
 * 会展开为 inode->inode_ops->vop_foo(inode, args)。
 * 这些 “foo” 操作包括：
 *
 *    vop_open        - 在对文件调用 open() 时被调用。可用于
 *                      拒绝非法或不期望的打开模式。注意，
 *                      即使文件实际上并未被打开，
 *                      也可能执行多种操作。
 *                      inode 不需要检查 O_CREAT、O_EXCL 或
 *                      O_TRUNC，因为这些由 VFS 层处理。
 *
 *                      VOP_EACHOPEN 不应从 VFS 层之上直接调用，
 *                      应使用 vfs_open() 来打开 inode。
 *                      这样可以维护 open 计数，
 *                      以便在合适的时间调用 VOP_LASTCLOSE。
 *
 *    vop_close       - 在文件 *最后一次* close() 时调用。
 *
 *                      VOP_LASTCLOSE 不应从 VFS 层之上直接调用，
 *                      应使用 vfs_close() 来关闭
 *                      通过 vfs_open() 打开的 inode。
 *
 *    vop_reclaim     - 当 inode 不再被使用时调用。注意，
 *                      这可能在 vop_lastclose 被调用很久之后才发生。
 *
 *****************************************
 *
 *    vop_read        - 从文件读取数据到 uio，读取位置由 uio 中
 *                      的偏移量指定，并更新 uio_resid 以反映
 *                      实际读取的字节数，同时更新 uio_offset。
 *                      不允许用于目录或符号链接。
 *
 *    vop_getdirentry - 从目录中读取一个文件名到 uio，
 *                      根据 uio 中的 offset 字段选择读取哪个名字，
 *                      并更新该字段。
 *                      与普通文件 I/O 不同，offset 字段的值
 *                      不会在文件系统之外被解释，
 *                      因此不必是字节计数。
 *                      但 uio_resid 字段仍应按常规方式处理。
 *                      对非目录对象，返回 ENOTDIR。
 *
 *    vop_write       - 将 uio 中的数据写入文件，
 *                      写入位置由 uio 中的偏移量指定，
 *                      并更新 uio_resid 以反映
 *                      实际写入的字节数，同时更新 uio_offset。
 *                      不允许用于目录或符号链接。
 *
 *    vop_ioctl       - 使用数据 DATA 在文件上执行 ioctl 操作 OP。
 *                      数据的解释方式取决于具体的 ioctl。
 *
 *    vop_fstat        - 返回文件的信息。参数是一个
 *                      指向 struct stat 的指针；参见 stat.h。
 *
 *    vop_gettype     - 返回文件类型。文件类型的取值
 *                      定义在 sfs.h 中。
 *
 *    vop_tryseek     - 检查是否允许在文件内 seek 到指定位置。
 *                      （例如，串口设备不允许任何 seek，
 *                      对于大小固定的文件，
 *                      seek 到 EOF 之后的位置也可能非法。）
 *
 *    vop_fsync       - 将与该文件关联的所有脏缓冲区
 *                      强制写入稳定存储介质。
 *
 *    vop_truncate    - 强制将文件大小设置为传入的长度，
 *                      丢弃多余的数据块。
 *
 *    vop_namefile    - 计算文件相对于文件系统根目录的路径名，
 *                      并拷贝到指定的 I/O 缓冲区中。
 *                      对非目录对象可以不支持。
 *
 *****************************************
 *
 *    vop_creat       - 在传入的目录 DIR 中创建一个名为 NAME 的普通文件。
 *                      如果布尔值 EXCL 为真，则当文件已存在时失败；
 *                      否则，如果文件存在则使用已有文件。
 *                      返回该文件的 inode，方式同 vop_lookup。
 *
 *****************************************
 *
 *    vop_lookup      - 相对于传入的目录 DIR 解析 PATHNAME，
 *                      并返回其所指向文件的 inode。
 *                      可以破坏 PATHNAME。
 *                      应增加返回 inode 的引用计数。
 */
struct inode_ops {
    unsigned long vop_magic;
    int (*vop_open)(struct inode *node, uint32_t open_flags);
    int (*vop_close)(struct inode *node);
    int (*vop_read)(struct inode *node, struct iobuf *iob);
    int (*vop_write)(struct inode *node, struct iobuf *iob);
    int (*vop_fstat)(struct inode *node, struct stat *stat);
    int (*vop_fsync)(struct inode *node);
    int (*vop_namefile)(struct inode *node, struct iobuf *iob);
    int (*vop_getdirentry)(struct inode *node, struct iobuf *iob);
    int (*vop_reclaim)(struct inode *node);
    int (*vop_gettype)(struct inode *node, uint32_t *type_store);
    int (*vop_tryseek)(struct inode *node, off_t pos);
    int (*vop_truncate)(struct inode *node, off_t len);
    int (*vop_create)(struct inode *node, const char *name, bool excl, struct inode **node_store);
    int (*vop_lookup)(struct inode *node, char *path, struct inode **node_store);
    int (*vop_ioctl)(struct inode *node, int op, void *data);
};

/*
 * 一致性检查
 */
void inode_check(struct inode *node, const char *opstr);

#define __vop_op(node, sym)                                                                         \
    ({                                                                                              \
        struct inode *__node = (node);                                                              \
        assert(__node != NULL && __node->in_ops != NULL && __node->in_ops->vop_##sym != NULL);      \
        inode_check(__node, #sym);                                                                  \
        __node->in_ops->vop_##sym;                                                                  \
     })

#define vop_open(node, open_flags)                                  (__vop_op(node, open)(node, open_flags))
#define vop_close(node)                                             (__vop_op(node, close)(node))
#define vop_read(node, iob)                                         (__vop_op(node, read)(node, iob))
#define vop_write(node, iob)                                        (__vop_op(node, write)(node, iob))
#define vop_fstat(node, stat)                                       (__vop_op(node, fstat)(node, stat))
#define vop_fsync(node)                                             (__vop_op(node, fsync)(node))
#define vop_namefile(node, iob)                                     (__vop_op(node, namefile)(node, iob))
#define vop_getdirentry(node, iob)                                  (__vop_op(node, getdirentry)(node, iob))
#define vop_reclaim(node)                                           (__vop_op(node, reclaim)(node))
#define vop_ioctl(node, op, data)                                   (__vop_op(node, ioctl)(node, op, data))
#define vop_gettype(node, type_store)                               (__vop_op(node, gettype)(node, type_store))
#define vop_tryseek(node, pos)                                      (__vop_op(node, tryseek)(node, pos))
#define vop_truncate(node, len)                                     (__vop_op(node, truncate)(node, len))
#define vop_create(node, name, excl, node_store)                    (__vop_op(node, create)(node, name, excl, node_store))
#define vop_lookup(node, path, node_store)                          (__vop_op(node, lookup)(node, path, node_store))


#define vop_fs(node)                                                ((node)->in_fs)
#define vop_init(node, ops, fs)                                     inode_init(node, ops, fs)
#define vop_kill(node)                                              inode_kill(node)

/*
 * 引用计数操作（在文件系统层之上处理）
 */
#define vop_ref_inc(node)                                           inode_ref_inc(node)
#define vop_ref_dec(node)                                           inode_ref_dec(node)
/*
 * 打开计数操作（在文件系统层之上处理）
 *
 * VOP_INCOPEN 由 vfs_open 调用，VOP_DECOPEN 由 vfs_close 调用。
 * 这两个接口通常不需要在 VFS 层之上直接调用。
 */
#define vop_open_inc(node)                                          inode_open_inc(node)
#define vop_open_dec(node)                                          inode_open_dec(node)


static inline int
inode_ref_count(struct inode *node) {
    return node->ref_count;
}

static inline int
inode_open_count(struct inode *node) {
    return node->open_count;
}

#endif /* !__KERN_FS_VFS_INODE_H__ */
