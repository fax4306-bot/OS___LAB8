#include <proc.h>
#include <kmalloc.h>
#include <string.h>
#include <sync.h>
#include <pmm.h>
#include <error.h>
#include <sched.h>
#include <elf.h>
#include <vmm.h>
#include <trap.h>
#include <stdio.h>
#include <stdlib.h>
#include <assert.h>
#include <unistd.h>
#include <fs.h>
#include <vfs.h>
#include <sysfile.h>
/* ------------- process/thread mechanism design&implementation -------------
(an simplified Linux process/thread mechanism )
introduction:
  ucore implements a simple process/thread mechanism. process contains the independent memory sapce, at least one threads
for execution, the kernel data(for management), processor state (for context switch), files(in lab6), etc. ucore needs to
manage all these details efficiently. In ucore, a thread is just a special kind of process(share process's memory).
------------------------------
process state       :     meaning               -- reason
    PROC_UNINIT     :   uninitialized           -- alloc_proc
    PROC_SLEEPING   :   sleeping                -- try_free_pages, do_wait, do_sleep
    PROC_RUNNABLE   :   runnable(maybe running) -- proc_init, wakeup_proc,
    PROC_ZOMBIE     :   almost dead             -- do_exit

-----------------------------
process state changing:

  alloc_proc                                 RUNNING
      +                                   +--<----<--+
      +                                   + proc_run +
      V                                   +-->---->--+
PROC_UNINIT -- proc_init/wakeup_proc --> PROC_RUNNABLE -- try_free_pages/do_wait/do_sleep --> PROC_SLEEPING --
                                           A      +                                                           +
                                           |      +--- do_exit --> PROC_ZOMBIE                                +
                                           +                                                                  +
                                           -----------------------wakeup_proc----------------------------------
-----------------------------
process relations
parent:           proc->parent  (proc is children)
children:         proc->cptr    (proc is parent)
older sibling:    proc->optr    (proc is younger sibling)
younger sibling:  proc->yptr    (proc is older sibling)
-----------------------------
related syscall for process:
SYS_exit        : process exit,                           -->do_exit
SYS_fork        : create child process, dup mm            -->do_fork-->wakeup_proc
SYS_wait        : wait process                            -->do_wait
SYS_exec        : after fork, process execute a program   -->load a program and refresh the mm
SYS_clone       : create child thread                     -->do_fork-->wakeup_proc
SYS_yield       : process flag itself need resecheduling, -- proc->need_sched=1, then scheduler will rescheule this process
SYS_sleep       : process sleep                           -->do_sleep
SYS_kill        : kill process                            -->do_kill-->proc->flags |= PF_EXITING
                                                                 -->wakeup_proc-->do_wait-->do_exit
SYS_getpid      : get the process's pid

*/

// the process set's list
list_entry_t proc_list;

#define HASH_SHIFT 10
#define HASH_LIST_SIZE (1 << HASH_SHIFT)
#define pid_hashfn(x) (hash32(x, HASH_SHIFT))

// has list for process set based on pid
static list_entry_t hash_list[HASH_LIST_SIZE];

// idle proc
struct proc_struct *idleproc = NULL;
// init proc
struct proc_struct *initproc = NULL;
// current proc
struct proc_struct *current = NULL;

static int nr_process = 0;

void kernel_thread_entry(void);
void forkrets(struct trapframe *tf);
void switch_to(struct context *from, struct context *to);

// alloc_proc - alloc a proc_struct and init all fields of proc_struct
static struct proc_struct *
alloc_proc(void)
{
    struct proc_struct *proc = kmalloc(sizeof(struct proc_struct));
    if (proc != NULL)
    {
        // LAB4:填写你在lab4中实现的代码 已填写
        /*
         * below fields in proc_struct need to be initialized
         *       enum proc_state state;                      // Process state
         *       int pid;                                    // Process ID
         *       int runs;                                   // the running times of Proces
         *       uintptr_t kstack;                           // Process kernel stack
         *       volatile bool need_resched;                 // bool value: need to be rescheduled to release CPU?
         *       struct proc_struct *parent;                 // the parent process
         *       struct mm_struct *mm;                       // Process's memory management field
         *       struct context context;                     // Switch here to run process
         *       struct trapframe *tf;                       // Trap frame for current interrupt
         *       uintptr_t pgdir;                            // the base addr of Page Directroy Table(PDT)
         *       uint32_t flags;                             // Process flag
         *       char name[PROC_NAME_LEN + 1];               // Process name
         */

        // LAB5:填写你在lab5中实现的代码 (update LAB4 steps)已填写
        /*
         * below fields(add in LAB5) in proc_struct need to be initialized
         *       uint32_t wait_state;                        // waiting state
         *       struct proc_struct *cptr, *yptr, *optr;     // relations between processes
         */

        // LAB6:填写你在lab6中实现的代码 (update LAB5 steps)已填写
        /*
         * below fields(add in LAB6) in proc_struct need to be initialized
         *       struct run_queue *rq;                       // run queue contains Process
         *       list_entry_t run_link;                      // the entry linked in run queue
         *       int time_slice;                             // time slice for occupying the CPU
         *       skew_heap_entry_t lab6_run_pool;            // entry in the run pool (lab6 stride)
         *       uint32_t lab6_stride;                       // stride value (lab6 stride)
         *       uint32_t lab6_priority;                     // priority value (lab6 stride)
         */

        //LAB8 YOUR CODE : (update LAB6 steps)
        /*
         * below fields(add in LAB6) in proc_struct need to be initialized
         *       struct files_struct * filesp;                file struct point        
         */
        proc->state = PROC_UNINIT;
        proc->pid = -1;
        proc->runs = 0;
        proc->kstack = 0;
        proc->need_resched = 0;
        proc->parent = NULL;
        proc->mm = NULL;
        memset(&(proc->context), 0, sizeof(struct context));
        proc->tf = NULL;
        proc->pgdir = boot_pgdir_pa;
        proc->flags = 0;
        memset(proc->name, 0, PROC_NAME_LEN);
        // lab5 add:
        proc->wait_state = 0;
        proc->cptr = proc->optr = proc->yptr = NULL;
        proc->rq = NULL;              // 初始化运行队列为空
        list_init(&(proc->run_link)); // 初始化运行队列的指针
        proc->time_slice = 0;
        proc->lab6_run_pool.left = proc->lab6_run_pool.right = proc->lab6_run_pool.parent = NULL;
        proc->lab6_stride = 0;
        proc->lab6_priority = 0;

        // Lab8 add: 初始化文件表指针为空
        proc->filesp = NULL;  // <--- 加上这一行！
    }
    return proc;
}

// set_proc_name - set the name of proc
char *
set_proc_name(struct proc_struct *proc, const char *name)
{
    memset(proc->name, 0, sizeof(proc->name));
    return memcpy(proc->name, name, PROC_NAME_LEN);
}

// get_proc_name - get the name of proc
char *
get_proc_name(struct proc_struct *proc)
{
    static char name[PROC_NAME_LEN + 1];
    memset(name, 0, sizeof(name));
    return memcpy(name, proc->name, PROC_NAME_LEN);
}

// set_links - set the relation links of process
static void
set_links(struct proc_struct *proc)
{
    list_add(&proc_list, &(proc->list_link));
    proc->yptr = NULL;
    if ((proc->optr = proc->parent->cptr) != NULL)
    {
        proc->optr->yptr = proc;
    }
    proc->parent->cptr = proc;
    nr_process++;
}

// remove_links - clean the relation links of process
static void
remove_links(struct proc_struct *proc)
{
    list_del(&(proc->list_link));
    if (proc->optr != NULL)
    {
        proc->optr->yptr = proc->yptr;
    }
    if (proc->yptr != NULL)
    {
        proc->yptr->optr = proc->optr;
    }
    else
    {
        proc->parent->cptr = proc->optr;
    }
    nr_process--;
}

// get_pid - alloc a unique pid for process
static int
get_pid(void)
{
    static_assert(MAX_PID > MAX_PROCESS);
    struct proc_struct *proc;
    list_entry_t *list = &proc_list, *le;
    static int next_safe = MAX_PID, last_pid = MAX_PID;
    if (++last_pid >= MAX_PID)
    {
        last_pid = 1;
        goto inside;
    }
    if (last_pid >= next_safe)
    {
    inside:
        next_safe = MAX_PID;
    repeat:
        le = list;
        while ((le = list_next(le)) != list)
        {
            proc = le2proc(le, list_link);
            if (proc->pid == last_pid)
            {
                if (++last_pid >= next_safe)
                {
                    if (last_pid >= MAX_PID)
                    {
                        last_pid = 1;
                    }
                    next_safe = MAX_PID;
                    goto repeat;
                }
            }
            else if (proc->pid > last_pid && next_safe > proc->pid)
            {
                next_safe = proc->pid;
            }
        }
    }
    return last_pid;
}

// proc_run - make process "proc" running on cpu
// NOTE: before call switch_to, should load  base addr of "proc"'s new PDT
void proc_run(struct proc_struct *proc)
{
    // LAB4:填写你在lab4中实现的代码
        /*
        * Some Useful MACROs, Functions and DEFINEs, you can use them in below implementation.
        * MACROs or Functions:
        *   local_intr_save():        Disable interrupts
        *   local_intr_restore():     Enable Interrupts
        *   lcr3():                   Modify the value of CR3 register
        *   switch_to():              Context switching between two processes
        */
    //LAB8 YOUR CODE : (update LAB4 steps)
      /*
       * below fields(add in LAB6) in proc_struct need to be initialized
       *       before switch_to();you should flush the tlb
       *        MACROs or Functions:
       *       flush_tlb():          flush the tlb        
       */
    if (proc != current)
    {
        // LAB4:EXERCISE3 2313591
        /*
         * 一些有用的宏、函数和定义：
         *   local_intr_save():        禁用中断 (保护临界区)
         *   local_intr_restore():     开启中断
         *   lsatp():                  修改 satp 寄存器的值 (切换页表)
         *                             (实际使用 lsatp(proc->pgdir) 或类似机制)
         *   switch_to():              在两个进程之间进行上下文切换
         */

        bool intr_flag;
        struct proc_struct *prev = current, *next = proc;
        // 1. 关中断：保证切换过程原子性，不被时钟中断打断
        local_intr_save(intr_flag);
        {
            // 软件层面
            // 2. 切换当前进程指针
            current = proc;
            // 硬件层面
            // 3. 切换页表，这里用到 lsatp
            lsatp(next->pgdir); 
            // 4. 刷新 TLB
            flush_tlb();
            // 5. 切换上下文
            switch_to(&(prev->context), &(next->context));
        }
        // 6. 恢复中断
        // 这行代码是在 switch_to 返回后执行的，也就是当 CPU 再次切换回这个进程时，才会执行这一行。
        local_intr_restore(intr_flag);
    }
}

// forkret -- the first kernel entry point of a new thread/process
// NOTE: the addr of forkret is setted in copy_thread function
//       after switch_to, the current proc will execute here.
static void
forkret(void)
{
    forkrets(current->tf);
}

// hash_proc - add proc into proc hash_list
static void
hash_proc(struct proc_struct *proc)
{
    list_add(hash_list + pid_hashfn(proc->pid), &(proc->hash_link));
}

// unhash_proc - delete proc from proc hash_list
static void
unhash_proc(struct proc_struct *proc)
{
    list_del(&(proc->hash_link));
}

// find_proc - find proc frome proc hash_list according to pid
struct proc_struct *
find_proc(int pid)
{
    if (0 < pid && pid < MAX_PID)
    {
        list_entry_t *list = hash_list + pid_hashfn(pid), *le = list;
        while ((le = list_next(le)) != list)
        {
            struct proc_struct *proc = le2proc(le, hash_link);
            if (proc->pid == pid)
            {
                return proc;
            }
        }
    }
    return NULL;
}

// kernel_thread - create a kernel thread using "fn" function
// NOTE: the contents of temp trapframe tf will be copied to
//       proc->tf in do_fork-->copy_thread function
int kernel_thread(int (*fn)(void *), void *arg, uint32_t clone_flags)
{
    struct trapframe tf;
    memset(&tf, 0, sizeof(struct trapframe));
    tf.gpr.s0 = (uintptr_t)fn;
    tf.gpr.s1 = (uintptr_t)arg;
    tf.status = (read_csr(sstatus) | SSTATUS_SPP | SSTATUS_SPIE) & ~SSTATUS_SIE;
    tf.epc = (uintptr_t)kernel_thread_entry;
    return do_fork(clone_flags | CLONE_VM, 0, &tf);
}

// setup_kstack - alloc pages with size KSTACKPAGE as process kernel stack
static int
setup_kstack(struct proc_struct *proc)
{
    struct Page *page = alloc_pages(KSTACKPAGE);
    if (page != NULL)
    {
        proc->kstack = (uintptr_t)page2kva(page);
        return 0;
    }
    return -E_NO_MEM;
}

// put_kstack - free the memory space of process kernel stack
static void
put_kstack(struct proc_struct *proc)
{
    free_pages(kva2page((void *)(proc->kstack)), KSTACKPAGE);
}

// setup_pgdir - alloc one page as PDT
static int
setup_pgdir(struct mm_struct *mm)
{
    struct Page *page;
    if ((page = alloc_page()) == NULL)
    {
        return -E_NO_MEM;
    }
    pde_t *pgdir = page2kva(page);
    memcpy(pgdir, boot_pgdir_va, PGSIZE);

    mm->pgdir = pgdir;
    return 0;
}

// put_pgdir - free the memory space of PDT
static void
put_pgdir(struct mm_struct *mm)
{
    free_page(kva2page(mm->pgdir));
}

// copy_mm - process "proc" duplicate OR share process "current"'s mm according clone_flags
//         - if clone_flags & CLONE_VM, then "share" ; else "duplicate"
static int
copy_mm(uint32_t clone_flags, struct proc_struct *proc)
{
    struct mm_struct *mm, *oldmm = current->mm;

    /* current is a kernel thread */
    if (oldmm == NULL)
    {
        return 0;
    }
    if (clone_flags & CLONE_VM)
    {
        mm = oldmm;
        goto good_mm;
    }
    int ret = -E_NO_MEM;
    if ((mm = mm_create()) == NULL)
    {
        goto bad_mm;
    }
    if (setup_pgdir(mm) != 0)
    {
        goto bad_pgdir_cleanup_mm;
    }
    lock_mm(oldmm);
    {
        ret = dup_mmap(mm, oldmm);
    }
    unlock_mm(oldmm);

    if (ret != 0)
    {
        goto bad_dup_cleanup_mmap;
    }

good_mm:
    mm_count_inc(mm);
    proc->mm = mm;
    proc->pgdir = PADDR(mm->pgdir);
    return 0;
bad_dup_cleanup_mmap:
    exit_mmap(mm);
    put_pgdir(mm);
bad_pgdir_cleanup_mm:
    mm_destroy(mm);
bad_mm:
    return ret;
}

// copy_thread - setup the trapframe on the  process's kernel stack top and
//             - setup the kernel entry point and stack of process
static void
copy_thread(struct proc_struct *proc, uintptr_t esp, struct trapframe *tf)
{
    proc->tf = (struct trapframe *)(proc->kstack + KSTACKSIZE) - 1;
    *(proc->tf) = *tf;

    // Set a0 to 0 so a child process knows it's just forked
    proc->tf->gpr.a0 = 0;
    proc->tf->gpr.sp = (esp == 0) ? (uintptr_t)proc->tf : esp;

    proc->context.ra = (uintptr_t)forkret;
    proc->context.sp = (uintptr_t)(proc->tf);
}
// copy_files&put_files function used by do_fork in LAB8
// copy the files_struct from current to proc
static int
copy_files(uint32_t clone_flags, struct proc_struct *proc)
{
    struct files_struct *filesp, *old_filesp = current->filesp;
    assert(old_filesp != NULL);

    if (clone_flags & CLONE_FS)
    {
        filesp = old_filesp;
        goto good_files_struct;
    }

    int ret = -E_NO_MEM;
    if ((filesp = files_create()) == NULL)
    {
        goto bad_files_struct;
    }

    if ((ret = dup_files(filesp, old_filesp)) != 0)
    {
        goto bad_dup_cleanup_fs;
    }

good_files_struct:
    files_count_inc(filesp);
    proc->filesp = filesp;
    return 0;

bad_dup_cleanup_fs:
    files_destroy(filesp);
bad_files_struct:
    return ret;
}

// decrease the ref_count of files, and if ref_count==0, then destroy files_struct
static void
put_files(struct proc_struct *proc)
{
    struct files_struct *filesp = proc->filesp;
    if (filesp != NULL)
    {
        if (files_count_dec(filesp) == 0)
        {
            files_destroy(filesp);
        }
    }
}

/* do_fork -     parent process for a new child process
 * @clone_flags: used to guide how to clone the child process
 * @stack:       the parent's user stack pointer. if stack==0, It means to fork a kernel thread.
 * @tf:          the trapframe info, which will be copied to child process's proc->tf
 */
int do_fork(uint32_t clone_flags, uintptr_t stack, struct trapframe *tf)
{
    int ret = -E_NO_FREE_PROC;
    struct proc_struct *proc;
    if (nr_process >= MAX_PROCESS)
    {
        goto fork_out;
    }
    ret = -E_NO_MEM;
    // LAB8:EXERCISE2 YOUR CODE  HINT:how to copy the fs in parent's proc_struct?
    // LAB4:填写你在lab4中实现的代码
    /*
     * Some Useful MACROs, Functions and DEFINEs, you can use them in below implementation.
     * MACROs or Functions:
     *   alloc_proc:   create a proc struct and init fields (lab4:exercise1)
     *   setup_kstack: alloc pages with size KSTACKPAGE as process kernel stack
     *   copy_mm:      process "proc" duplicate OR share process "current"'s mm according clone_flags
     *                 if clone_flags & CLONE_VM, then "share" ; else "duplicate"
     *   copy_thread:  setup the trapframe on the  process's kernel stack top and
     *                 setup the kernel entry point and stack of process
     *   hash_proc:    add proc into proc hash_list
     *   get_pid:      alloc a unique pid for process
     *   wakeup_proc:  set proc->state = PROC_RUNNABLE
     * VARIABLES:
     *   proc_list:    the process set's list
     *   nr_process:   the number of process set
     */

    //    1. call alloc_proc to allocate a proc_struct
    //    2. call setup_kstack to allocate a kernel stack for child process
    //    3. call copy_mm to dup OR share mm according clone_flag
    //    4. call copy_thread to setup tf & context in proc_struct
    //    5. insert proc_struct into hash_list && proc_list
    //    6. call wakeup_proc to make the new child process RUNNABLE
    //    7. set ret vaule using child proc's pid

    // LAB5:填写你在lab5中实现的代码 (update LAB4 steps)
    /* Some Functions
     *    set_links:  set the relation links of process.  ALSO SEE: remove_links:  lean the relation links of process
     *    -------------------
     *    update step 1: set child proc's parent to current process, make sure current process's wait_state is 0
     *    update step 5: insert proc_struct into hash_list && proc_list, set the relation links of process
     */
    
    proc=alloc_proc();
    if(proc == NULL)
    {
        goto fork_out; 
    }

    // LAB5: 更新 step 1
    proc->parent = current;//设置子进程的父进程为当前进程
    assert(current->wait_state==0);// 确保当前进程的等待状态为 0

    //调用 setup_kstack 来为子进程分配一个内核栈
    int  setup_ret=setup_kstack(proc);
    if(setup_ret!=0)
    {
        goto bad_fork_cleanup_proc;//分配内核栈失败时需要释放proc
    }
    //调用 copy_mm 根据 clone_flag 复制或共享 mm
    int copy_ret=copy_mm(clone_flags,proc);
    if(copy_ret!=0)
    {
        goto bad_fork_cleanup_kstack;//释放proc和kstack
    }

    // 这一步必须在 copy_mm 之后，copy_thread 之前
    if (copy_files(clone_flags, proc) != 0) {
        // 如果复制文件失败，需要跳转到清理 kstack (此时还没创建 files，所以不需要 put_files)
        goto bad_fork_cleanup_kstack;
    }

    //调用 copy_thread 在 proc_struct 中设置 tf 和 context
    copy_thread(proc,stack,tf);

    // LAB5: 更新step5
    proc->pid = get_pid();  //获取子进程 pid
    hash_proc(proc);   //插入hash_list
    set_links(proc);   //插入proc_list并使用set_links设置进程关系链接

    //调用 wakeup_proc 使新的子进程进入 RUNNABLE 状态
    wakeup_proc(proc);
    //使用子进程的 pid 设置返回值
    ret=proc->pid;

    
fork_out:
    return ret;

bad_fork_cleanup_fs: // for LAB8
    put_files(proc);
bad_fork_cleanup_kstack:
    put_kstack(proc);
bad_fork_cleanup_proc:
    kfree(proc);
    goto fork_out;
}

// do_exit - called by sys_exit
//   1. call exit_mmap & put_pgdir & mm_destroy to free the almost all memory space of process
//   2. set process' state as PROC_ZOMBIE, then call wakeup_proc(parent) to ask parent reclaim itself.
//   3. call scheduler to switch to other process
int do_exit(int error_code)
{
    if (current == idleproc)
    {
        panic("idleproc exit.\n");
    }
    if (current == initproc)
    {
        panic("initproc exit.\n");
    }
    struct mm_struct *mm = current->mm;
    if (mm != NULL)
    {
        lsatp(boot_pgdir_pa);
        if (mm_count_dec(mm) == 0)
        {
            exit_mmap(mm);
            put_pgdir(mm);
            mm_destroy(mm);
        }
        current->mm = NULL;
        put_files(current);
    }
    current->state = PROC_ZOMBIE;
    current->exit_code = error_code;
    bool intr_flag;
    struct proc_struct *proc;
    local_intr_save(intr_flag);
    {
        proc = current->parent;
        if (proc->wait_state == WT_CHILD)
        {
            wakeup_proc(proc);
        }
        while (current->cptr != NULL)
        {
            proc = current->cptr;
            current->cptr = proc->optr;

            proc->yptr = NULL;
            if ((proc->optr = initproc->cptr) != NULL)
            {
                initproc->cptr->yptr = proc;
            }
            proc->parent = initproc;
            initproc->cptr = proc;
            if (proc->state == PROC_ZOMBIE)
            {
                if (initproc->wait_state == WT_CHILD)
                {
                    wakeup_proc(initproc);
                }
            }
        }
    }
    local_intr_restore(intr_flag);
    schedule();
    panic("do_exit will not return!! %d.\n", current->pid);
}

// load_icode_read - 从文件中读取数据到内存
//函数的入参包括
    // fd（文件描述符）、
    // buf（指向读取数据的缓冲区）、
    // len（要读取的数据长度）、
    // offset（文件中的偏移量）。
static int
load_icode_read(int fd, void *buf, size_t len, off_t offset) {
    int ret;
    // 1. 移动文件指针到 offset
    if ((ret = sysfile_seek(fd, offset, LSEEK_SET)) != 0) {
        return ret;
    }
    // 2. 读取 len 字节到 buf
    if ((ret = sysfile_read(fd, buf, len)) != len) {
        return (ret < 0) ? ret : -1;
    }
    return 0;
}

// load_icode - 加载 ELF 二进制文件并建立用户进程内存空间
// load_icode - 加载 ELF 二进制文件并建立用户进程内存空间
// 参数：
//   fd:    文件描述符 (对应我们要执行的程序文件)
//   argc:  参数个数
//   kargv: 参数字符串数组 (目前存在内核空间)
static int
load_icode(int fd, int argc, char **kargv) {
    // 0. 预检：当前进程必须是一个“空壳”，不能带有旧的内存空间
    // 因为在 do_execve 中已经调用过 exit_mmap 和 put_pgdir 了
    if (current->mm != NULL) {
        panic("load_icode: current->mm must be empty.\n");
    }

    int ret = -E_NO_MEM;
    struct mm_struct *mm;
    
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

    // (8) 切换内存上下文
    mm_count_inc(mm);              // 增加引用计数
    current->mm = mm;              // 挂载到当前进程
    current->pgdir = PADDR(mm->pgdir); // 记录页目录物理地址
    lsatp(PADDR(mm->pgdir));       // 【关键】切换硬件页表基址寄存器
    flush_tlb();                   // 刷新快表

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

    ret = 0;

out:
    return ret;

// 错误处理标签
bad_cleanup_mmap:
    exit_mmap(mm);
bad_elf_cleanup_pgdir:
    put_pgdir(mm);
bad_pgdir_cleanup_mm:
    mm_destroy(mm);
bad_mm:
    goto out;
}

// this function isn't very correct in LAB8
static void
put_kargv(int argc, char **kargv)
{
    while (argc > 0)
    {
        kfree(kargv[--argc]);
    }
}

static int
copy_kargv(struct mm_struct *mm, int argc, char **kargv, const char **argv)
{
    int i, ret = -E_INVAL;
    if (!user_mem_check(mm, (uintptr_t)argv, sizeof(const char *) * argc, 0))
    {
        return ret;
    }
    for (i = 0; i < argc; i++)
    {
        char *buffer;
        if ((buffer = kmalloc(EXEC_MAX_ARG_LEN + 1)) == NULL)
        {
            goto failed_nomem;
        }
        if (!copy_string(mm, buffer, argv[i], EXEC_MAX_ARG_LEN + 1))
        {
            kfree(buffer);
            goto failed_cleanup;
        }
        kargv[i] = buffer;
    }
    return 0;

failed_nomem:
    ret = -E_NO_MEM;
failed_cleanup:
    put_kargv(i, kargv);
    return ret;
}

// do_execve - 核心功能：用新的程序替换当前进程的内存空间和代码
// 参数：
//   name:  可执行文件的路径/名称（用户态指针，但在 ucore 的实现中，实际上主要用 argv[0] 作为路径）
//   argc:  参数个数
//   argv:  参数列表（用户态指针数组）
int do_execve(const char *name, int argc, const char **argv)
{
    // 检查参数长度限制，确保参数总长度不超过最大限制，且足够容纳文件路径
    static_assert(EXEC_MAX_ARG_LEN >= FS_MAX_FPATH_LEN);
    
    // 获取当前进程的内存描述符 (mm)，这是旧进程的内存图纸
    struct mm_struct *mm = current->mm;
    
    // 1. 参数数量合法性检查
    // 参数个数必须至少为 1 (通常 argv[0] 是程序名)，且不能超过最大限制
    if (!(argc >= 1 && argc <= EXEC_MAX_ARG_NUM))
    {
        return -E_INVAL;
    }

    // 准备内核缓冲区 local_name，用于临时存储从用户态拷过来的程序名
    char local_name[PROC_NAME_LEN + 1];
    memset(local_name, 0, sizeof(local_name));

    // 准备内核指针数组 kargv，用于临时存储从用户态拷过来的所有参数字符串
    char *kargv[EXEC_MAX_ARG_NUM];
    const char *path;

    int ret = -E_INVAL;

    // 2. 将参数从用户空间拷贝到内核空间
    // 这一步非常关键！因为稍后我们会销毁当前进程的用户内存空间 (mm)，
    // 如果不现在把参数拷出来，等会就读不到了。
    lock_mm(mm); // 加锁，防止多线程干扰内存访问
    if (name == NULL)
    {
        // 如果 name 为空，生成一个默认名字
        snprintf(local_name, sizeof(local_name), "<null> %d", current->pid);
    }
    else
    {
        // copy_string: 从用户空间拷贝程序名到内核缓冲区 local_name
        if (!copy_string(mm, local_name, name, sizeof(local_name)))
        {
            unlock_mm(mm);
            return ret;
        }
    }
    // copy_kargv: 这是一个辅助函数，负责把 argv 数组里的每一个字符串
    // 都从用户空间拷贝到内核空间新分配的内存中，并填入 kargv 数组。
    if ((ret = copy_kargv(mm, argc, kargv, argv)) != 0)
    {
        unlock_mm(mm);
        return ret;
    }
    // 获取程序路径，通常约定 argv[0] 就是可执行文件的路径
    path = argv[0];
    unlock_mm(mm);
    
    // 3. 关闭当前进程打开的所有文件
    // 这是一个激进的清理策略，确保新程序从干净的文件描述符表开始运行。
    // (注意：在标准 Linux 中 exec 默认保留 fd，除非设置了 CLOEXEC 标志，但在 ucore 这里直接全关了)
    files_closeall(current->filesp);

    /* sysfile_open will check the first argument path, thus we have to use a user-space pointer, and argv[0] may be incorrect */
    // 4. 打开可执行文件 [Lab8 核心步骤]
    // 调用文件系统接口打开 path 指定的文件，返回文件描述符 fd。
    // 注意：这里使用的是 sysfile_open，它会处理文件系统的查找逻辑。
    int fd;
    if ((ret = fd = sysfile_open(path, O_RDONLY)) < 0)
    {
        goto execve_exit;
    }
    
    // 5. 清理旧的内存空间 (The Old Image)
    // 既然新程序文件已经成功打开，我们可以放心地拆掉旧房子的装修了。
    if (mm != NULL)
    {
        // (A) 切换到内核页表。
        // 马上要销毁用户页表了，必须保证 CPU此时使用的是永远有效的内核页表，否则会崩溃。
        lsatp(boot_pgdir_pa);
        
        // (B) 减少引用计数。
        // 如果计数减为 0，说明没有其他线程共享这块内存，可以彻底释放。
        if (mm_count_dec(mm) == 0)
        {
            // (C) 释放物理内存页 (exit_mmap)
            exit_mmap(mm);
            // (D) 释放页表本身占用的内存 (put_pgdir)
            put_pgdir(mm);
            // (E) 销毁 mm 结构体
            mm_destroy(mm);
        }
        // (F) 将当前进程的 mm 指针置空，表示它现在是个“裸奔”的进程
        current->mm = NULL;
    }
    
    // 6. 加载新的可执行程序 [Lab8 核心步骤]
    // 调用 load_icode，这是真正的“装修队”。它会：
    //   a. 创建新的 mm
    //   b. 从 fd 读取 ELF 文件头 (利用 load_icode_read)
    //   c. 建立新的内存映射 (代码段, 数据段...)
    //   d. 建立新的用户栈，并把 kargv 里的参数填回去
    ret = -E_NO_MEM;
    ; // 空语句，无影响
    if ((ret = load_icode(fd, argc, kargv)) != 0)
    {
        goto execve_exit; // 加载失败
    }
    
    // 7. 收尾工作
    // 释放刚才在内核里临时存参数用的 kargv 内存 (参数已经拷进新用户栈了，这里可以释放了)
    put_kargv(argc, kargv);
    // 设置进程的新名字
    set_proc_name(current, local_name);
    // 成功返回 0
    return 0;

execve_exit:
    // 错误处理路径
    // 释放内核参数内存
    put_kargv(argc, kargv);
    // 这是一个严重的错误情况：
    // 如果我们在“清理了旧内存(第5步)”之后，“加载新程序(第6步)”之前失败了，
    // 那么当前进程就没有内存可用了，必须直接退出 (do_exit)。
    do_exit(ret);
    panic("already exit: %e.\n", ret);
}










// do_yield - ask the scheduler to reschedule
int do_yield(void)
{
    current->need_resched = 1;
    return 0;
}

// do_wait - wait one OR any children with PROC_ZOMBIE state, and free memory space of kernel stack
//         - proc struct of this child.
// NOTE: only after do_wait function, all resources of the child proces are free.
int do_wait(int pid, int *code_store)
{
    struct mm_struct *mm = current->mm;
    if (code_store != NULL)
    {
        if (!user_mem_check(mm, (uintptr_t)code_store, sizeof(int), 1))
        {
            return -E_INVAL;
        }
    }

    struct proc_struct *proc;
    bool intr_flag, haskid;
repeat:
    haskid = 0;
    if (pid != 0)
    {
        proc = find_proc(pid);
        if (proc != NULL && proc->parent == current)
        {
            haskid = 1;
            if (proc->state == PROC_ZOMBIE)
            {
                goto found;
            }
        }
    }
    else
    {
        proc = current->cptr;
        for (; proc != NULL; proc = proc->optr)
        {
            haskid = 1;
            if (proc->state == PROC_ZOMBIE)
            {
                goto found;
            }
        }
    }
    if (haskid)
    {
        current->state = PROC_SLEEPING;
        current->wait_state = WT_CHILD;
        schedule();
        if (current->flags & PF_EXITING)
        {
            do_exit(-E_KILLED);
        }
        goto repeat;
    }
    return -E_BAD_PROC;

found:
    if (proc == idleproc || proc == initproc)
    {
        panic("wait idleproc or initproc.\n");
    }
    if (code_store != NULL)
    {
        *code_store = proc->exit_code;
    }
    local_intr_save(intr_flag);
    {
        unhash_proc(proc);
        remove_links(proc);
    }
    local_intr_restore(intr_flag);
    put_kstack(proc);
    kfree(proc);
    return 0;
}
// do_kill - kill process with pid by set this process's flags with PF_EXITING
int do_kill(int pid)
{
    struct proc_struct *proc;
    if ((proc = find_proc(pid)) != NULL)
    {
        if (!(proc->flags & PF_EXITING))
        {
            proc->flags |= PF_EXITING;
            if (proc->wait_state & WT_INTERRUPTED)
            {
                wakeup_proc(proc);
            }
            return 0;
        }
        return -E_KILLED;
    }
    return -E_INVAL;
}

// kernel_execve - build a new trapframe, execute do_execve in-kernel, and return to user mode via __trapret
static int
kernel_execve(const char *name, const char **argv)
{
    int64_t argc = 0, ret;
    while (argv[argc] != NULL)
    {
        argc++;
    }
    struct trapframe *old_tf = current->tf;
    struct trapframe *new_tf = (struct trapframe *)(current->kstack + KSTACKSIZE - sizeof(struct trapframe));
    memcpy(new_tf, old_tf, sizeof(struct trapframe));
    current->tf = new_tf;
    ret = do_execve(name, argc, argv);
    asm volatile(
        "mv sp, %0\n"
        "j __trapret\n"
        :
        : "r"(new_tf)
        : "memory");
    return ret;
}

#define __KERNEL_EXECVE(name, path, ...) ({              \
    const char *argv[] = {path, ##__VA_ARGS__, NULL};    \
    cprintf("kernel_execve: pid = %d, name = \"%s\".\n", \
            current->pid, name);                         \
    kernel_execve(name, argv);                           \
})

#define KERNEL_EXECVE(x, ...) __KERNEL_EXECVE(#x, #x, ##__VA_ARGS__)

#define KERNEL_EXECVE2(x, ...) KERNEL_EXECVE(x, ##__VA_ARGS__)

#define __KERNEL_EXECVE3(x, s, ...) KERNEL_EXECVE(x, #s, ##__VA_ARGS__)

#define KERNEL_EXECVE3(x, s, ...) __KERNEL_EXECVE3(x, s, ##__VA_ARGS__)

// user_main - kernel thread used to exec a user program
static int
user_main(void *arg)
{
#ifdef TEST
#ifdef TESTSCRIPT
    KERNEL_EXECVE3(TEST, TESTSCRIPT);
#else
    KERNEL_EXECVE2(TEST);
#endif
#else
    KERNEL_EXECVE(sh);
#endif
    panic("user_main execve failed.\n");
}

// init_main - the second kernel thread used to create user_main kernel threads
static int
init_main(void *arg)
{
    int ret;
    if ((ret = vfs_set_bootfs("disk0:")) != 0)
    {
        panic("set boot fs failed: %e.\n", ret);
    }
    size_t nr_free_pages_store = nr_free_pages();
    size_t kernel_allocated_store = kallocated();

    int pid = kernel_thread(user_main, NULL, 0);
    if (pid <= 0)
    {
        panic("create user_main failed.\n");
    }
    extern void check_sync(void);
    // check_sync();                // check philosopher sync problem

    while (do_wait(0, NULL) == 0)
    {
        schedule();
    }

    fs_cleanup();

    cprintf("all user-mode processes have quit.\n");
    assert(initproc->cptr == NULL && initproc->yptr == NULL && initproc->optr == NULL);
    assert(nr_process == 2);
    assert(list_next(&proc_list) == &(initproc->list_link));
    assert(list_prev(&proc_list) == &(initproc->list_link));

    cprintf("init check memory pass.\n");
    return 0;
}

// proc_init - set up the first kernel thread idleproc "idle" by itself and
//           - create the second kernel thread init_main
void proc_init(void)
{
    int i;

    list_init(&proc_list);
    for (i = 0; i < HASH_LIST_SIZE; i++)
    {
        list_init(hash_list + i);
    }

    if ((idleproc = alloc_proc()) == NULL)
    {
        panic("cannot alloc idleproc.\n");
    }

    idleproc->pid = 0;
    idleproc->state = PROC_RUNNABLE;
    idleproc->kstack = (uintptr_t)bootstack;
    idleproc->need_resched = 1;

    if ((idleproc->filesp = files_create()) == NULL)
    {
        panic("create filesp (idleproc) failed.\n");
    }
    files_count_inc(idleproc->filesp);

    set_proc_name(idleproc, "idle");
    nr_process++;

    current = idleproc;

    int pid = kernel_thread(init_main, NULL, 0);
    if (pid <= 0)
    {
        panic("create init_main failed.\n");
    }

    initproc = find_proc(pid);
    set_proc_name(initproc, "init");

    assert(idleproc != NULL && idleproc->pid == 0);
    assert(initproc != NULL && initproc->pid == 1);
}

// cpu_idle - at the end of kern_init, the first kernel thread idleproc will do below works
void cpu_idle(void)
{
    while (1)
    {
        if (current->need_resched)
        {
            schedule();
        }
    }
}
// FOR LAB6, set the process's priority (bigger value will get more CPU time)
void lab6_set_priority(uint32_t priority)
{
    cprintf("set priority to %d\n", priority);
    if (priority == 0)
        current->lab6_priority = 1;
    else
        current->lab6_priority = priority;
}
// do_sleep - set current process state to sleep and add timer with "time"
//          - then call scheduler. if process run again, delete timer first.
int do_sleep(unsigned int time)
{
    if (time == 0)
    {
        return 0;
    }
    bool intr_flag;
    local_intr_save(intr_flag);
    timer_t __timer, *timer = timer_init(&__timer, current, time);
    current->state = PROC_SLEEPING;
    current->wait_state = WT_TIMER;
    add_timer(timer);
    local_intr_restore(intr_flag);

    schedule();

    del_timer(timer);
    return 0;
}
