# Lab8

# **练习1: 完成读文件操作的实现（需要编码）**

首先了解打开文件的处理流程，然后参考本实验后续的文件读写操作的过程分析，填写在 kern/fs/sfs/sfs_inode.c中 的sfs_io_nolock()函数，实现读文件中数据的代码。
## 设计思路
在 ucore 的文件系统中，用户视角的“文件”是一个连续的字节流（Byte Stream），可以从任意偏移量 (`offset`) 读取任意长度的数据。然而，底层的 SFS 文件系统和磁盘设备是按“块”（Block，大小为 4096 字节）进行管理的。

因此，`sfs_io_nolock` 的核心任务是实现 **“地址映射”** 和 **“数据分片”**：
1.  **地址映射**：将用户请求的文件逻辑偏移量 (`offset`) 转换为文件内部的逻辑块号 (`blkno`)，再进一步通过索引节点 (`Inode`) 查询得到磁盘上的物理块号 (`ino`)。
2.  **分块处理**：由于用户的读写请求不一定对齐到块边界，我们需要将整个操作拆分为三个阶段处理：
    *   **头部 (Head)**：处理起始位置未对齐的部分（不足一个 Block）。
    *   **中间 (Body)**：处理中间连续的完整 Block，这部分效率最高。
    *   **尾部 (Tail)**：处理结束位置未对齐的部分（不足一个 Block）。

此外，为了代码复用，函数内部使用了函数指针 `sfs_buf_op` 和 `sfs_block_op`，根据 `write` 参数分别指向读操作 (`sfs_rbuf`/`sfs_rblock`) 或写操作 (`sfs_wbuf`/`sfs_wblock`)，从而统一了读写逻辑。
## 代码实现分析
函数 `sfs_io_nolock` 的实现逻辑如下：

**1. 初始化计算**
首先计算起始逻辑块号 `blkno` 和跨越的完整块数 `nblks`：
```c
uint32_t blkno = offset / SFS_BLKSIZE;          // 起始块号
uint32_t nblks = endpos / SFS_BLKSIZE - blkno;  // 完整块数量
```

**2. 处理起始段 (Head)**

如果 `offset` 没有对齐到块边界 (`offset % SFS_BLKSIZE != 0`)，说明操作的开始部分在一个 Block 的中间。
*   **计算大小**：如果是跨块操作，处理到当前块结束；如果不跨块，直接处理到 `endpos`。
*   **获取物理块**：调用 `sfs_bmap_load_nolock`，根据 `blkno` 获取物理块号 `ino`。
*   **执行操作**：调用 `sfs_buf_op`，在块内指定偏移 `blkoff` 处读写数据。
*   **状态更新**：如果完成了这一块的处理，将 `blkno` 加 1，`nblks` 减 1。
```c
// (1) 处理起始位置的不对齐
    // blkoff 是 offset 在当前块内的偏移量 (offset % 4096)
    if ((blkoff = offset % SFS_BLKSIZE) != 0) {
        // 计算这一段要读写多少字节：
        // nblks：中间有多少个完整的箱子。
        // 如果 nblks > 0，说明跨块了，这次只读/写到当前块结束 (SFS_BLKSIZE - blkoff)
        // 如果 nblks == 0，说明没跨块，这次直接读/写到 endpos (endpos - offset)
        size = (nblks != 0) ? (SFS_BLKSIZE - blkoff) : (endpos - offset);

        // 1. 查地图：拿到当前逻辑块 (blkno) 对应的物理块号 (ino)
        if ((ret = sfs_bmap_load_nolock(sfs, sin, blkno, &ino)) != 0) {
            goto out;
        }
        
        // 2. 读/写数据：在块内的 blkoff 位置操作 size 字节
        if ((ret = sfs_buf_op(sfs, buf, size, ino, blkoff)) != 0) {
            goto out;
        }

        // 3. 更新指针和计数器
        alen += size;   // 已处理长度增加
        buf += size;    // 缓冲区指针移动
        
        // 如果本来就在同一个块内，处理完这一段就全结束了
        if (nblks == 0) {
            goto out;
        }

        // 否则，说明跨块了，逻辑块号加 1，剩余完整块数减 1
        blkno++;
        nblks--;
    }
```
**3. 处理中间段 (Body)**

循环处理中间所有完整的 Block，这是数据传输的主力部分。
*   **循环条件**：`while (nblks != 0)`。
*   **获取物理块**：同样调用 `sfs_bmap_load_nolock`。
*   **执行操作**：调用 `sfs_block_op`。注意这里是整块操作，不需要指定块内偏移，效率更高。
*   **状态更新**：每次循环 `blkno++`，`nblks--`，更新缓冲区指针 `buf` 和已处理长度 `alen`。
```c
// (2) 处理中间的对齐块 (整块读写)
    size = SFS_BLKSIZE; // 现在每次操作 4096 字节
    while (nblks != 0) {
        // 1. 查地图
        if ((ret = sfs_bmap_load_nolock(sfs, sin, blkno, &ino)) != 0) {
            goto out;
        }
        
        // 2. 读/写数据：整块操作 (注意参数是 1，表示 1 个 Block)
        if ((ret = sfs_block_op(sfs, buf, ino, 1)) != 0) {
            goto out;
        }

        // 3. 更新指针和计数器
        alen += size;
        buf += size;
        blkno++;
        nblks--;
    }
```
**4. 处理结束段 (Tail)**
如果 `endpos` 没有对齐到块边界，说明最后还剩下一点数据需要处理。
*   **计算大小**：`size = endpos % SFS_BLKSIZE`。
*   **获取物理块**：获取最后一个逻辑块对应的物理块号。
*   **执行操作**：调用 `sfs_buf_op`，从该块的起始位置（偏移 0）读写剩余的 `size` 字节。
```c
// (3) 处理结束位置的不对齐 (剩下的尾巴)
    // 如果 endpos 不是 4096 的倍数，说明最后还有一点点数据要处理
    if ((size = endpos % SFS_BLKSIZE) != 0) {
        // 1. 查地图
        if ((ret = sfs_bmap_load_nolock(sfs, sin, blkno, &ino)) != 0) {
            goto out;
        }
        
        // 2. 读/写数据：从块的起始位置 (偏移0) 开始，读 size 字节
        if ((ret = sfs_buf_op(sfs, buf, size, ino, 0)) != 0) {
            goto out;
        }
        alen += size;
    }
```
## 关键函数说明
在 `sfs_io_nolock` 的实现中，依赖了以下几个底层核心函数：

1.  **`sfs_bmap_load_nolock`**
    *   **作用**：SFS 的核心寻址函数。它负责将文件的 **逻辑块索引 (Index)** 转换为磁盘上的 **物理块号 (Ino)**。
    *   **原理**：它读取内存中 `sfs_inode` 的 `din` 成员（磁盘 inode 副本），先查找直接索引表 (`direct[]`)，如果超出范围则查找间接索引表 (`indirect`)。如果对应的块不存在且处于写入模式，它还会自动分配新的磁盘块并更新索引表。

2.  **`sfs_buf_op` (指向 `sfs_rbuf` 或 `sfs_wbuf`)**
    *   **作用**：**非对齐**的数据读写。
    *   **原理**：由于磁盘 IO 最小单位是扇区（或块），要修改块中间的几个字节，必须先将整个块读入内存缓冲区，修改相应位置的数据，然后再将整个块写回磁盘（Read-Modify-Write）。这个函数封装了这种复杂的缓冲机制。

3.  **`sfs_block_op` (指向 `sfs_rblock` 或 `sfs_wblock`)**
    *   **作用**：**块对齐**的数据读写。
    *   **原理**：直接与底层块设备驱动交互，将整块数据从磁盘读入用户缓冲区，或将缓冲区数据写入磁盘。因为不需要“读-改-写”的缓冲过程，性能优于 `sfs_buf_op`。

# **练习2: 完成基于文件系统的执行程序机制的实现（需要编码）**

改写proc.c中的load_icode函数和其他相关函数，实现基于文件系统的执行程序机制。执行：make qemu。如果能看看到sh用户程序的执行界面，则基本成功了。如果在sh用户界面上可以执行`exit`, `hello`（更多用户程序放在`user`目录下）等其他放置在`sfs`文件系统中的其他执行程序，则可以认为本实验基本成功。
## 设计思路
`load_icode` 函数是 `execve` 系统调用的核心实现，其主要目的是将一个存储在磁盘上的 ELF 可执行文件加载到当前进程的内存空间中，并彻底替换当前进程的执行上下文。

与 Lab 5 相比，Lab 8 的核心变化在于“数据源”的改变：不再是从内存中的一个数组读取程序，而是需要通过文件系统接口（文件描述符 `fd`）从磁盘读取。这意味着我们需要一个辅助函数 `load_icode_read`，它是对 `sysfile_read` 的封装，实现了类似 `memcpy` 的功能，但源数据来自文件。

整个过程可以概括为：**清理旧环境 -> 建立新页表 -> 从磁盘读取 ELF 段 -> 建立用户栈并压入参数 -> 伪造中断现场**。
## 流程详解
我们根据代码实现，将 `load_icode` 的执行流程划分为以下几个关键步骤：

**1. 建立内存环境**
在调用 `load_icode` 之前，`do_execve` 已经释放了旧的内存空间。
*   调用 `mm_create` 申请新的内存管理结构 `mm`。
*   调用 `setup_pgdir` 申请新的页目录表。**关键点**：这里会将内核页表（`boot_pgdir`）的映射关系拷贝过来，确保进程进入内核态后能正常工作。
```c
// (1) 创建新的内存管理结构 mm
    if ((mm = mm_create()) == NULL) {
        goto bad_mm;
    }

    // (2) 建立新的页目录 (Page Directory)
    // 这一步会分配一个页目录表，并将内核页表的映射关系拷贝过来
    // 确保用户进程也能进入内核空间
    if (setup_pgdir(mm) != 0) {
        goto bad_pgdir_cleanup_mm;
    }

    struct Page *page;
    struct elfhdr __elf, *elf = &__elf;
    struct proghdr __ph, *ph = &__ph;
    uint32_t vm_flags, perm;
    off_t phoff;
```
**2. 读取并解析 ELF 头**
*   使用 `load_icode_read(fd, ...)` 读取文件开头的 `elfhdr`。
*   校验 ELF 魔数 (`magic`)，确保是合法的 ELF 文件。
```c
// (3) 读取 ELF 头 (ELF Header)
    // 注意：Lab5 是直接读内存，Lab8 必须通过 fd 从磁盘读取
    if ((ret = load_icode_read(fd, elf, sizeof(struct elfhdr), 0)) != 0) {
        goto bad_elf_cleanup_pgdir;
    }

    // 校验魔数，确保是合法的 ELF 文件
    if (elf->e_magic != ELF_MAGIC) {
        ret = -E_INVAL_ELF;
        goto bad_elf_cleanup_pgdir;
    }
```
**3. 加载程序段 (Program Headers)**
遍历 ELF 的 Program Headers，找到类型为 `ELF_PT_LOAD` 的段，执行以下操作：
*   **建立虚拟映射**：根据段的权限（R/W/X），调用 `mm_map` 在 `vma` 链表中登记合法的虚拟地址范围。
*   **分配物理内存**：
    *   计算段在文件中的偏移和大小。
    *   逐页调用 `pgdir_alloc_page` 分配物理页。
    *   **数据拷贝**：这是最关键的一步。由于此时尚未切换页表，我们不能直接通过用户虚拟地址写入。必须使用 `page2kva(page)` 获取物理页对应的**内核虚拟地址 (KVA)**，然后调用 `load_icode_read` 将文件内容读取到这个 KVA 中。
*   **处理 BSS 段**：对于内存大小 (`memsz`) 大于文件大小 (`filesz`) 的部分（通常是 BSS 段），通过 `memset` 将其清零。
```c
// (4) 遍历并加载所有程序段 (Program Headers)
    phoff = elf->e_phoff; // 程序头表的偏移量
    for (int i = 0; i < elf->e_phnum; i++, phoff += sizeof(struct proghdr)) {
        // 4.1 读取当前的 Program Header
        if ((ret = load_icode_read(fd, ph, sizeof(struct proghdr), phoff)) != 0) {
            goto bad_cleanup_mmap;
        }

        // 我们只关心 LOAD 类型的段 (需要加载到内存的代码/数据)
        if (ph->p_type != ELF_PT_LOAD) {
            continue;
        }
        // 校验段大小
        if (ph->p_filesz > ph->p_memsz) {
            ret = -E_INVAL_ELF;
            goto bad_cleanup_mmap;
        }
        if (ph->p_filesz == 0) {
            // 如果文件大小为0，通常跳过，但在某些边界情况下也可以继续处理 BSS
            // continue;
        }

        // 4.2 设置 VMA 的权限标志 (vm_flags)
        vm_flags = 0, perm = PTE_U | PTE_V; // 用户态 + 有效
        if (ph->p_flags & ELF_PF_X) vm_flags |= VM_EXEC;
        if (ph->p_flags & ELF_PF_W) vm_flags |= VM_WRITE;
        if (ph->p_flags & ELF_PF_R) vm_flags |= VM_READ;
        
        // 4.3 设置 RISC-V 页表项的硬件权限 (perm)
        if (vm_flags & VM_READ) perm |= PTE_R;
        if (vm_flags & VM_WRITE) perm |= (PTE_W | PTE_R);
        if (vm_flags & VM_EXEC) perm |= PTE_X;

        // 4.4 建立 VMA (虚拟内存区域)
        // 这一步只是在内核里“登记”这块虚拟内存合法，还没分配物理页
        if ((ret = mm_map(mm, ph->p_va, ph->p_memsz, vm_flags, NULL)) != 0) {
            goto bad_cleanup_mmap;
        }

        // 4.5 真正的内存分配与数据拷贝
        off_t offset = ph->p_offset; // 段在文件中的偏移
        size_t off, size;
        uintptr_t start = ph->p_va;  // 段的起始虚拟地址
        uintptr_t end, la = ROUNDDOWN(start, PGSIZE);

        ret = -E_NO_MEM;

        // --- 处理文件存在的内容 (Code/Data) ---
        end = ph->p_va + ph->p_filesz; // 文件内容的结束位置
        while (start < end) {
            // (A) 分配物理页，并在页表中建立映射
            if ((page = pgdir_alloc_page(mm->pgdir, la, perm)) == NULL) {
                goto bad_cleanup_mmap;
            }
            
            // 计算本页内要写入的偏移和大小
            off = start - la;
            size = PGSIZE - off;
            la += PGSIZE;
            if (end < la) {
                size -= (la - end);
            }
            
            // (B) 核心区别：从磁盘读取数据写入该物理页
            // page2kva(page) 拿到了物理页对应的内核虚拟地址（“后门”）
            if ((ret = load_icode_read(fd, page2kva(page) + off, size, offset)) != 0) {
                goto bad_cleanup_mmap;
            }
            start += size;
            offset += size;
        }

        // --- 处理 BSS 段 (未初始化数据) ---
        // BSS 段在文件中不占空间，但在内存中占空间，且必须清零
        end = ph->p_va + ph->p_memsz; // 内存段的真正结束位置
        
        // 如果上面的循环处理完文件内容后，当前页还有剩余空间（属于 BSS）
        if (start < la) {
            if (start == end) continue;
            off = start + PGSIZE - la;
            size = PGSIZE - off;
            if (end < la) size -= (la - end);
            // 清零
            memset(page2kva(page) + off, 0, size);
            start += size;
        }
        // 如果 BSS 很大，跨越了更多的新页
        while (start < end) {
            if ((page = pgdir_alloc_page(mm->pgdir, la, perm)) == NULL) {
                goto bad_cleanup_mmap;
            }
            off = start - la;
            size = PGSIZE - off;
            la += PGSIZE;
            if (end < la) size -= (la - end);
            // 清零
            memset(page2kva(page) + off, 0, size);
            start += size;
        }
    }
```
**4. 构建用户栈与参数传递 (Args)**
这是 Lab 8 中较为复杂的部分，需要手动将 `argc` 和 `argv` 压入新的用户栈。
*   **分配栈空间**：调用 `mm_map` 登记用户栈（大小 1MB），并预先分配栈顶的物理页。
*   **计算布局**：
    *   计算所有参数字符串的总长度。
    *   计算栈顶指针 `user_sp`：`USTACKTOP - 字符串总长 - 指针数组大小`。
*   **写入数据**：
    *   同样利用 `page2kva` 获取栈顶物理页的内核地址。
    *   将参数字符串逐个拷贝到栈顶的高地址部分。
    *   在栈的低地址部分构建 `argv` 指针数组。**注意**：数组中存储的指针必须是字符串在用户空间中的**虚拟地址**（基于 `USTACKTOP` 计算），而不是内核地址。
```c
// (6) 建立用户栈 (User Stack)
    // 登记用户栈的 VMA (大小为 1MB)
    vm_flags = VM_READ | VM_WRITE | VM_STACK;
    if ((ret = mm_map(mm, USTACKTOP - USTACKSIZE, USTACKSIZE, vm_flags, NULL)) != 0) {
        goto bad_cleanup_mmap;
    }
    
    // 预先分配用户栈的最后几页物理内存
    // 必须确保栈顶的那一页是存在的，因为马上要往里写参数
    struct Page *stack_page;
    if ((stack_page = pgdir_alloc_page(mm->pgdir, USTACKTOP - PGSIZE, PTE_USER)) == NULL) {
        goto bad_cleanup_mmap;
    }
    // 多分配几页防止溢出
    assert(pgdir_alloc_page(mm->pgdir, USTACKTOP - 2 * PGSIZE, PTE_USER) != NULL);
    assert(pgdir_alloc_page(mm->pgdir, USTACKTOP - 3 * PGSIZE, PTE_USER) != NULL);
    assert(pgdir_alloc_page(mm->pgdir, USTACKTOP - 4 * PGSIZE, PTE_USER) != NULL);

    // (7) 设置用户栈参数 (ARGC, ARGV)
    // 目标：在用户栈顶构造出 main(argc, argv) 需要的参数结构
    // -------------------------------------------------------------
    
    // 1. 计算所有参数字符串加起来有多长
    uint32_t argv_size = 0;
    for (int i = 0; i < argc; i++) {
        argv_size += strnlen(kargv[i], EXEC_MAX_ARG_LEN + 1) + 1; // +1 是为了 '\0'
    }

    // 2. 计算用户栈指针 (SP) 应该在哪里
    // 布局图：[ 高地址 ... 字符串数据 | argv指针数组 ... 低地址 ]
    //                                ^ user_sp
    uintptr_t user_sp = USTACKTOP - argv_size;
    user_sp = ROUNDDOWN(user_sp, sizeof(uintptr_t)); // 按照指针大小对齐 (8字节)
    user_sp -= (argc + 1) * sizeof(char *);          // 预留 argv[] 数组的空间 (最后一个是 NULL)
    
    // 3. 计算写入的物理位置
    // 我们要通过内核虚拟地址 (KVA) 来写入，因为现在页表还没切换
    // stack_page 是栈顶那一页的物理页结构
    uint8_t *kstack_base = (uint8_t *)page2kva(stack_page);
    
    // 4. 开始写入
    // kargv_ptr: argv数组在内核中的写入起始地址
    // 这里的位运算 & (PGSIZE - 1) 是为了取页内偏移量
    char **kargv_ptr = (char **)(kstack_base + (user_sp & (PGSIZE - 1)));
    
    // kstr_ptr: 字符串区在内核中的写入起始地址
    // 它紧挨着 argv 数组的后面
    char *kstr_ptr = (char *)(kstack_base + ((user_sp + (argc + 1) * sizeof(char *)) & (PGSIZE - 1)));
    
    // 5. 循环填入数据
    for (int i = 0; i < argc; i++) {
        // 5.1 填 argv 数组
        // 关键点：argv[i] 里存的必须是“用户态虚拟地址”！
        // 计算公式：USTACKTOP - (本页末尾到当前字符串的距离)
        uintptr_t current_user_str_addr = USTACKTOP - (PGSIZE - ((uintptr_t)kstr_ptr - (uintptr_t)kstack_base));
        kargv_ptr[i] = (char *)current_user_str_addr;
        
        // 5.2 填字符串内容
        int len = strnlen(kargv[i], EXEC_MAX_ARG_LEN + 1);
        memcpy(kstr_ptr, kargv[i], len); // 拷贝字符串
        kstr_ptr[len] = '\0';            // 加上结束符
        
        // 移动字符串写入指针
        kstr_ptr += len + 1;
    }
    kargv_ptr[argc] = NULL; // argv 数组最后必须以 NULL 结尾，标准规定
```
**5. 切换上下文**
*   `mm_count_inc(mm)`：增加引用计数。
*   `current->mm = mm`：将新内存挂载到当前进程。
*   **`lsatp(PADDR(mm->pgdir))`**：更新页表基址寄存器。执行完这行代码后，CPU 的视野切换到了新的地址空间。
*   `flush_tlb()`：刷新快表，确保映射生效。
```c
// (8) 切换内存上下文
    mm_count_inc(mm);              // 增加引用计数
    current->mm = mm;              // 挂载到当前进程
    current->pgdir = PADDR(mm->pgdir); // 记录页目录物理地址
    lsatp(PADDR(mm->pgdir));       // 【关键】切换硬件页表基址寄存器
    flush_tlb();                   // 刷新快表
```
**6. 伪造中断现场 (Trapframe)**
为了让 `iret` 指令能“返回”到新程序的入口，我们需要修改当前进程的 `trapframe`：
*   `tf->epc`：设置为 ELF 头中记录的程序入口 (`elf->e_entry`)。
*   `tf->gpr.sp`：设置为刚才计算好的用户栈顶 `user_sp`。
*   `tf->gpr.a0` / `a1`：利用寄存器传递参数 `argc` 和 `argv`。
*   `tf->status`：清除 `SSTATUS_SPP`（确保返回用户态），设置 `SSTATUS_SPIE`（开启中断）。
```c
// (9) 设置 Trapframe (伪造中断现场)
    // 目的是让 iret 返回时跳转到新程序入口，且栈指向刚才设置好的位置
    struct trapframe *tf = current->tf;
    uintptr_t sstatus = tf->status;
    memset(tf, 0, sizeof(struct trapframe));

    tf->gpr.a0 = argc;      // 参数 1: argc
    tf->gpr.a1 = user_sp;   // 参数 2: argv 的指针 (即刚才算出的 user_sp)
    tf->gpr.sp = user_sp;   // 设置栈顶指针

    tf->epc = elf->e_entry; // 设置程序入口 (main 之前的 start)
    
    // 设置状态：
    // SSTATUS_SPIE: 开启中断 (Previous Interrupt Enable)
    // ~SSTATUS_SPP: 确保返回到用户模式 (User Mode)
    tf->status = (read_csr(sstatus) | SSTATUS_SPIE) & ~SSTATUS_SPP;
```
## 与 Lab 5 的区别
虽然逻辑框架相似，但 Lab 8 在以下方面进行了重大升级：

1.  **数据来源**：
    *   **Lab 5**：直接操作内存指针 (`binary`)，使用 `memcpy` 拷贝数据。
    *   **Lab 8**：操作文件描述符 (`fd`)，必须通过 `load_icode_read` -> `sysfile_seek/read` -> 磁盘驱动 这一条长链路来获取数据。

2.  **参数传递**：
    *   **Lab 5**：没有处理用户参数，直接运行程序。
    *   **Lab 8**：实现了标准的 `main(argc, argv)` 参数传递机制，需要精确计算栈布局并处理内核/用户地址转换。

3.  **真实性**：
    *   Lab 8 的实现是一个现代操作系统加载程序的完整模型，涵盖了文件系统、内存管理和进程管理的交互。
## 测试结果
```
all -O binary bin/ucore.img gmake[1]: Leaving directory '/home/liuyy/G3_OS_course/labcode/lab8'
  -sh execve:                                OK
  -user sh :                                 OK
Total Score: 100/100
```
```
pid 18 done!.
pid 20 done!.
pid 23 done!.
pid 11 done!.
pid 14 done!.
matrix pass.
I am the parent. Forking the child...
I am the parent. Running the child...
I am the child. spinning ...
I am the parent.  Killing the child...
kill returns 0
wait returns 0
spin may pass.
Hello world!!.
I am process 27.
hello pass.
$ 
```
# 扩展练习 Challenge1：完成基于“UNIX的PIPE机制”的设计方案
## 1、当前 ucore 实现了什么，我们现在要增加什么？

在完成基础部分之后，在 VFS 层 ucore  已经实现了 `struct file`（打开的文件句柄）和 `struct inode`（文件索引节点）的分离与抽象。内核可以通过统一的 `inode_ops` 接口操作不同的文件类型，而无需关心底层是磁盘文件还是设备文件。在文件描述符管理方面，在进程控制块 `struct proc_struct` 中，通过 `files_struct` 维护了进程打开的文件表（`fd_array`），这意味着一个进程已经具备了同时持有多个文件描述符的能力。但目前 ucore 仅支持两种具体的“文件”类型：一种是基于磁盘块的持久化存储（SFS），另一种是基于硬件驱动（如 `stdin`/`stdout`/`disk0`）的字符或块设备，无法直接支持类似 `ls | grep` 这样的管道操作，主要缺失在于：

1. **缺乏“纯内存”文件类型**：
   目前的 `inode` 要么对应物理磁盘上的数据块，要么对应物理硬件设备。ucore 缺少一种**仅仅存在于内核内存中、不与任何物理外设绑定**的文件类型。
2. **缺乏流式 IPC 机制**：
   目前的读写操作都是针对静态数据的（读磁盘）或立即发生的硬件I/O（读键盘）。缺乏一种机制能让一个进程写入数据，而另一个进程从同一数据流中读取，且具备自动的阻塞和唤醒功能（即：读空时等待，写满时等待）。

由于 VFS 已经提供了统一的 `inode_ops` 接口，并且`fd_array` 已经为 `pipe()` 系统调用返回读写两个句柄提供了前提，所以为了实现 UNIX 的 Pipe 机制，我们需要在现有的 VFS 框架上进行扩展，具体目标如下：

1. **新增 Pipe 系统调用**：实现 `sys_pipe(int *fd_store)`，允许用户在一个原子操作中获得两个关联的文件描述符。
2. **设计 Pipe 核心数据结构**：在内核中定义一个环形缓冲区，作为 Pipe 的数据载体。
3. **实现 Pipe 类型的 Inode**：利用 VFS 的多态性，定义一种新的 `inode` 类型。当用户对这种 inode 进行 `read/write` 时，内核不是去读写磁盘，而是去操作上述的内核内存缓冲区。
4. **实现流控与同步**：利用信号量机制，保证并发读写时的互斥性，并实现“缓冲区空则读阻塞、缓冲区满则写阻塞”的同步逻辑。

## 2、UNIX Pipe 设计方案

### 2.1 **原理简述**

UNIX  Pipe 是一种最基本的进程间通信机制，其设计核心遵循“一切皆文件”的哲学。在 ucore 中实现 Pipe，本质上是在内核空间构建一个**虚拟的文件系统对象**，其核心原理包含以下三个方面：

1. **基于内存的环形缓冲区**：
   Pipe 在物理上并不对应磁盘上的扇区，而是对应内核中的一段内存区域（通常为一页大小，4KB）。为了高效利用这段内存，采用**环形缓冲区**的数据结构。数据遵循 FIFO（先进先出）原则，写进程向缓冲区尾部追加数据，读进程从缓冲区头部取走数据。
2. **VFS 接口的伪装与适配**：
   Pipe 向用户态暴露标准的 I/O 接口。系统调用 `pipe(fd)` 会创建**一个 Inode**（代表管道实体）和**两个 File 对象**（代表访问句柄）。这两个 File 对象分别对应读端（`fd[0]`）和写端（`fd[1]`），它们都指向同一个内核 Inode。通过实现特定的 `pipe_inode_ops`，使得标准的 `read`/`write` 系统调用在操作这个 Inode 时，实际上是在操作内核内存中的缓冲区，从而实现了文件系统操作的多态性。
3. **生产者-消费者模型**：
   Pipe 的读写过程构成了典型的生产者-消费者问题：

   - **写进程（生产者）** ：当缓冲区满时，写进程必须阻塞（Sleep），等待空间释放。
   - **读进程（消费者）** ：当缓冲区空时，读进程必须阻塞（Sleep），等待数据写入。
   - 这种自动的阻塞与唤醒机制（流控）是 Pipe 区别于普通临时文件的关键特性，它依赖于内核的信号量或管程机制来实现。

### 2.2 **数据结构定义**

为了实现 Pipe 机制，我们需要在 `kern/fs/pipe/pipe.h` 中定义一个核心结构体来管理管道的缓冲区、读写指针以及同步状态。同时，需要修改内核现有的 `inode` 结构以支持这种新的文件类型。
本设计方案涉及的新增与修改文件如下：

- `kern/fs/pipe/pipe.h`：定义 `struct pipe_inode_info` 及相关宏。
- `kern/fs/pipe/pipe.c`：实现 `pipe_node_ops` 中的具体函数及 `vfs_pipe` 接口。
- `kern/fs/sysfile.c`：新增 `sys_pipe` 系统调用接口。
- `kern/fs/vfs/inode.h`：修改 `struct inode`，增加 `inode_type_pipe_info` 类型支持。

#### 1. 管道控制块 (`struct pipe_inode_info`)

这是 Pipe 机制的核心数据结构，它包含了一个环形缓冲区以及用于解决“生产者-消费者”问题的同步原语。

```c
#define PIPE_SIZE  4096  // 定义管道缓冲区大小，通常与一页内存大小一致

struct pipe_inode_info {
    /* 数据存储区 */
    char *buffer;               // 指向内核缓冲区（通常申请一页内存）
                                // 也可以直接定义为 char buffer[PIPE_SIZE]; 取决于内存分配策略
    
    /* 环形缓冲区索引 */
    off_t head;                 // 写入位置索引 (Write Pointer)
    off_t tail;                 // 读取位置索引 (Read Pointer)
                                // 有效数据长度 = head - tail
                                // 缓冲区满判断: (head - tail) >= PIPE_SIZE
                                // 缓冲区空判断: head == tail

    /* 同步互斥原语 (核心) */
    semaphore_t mutex;          // 互斥信号量：保护 buffer、head、tail 的原子性访问
    semaphore_t wait_for_data;  // 同步信号量 (消费者等待)：当 buffer 为空时，读者在此等待
    semaphore_t wait_for_space; // 同步信号量 (生产者等待)：当 buffer 为满时，写者在此等待

    /* 状态追踪 */
    atomic_t readers;           // 当前打开读端的进程计数
    atomic_t writers;           // 当前打开写端的进程计数
                                // 作用：用于判断“管道断裂” (Broken Pipe) 或 “EOF”
};
```

#### 2. 扩展 VFS 索引节点 (`struct inode`)

为了让 VFS 能够识别和管理 Pipe，我们需要修改 `kern/fs/vfs/inode.h` 中的 `struct inode` 定义。利用 C 语言的 `union` 特性，在 `in_info` 中增加对 Pipe 信息的支持。

```c
// kern/fs/vfs/inode.h

struct inode {
    union {
        struct device __device_info;          // 现有的：设备文件信息
        struct sfs_inode __sfs_inode_info;    // 现有的：SFS 文件信息
        struct pipe_inode_info *__pipe_info;  // 【新增】：指向 Pipe 控制块的指针
    } in_info;
    
    enum {
        inode_type_device_info = 0x1234,
        inode_type_sfs_inode_info,
        inode_type_pipe_info,             // 【新增】：标识该 inode 类型为 Pipe
    } in_type;
    
    atomic_t ref_count;
    atomic_t open_count;
    struct fs *in_fs;
    const struct inode_ops *in_ops;
};

/* 辅助宏，用于方便地获取 pipe info */
#define vop_info(node, type)                                         \
    ({                                                               \
        struct inode *__node = (node);                               \
        assert(__node->in_type == inode_type_##type);                \
        &(__node->in_info.__##type);                                 \
    })
    
// 使用示例: struct pipe_inode_info *pipe = vop_info(node, pipe_info);
```

**设计说明：**

- **`buffer`**：采用环形队列设计，利用模运算实现循环读写。
- **`mutex`**：这是必须的，因为父子进程可能同时持有管道的句柄，必须防止并发读写破坏内部指针。
- **`wait_for_data`**  **/**  **`wait_for_space`**：这两个信号量构成了流控机制的基础。读进程 `down(&wait_for_data)`，写进程 `up(&wait_for_data)`，反之亦然。
- **`readers`**  **/**  **`writers`**：这两个计数器至关重要。例如，当 `writers` 降为 0 时，读进程不应再阻塞，而应返回 0 (EOF)；当 `readers` 降为 0 时，写进程再写入应触发错误。
- **环形缓冲区的索引管理**：
  在逻辑设计中，我们使用 `head` 和 `tail` 的线性增长来计算有效数据长度（`len = head - tail`）。

  > **工程隐患**：在长期运行的系统中，`off_t` 类型可能会发生溢出。虽然在本次实验环境下不太可能触发，但在工业级实现中，应当将 `head/tail` 限制在 `[0, PIPE_SIZE)` 范围内，或者利用无符号整数的回绕特性配合模运算来解决溢出问题。
  >

#### 3. 操作函数表绑定 (`pipe_node_ops`)

我们需要在 `kern/fs/pipe/pipe.c` 中定义 Pipe 特有的操作集合，将上述具体的实现函数映射到 VFS 的抽象接口上：

```c
static const struct inode_ops pipe_node_ops = {
    .vop_magic      = VOP_MAGIC,
    .vop_open       = pipe_open,   // 通常为空或进行简单计数
    .vop_close      = pipe_close,  // 对应关闭逻辑
    .vop_read       = pipe_read,   // 对应读取逻辑
    .vop_write      = pipe_write,  // 对应写入逻辑
    .vop_fstat      = pipe_fstat,  // 返回 PIPE 类型信息
    .vop_tryseek    = pipe_tryseek,// Pipe 不支持 seek，应返回错误
};
```

当创建 Pipe 的 inode 时，需要将 `in_ops` 指针指向该结构体。

### 2.3 **操作流程设计**

基于上述数据结构和操作集合设计，Pipe 的生命周期主要包含创建、读、写、关闭四个阶段，这些核心函数的设计如下：

#### 1. 创建管道：`sys_pipe`

创建过程分为系统调用接口层和 VFS 逻辑层。

**A. 系统调用接口 (`kern/fs/sysfile.c: sys_pipe`)
负责处理用户空间的指针交互和文件描述符分配。

1. **资源预分配**：调用 `fd_array_alloc` 两次，预留两个空闲的 fd 槽位（如 `NO_FD`）。
2. **调用 VFS**：调用 `vfs_pipe(struct file **f)`，获取两个初始化的文件对象。
3. **关联与返回**：将文件对象填入 fd 槽位，并将 fd 索引值拷贝回用户空间数组 `store_fd`。

**B. VFS 核心逻辑 (`kern/fs/pipe/pipe.c: vfs_pipe`)
负责内核对象的构建。

1. **分配 Inode**：分配 `struct inode`，设置类型为 `inode_type_pipe_info`，绑定 `pipe_node_ops`。
2. **初始化控制块**：分配 `struct pipe_inode_info`，初始化环形缓冲区及互斥/同步信号量（`mutex=1`, `readers=1`, `writers=1`）。
3. **创建文件对象**：分配两个 `struct file`，分别设置为 `O_RDONLY` 和 `O_WRONLY`，均指向上述 Inode。

#### 2. 管道读取：`pipe_read`

这是消费者逻辑，对应 `inode_ops->vop_read`。

- **伪代码逻辑**：

  ```c
  lock(pipe->mutex); // 获取互斥锁

  while (pipe->head == pipe->tail) { // 循环检测：缓冲区是否为空
      if (pipe->writers == 0) {
          // 写端已全部关闭，且缓冲区为空 -> 返回 EOF
          unlock(pipe->mutex);
          return 0;
      }
      // 缓冲区为空但写端还在，说明数据还没来 -> 睡眠等待
      unlock(pipe->mutex);
      down(&pipe->wait_for_data); // 睡眠在“等待数据”队列上
      lock(pipe->mutex);          // 醒来后重新抢锁，再次检查循环条件
  }

  // 执行读取
  size_t available = pipe->head - pipe->tail;
  size_t copy_len = min(requested_len, available);

  copy_to_user(user_buf, pipe->buffer + (pipe->tail % PIPE_SIZE), copy_len);
  pipe->tail += copy_len;

  // 唤醒生产者：如果有人因缓冲区满而睡着，现在腾出空间了
  if (we_read_something) {
      up(&pipe->wait_for_space);
  }

  unlock(pipe->mutex);
  return copy_len;
  ```

#### 3. 管道写入：`pipe_write`

这是生产者逻辑，对应 `inode_ops->vop_write`。

- **伪代码逻辑**：

  ```c
  lock(pipe->mutex);

  // 检查：如果读端全部关闭，写入无意义 (Broken Pipe)
  if (pipe->readers == 0) {
      unlock(pipe->mutex);
      return -E_PIPE; // 或者发送 SIGPIPE 信号
  }

  while ((pipe->head - pipe->tail) >= PIPE_SIZE) { // 循环检测：缓冲区是否已满
      // 缓冲区满 -> 睡眠等待
      unlock(pipe->mutex);
      down(&pipe->wait_for_space); // 睡眠在“等待空间”队列上
      lock(pipe->mutex);           // 醒来后重新抢锁

      // 醒来后再次检查读端是否还在
      if (pipe->readers == 0) { unlock(pipe->mutex); return -E_PIPE; }
  }

  // 执行写入
  size_t free_space = PIPE_SIZE - (pipe->head - pipe->tail);
  size_t copy_len = min(requested_len, free_space);

  copy_from_user(pipe->buffer + (pipe->head % PIPE_SIZE), user_buf, copy_len);
  pipe->head += copy_len;

  // 唤醒消费者：既然写了数据，通知等待读的人
  up(&pipe->wait_for_data);

  unlock(pipe->mutex);
  return copy_len;
  ```

#### 4. 管道关闭：`pipe_close`

当进程调用 `close(fd)` 时触发。需要处理引用计数和资源释放。

- **逻辑**：

  1. 获取 `mutex` 锁。
  2. 根据关闭的是读端还是写端，分别递减 `readers` 或 `writers` 计数。
  3. **状态通知**：

     - 如果 `writers` 减为 0，意味着 EOF 发生。此时可能有**多个**读进程阻塞在 `wait_for_data` 上。标准的信号量 `up()` 操作通常只唤醒一个等待者。为了防止其余读进程永久睡眠，必须**唤醒等待队列上的所有进程**（类似 Linux 的 `wake_up_all`），或者循环执行 `up()` 直到队列为空。
     - 同理，如果 `readers` 减为 0（Broken Pipe），也必须唤醒所有阻塞在 `wait_for_space` 上的写进程。
  4. **资源回收**：

     - 如果 `readers == 0` 且 `writers == 0`（所有引用都消失），则释放 `buffer` 内存和 `pipe_inode_info` 结构体。
  5. 释放锁。

#### 5. 辅助操作设计

除了核心的读写关闭外，Pipe 还需实现以下标准接口以符合 VFS 规范：

- **`pipe_fstat`**  **(获取状态)** ：

  - **语义**：当用户调用 `fstat` 时，需要返回文件的元数据。
  - **实现**：填充 `struct stat` 结构体，最关键的是将文件类型 (`st_mode`) 设置为 **`S_IFIFO`** (表示这是一个 FIFO/管道)，并将文件大小 (`st_size`) 设置为当前缓冲区中的数据量 (`head - tail`)。
- **`pipe_tryseek`**  **(尝试定位)** ：

  - **语义**：Pipe 是流式设备，不支持随机访问（seek）。
  - **实现**：直接返回错误码  **`-E_ESPIPE`** (Illegal seek)，防止用户尝试移动读写指针。
- **`pipe_open`**  **(打开)** ：

  - **语义**：通常用于命名管道。对于通过 `pipe()` 系统调用创建的匿名管道，初始化工作已在 `vfs_pipe` 中完成，此函数可留空（直接返回 0）或用于简单的引用计数增加。

## 3、同步与互斥分析

Pipe 机制的本质是一个**有界缓冲的生产者-消费者问题**。在 ucore 中，多个进程（通常是父子进程）可能持有同一个 Pipe 的文件描述符，并行地进行读写操作。因此，必须严格处理同步与互斥，以防止竞争条件（Race Condition）和死锁（Deadlock）。

### 3.1 互斥分析

**问题场景**：
假设有两个子进程同时向同一个 Pipe 写入数据，或者一个进程在读的同时另一个进程在写。如果不加控制，它们会同时修改 `pipe_inode_info` 中的 `head`（写指针）或 `tail`（读指针），也会同时操作 `buffer` 内存。
例如：进程 A 读取了 `tail` 处的字节，还没来得及更新 `tail`，进程 B 也读取了同一个位置。这会导致数据重复读取或数据覆盖。

**解决方案**：
使用互斥信号量 `mutex`（初值为 1）。

- **临界区保护**：所有的 Pipe 操作（`pipe_read`, `pipe_write`, `pipe_close`）在访问 `head`, `tail`, `buffer`, `readers`, `writers` 这些共享变量之前，必须先执行 `down(&mutex)`；操作完成后，必须执行 `up(&mutex)`。
- **作用**：这保证了在任何时刻，只有一个进程能够修改 Pipe 的内部状态，从而维护了数据结构的一致性。

### 3.2 同步分析

同步主要解决**流控**问题，即“等待”与“唤醒”。

#### A. 读阻塞

- **条件**：缓冲区为空 (`head == tail`)。
- **行为**：读进程不能读取无效数据，必须阻塞。
- **实现**：

  1. 读进程释放互斥锁 `up(&mutex)`（**关键步骤**：如果不释放锁就去睡，写进程永远拿不到锁，会导致死锁）。
  2. 读进程执行 `down(&wait_for_data)`，进入睡眠状态。
  3. 写进程写入数据后，执行 `up(&wait_for_data)`。
  4. 读进程醒来，重新获取互斥锁 `down(&mutex)`，继续检查是否有数据。

#### B. 写阻塞

- **条件**：缓冲区已满 (`head - tail >= PIPE_SIZE`)。
- **行为**：写进程不能覆盖未读数据，必须阻塞。
- **实现**：

  1. 写进程释放互斥锁 `up(&mutex)`。
  2. 写进程执行 `down(&wait_for_space)`，进入睡眠状态。
  3. 读进程取走数据（腾出空间）后，执行 `up(&wait_for_space)`。
  4. 写进程醒来，重新获取互斥锁 `down(&mutex)`，继续写入。

### 3.3 读写状态转换表

为了清晰展示流控逻辑，以下是读写操作在不同缓冲区状态下的行为汇总：

| 当前状态 | 操作  | 行为                       | 锁操作序列                               |
| :--------- | :------ | :--------------------------- | :----------------------------------------- |
| **Buffer 空**         | Read  | **阻塞** (wait_for_data)           | unlock mutex -> down(wait) -> lock mutex |
| **Buffer 满**         | Write | **阻塞** (wait_for_space)          | unlock mutex -> down(wait) -> lock mutex |
| **Buffer 非空**         | Read  | 读取数据，tail++，唤醒写者 | copy -> up(wait_space)                   |
| **Buffer 非满**         | Write | 写入数据，head++，唤醒读者 | copy -> up(wait_data)                    |
| **Writers=0**         | Read  | **返回 0 (EOF)**                           | check -> return                          |
| **Readers=0**         | Write | **返回 -E_PIPE**                           | check -> return                          |

### 3.4 竞态条件与原子性

在“检查条件”和“进入睡眠”之间存在一个经典的竞态风险：

**风险场景**：

1. 读进程持有锁，发现缓冲区空。
2. 读进程释放锁 `up(&mutex)`，准备调用 `down(&wait_for_data)`。
3.  **（上下文切换）**  此时写进程抢占 CPU。
4. 写进程获取锁，写入数据，并调用 `up(&wait_for_data)` 试图唤醒读者。
5.  **（上下文切换）**  读进程恢复运行，执行 `down(&wait_for_data)`。

**分析**：
在某些简单的条件变量实现中，如果信号丢失，读者可能会永远睡下去。但在 ucore 的信号量（Semaphore）机制下，这是**安全**的。

- 因为 `up(&wait_for_data)` 会增加信号量的计数值（count++）。
- 当读进程随后调用 `down` 时，它会发现计数值 > 0，从而不会睡眠，直接继续执行。
- 因此，ucore 的信号量机制天然解决了这种“丢失唤醒（Lost Wakeup）”的竞态问题。

### 3.5 边界状态处理

Pipe 的同步逻辑必须处理好“另一端关闭”的情况，否则会导致进程无限挂起。

1. **读端全关，写者写入**：

   - 写进程在 `pipe_write` 中检查 `readers == 0`。
   - 如果为真，不仅不应该阻塞，还应该返回错误（如 `-E_PIPE`）。在标准 UNIX 中这会触发 `SIGPIPE` 信号杀掉写进程。
2. **写端全关，读者读取**：

   - 读进程在 `pipe_read` 中检查缓冲区为空时，同时检查 `writers == 0`。
   - 如果为真，说明数据源断了，此时不应阻塞等待 `wait_for_data`，而应直接返回 `0`，表示文件结束（EOF）。
3. **唤醒责任**：

   - `pipe_close` 函数承担了重要的清理责任。当最后一个写者关闭时，它必须通过 `up(&wait_for_data)` 唤醒所有正在睡的读者，让它们醒来去发现 EOF，而不是让它们在 `wait_for_data` 上睡死。

### 3.6 进程生命周期与引用计数

Pipe 机制通常与 `fork()` 和 `dup()` 配合使用，设计时必须考虑引用计数的正确性。

1. **Fork 语义**：
   当父进程创建 Pipe 后调用 `fork()`，子进程会继承父进程打开的文件描述符表。

   - **共享 Inode**：父子进程的 `file` 结构体虽然不同（或引用计数增加），但它们最终指向的是**同一个 Pipe Inode**。
   - **计数维护**：在 `fork` 或 `file_open` 发生时，必须正确增加 `pipe_inode_info` 中的 `readers` 或 `writers` 计数。这是判断 Pipe 是否断裂（Broken）或结束（EOF）的唯一依据。
2. **多进程唤醒问题:** 
   在 `pipe_close` 阶段，如果仅使用简单的信号量 `up` 操作，可能导致“唤醒遗漏”。

   - **场景**：父进程和两个子进程都在读同一个 Pipe，写端关闭了。
   - **风险**：写端执行一次 `up`，唤醒了子进程 A，子进程 A 返回 EOF 并退出。但子进程 B 仍然在睡眠，且永远不会再被唤醒。
   - **处理**：设计必须保证在 Pipe 彻底断开（读端或写端归零）时，触发**广播式唤醒**，确保所有相关进程都能感知到状态变化并正确退出。

# 扩展练习 Challenge2：完成基于"UNIX的软连接和硬连接机制"的设计方案

如果要在ucore里加入UNIX的软连接和硬连接机制，至少需要定义哪些数据结构和接口？（接口给出语义即可，不必具体实现。数据结构的设计应当给出一个（或多个）具体的C语言struct定义。在网络上查找相关的Linux资料和实现，请在实验报告中给出设计实现"UNIX的软连接和硬连接机制"的概要设方案，你的设计应当体现出对可能出现的同步互斥问题的处理。）

## 一、概述

本设计方案基于 ucore 的四层文件系统架构，在 VFS 层和 SFS 层实现基于 UNIX 的硬链接和软连接机制。

### 1.1 Linux 实现参考

在 Linux 内核中，硬链接和软连接的特点和实现机制如下：

**硬链接**：
硬链接是指向同一个 inode 的多个文件名。它与原始文件完全平等——没有“主次”之分，所有硬链接共同拥有同一个 inode 和数据块。删除其中一个硬链接，其他链接不受影响，只有当所有硬链接（包括原始文件名）都被删除时，inode 和数据块才会被系统释放（即文件真正删除）。
- Linux 中，硬链接通过多个目录项（dentry）指向同一个 inode 实现
- inode 结构中包含 `i_nlink` 字段记录硬链接计数
- 创建硬链接时，在目录中创建新的目录项，指向目标 inode，并增加 `i_nlink` 计数
- 删除硬链接时，删除目录项，并减少 `i_nlink` 计数；当 `i_nlink` 为 0 时，inode 可以被回收
- 硬链接不能跨文件系统，因为不同文件系统的 inode 编号空间独立

**软连接**：软链接是一个独立的文件，它拥有自己的 inode，但其数据块中存储的不是文件内容，而是目标文件的路径（如 /home/user/file.txt）。访问软链接时，系统会自动跳转到目标路径指向的文件。
- Linux 中，软连接是一个特殊的文件，inode 类型为 `S_IFLNK`
- 软连接的内容（目标路径）存储在 inode 的数据块中
- 对于短路径（通常小于 60 字节），Linux 使用快速符号链接（fast symlink），将路径直接存储在 inode 的 `i_block` 数组中
- 对于长路径，路径存储在单独的数据块中
- 路径解析时，如果遇到软连接，需要递归解析目标路径，并检测循环引用



### 1.2 通用数据结构

#### 1.2.1 `struct sfs_disk_inode`（已存在，无需修改）
`struct sfs_disk_inode` 是 SFS 文件系统中存储在磁盘上的 inode 结构，用于记录文件/目录/软链接的元数据（大小、类型、硬链接数、占用块数）和数据块指针（直接块和间接块），是文件系统在磁盘上的基本表示单元。
对于该数据结构：`nlinks` 字段用于硬链接计数，多个目录项指向同一 inode 时，该值大于 1。对于软连接，`type` 为 `SFS_TYPE_LINK`（当前代码已在kern/fs/sfs/sfs.h中定义），`size` 存储目标路径长度，内容存储在数据块中。
```c
struct sfs_disk_inode {
    uint32_t size;              /* 文件大小（对于软连接，存储目标路径长度） */
    uint16_t type;              /* 文件类型：SFS_TYPE_FILE, SFS_TYPE_DIR, SFS_TYPE_LINK */
    uint16_t nlinks;            /* 硬链接计数（硬链接共享同一个 inode） */
    uint32_t blocks;            /* 占用的块数 */
    uint32_t direct[SFS_NDIRECT];  /* 直接块指针 */
    uint32_t indirect;          /* 间接块指针 */
};
```

#### 1.2.2 `struct sfs_inode`（已存在，已有同步机制）

`struct sfs_inode` 是 SFS 文件系统中内存中的 inode 结构，用于缓存磁盘上的 inode 数据，提高访问性能。该结构包含指向磁盘 inode 数据的指针 `din`、inode 编号 `ino`、脏标志 `dirty`（标记 inode 是否需要写回磁盘）、回收计数 `reclaim_count`，以及用于并发访问控制的信号量 `sem`（保护 `din` 的并发访问）。此外，该结构还包含链表节点 `inode_link` 和 `hash_link`，用于将 inode 组织到文件系统的 inode 链表和哈希表中，便于管理和快速查找。

```c
struct sfs_inode {
    struct sfs_disk_inode *din;  /* 磁盘 inode 数据 */
    uint32_t ino;                /* inode 编号 */
    bool dirty;                   /* 是否被修改（需要写回磁盘） */
    int reclaim_count;            /* 回收计数 */
    semaphore_t sem;              /* inode 级别的信号量，保护 din 的并发访问 */
    list_entry_t inode_link;      /* 文件系统 inode 链表 */
    list_entry_t hash_link;       /* inode 哈希表链表 */
};
```

#### 1.2.3 `struct sfs_fs`（已存在，已有同步机制）

`struct sfs_fs` 是 SFS 文件系统的核心结构，用于管理整个文件系统的状态和资源。该结构包含超级块 `super`（存储文件系统元数据）、设备指针 `dev`（用于磁盘 I/O 操作）、空闲块位图 `freemap`（管理磁盘块的分配和释放）、超级块脏标志 `super_dirty`（标记超级块是否需要写回磁盘）、I/O 缓冲区 `sfs_buffer`（用于非对齐 I/O 操作）等。在同步机制方面，该结构包含三个信号量：`fs_sem` 用于保护文件系统全局数据结构（如 inode 链表、哈希表），`io_sem` 用于保护磁盘 I/O 操作，`mutex_sem` 专门用于保护 link/unlink/rename 等目录操作，防止并发修改导致的不一致。此外，该结构还包含 `inode_list`（inode 链表）和 `hash_list`（inode 哈希表），用于管理所有加载到内存中的 inode。

```c
struct sfs_fs {
    struct sfs_super super;       /* 超级块 */
    struct device *dev;           /* 设备 */
    struct bitmap *freemap;       /* 空闲块位图 */
    bool super_dirty;              /* 超级块是否被修改 */
    void *sfs_buffer;             /* I/O 缓冲区 */
    semaphore_t fs_sem;            /* 文件系统级别信号量，保护全局数据结构 */
    semaphore_t io_sem;            /* I/O 操作信号量，保护磁盘 I/O */
    semaphore_t mutex_sem;         /* 互斥信号量，保护 link/unlink/rename 操作 */
    list_entry_t inode_list;       /* inode 链表 */
    list_entry_t *hash_list;       /* inode 哈希表 */
};
```

#### 1.2.4 `struct sfs_disk_entry`（已存在）

**目录项（Directory Entry）的作用**：

`struct sfs_disk_entry` 是目录项的数据结构，用于在目录中建立文件名与 inode 号的映射关系。每个目录项占用一个磁盘块（4KB），存储在目录的数据块中。

```c
struct sfs_disk_entry {
    uint32_t ino;                                   /* 指向的 inode 编号 */
    char name[SFS_MAX_FNAME_LEN + 1];               /* 目录项名称（文件名） */
};
```

硬链接通过多个 `sfs_disk_entry` 指向同一个 `ino` 实现。在创建硬链接时，系统在目标目录中创建一个新的 `sfs_disk_entry`，将该目录项的 `ino` 字段设置为目标文件的 inode 号，`name` 字段设置为硬链接的名称，然后增加目标 inode 的 `nlinks` 计数，用于记录指向该 inode 的硬链接数量。在删除硬链接时，系统从目录中删除对应的 `sfs_disk_entry`（将 `ino` 设为 0），然后减少目标 inode 的 `nlinks` 计数。如果 `nlinks` 减为 0，说明这是指向该 inode 的最后一个硬链接，此时会标记 inode 为可回收状态，但不会立即释放（因为可能还有内存引用 `ref_count > 0`），真正的资源释放由 `sfs_reclaim` 函数在 `ref_count` 也为 0 时完成，从而确保"删除原始文件，硬链接仍可用"的特性。



---

## 二、硬链接实现

### 2.1 硬链接数据结构

#### 2.1.1 扩展`struct inode_ops`（需要在`kern/fs/vfs/inode.h`中实现）

`vop_link` 函数用于在指定目录中创建硬链接。该函数接收三个参数：`dir` 是目标目录的 inode，`name` 是新创建的硬链接名称，`target` 是被链接的目标文件的 inode。函数执行时会在目录 `dir` 中创建一个名为 `name` 的目录项，该目录项指向 `target` 对应的 inode，同时会增加 `target` 的 `nlinks` 计数（具体是 `struct sfs_disk_inode` 中的 `nlinks` 字段），用于记录指向该 inode 的硬链接数量。函数成功执行时返回 0，失败时返回相应的错误码。通过这个函数，多个目录项可以共享同一个 inode，实现硬链接机制。

`vop_unlink` 函数用于在指定目录中删除硬链接或文件。该函数接收两个参数：`dir` 是父目录的 inode，`name` 是要删除的目录项名称。函数执行时会在目录 `dir` 中查找名为 `name` 的目录项，删除该目录项，并减少目标 inode 的 `nlinks` 计数（具体是 `struct sfs_disk_inode` 中的 `nlinks` 字段）。如果 `nlinks` 减为 0，说明这是最后一个硬链接，此时会标记 inode 为可回收，但不会立即释放（可能还有内存引用），真正的资源释放由 `sfs_reclaim` 完成。函数成功执行时返回 0，失败时返回相应的错误码。通过这个函数，可以实现删除硬链接时正确管理 `nlinks` 计数，确保"删除原始文件，硬链接仍可用"的特性。
```c
struct inode_ops {
    unsigned long vop_magic;
    // ... 现有操作函数 ...
    int (*vop_link)(struct inode *dir, const char *name, struct inode *target);
    int (*vop_unlink)(struct inode *dir, const char *name);
};
```



**补充宏定义**（需要在 `kern/fs/vfs/inode.h` 中实现）：

`vop_link` 和 `vop_unlink` 宏定义遵循与其他 vop 操作相同的模式，通过 `__vop_op` 宏展开，用于统一调用不同文件系统的硬链接创建和删除函数。

```c
#define vop_link(dir, name, target)                    (__vop_op(dir, link)(dir, name, target))
#define vop_unlink(dir, name)                          (__vop_op(dir, unlink)(dir, name))
```

**函数绑定**（需要在 `kern/fs/sfs/sfs_inode.c` 的 `sfs_node_dirops` 中实现）：

`vop_link` 和 `vop_unlink` 都需要绑定到目录操作集（`sfs_node_dirops`），因为硬链接的创建和删除都是在目录中操作目录项。将 `vop_link` 字段设置为 `sfs_link`，`vop_unlink` 字段设置为 `sfs_unlink`，这样当调用这些 vop 操作时，实际执行的是 SFS 文件系统层的具体实现函数。

```c
static const struct inode_ops sfs_node_dirops = {
    .vop_magic                      = VOP_MAGIC,
    .vop_open                       = sfs_opendir,
    .vop_close                      = sfs_close,
    .vop_fstat                      = sfs_fstat,
    .vop_fsync                      = sfs_fsync,
    .vop_namefile                   = sfs_namefile,
    .vop_getdirentry                = sfs_getdirentry,
    .vop_reclaim                    = sfs_reclaim,
    .vop_gettype                    = sfs_gettype,
    .vop_lookup                     = sfs_lookup,
    .vop_link                       = sfs_link,        // 绑定硬链接创建函数
    .vop_unlink                     = sfs_unlink,      // 绑定硬链接删除函数
};
```

### 2.2 硬链接接口设计

#### 2.2.1 VFS 层接口（需要在 `kern/fs/vfs/vfsfile.c` 中实现）

**创建硬链接接口：**

`vfs_link` 函数用于在 VFS 层创建硬链接。该函数接收两个参数：`old_path` 是已存在文件的路径，`new_path` 是新创建的硬链接路径。函数执行时首先解析 `old_path` 获取目标文件的 inode，然后解析 `new_path` 获取父目录的 inode 和链接名称。在创建硬链接之前，函数会进行必要的检查：首先检查目标文件是否为目录（目录不能创建硬链接），然后检查 `old_path` 和 `new_path` 是否在同一文件系统（硬链接不能跨文件系统）。检查通过后，函数调用 `vop_link` 在父目录中创建新的目录项，该目录项指向目标文件的 inode，同时会增加目标 inode 的 `nlinks` 计数，用于记录指向该 inode 的硬链接数量。

在同步互斥方面，`vfs_link` 函数通过调用底层文件系统的 `vop_link` 操作来实现，实际的锁管理由底层文件系统（如 SFS）负责。在 SFS 层的 `sfs_link` 实现中，会按照以下顺序获取锁：首先获取文件系统级别的互斥锁 `mutex_sem`（用于防止并发的 link/unlink/rename 操作），然后获取父目录的 inode 锁 `dir_sin->sem`（保护目录内容的修改），最后获取目标文件的 inode 锁 `target_sin->sem`（保护 `nlinks` 计数的更新）。所有操作完成后，按照相反的顺序释放这些锁，确保操作的原子性和并发安全。

```c
int vfs_link(char *old_path, char *new_path);
```

**删除硬链接接口：**

`vfs_unlink` 函数用于在 VFS 层删除硬链接或文件。该函数接收一个参数 `path`，表示要删除的文件或硬链接的路径。函数执行时首先解析 `path` 获取父目录的 inode 和文件名，然后调用 `vop_unlink` 在父目录中删除对应的目录项。删除目录项后，函数会减少目标 inode 的 `nlinks` 计数。如果 `nlinks` 减为 0，说明这是指向该 inode 的最后一个硬链接，此时会标记 inode 为可回收状态，但不会立即释放（因为可能还有内存引用 `ref_count > 0`），真正的资源释放由 `sfs_reclaim` 函数在 `ref_count` 也为 0 时完成。需要注意的是，删除硬链接和删除文件使用同一个接口，区别在于删除后 `nlinks` 是否减为 0：如果 `nlinks` 减为 0，则文件被真正删除；如果 `nlinks` 仍大于 0，则只是删除了一个硬链接，文件内容仍然可以通过其他硬链接访问。

在同步互斥方面，`vfs_unlink` 函数通过调用底层文件系统的 `vop_unlink` 操作来实现，实际的锁管理由底层文件系统（如 SFS）负责。在 SFS 层的 `sfs_unlink` 实现中，会按照以下顺序获取锁：首先获取文件系统级别的互斥锁 `mutex_sem`（用于防止并发的 link/unlink/rename 操作），然后获取父目录的 inode 锁 `dir_sin->sem`（保护目录内容的修改），在查找到目标目录项后获取目标文件的 inode 锁 `target_sin->sem`（保护 `nlinks` 计数的更新）。删除目录项和减少 `nlinks` 计数必须在同一临界区内完成，以保证原子性。所有操作完成后，按照相反的顺序释放这些锁，确保操作的并发安全。

```c
int vfs_unlink(char *path);
```

#### 2.2.2 SFS 层接口（在 `kern/fs/sfs/sfs_inode.c` 中实现）

`sfs_link` 函数是 SFS 层硬链接实现的完整带锁版本。该函数接收三个参数：`dir` 是目标目录的 inode，`name` 是新创建的硬链接名称，`target` 是被链接的目标文件的 inode。函数执行时首先进行参数检查：检查 `target` 是否为目录（目录不能创建硬链接），然后检查 `target` 和 `dir` 是否在同一文件系统（硬链接不能跨文件系统）。检查通过后，函数按照以下顺序获取必要的锁以确保并发安全：首先获取文件系统级别的互斥锁 `sfs_fs->mutex_sem`（用于保护 link/unlink/rename 操作，防止并发修改导致的不一致），然后获取目录的 inode 锁 `dir_sin->sem`（保护目录内容的修改），最后获取目标文件的 inode 锁 `target_sin->sem`（保护 `nlinks` 计数的更新）。获取锁后，函数在目录 `dir` 中查找空闲的目录项槽位，然后调用 `sfs_dirent_link_nolock` 在指定槽位创建新的目录项，该目录项指向 `target` 的 inode 号。创建目录项成功后，函数增加 `target` 的 `nlinks` 计数（这是硬链接管理的核心步骤），并标记目录和 `target` inode 为脏（`dirty = 1`），表示它们的数据已修改，需要写回磁盘。所有操作完成后，函数按照相反的顺序释放所有锁，确保操作的原子性和并发安全。

`sfs_link` 会调用底层的无锁函数 `sfs_dirent_link_nolock` 来实际创建目录项，无锁版本可以被其他需要批量操作的函数复用。

```c
static int sfs_link(struct inode *dir, const char *name, struct inode *target);
```
`sfs_dirent_link_nolock` 函数是底层的目录项创建函数，只负责在指定槽位写入目录项数据。该函数接收五个参数：`sfs` 是文件系统结构，`sin` 是目录的 sfs_inode，`slot` 是目录项槽位索引，`target_sin` 是目标文件的 sfs_inode，`name` 是目录项名称。这是一个无锁版本，假设调用者已经获取了必要的锁（`mutex_sem`、`dir_sin->sem`、`target_sin->sem`），因此函数内部不需要再进行加锁操作。该函数被 `sfs_link` 调用，`sfs_link` 负责获取锁、检查参数、查找槽位，然后调用此函数实际创建目录项。

```c
static int sfs_dirent_link_nolock(struct sfs_fs *sfs, struct sfs_inode *sin, 
                                   int slot, struct sfs_inode *target_sin, 
                                   const char *name);
```
`sfs_unlink` 函数是 SFS 层删除链接实现的完整带锁版本。该函数接收两个参数：`dir` 是父目录的 inode，`name` 是要删除的目录项名称。函数执行时首先按照以下顺序获取必要的锁以确保并发安全：首先获取文件系统级别的互斥锁 `sfs_fs->mutex_sem`（用于保护 link/unlink/rename 操作），然后获取目录的 inode 锁 `dir_sin->sem`（保护目录内容的修改）。获取锁后，函数在目录中查找名为 `name` 的目录项，如果找到则调用 `sfs_dirent_unlink_nolock` 删除目录项并获取目标 inode。删除目录项后，函数获取目标文件的 inode 锁 `target_sin->sem`（保护 `nlinks` 计数的更新），然后减少目标 inode 的 `nlinks` 计数（这是硬链接管理的核心步骤）。如果 `nlinks` 减为 0，说明这是指向该 inode 的最后一个硬链接，此时会标记 inode 为可回收状态，但不会立即释放（因为可能还有内存引用 `ref_count > 0`）。函数标记目录和目标 inode 为脏（`dirty = 1`），表示它们的数据已修改，需要写回磁盘。所有操作完成后，函数按照相反的顺序释放所有锁。如果 `nlinks` 为 0，函数在释放锁后减少目标 inode 的引用计数（通过调用 `vop_ref_dec`），当 `ref_count` 也为 0 时，会触发 `sfs_reclaim` 来真正释放 inode 占用的磁盘块和内存资源。

`sfs_unlink` 调用底层的无锁函数 `sfs_dirent_unlink_nolock` 来实际删除目录项，无锁版本可以被其他需要批量操作的函数复用。删除目录项和减少 `nlinks` 计数必须在同一临界区内完成，以保证原子性。当 `nlinks` 减为 0 时，`sfs_unlink` 会调用 `vop_ref_dec` 减少目标 inode 的引用计数，当 `ref_count` 也为 0 时，会触发 `sfs_reclaim` 函数（在 `kern/fs/sfs/sfs_inode.c` 中已实现）。`sfs_reclaim` 函数会在 inode 的引用计数为 0 时被调用，它检查 `nlinks` 是否为 0，只有当 `nlinks == 0` 时才真正释放 inode 占用的磁盘资源（包括截断文件释放所有数据块、释放 inode 块和间接块），从而实现"删除原始文件，硬链接仍可用"的特性。

```c
static int sfs_unlink(struct inode *dir, const char *name);
```
`sfs_dirent_unlink_nolock` 函数是底层的目录项删除函数，只负责从指定槽位删除目录项并返回目标 inode。该函数接收四个参数：`sfs` 是文件系统结构，`sin` 是目录的 sfs_inode，`slot` 是目录项槽位索引，`target_sin` 是目标文件的 sfs_inode（输出参数）。这是一个无锁版本，假设调用者已经获取了必要的锁（`mutex_sem`、`dir_sin->sem`），因此函数内部不需要再进行加锁操作。该函数被 `sfs_unlink` 调用，`sfs_unlink` 负责获取锁、查找目录项，然后调用此函数实际删除目录项。

```c
static int sfs_dirent_unlink_nolock(struct sfs_fs *sfs, struct sfs_inode *sin, 
                                     int slot, struct sfs_inode **target_sin);
```

#### 2.2.3 系统调用接口（在 `kern/fs/sysfile.c` 中实现）

**创建硬链接系统调用：**

`sysfile_link` 函数是创建硬链接的系统调用接口。该函数接收两个参数：`path1` 是已存在文件的路径，`path2` 是新创建的硬链接路径。函数执行时首先将用户空间传入的路径字符串复制到内核空间（通过 `copy_path` 函数），然后调用 VFS 层的 `vfs_link` 函数来实际执行硬链接创建操作。`vfs_link` 会解析路径、检查参数、调用底层文件系统的 `vop_link` 操作，最终在目标目录中创建新的目录项指向目标文件的 inode，并增加目标 inode 的 `nlinks` 计数。操作完成后，函数释放临时分配的内核空间路径字符串，并返回操作结果。

```c
int sysfile_link(const char *path1, const char *path2);
```

**删除硬链接系统调用：**

`sysfile_unlink` 函数是删除硬链接或文件的系统调用接口。该函数接收一个参数 `path`，表示要删除的文件或硬链接的路径。该函数已经在 `kern/fs/sysfile.c` 中实现，函数执行时首先将用户空间传入的路径字符串复制到内核空间（通过 `copy_path` 函数），然后调用 VFS 层的 `vfs_unlink` 函数来实际执行删除操作。`vfs_unlink` 会解析路径、调用底层文件系统的 `vop_unlink` 操作，最终在父目录中删除对应的目录项，并减少目标 inode 的 `nlinks` 计数。如果 `nlinks` 减为 0，说明这是最后一个硬链接，文件会被真正删除；如果 `nlinks` 仍大于 0，则只是删除了一个硬链接，文件内容仍然可以通过其他硬链接访问。操作完成后，函数释放临时分配的内核空间路径字符串，并返回操作结果。该函数遵循 POSIX 标准的 `unlink()` 系统调用接口规范，删除硬链接和删除文件使用同一个系统调用，区别在于删除后 `nlinks` 是否减为 0。

```c
int sysfile_unlink(const char *path);
```

### 2.3 硬链接同步互斥设计

硬链接的创建和删除操作需要实现加锁/解锁函数来操作 `mutex_sem`。需要在 `kern/fs/sfs/sfs_lock.c` 中实现 `lock_sfs_mutex` 和 `unlock_sfs_mutex` 两个函数。`lock_sfs_mutex` 函数用于锁定文件系统互斥信号量，通过调用 `down(&(sfs->mutex_sem))` 来获取 `mutex_sem`，防止并发的 link/unlink/rename 操作导致的不一致。`unlock_sfs_mutex` 函数用于解锁文件系统互斥信号量，通过调用 `up(&(sfs->mutex_sem))` 来释放 `mutex_sem`，允许其他等待的操作继续执行。这两个函数配合使用，确保硬链接相关操作的原子性和并发安全。

```c
void lock_sfs_mutex(struct sfs_fs *sfs) {
    down(&(sfs->mutex_sem));
}

void unlock_sfs_mutex(struct sfs_fs *sfs) {
    up(&(sfs->mutex_sem));
}
```

#### 2.3.1 锁的层次结构

ucore SFS 文件系统采用多层次的锁机制：

```
文件系统级别锁 (mutex_sem)
    ↓
目录 inode 锁 (sin->sem)
    ↓
目标文件 inode 锁 (target_sin->sem)
```

#### 2.3.2 创建硬链接 (`sfs_link`)

在创建硬链接时，`sfs_link` 函数采用多层次的锁机制来保证操作的原子性和并发安全。函数首先进行参数检查：检查目标文件是否为目录（目录不能创建硬链接），然后检查目标文件和目录是否在同一文件系统（硬链接不能跨文件系统）。检查通过后，函数按照固定的顺序获取锁：首先获取文件系统级别的互斥锁 `mutex_sem`（用于保护整个 link 操作，防止与其他 link/unlink/rename 操作并发），然后获取目录的 inode 锁 `dir_sin->sem`（保护目录内容的修改），最后获取目标文件的 inode 锁 `target_sin->sem`（保护 `nlinks` 计数的更新）。获取锁后，函数在目录中查找空闲的目录项槽位，如果目录项已存在则返回错误。找到空闲槽位后，函数调用 `sfs_dirent_link_nolock` 在指定槽位创建新的目录项，该目录项指向目标文件的 inode 号。创建目录项成功后，函数立即增加目标 inode 的 `nlinks` 计数（这是硬链接管理的核心步骤），并标记目录和目标 inode 为脏（`dirty = 1`），表示它们的数据已修改，需要写回磁盘。所有操作完成后，函数按照相反的顺序释放所有锁，确保操作的原子性和并发安全。


#### 2.3.3 删除硬链接 (`sfs_unlink`)

在删除硬链接时，`sfs_unlink` 函数同样采用多层次的锁机制来保证操作的原子性和并发安全。函数首先按照固定的顺序获取锁：首先获取文件系统级别的互斥锁 `mutex_sem`（用于保护整个 unlink 操作），然后获取目录的 inode 锁 `dir_sin->sem`（保护目录内容的修改）。获取锁后，函数在目录中查找名为 `name` 的目录项，如果不存在则返回错误。找到目录项后，函数调用 `sfs_dirent_unlink_nolock` 删除目录项并获取目标 inode。删除目录项后，函数获取目标文件的 inode 锁 `target_sin->sem`（保护 `nlinks` 计数的更新），然后减少目标 inode 的 `nlinks` 计数（这是硬链接管理的核心步骤）。`nlinks` 的递减必须是原子操作，在 `mutex_sem` 和 inode 锁的保护下完成。如果 `nlinks` 减为 0，说明这是指向该 inode 的最后一个硬链接，此时会标记 inode 为可回收状态，但不会立即释放（因为可能还有内存引用 `ref_count > 0`）。函数标记目录和目标 inode 为脏（`dirty = 1`），表示它们的数据已修改，需要写回磁盘。所有操作完成后，函数按照相反的顺序释放所有锁。如果 `nlinks` 为 0，函数在释放锁后减少目标 inode 的引用计数（通过调用 `vop_ref_dec`），当 `ref_count` 也为 0 时，会触发 `sfs_reclaim` 来真正释放 inode 占用的磁盘块和内存资源。

**与 `sfs_reclaim` 的配合**：

`sfs_reclaim` 函数（在 `kern/fs/sfs/sfs_inode.c` 中已实现）会在 inode 的引用计数（ref_count）为 0 时被调用。该函数检查 `nlinks` 是否为 0，只有当 `nlinks == 0` 时才真正释放 inode 占用的磁盘资源，包括截断文件释放所有数据块、释放 inode 块和间接块。工作流程如下：`sfs_unlink` 删除目录项并减少 `nlinks`；如果 `nlinks == 0`，调用 `vop_ref_dec(target_sin)` 减少引用计数；当 `ref_count` 也为 0 时，触发 `sfs_reclaim`；`sfs_reclaim` 检查 `nlinks == 0`，真正释放磁盘资源。这样确保了"删除原始文件，硬链接仍可用"的特性：只要还有其他硬链接（nlinks > 0），inode 就不会被释放。
#### 2.3.4 硬链接计数的原子更新

硬链接计数的更新必须在锁保护下进行，以确保原子性。在创建硬链接时，`nlinks` 的递增操作必须在获取文件系统级别的互斥锁 `mutex_sem` 和目标文件的 inode 锁 `target_sin->sem` 之后进行。这样可以防止多个线程同时修改同一个 inode 的 `nlinks` 计数，避免数据竞争和不一致状态。更新完成后，需要标记 inode 为脏（`dirty = 1`），表示数据已修改，需要写回磁盘。最后按照相反的顺序释放锁，确保操作的完整性。

```c
// 在 mutex_sem 保护下，nlinks 的更新是原子的
lock_sfs_mutex(sfs);
lock_sin(target_sin);
target_sin->din->nlinks++;  // 原子操作（在锁保护下）
target_sin->dirty = 1;
unlock_sin(target_sin);
unlock_sfs_mutex(sfs);
```

#### 2.3.5 目录项创建的原子性

目录项的创建和 `nlinks` 的更新必须在同一临界区内完成，确保原子性。如果目录项创建成功但 `nlinks` 更新失败，会导致不一致状态：目录中存在指向该 inode 的目录项，但 `nlinks` 计数没有增加，这会导致后续删除操作时计数错误。因此，在创建硬链接时，需要先获取文件系统级别的互斥锁 `mutex_sem`、目录的 inode 锁 `dir_sin->sem` 和目标文件的 inode 锁 `target_sin->sem`，然后在同一临界区内依次执行目录项创建和 `nlinks` 更新操作。使用 `mutex_sem` 确保同一时刻只有一个 link/unlink 操作在进行，进一步保证了操作的原子性和一致性。

```c
// 目录项的创建和 nlinks 的更新必须在同一临界区内
lock_sfs_mutex(sfs);
lock_sin(dir_sin);
lock_sin(target_sin);

// 原子操作：创建目录项 + 更新 nlinks
sfs_dirent_link_nolock(...);
target_sin->din->nlinks++;
dir_sin->dirty = 1;
target_sin->dirty = 1;

unlock_sin(target_sin);
unlock_sin(dir_sin);
unlock_sfs_mutex(sfs);
```

### 2.4 硬链接错误处理

硬链接错误情况：
- `-E_EXIST`: 新路径已存在
- `-E_NOTDIR`: 父目录不是目录
- `-E_ISDIR`: 目标文件是目录（目录不能创建硬链接）
- `-E_XDEV`: 跨文件系统链接（硬链接不能跨文件系统）
- `-E_NOENT`: 目标文件不存在
- `-E_NOSPC`: 目录已满，无空闲槽位



---

## 三、软连接实现

### 3.1 软连接数据结构

#### 3.1.1 扩展 `struct inode_ops`（需要在 `kern/fs/vfs/inode.h` 中实现）

`vop_symlink` 函数用于在指定目录中创建软链接。该函数接收三个参数：`dir` 是目标目录的 inode，`name` 是新创建的软链接名称，`target_path` 是目标路径字符串（可以是相对或绝对路径）。函数执行时会在目录 `dir` 中创建一个类型为 `SFS_TYPE_LINK` 的文件，该文件的数据块中存储 `target_path` 字符串，文件的 `size` 字段设置为目标路径的长度。函数成功执行时返回 0，失败时返回相应的错误码。通过这个函数，可以创建指向目标路径的软链接，软链接是一个独立的文件，拥有自己的 inode，其内容存储目标路径字符串，而不是指向目标 inode。

`vop_readlink` 函数用于读取软链接的目标路径。该函数接收两个参数：`node` 是软链接的 inode，`iob` 是 I/O 缓冲区，用于存储读取的目标路径。函数执行时首先检查 inode 的类型是否为 `SFS_TYPE_LINK`，如果是，则从软链接文件的数据块中读取存储的目标路径字符串，并将路径字符串写入 `iob` 缓冲区。函数成功执行时返回读取的字节数，失败时返回相应的错误码。通过这个函数，可以获取软链接指向的目标路径，用于后续的路径解析和文件访问。

此处额外说明一下，软链接的删除不需要单独的操作函数，因为软链接本质上是一个独立的文件（类型为 `SFS_TYPE_LINK`），删除软链接就是删除这个文件。因此，软链接的删除复用已有的 `vop_unlink` 操作（在硬链接部分已定义），通过 `vfs_unlink` 函数调用，与删除硬链接和普通文件使用同一个接口。删除软链接时，系统会从目录中删除对应的目录项，然后释放软链接 inode 占用的数据块和 inode 块（软链接的 `nlinks` 始终为 1，不存在硬链接计数问题）。
```c
struct inode_ops {
    unsigned long vop_magic;
    // ... 现有操作函数 ...
    int (*vop_symlink)(struct inode *dir, const char *name, const char *target_path);
    int (*vop_readlink)(struct inode *node, struct iobuf *iob);
};
```

**补充宏定义**（需要在 `kern/fs/vfs/inode.h` 中实现）：

`vop_symlink` 和 `vop_readlink` 宏定义遵循与其他 vop 操作相同的模式，通过 `__vop_op` 宏展开，用于统一调用不同文件系统的软链接创建和读取函数。

```c
#define vop_symlink(dir, name, target_path)            (__vop_op(dir, symlink)(dir, name, target_path))
#define vop_readlink(node, iob)                        (__vop_op(node, readlink)(node, iob))
```

**函数绑定**（需要在 `kern/fs/sfs/sfs_inode.c` 中实现）：

`vop_symlink` 需要绑定到目录操作集（`sfs_node_dirops`），因为软链接的创建是在目录中操作目录项。`vop_readlink` 需要绑定到文件操作集（`sfs_node_fileops`），因为读取软链接是从 inode 读取数据。将 `vop_symlink` 字段设置为 `sfs_symlink`，`vop_readlink` 字段设置为 `sfs_readlink`，这样当调用这些 vop 操作时，实际执行的是 SFS 文件系统层的具体实现函数。

```c
static const struct inode_ops sfs_node_dirops = {
    .vop_magic                      = VOP_MAGIC,
    // ... 其他现有操作函数 ...
    .vop_symlink                    = sfs_symlink,      // 绑定软链接创建函数
};

static const struct inode_ops sfs_node_fileops = {
    .vop_magic                      = VOP_MAGIC,
    // ... 其他现有操作函数 ...
    .vop_readlink                   = sfs_readlink,     // 绑定软链接读取函数
};
```


#### 3.1.2 路径解析相关数据结构（用于防止软连接循环）

软链接的路径解析需要防止循环引用问题。当软链接 A 指向软链接 B，软链接 B 又指向软链接 A 时，如果不加限制，路径解析会陷入无限递归。因此，设计了 `symlink_resolve_ctx` 结构来跟踪解析过程：`depth` 字段记录当前解析深度，`visited_inos` 数组记录已访问的 inode 编号，`visited_count` 记录已访问的 inode 数量。`SFS_MAX_SYMLINK_DEPTH` 定义了最大解析深度（32），当解析深度超过此值或检测到已访问的 inode 时，说明存在循环引用，应返回错误。这样可以在路径解析时检测并防止软链接的循环引用。

```c
#define SFS_MAX_SYMLINK_DEPTH    32  /* 最大软连接解析深度，防止循环引用 */

struct symlink_resolve_ctx {
    int depth;                     /* 当前解析深度 */
    uint32_t visited_inos[SFS_MAX_SYMLINK_DEPTH];  /* 已访问的 inode 编号（用于检测循环） */
    int visited_count;             /* 已访问的 inode 数量 */
};
```

### 3.2 软连接接口设计

#### 3.2.1 VFS 层接口（在 `kern/fs/vfs/vfsfile.c` 中实现）

**创建软链接接口：**

`vfs_symlink` 函数用于在 VFS 层创建软链接。该函数接收两个参数：`target_path` 是目标路径（可以是相对或绝对路径），`link_path` 是软链接的路径。函数执行时首先解析 `link_path` 获取父目录的 inode 和链接名称，然后在父目录中创建一个类型为 `SFS_TYPE_LINK` 的新文件，将 `target_path` 字符串写入新文件的数据块，并设置文件的 `size` 为目标路径长度。函数成功执行时返回 0，失败时返回相应的错误码。

在同步互斥方面，`vfs_symlink` 函数通过调用底层文件系统的 `vop_symlink` 操作来实现，实际的锁管理由底层文件系统（如 SFS）负责。在 SFS 层的 `sfs_symlink` 实现中，会按照以下顺序获取锁：首先获取文件系统级别的互斥锁 `mutex_sem`（用于保护目录操作，防止并发修改导致的不一致），然后获取父目录的 inode 锁 `dir_sin->sem`（保护目录内容的修改）。所有操作完成后，按照相反的顺序释放这些锁，确保操作的原子性和并发安全。

```c
int vfs_symlink(char *target_path, char *link_path);
```

**读取软链接接口：**

`vfs_readlink` 函数用于在 VFS 层读取软链接的目标路径。该函数接收两个参数：`path` 是软链接的路径，`iob` 是 I/O 缓冲区，用于存储读取的目标路径。函数执行时首先解析 `path` 获取软链接的 inode，然后检查 inode 类型是否为 `SFS_TYPE_LINK`，如果是，则调用 `vop_readlink` 从软链接文件的数据块中读取目标路径字符串，并将路径字符串写入 `iob` 缓冲区。函数成功执行时返回读取的字节数，失败时返回相应的错误码。

在同步互斥方面，`vfs_readlink` 函数通过调用底层文件系统的 `vop_readlink` 操作来实现，实际的锁管理由底层文件系统（如 SFS）负责。在 SFS 层的 `sfs_readlink` 实现中，只需要获取软链接 inode 的锁 `sin->sem`（保护读取操作），不需要文件系统级别的锁，允许多个进程同时读取同一个软链接。读取操作完成后释放 inode 锁。

```c
int vfs_readlink(char *path, struct iobuf *iob);
```

**路径解析接口（自动处理软链接）：**

`vfs_lookup_symlink` 函数用于解析路径，自动处理软链接。该函数接收三个参数：`path` 是要解析的路径，`node_store` 是输出参数，用于存储解析后的 inode，`max_depth` 是最大解析深度（防止循环引用）。函数执行时解析路径，如果遇到软链接，则递归解析目标路径，通过 `visited_inos` 数组检测循环引用（如果检测到已访问的 inode 或解析深度超过 `max_depth`，则返回循环引用错误），最终返回最终指向的文件或目录的 inode。函数成功执行时返回 0，失败时返回相应的错误码。

在同步互斥方面，`vfs_lookup_symlink` 函数在解析过程中需要获取每个 inode 的锁，但每次只持有一个 inode 的锁，避免死锁。具体来说，当遇到软链接时，先获取当前软链接 inode 的锁，读取目标路径后立即释放该锁，然后递归解析目标路径。

```c
int vfs_lookup_symlink(char *path, struct inode **node_store, int max_depth);
```

#### 3.2.2 SFS 层接口（在 `kern/fs/sfs/sfs_inode.c` 中实现）

`sfs_symlink` 函数是 SFS 层软链接实现的完整带锁版本。该函数接收三个参数：`dir` 是目标目录的 inode，`name` 是新创建的软链接名称，`target_path` 是目标路径字符串。函数执行时首先按照以下顺序获取必要的锁以确保并发安全：首先获取文件系统级别的互斥锁 `sfs_fs->mutex_sem`（用于保护目录操作，防止并发修改导致的不一致），然后获取目录的 inode 锁 `dir_sin->sem`（保护目录内容的修改）。获取锁后，函数分配新的 inode 和磁盘块，初始化 inode 并设置 `type` 为 `SFS_TYPE_LINK`，将 `target_path` 字符串写入 inode 的数据块，设置 inode 的 `size` 为目标路径长度，最后在目录 `dir` 中创建目录项，指向新创建的软链接 inode。所有操作完成后，函数按照相反的顺序释放所有锁，确保操作的原子性和并发安全。需要注意的是，新创建的软链接 inode 在加入哈希表前不需要锁保护，因为此时还没有其他线程可以访问它。

```c
static int sfs_symlink(struct inode *dir, const char *name, const char *target_path);
```

`sfs_readlink` 函数是 SFS 层读取软链接实现的完整带锁版本。该函数接收两个参数：`node` 是软链接的 inode，`iob` 是 I/O 缓冲区，用于存储读取的目标路径。函数执行时首先获取软链接 inode 的锁 `sin->sem`（保护读取操作），然后检查 inode 的类型是否为 `SFS_TYPE_LINK`，如果不是则返回错误。检查通过后，函数从软链接 inode 的数据块中读取目标路径字符串，并将路径字符串写入 `iob` 缓冲区。读取操作完成后，函数释放 inode 锁。函数成功执行时返回读取的字节数，失败时返回相应的错误码。读取操作只需要 inode 级别的锁，不需要文件系统级别的锁，允许多个进程同时读取同一个软链接。

```c
static int sfs_readlink(struct inode *node, struct iobuf *iob);
```

#### 3.2.3 系统调用接口（在 `kern/fs/sysfile.c` 中实现）

**创建软链接系统调用：**

`sysfile_symlink` 函数是创建软链接的系统调用接口。该函数接收两个参数：`target` 是目标路径（可以是相对或绝对路径），`linkpath` 是软链接的路径。函数执行时首先将用户空间传入的路径字符串复制到内核空间（通过 `copy_path` 函数），然后调用 VFS 层的 `vfs_symlink` 函数来实际执行软链接创建操作。`vfs_symlink` 会解析路径、调用底层文件系统的 `vop_symlink` 操作，最终在目标目录中创建一个类型为 `SFS_TYPE_LINK` 的文件，并将目标路径字符串写入文件的数据块。操作完成后，函数释放临时分配的内核空间路径字符串，并返回操作结果。该函数遵循 POSIX 标准的 `symlink()` 系统调用接口规范。

在同步互斥方面，`sysfile_symlink` 函数通过调用 VFS 层的 `vfs_symlink` 来实现，实际的锁管理由底层文件系统（如 SFS）负责。在 SFS 层的 `sfs_symlink` 实现中，会按照以下顺序获取锁：首先获取文件系统级别的互斥锁 `mutex_sem`（用于保护目录操作），然后获取父目录的 inode 锁 `dir_sin->sem`（保护目录内容的修改）。所有操作完成后，按照相反的顺序释放这些锁，确保操作的原子性和并发安全。

```c
int sysfile_symlink(const char *target, const char *linkpath);
```

**读取软链接系统调用：**

`sysfile_readlink` 函数是读取软链接的系统调用接口。该函数接收三个参数：`path` 是软链接的路径，`buf` 是用户空间缓冲区，`bufsiz` 是缓冲区大小。函数执行时首先将用户空间传入的路径字符串复制到内核空间（通过 `copy_path` 函数），然后调用 VFS 层的 `vfs_readlink` 函数来实际执行读取操作。`vfs_readlink` 会解析路径、检查 inode 类型、调用底层文件系统的 `vop_readlink` 操作，从软链接文件的数据块中读取目标路径字符串，并将路径字符串写入内核缓冲区，最后将数据复制到用户空间的 `buf` 缓冲区。操作完成后，函数释放临时分配的内核空间路径字符串，并返回读取的字节数。该函数遵循 POSIX 标准的 `readlink()` 系统调用接口规范。

在同步互斥方面，`sysfile_readlink` 函数通过调用 VFS 层的 `vfs_readlink` 来实现，实际的锁管理由底层文件系统（如 SFS）负责。在 SFS 层的 `sfs_readlink` 实现中，只需要获取软链接 inode 的锁 `sin->sem`（保护读取操作），不需要文件系统级别的锁，允许多个进程同时读取同一个软链接。读取操作完成后释放 inode 锁。

```c
int sysfile_readlink(const char *path, char *buf, size_t bufsiz);
```

此处额外说明一下，软链接的删除不需要单独的系统调用接口，因为软链接本质上是一个独立的文件（类型为 `SFS_TYPE_LINK`），删除软链接就是删除这个文件。因此，软链接的删除复用已有的 `sysfile_unlink` 系统调用（在硬链接部分已定义），该函数调用 `vfs_unlink` 来删除软链接，与删除硬链接和普通文件使用同一个系统调用接口。删除软链接时，系统会从目录中删除对应的目录项，然后释放软链接 inode 占用的数据块和 inode 块（软链接的 `nlinks` 始终为 1，不存在硬链接计数问题）。





### 3.3 软连接同步互斥设计

软链接的同步互斥设计总结如下：

**创建软链接的同步互斥**：在 `sfs_symlink` 实现中，按照以下顺序获取锁：首先获取文件系统级别的互斥锁 `mutex_sem`（用于保护目录操作，防止并发修改导致的不一致），然后获取目录的 inode 锁 `dir_sin->sem`（保护目录内容的修改）。新创建的软链接 inode 在加入哈希表前不需要锁保护，因为此时还没有其他线程可以访问它。软链接的创建只需要目录锁，不需要目标路径的锁（因为目标路径可能不存在）。所有操作完成后，按照相反的顺序释放这些锁，确保操作的原子性和并发安全。

**读取软链接的同步互斥**：在 `sfs_readlink` 实现中，只需要获取软链接 inode 的锁 `sin->sem`（保护读取操作），不需要文件系统级别的锁。这样设计允许多个进程同时读取同一个软链接，提高了并发性能。读取操作完成后释放 inode 锁。

**路径解析的同步互斥**：在 `vfs_lookup_symlink` 实现中，每次只持有一个 inode 的锁，避免死锁。具体来说，当遇到软链接时，先获取当前软链接 inode 的锁，读取目标路径后立即释放该锁，然后递归解析目标路径。这样设计可以避免在路径解析过程中持有多个 inode 锁，降低死锁风险，同时保证路径解析的正确性。路径解析过程中使用深度限制和访问记录（`visited_inos` 数组）防止循环引用，当检测到循环引用或解析深度超过限制时，返回循环引用错误。

### 3.4 软连接错误处理

软连接错误情况：
- `-E_EXIST`: 软连接路径已存在
- `-E_NOTDIR`: 父目录不是目录
- `-E_NAMETOOLONG`: 目标路径过长
- `-E_NOSPC`: 磁盘空间不足
- `-ELOOP`: 软连接循环引用（在路径解析时）

---

