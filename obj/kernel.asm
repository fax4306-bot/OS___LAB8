
bin/kernel:     file format elf64-littleriscv


Disassembly of section .text:

ffffffffc0200000 <kern_entry>:
ffffffffc0200000:	00014297          	auipc	t0,0x14
ffffffffc0200004:	00028293          	mv	t0,t0
ffffffffc0200008:	00a2b023          	sd	a0,0(t0) # ffffffffc0214000 <boot_hartid>
ffffffffc020000c:	00014297          	auipc	t0,0x14
ffffffffc0200010:	ffc28293          	addi	t0,t0,-4 # ffffffffc0214008 <boot_dtb>
ffffffffc0200014:	00b2b023          	sd	a1,0(t0)
ffffffffc0200018:	c02132b7          	lui	t0,0xc0213
ffffffffc020001c:	ffd0031b          	addiw	t1,zero,-3
ffffffffc0200020:	037a                	slli	t1,t1,0x1e
ffffffffc0200022:	406282b3          	sub	t0,t0,t1
ffffffffc0200026:	00c2d293          	srli	t0,t0,0xc
ffffffffc020002a:	fff0031b          	addiw	t1,zero,-1
ffffffffc020002e:	137e                	slli	t1,t1,0x3f
ffffffffc0200030:	0062e2b3          	or	t0,t0,t1
ffffffffc0200034:	18029073          	csrw	satp,t0
ffffffffc0200038:	12000073          	sfence.vma
ffffffffc020003c:	c0213137          	lui	sp,0xc0213
ffffffffc0200040:	c02002b7          	lui	t0,0xc0200
ffffffffc0200044:	04a28293          	addi	t0,t0,74 # ffffffffc020004a <kern_init>
ffffffffc0200048:	8282                	jr	t0

ffffffffc020004a <kern_init>:
ffffffffc020004a:	00091517          	auipc	a0,0x91
ffffffffc020004e:	01650513          	addi	a0,a0,22 # ffffffffc0291060 <buf>
ffffffffc0200052:	00097617          	auipc	a2,0x97
ffffffffc0200056:	8be60613          	addi	a2,a2,-1858 # ffffffffc0296910 <end>
ffffffffc020005a:	1141                	addi	sp,sp,-16
ffffffffc020005c:	8e09                	sub	a2,a2,a0
ffffffffc020005e:	4581                	li	a1,0
ffffffffc0200060:	e406                	sd	ra,8(sp)
ffffffffc0200062:	4460b0ef          	jal	ra,ffffffffc020b4a8 <memset>
ffffffffc0200066:	52c000ef          	jal	ra,ffffffffc0200592 <cons_init>
ffffffffc020006a:	0000b597          	auipc	a1,0xb
ffffffffc020006e:	4ae58593          	addi	a1,a1,1198 # ffffffffc020b518 <etext+0x6>
ffffffffc0200072:	0000b517          	auipc	a0,0xb
ffffffffc0200076:	4c650513          	addi	a0,a0,1222 # ffffffffc020b538 <etext+0x26>
ffffffffc020007a:	12c000ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc020007e:	1ae000ef          	jal	ra,ffffffffc020022c <print_kerninfo>
ffffffffc0200082:	62a000ef          	jal	ra,ffffffffc02006ac <dtb_init>
ffffffffc0200086:	24b020ef          	jal	ra,ffffffffc0202ad0 <pmm_init>
ffffffffc020008a:	3ef000ef          	jal	ra,ffffffffc0200c78 <pic_init>
ffffffffc020008e:	515000ef          	jal	ra,ffffffffc0200da2 <idt_init>
ffffffffc0200092:	6d7030ef          	jal	ra,ffffffffc0203f68 <vmm_init>
ffffffffc0200096:	1a2070ef          	jal	ra,ffffffffc0207238 <sched_init>
ffffffffc020009a:	5a9060ef          	jal	ra,ffffffffc0206e42 <proc_init>
ffffffffc020009e:	1bf000ef          	jal	ra,ffffffffc0200a5c <ide_init>
ffffffffc02000a2:	108050ef          	jal	ra,ffffffffc02051aa <fs_init>
ffffffffc02000a6:	4a4000ef          	jal	ra,ffffffffc020054a <clock_init>
ffffffffc02000aa:	3c3000ef          	jal	ra,ffffffffc0200c6c <intr_enable>
ffffffffc02000ae:	761060ef          	jal	ra,ffffffffc020700e <cpu_idle>

ffffffffc02000b2 <readline>:
ffffffffc02000b2:	715d                	addi	sp,sp,-80
ffffffffc02000b4:	e486                	sd	ra,72(sp)
ffffffffc02000b6:	e0a6                	sd	s1,64(sp)
ffffffffc02000b8:	fc4a                	sd	s2,56(sp)
ffffffffc02000ba:	f84e                	sd	s3,48(sp)
ffffffffc02000bc:	f452                	sd	s4,40(sp)
ffffffffc02000be:	f056                	sd	s5,32(sp)
ffffffffc02000c0:	ec5a                	sd	s6,24(sp)
ffffffffc02000c2:	e85e                	sd	s7,16(sp)
ffffffffc02000c4:	c901                	beqz	a0,ffffffffc02000d4 <readline+0x22>
ffffffffc02000c6:	85aa                	mv	a1,a0
ffffffffc02000c8:	0000b517          	auipc	a0,0xb
ffffffffc02000cc:	47850513          	addi	a0,a0,1144 # ffffffffc020b540 <etext+0x2e>
ffffffffc02000d0:	0d6000ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc02000d4:	4481                	li	s1,0
ffffffffc02000d6:	497d                	li	s2,31
ffffffffc02000d8:	49a1                	li	s3,8
ffffffffc02000da:	4aa9                	li	s5,10
ffffffffc02000dc:	4b35                	li	s6,13
ffffffffc02000de:	00091b97          	auipc	s7,0x91
ffffffffc02000e2:	f82b8b93          	addi	s7,s7,-126 # ffffffffc0291060 <buf>
ffffffffc02000e6:	3fe00a13          	li	s4,1022
ffffffffc02000ea:	0fa000ef          	jal	ra,ffffffffc02001e4 <getchar>
ffffffffc02000ee:	00054a63          	bltz	a0,ffffffffc0200102 <readline+0x50>
ffffffffc02000f2:	00a95a63          	bge	s2,a0,ffffffffc0200106 <readline+0x54>
ffffffffc02000f6:	029a5263          	bge	s4,s1,ffffffffc020011a <readline+0x68>
ffffffffc02000fa:	0ea000ef          	jal	ra,ffffffffc02001e4 <getchar>
ffffffffc02000fe:	fe055ae3          	bgez	a0,ffffffffc02000f2 <readline+0x40>
ffffffffc0200102:	4501                	li	a0,0
ffffffffc0200104:	a091                	j	ffffffffc0200148 <readline+0x96>
ffffffffc0200106:	03351463          	bne	a0,s3,ffffffffc020012e <readline+0x7c>
ffffffffc020010a:	e8a9                	bnez	s1,ffffffffc020015c <readline+0xaa>
ffffffffc020010c:	0d8000ef          	jal	ra,ffffffffc02001e4 <getchar>
ffffffffc0200110:	fe0549e3          	bltz	a0,ffffffffc0200102 <readline+0x50>
ffffffffc0200114:	fea959e3          	bge	s2,a0,ffffffffc0200106 <readline+0x54>
ffffffffc0200118:	4481                	li	s1,0
ffffffffc020011a:	e42a                	sd	a0,8(sp)
ffffffffc020011c:	0c6000ef          	jal	ra,ffffffffc02001e2 <cputchar>
ffffffffc0200120:	6522                	ld	a0,8(sp)
ffffffffc0200122:	009b87b3          	add	a5,s7,s1
ffffffffc0200126:	2485                	addiw	s1,s1,1
ffffffffc0200128:	00a78023          	sb	a0,0(a5)
ffffffffc020012c:	bf7d                	j	ffffffffc02000ea <readline+0x38>
ffffffffc020012e:	01550463          	beq	a0,s5,ffffffffc0200136 <readline+0x84>
ffffffffc0200132:	fb651ce3          	bne	a0,s6,ffffffffc02000ea <readline+0x38>
ffffffffc0200136:	0ac000ef          	jal	ra,ffffffffc02001e2 <cputchar>
ffffffffc020013a:	00091517          	auipc	a0,0x91
ffffffffc020013e:	f2650513          	addi	a0,a0,-218 # ffffffffc0291060 <buf>
ffffffffc0200142:	94aa                	add	s1,s1,a0
ffffffffc0200144:	00048023          	sb	zero,0(s1)
ffffffffc0200148:	60a6                	ld	ra,72(sp)
ffffffffc020014a:	6486                	ld	s1,64(sp)
ffffffffc020014c:	7962                	ld	s2,56(sp)
ffffffffc020014e:	79c2                	ld	s3,48(sp)
ffffffffc0200150:	7a22                	ld	s4,40(sp)
ffffffffc0200152:	7a82                	ld	s5,32(sp)
ffffffffc0200154:	6b62                	ld	s6,24(sp)
ffffffffc0200156:	6bc2                	ld	s7,16(sp)
ffffffffc0200158:	6161                	addi	sp,sp,80
ffffffffc020015a:	8082                	ret
ffffffffc020015c:	4521                	li	a0,8
ffffffffc020015e:	084000ef          	jal	ra,ffffffffc02001e2 <cputchar>
ffffffffc0200162:	34fd                	addiw	s1,s1,-1
ffffffffc0200164:	b759                	j	ffffffffc02000ea <readline+0x38>

ffffffffc0200166 <cputch>:
ffffffffc0200166:	1141                	addi	sp,sp,-16
ffffffffc0200168:	e022                	sd	s0,0(sp)
ffffffffc020016a:	e406                	sd	ra,8(sp)
ffffffffc020016c:	842e                	mv	s0,a1
ffffffffc020016e:	432000ef          	jal	ra,ffffffffc02005a0 <cons_putc>
ffffffffc0200172:	401c                	lw	a5,0(s0)
ffffffffc0200174:	60a2                	ld	ra,8(sp)
ffffffffc0200176:	2785                	addiw	a5,a5,1
ffffffffc0200178:	c01c                	sw	a5,0(s0)
ffffffffc020017a:	6402                	ld	s0,0(sp)
ffffffffc020017c:	0141                	addi	sp,sp,16
ffffffffc020017e:	8082                	ret

ffffffffc0200180 <vcprintf>:
ffffffffc0200180:	1101                	addi	sp,sp,-32
ffffffffc0200182:	872e                	mv	a4,a1
ffffffffc0200184:	75dd                	lui	a1,0xffff7
ffffffffc0200186:	86aa                	mv	a3,a0
ffffffffc0200188:	0070                	addi	a2,sp,12
ffffffffc020018a:	00000517          	auipc	a0,0x0
ffffffffc020018e:	fdc50513          	addi	a0,a0,-36 # ffffffffc0200166 <cputch>
ffffffffc0200192:	ad958593          	addi	a1,a1,-1319 # ffffffffffff6ad9 <end+0x3fd601c9>
ffffffffc0200196:	ec06                	sd	ra,24(sp)
ffffffffc0200198:	c602                	sw	zero,12(sp)
ffffffffc020019a:	6810a0ef          	jal	ra,ffffffffc020b01a <vprintfmt>
ffffffffc020019e:	60e2                	ld	ra,24(sp)
ffffffffc02001a0:	4532                	lw	a0,12(sp)
ffffffffc02001a2:	6105                	addi	sp,sp,32
ffffffffc02001a4:	8082                	ret

ffffffffc02001a6 <cprintf>:
ffffffffc02001a6:	711d                	addi	sp,sp,-96
ffffffffc02001a8:	02810313          	addi	t1,sp,40 # ffffffffc0213028 <boot_page_table_sv39+0x28>
ffffffffc02001ac:	8e2a                	mv	t3,a0
ffffffffc02001ae:	f42e                	sd	a1,40(sp)
ffffffffc02001b0:	75dd                	lui	a1,0xffff7
ffffffffc02001b2:	f832                	sd	a2,48(sp)
ffffffffc02001b4:	fc36                	sd	a3,56(sp)
ffffffffc02001b6:	e0ba                	sd	a4,64(sp)
ffffffffc02001b8:	00000517          	auipc	a0,0x0
ffffffffc02001bc:	fae50513          	addi	a0,a0,-82 # ffffffffc0200166 <cputch>
ffffffffc02001c0:	0050                	addi	a2,sp,4
ffffffffc02001c2:	871a                	mv	a4,t1
ffffffffc02001c4:	86f2                	mv	a3,t3
ffffffffc02001c6:	ad958593          	addi	a1,a1,-1319 # ffffffffffff6ad9 <end+0x3fd601c9>
ffffffffc02001ca:	ec06                	sd	ra,24(sp)
ffffffffc02001cc:	e4be                	sd	a5,72(sp)
ffffffffc02001ce:	e8c2                	sd	a6,80(sp)
ffffffffc02001d0:	ecc6                	sd	a7,88(sp)
ffffffffc02001d2:	e41a                	sd	t1,8(sp)
ffffffffc02001d4:	c202                	sw	zero,4(sp)
ffffffffc02001d6:	6450a0ef          	jal	ra,ffffffffc020b01a <vprintfmt>
ffffffffc02001da:	60e2                	ld	ra,24(sp)
ffffffffc02001dc:	4512                	lw	a0,4(sp)
ffffffffc02001de:	6125                	addi	sp,sp,96
ffffffffc02001e0:	8082                	ret

ffffffffc02001e2 <cputchar>:
ffffffffc02001e2:	ae7d                	j	ffffffffc02005a0 <cons_putc>

ffffffffc02001e4 <getchar>:
ffffffffc02001e4:	1141                	addi	sp,sp,-16
ffffffffc02001e6:	e406                	sd	ra,8(sp)
ffffffffc02001e8:	40c000ef          	jal	ra,ffffffffc02005f4 <cons_getc>
ffffffffc02001ec:	dd75                	beqz	a0,ffffffffc02001e8 <getchar+0x4>
ffffffffc02001ee:	60a2                	ld	ra,8(sp)
ffffffffc02001f0:	0141                	addi	sp,sp,16
ffffffffc02001f2:	8082                	ret

ffffffffc02001f4 <strdup>:
ffffffffc02001f4:	1101                	addi	sp,sp,-32
ffffffffc02001f6:	ec06                	sd	ra,24(sp)
ffffffffc02001f8:	e822                	sd	s0,16(sp)
ffffffffc02001fa:	e426                	sd	s1,8(sp)
ffffffffc02001fc:	e04a                	sd	s2,0(sp)
ffffffffc02001fe:	892a                	mv	s2,a0
ffffffffc0200200:	2060b0ef          	jal	ra,ffffffffc020b406 <strlen>
ffffffffc0200204:	842a                	mv	s0,a0
ffffffffc0200206:	0505                	addi	a0,a0,1
ffffffffc0200208:	587010ef          	jal	ra,ffffffffc0201f8e <kmalloc>
ffffffffc020020c:	84aa                	mv	s1,a0
ffffffffc020020e:	c901                	beqz	a0,ffffffffc020021e <strdup+0x2a>
ffffffffc0200210:	8622                	mv	a2,s0
ffffffffc0200212:	85ca                	mv	a1,s2
ffffffffc0200214:	9426                	add	s0,s0,s1
ffffffffc0200216:	2e40b0ef          	jal	ra,ffffffffc020b4fa <memcpy>
ffffffffc020021a:	00040023          	sb	zero,0(s0)
ffffffffc020021e:	60e2                	ld	ra,24(sp)
ffffffffc0200220:	6442                	ld	s0,16(sp)
ffffffffc0200222:	6902                	ld	s2,0(sp)
ffffffffc0200224:	8526                	mv	a0,s1
ffffffffc0200226:	64a2                	ld	s1,8(sp)
ffffffffc0200228:	6105                	addi	sp,sp,32
ffffffffc020022a:	8082                	ret

ffffffffc020022c <print_kerninfo>:
ffffffffc020022c:	1141                	addi	sp,sp,-16
ffffffffc020022e:	0000b517          	auipc	a0,0xb
ffffffffc0200232:	31a50513          	addi	a0,a0,794 # ffffffffc020b548 <etext+0x36>
ffffffffc0200236:	e406                	sd	ra,8(sp)
ffffffffc0200238:	f6fff0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc020023c:	00000597          	auipc	a1,0x0
ffffffffc0200240:	e0e58593          	addi	a1,a1,-498 # ffffffffc020004a <kern_init>
ffffffffc0200244:	0000b517          	auipc	a0,0xb
ffffffffc0200248:	32450513          	addi	a0,a0,804 # ffffffffc020b568 <etext+0x56>
ffffffffc020024c:	f5bff0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc0200250:	0000b597          	auipc	a1,0xb
ffffffffc0200254:	2c258593          	addi	a1,a1,706 # ffffffffc020b512 <etext>
ffffffffc0200258:	0000b517          	auipc	a0,0xb
ffffffffc020025c:	33050513          	addi	a0,a0,816 # ffffffffc020b588 <etext+0x76>
ffffffffc0200260:	f47ff0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc0200264:	00091597          	auipc	a1,0x91
ffffffffc0200268:	dfc58593          	addi	a1,a1,-516 # ffffffffc0291060 <buf>
ffffffffc020026c:	0000b517          	auipc	a0,0xb
ffffffffc0200270:	33c50513          	addi	a0,a0,828 # ffffffffc020b5a8 <etext+0x96>
ffffffffc0200274:	f33ff0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc0200278:	00096597          	auipc	a1,0x96
ffffffffc020027c:	69858593          	addi	a1,a1,1688 # ffffffffc0296910 <end>
ffffffffc0200280:	0000b517          	auipc	a0,0xb
ffffffffc0200284:	34850513          	addi	a0,a0,840 # ffffffffc020b5c8 <etext+0xb6>
ffffffffc0200288:	f1fff0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc020028c:	00097597          	auipc	a1,0x97
ffffffffc0200290:	a8358593          	addi	a1,a1,-1405 # ffffffffc0296d0f <end+0x3ff>
ffffffffc0200294:	00000797          	auipc	a5,0x0
ffffffffc0200298:	db678793          	addi	a5,a5,-586 # ffffffffc020004a <kern_init>
ffffffffc020029c:	40f587b3          	sub	a5,a1,a5
ffffffffc02002a0:	43f7d593          	srai	a1,a5,0x3f
ffffffffc02002a4:	60a2                	ld	ra,8(sp)
ffffffffc02002a6:	3ff5f593          	andi	a1,a1,1023
ffffffffc02002aa:	95be                	add	a1,a1,a5
ffffffffc02002ac:	85a9                	srai	a1,a1,0xa
ffffffffc02002ae:	0000b517          	auipc	a0,0xb
ffffffffc02002b2:	33a50513          	addi	a0,a0,826 # ffffffffc020b5e8 <etext+0xd6>
ffffffffc02002b6:	0141                	addi	sp,sp,16
ffffffffc02002b8:	b5fd                	j	ffffffffc02001a6 <cprintf>

ffffffffc02002ba <print_stackframe>:
ffffffffc02002ba:	1141                	addi	sp,sp,-16
ffffffffc02002bc:	0000b617          	auipc	a2,0xb
ffffffffc02002c0:	35c60613          	addi	a2,a2,860 # ffffffffc020b618 <etext+0x106>
ffffffffc02002c4:	04e00593          	li	a1,78
ffffffffc02002c8:	0000b517          	auipc	a0,0xb
ffffffffc02002cc:	36850513          	addi	a0,a0,872 # ffffffffc020b630 <etext+0x11e>
ffffffffc02002d0:	e406                	sd	ra,8(sp)
ffffffffc02002d2:	1cc000ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc02002d6 <mon_help>:
ffffffffc02002d6:	1141                	addi	sp,sp,-16
ffffffffc02002d8:	0000b617          	auipc	a2,0xb
ffffffffc02002dc:	37060613          	addi	a2,a2,880 # ffffffffc020b648 <etext+0x136>
ffffffffc02002e0:	0000b597          	auipc	a1,0xb
ffffffffc02002e4:	38858593          	addi	a1,a1,904 # ffffffffc020b668 <etext+0x156>
ffffffffc02002e8:	0000b517          	auipc	a0,0xb
ffffffffc02002ec:	38850513          	addi	a0,a0,904 # ffffffffc020b670 <etext+0x15e>
ffffffffc02002f0:	e406                	sd	ra,8(sp)
ffffffffc02002f2:	eb5ff0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc02002f6:	0000b617          	auipc	a2,0xb
ffffffffc02002fa:	38a60613          	addi	a2,a2,906 # ffffffffc020b680 <etext+0x16e>
ffffffffc02002fe:	0000b597          	auipc	a1,0xb
ffffffffc0200302:	3aa58593          	addi	a1,a1,938 # ffffffffc020b6a8 <etext+0x196>
ffffffffc0200306:	0000b517          	auipc	a0,0xb
ffffffffc020030a:	36a50513          	addi	a0,a0,874 # ffffffffc020b670 <etext+0x15e>
ffffffffc020030e:	e99ff0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc0200312:	0000b617          	auipc	a2,0xb
ffffffffc0200316:	3a660613          	addi	a2,a2,934 # ffffffffc020b6b8 <etext+0x1a6>
ffffffffc020031a:	0000b597          	auipc	a1,0xb
ffffffffc020031e:	3be58593          	addi	a1,a1,958 # ffffffffc020b6d8 <etext+0x1c6>
ffffffffc0200322:	0000b517          	auipc	a0,0xb
ffffffffc0200326:	34e50513          	addi	a0,a0,846 # ffffffffc020b670 <etext+0x15e>
ffffffffc020032a:	e7dff0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc020032e:	60a2                	ld	ra,8(sp)
ffffffffc0200330:	4501                	li	a0,0
ffffffffc0200332:	0141                	addi	sp,sp,16
ffffffffc0200334:	8082                	ret

ffffffffc0200336 <mon_kerninfo>:
ffffffffc0200336:	1141                	addi	sp,sp,-16
ffffffffc0200338:	e406                	sd	ra,8(sp)
ffffffffc020033a:	ef3ff0ef          	jal	ra,ffffffffc020022c <print_kerninfo>
ffffffffc020033e:	60a2                	ld	ra,8(sp)
ffffffffc0200340:	4501                	li	a0,0
ffffffffc0200342:	0141                	addi	sp,sp,16
ffffffffc0200344:	8082                	ret

ffffffffc0200346 <mon_backtrace>:
ffffffffc0200346:	1141                	addi	sp,sp,-16
ffffffffc0200348:	e406                	sd	ra,8(sp)
ffffffffc020034a:	f71ff0ef          	jal	ra,ffffffffc02002ba <print_stackframe>
ffffffffc020034e:	60a2                	ld	ra,8(sp)
ffffffffc0200350:	4501                	li	a0,0
ffffffffc0200352:	0141                	addi	sp,sp,16
ffffffffc0200354:	8082                	ret

ffffffffc0200356 <kmonitor>:
ffffffffc0200356:	7115                	addi	sp,sp,-224
ffffffffc0200358:	ed5e                	sd	s7,152(sp)
ffffffffc020035a:	8baa                	mv	s7,a0
ffffffffc020035c:	0000b517          	auipc	a0,0xb
ffffffffc0200360:	38c50513          	addi	a0,a0,908 # ffffffffc020b6e8 <etext+0x1d6>
ffffffffc0200364:	ed86                	sd	ra,216(sp)
ffffffffc0200366:	e9a2                	sd	s0,208(sp)
ffffffffc0200368:	e5a6                	sd	s1,200(sp)
ffffffffc020036a:	e1ca                	sd	s2,192(sp)
ffffffffc020036c:	fd4e                	sd	s3,184(sp)
ffffffffc020036e:	f952                	sd	s4,176(sp)
ffffffffc0200370:	f556                	sd	s5,168(sp)
ffffffffc0200372:	f15a                	sd	s6,160(sp)
ffffffffc0200374:	e962                	sd	s8,144(sp)
ffffffffc0200376:	e566                	sd	s9,136(sp)
ffffffffc0200378:	e16a                	sd	s10,128(sp)
ffffffffc020037a:	e2dff0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc020037e:	0000b517          	auipc	a0,0xb
ffffffffc0200382:	39250513          	addi	a0,a0,914 # ffffffffc020b710 <etext+0x1fe>
ffffffffc0200386:	e21ff0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc020038a:	000b8563          	beqz	s7,ffffffffc0200394 <kmonitor+0x3e>
ffffffffc020038e:	855e                	mv	a0,s7
ffffffffc0200390:	3fb000ef          	jal	ra,ffffffffc0200f8a <print_trapframe>
ffffffffc0200394:	0000bc17          	auipc	s8,0xb
ffffffffc0200398:	3ecc0c13          	addi	s8,s8,1004 # ffffffffc020b780 <commands>
ffffffffc020039c:	0000b917          	auipc	s2,0xb
ffffffffc02003a0:	39c90913          	addi	s2,s2,924 # ffffffffc020b738 <etext+0x226>
ffffffffc02003a4:	0000b497          	auipc	s1,0xb
ffffffffc02003a8:	39c48493          	addi	s1,s1,924 # ffffffffc020b740 <etext+0x22e>
ffffffffc02003ac:	49bd                	li	s3,15
ffffffffc02003ae:	0000bb17          	auipc	s6,0xb
ffffffffc02003b2:	39ab0b13          	addi	s6,s6,922 # ffffffffc020b748 <etext+0x236>
ffffffffc02003b6:	0000ba17          	auipc	s4,0xb
ffffffffc02003ba:	2b2a0a13          	addi	s4,s4,690 # ffffffffc020b668 <etext+0x156>
ffffffffc02003be:	4a8d                	li	s5,3
ffffffffc02003c0:	854a                	mv	a0,s2
ffffffffc02003c2:	cf1ff0ef          	jal	ra,ffffffffc02000b2 <readline>
ffffffffc02003c6:	842a                	mv	s0,a0
ffffffffc02003c8:	dd65                	beqz	a0,ffffffffc02003c0 <kmonitor+0x6a>
ffffffffc02003ca:	00054583          	lbu	a1,0(a0)
ffffffffc02003ce:	4c81                	li	s9,0
ffffffffc02003d0:	e1bd                	bnez	a1,ffffffffc0200436 <kmonitor+0xe0>
ffffffffc02003d2:	fe0c87e3          	beqz	s9,ffffffffc02003c0 <kmonitor+0x6a>
ffffffffc02003d6:	6582                	ld	a1,0(sp)
ffffffffc02003d8:	0000bd17          	auipc	s10,0xb
ffffffffc02003dc:	3a8d0d13          	addi	s10,s10,936 # ffffffffc020b780 <commands>
ffffffffc02003e0:	8552                	mv	a0,s4
ffffffffc02003e2:	4401                	li	s0,0
ffffffffc02003e4:	0d61                	addi	s10,s10,24
ffffffffc02003e6:	0680b0ef          	jal	ra,ffffffffc020b44e <strcmp>
ffffffffc02003ea:	c919                	beqz	a0,ffffffffc0200400 <kmonitor+0xaa>
ffffffffc02003ec:	2405                	addiw	s0,s0,1
ffffffffc02003ee:	0b540063          	beq	s0,s5,ffffffffc020048e <kmonitor+0x138>
ffffffffc02003f2:	000d3503          	ld	a0,0(s10)
ffffffffc02003f6:	6582                	ld	a1,0(sp)
ffffffffc02003f8:	0d61                	addi	s10,s10,24
ffffffffc02003fa:	0540b0ef          	jal	ra,ffffffffc020b44e <strcmp>
ffffffffc02003fe:	f57d                	bnez	a0,ffffffffc02003ec <kmonitor+0x96>
ffffffffc0200400:	00141793          	slli	a5,s0,0x1
ffffffffc0200404:	97a2                	add	a5,a5,s0
ffffffffc0200406:	078e                	slli	a5,a5,0x3
ffffffffc0200408:	97e2                	add	a5,a5,s8
ffffffffc020040a:	6b9c                	ld	a5,16(a5)
ffffffffc020040c:	865e                	mv	a2,s7
ffffffffc020040e:	002c                	addi	a1,sp,8
ffffffffc0200410:	fffc851b          	addiw	a0,s9,-1
ffffffffc0200414:	9782                	jalr	a5
ffffffffc0200416:	fa0555e3          	bgez	a0,ffffffffc02003c0 <kmonitor+0x6a>
ffffffffc020041a:	60ee                	ld	ra,216(sp)
ffffffffc020041c:	644e                	ld	s0,208(sp)
ffffffffc020041e:	64ae                	ld	s1,200(sp)
ffffffffc0200420:	690e                	ld	s2,192(sp)
ffffffffc0200422:	79ea                	ld	s3,184(sp)
ffffffffc0200424:	7a4a                	ld	s4,176(sp)
ffffffffc0200426:	7aaa                	ld	s5,168(sp)
ffffffffc0200428:	7b0a                	ld	s6,160(sp)
ffffffffc020042a:	6bea                	ld	s7,152(sp)
ffffffffc020042c:	6c4a                	ld	s8,144(sp)
ffffffffc020042e:	6caa                	ld	s9,136(sp)
ffffffffc0200430:	6d0a                	ld	s10,128(sp)
ffffffffc0200432:	612d                	addi	sp,sp,224
ffffffffc0200434:	8082                	ret
ffffffffc0200436:	8526                	mv	a0,s1
ffffffffc0200438:	05a0b0ef          	jal	ra,ffffffffc020b492 <strchr>
ffffffffc020043c:	c901                	beqz	a0,ffffffffc020044c <kmonitor+0xf6>
ffffffffc020043e:	00144583          	lbu	a1,1(s0)
ffffffffc0200442:	00040023          	sb	zero,0(s0)
ffffffffc0200446:	0405                	addi	s0,s0,1
ffffffffc0200448:	d5c9                	beqz	a1,ffffffffc02003d2 <kmonitor+0x7c>
ffffffffc020044a:	b7f5                	j	ffffffffc0200436 <kmonitor+0xe0>
ffffffffc020044c:	00044783          	lbu	a5,0(s0)
ffffffffc0200450:	d3c9                	beqz	a5,ffffffffc02003d2 <kmonitor+0x7c>
ffffffffc0200452:	033c8963          	beq	s9,s3,ffffffffc0200484 <kmonitor+0x12e>
ffffffffc0200456:	003c9793          	slli	a5,s9,0x3
ffffffffc020045a:	0118                	addi	a4,sp,128
ffffffffc020045c:	97ba                	add	a5,a5,a4
ffffffffc020045e:	f887b023          	sd	s0,-128(a5)
ffffffffc0200462:	00044583          	lbu	a1,0(s0)
ffffffffc0200466:	2c85                	addiw	s9,s9,1
ffffffffc0200468:	e591                	bnez	a1,ffffffffc0200474 <kmonitor+0x11e>
ffffffffc020046a:	b7b5                	j	ffffffffc02003d6 <kmonitor+0x80>
ffffffffc020046c:	00144583          	lbu	a1,1(s0)
ffffffffc0200470:	0405                	addi	s0,s0,1
ffffffffc0200472:	d1a5                	beqz	a1,ffffffffc02003d2 <kmonitor+0x7c>
ffffffffc0200474:	8526                	mv	a0,s1
ffffffffc0200476:	01c0b0ef          	jal	ra,ffffffffc020b492 <strchr>
ffffffffc020047a:	d96d                	beqz	a0,ffffffffc020046c <kmonitor+0x116>
ffffffffc020047c:	00044583          	lbu	a1,0(s0)
ffffffffc0200480:	d9a9                	beqz	a1,ffffffffc02003d2 <kmonitor+0x7c>
ffffffffc0200482:	bf55                	j	ffffffffc0200436 <kmonitor+0xe0>
ffffffffc0200484:	45c1                	li	a1,16
ffffffffc0200486:	855a                	mv	a0,s6
ffffffffc0200488:	d1fff0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc020048c:	b7e9                	j	ffffffffc0200456 <kmonitor+0x100>
ffffffffc020048e:	6582                	ld	a1,0(sp)
ffffffffc0200490:	0000b517          	auipc	a0,0xb
ffffffffc0200494:	2d850513          	addi	a0,a0,728 # ffffffffc020b768 <etext+0x256>
ffffffffc0200498:	d0fff0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc020049c:	b715                	j	ffffffffc02003c0 <kmonitor+0x6a>

ffffffffc020049e <__panic>:
ffffffffc020049e:	00096317          	auipc	t1,0x96
ffffffffc02004a2:	3ca30313          	addi	t1,t1,970 # ffffffffc0296868 <is_panic>
ffffffffc02004a6:	00033e03          	ld	t3,0(t1)
ffffffffc02004aa:	715d                	addi	sp,sp,-80
ffffffffc02004ac:	ec06                	sd	ra,24(sp)
ffffffffc02004ae:	e822                	sd	s0,16(sp)
ffffffffc02004b0:	f436                	sd	a3,40(sp)
ffffffffc02004b2:	f83a                	sd	a4,48(sp)
ffffffffc02004b4:	fc3e                	sd	a5,56(sp)
ffffffffc02004b6:	e0c2                	sd	a6,64(sp)
ffffffffc02004b8:	e4c6                	sd	a7,72(sp)
ffffffffc02004ba:	020e1a63          	bnez	t3,ffffffffc02004ee <__panic+0x50>
ffffffffc02004be:	4785                	li	a5,1
ffffffffc02004c0:	00f33023          	sd	a5,0(t1)
ffffffffc02004c4:	8432                	mv	s0,a2
ffffffffc02004c6:	103c                	addi	a5,sp,40
ffffffffc02004c8:	862e                	mv	a2,a1
ffffffffc02004ca:	85aa                	mv	a1,a0
ffffffffc02004cc:	0000b517          	auipc	a0,0xb
ffffffffc02004d0:	2fc50513          	addi	a0,a0,764 # ffffffffc020b7c8 <commands+0x48>
ffffffffc02004d4:	e43e                	sd	a5,8(sp)
ffffffffc02004d6:	cd1ff0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc02004da:	65a2                	ld	a1,8(sp)
ffffffffc02004dc:	8522                	mv	a0,s0
ffffffffc02004de:	ca3ff0ef          	jal	ra,ffffffffc0200180 <vcprintf>
ffffffffc02004e2:	0000c517          	auipc	a0,0xc
ffffffffc02004e6:	5a650513          	addi	a0,a0,1446 # ffffffffc020ca88 <default_pmm_manager+0x610>
ffffffffc02004ea:	cbdff0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc02004ee:	4501                	li	a0,0
ffffffffc02004f0:	4581                	li	a1,0
ffffffffc02004f2:	4601                	li	a2,0
ffffffffc02004f4:	48a1                	li	a7,8
ffffffffc02004f6:	00000073          	ecall
ffffffffc02004fa:	778000ef          	jal	ra,ffffffffc0200c72 <intr_disable>
ffffffffc02004fe:	4501                	li	a0,0
ffffffffc0200500:	e57ff0ef          	jal	ra,ffffffffc0200356 <kmonitor>
ffffffffc0200504:	bfed                	j	ffffffffc02004fe <__panic+0x60>

ffffffffc0200506 <__warn>:
ffffffffc0200506:	715d                	addi	sp,sp,-80
ffffffffc0200508:	832e                	mv	t1,a1
ffffffffc020050a:	e822                	sd	s0,16(sp)
ffffffffc020050c:	85aa                	mv	a1,a0
ffffffffc020050e:	8432                	mv	s0,a2
ffffffffc0200510:	fc3e                	sd	a5,56(sp)
ffffffffc0200512:	861a                	mv	a2,t1
ffffffffc0200514:	103c                	addi	a5,sp,40
ffffffffc0200516:	0000b517          	auipc	a0,0xb
ffffffffc020051a:	2d250513          	addi	a0,a0,722 # ffffffffc020b7e8 <commands+0x68>
ffffffffc020051e:	ec06                	sd	ra,24(sp)
ffffffffc0200520:	f436                	sd	a3,40(sp)
ffffffffc0200522:	f83a                	sd	a4,48(sp)
ffffffffc0200524:	e0c2                	sd	a6,64(sp)
ffffffffc0200526:	e4c6                	sd	a7,72(sp)
ffffffffc0200528:	e43e                	sd	a5,8(sp)
ffffffffc020052a:	c7dff0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc020052e:	65a2                	ld	a1,8(sp)
ffffffffc0200530:	8522                	mv	a0,s0
ffffffffc0200532:	c4fff0ef          	jal	ra,ffffffffc0200180 <vcprintf>
ffffffffc0200536:	0000c517          	auipc	a0,0xc
ffffffffc020053a:	55250513          	addi	a0,a0,1362 # ffffffffc020ca88 <default_pmm_manager+0x610>
ffffffffc020053e:	c69ff0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc0200542:	60e2                	ld	ra,24(sp)
ffffffffc0200544:	6442                	ld	s0,16(sp)
ffffffffc0200546:	6161                	addi	sp,sp,80
ffffffffc0200548:	8082                	ret

ffffffffc020054a <clock_init>:
ffffffffc020054a:	02000793          	li	a5,32
ffffffffc020054e:	1047a7f3          	csrrs	a5,sie,a5
ffffffffc0200552:	c0102573          	rdtime	a0
ffffffffc0200556:	67e1                	lui	a5,0x18
ffffffffc0200558:	6a078793          	addi	a5,a5,1696 # 186a0 <_binary_bin_swap_img_size+0x109a0>
ffffffffc020055c:	953e                	add	a0,a0,a5
ffffffffc020055e:	4581                	li	a1,0
ffffffffc0200560:	4601                	li	a2,0
ffffffffc0200562:	4881                	li	a7,0
ffffffffc0200564:	00000073          	ecall
ffffffffc0200568:	0000b517          	auipc	a0,0xb
ffffffffc020056c:	2a050513          	addi	a0,a0,672 # ffffffffc020b808 <commands+0x88>
ffffffffc0200570:	00096797          	auipc	a5,0x96
ffffffffc0200574:	3007b023          	sd	zero,768(a5) # ffffffffc0296870 <ticks>
ffffffffc0200578:	b13d                	j	ffffffffc02001a6 <cprintf>

ffffffffc020057a <clock_set_next_event>:
ffffffffc020057a:	c0102573          	rdtime	a0
ffffffffc020057e:	67e1                	lui	a5,0x18
ffffffffc0200580:	6a078793          	addi	a5,a5,1696 # 186a0 <_binary_bin_swap_img_size+0x109a0>
ffffffffc0200584:	953e                	add	a0,a0,a5
ffffffffc0200586:	4581                	li	a1,0
ffffffffc0200588:	4601                	li	a2,0
ffffffffc020058a:	4881                	li	a7,0
ffffffffc020058c:	00000073          	ecall
ffffffffc0200590:	8082                	ret

ffffffffc0200592 <cons_init>:
ffffffffc0200592:	4501                	li	a0,0
ffffffffc0200594:	4581                	li	a1,0
ffffffffc0200596:	4601                	li	a2,0
ffffffffc0200598:	4889                	li	a7,2
ffffffffc020059a:	00000073          	ecall
ffffffffc020059e:	8082                	ret

ffffffffc02005a0 <cons_putc>:
ffffffffc02005a0:	1101                	addi	sp,sp,-32
ffffffffc02005a2:	ec06                	sd	ra,24(sp)
ffffffffc02005a4:	100027f3          	csrr	a5,sstatus
ffffffffc02005a8:	8b89                	andi	a5,a5,2
ffffffffc02005aa:	4701                	li	a4,0
ffffffffc02005ac:	ef95                	bnez	a5,ffffffffc02005e8 <cons_putc+0x48>
ffffffffc02005ae:	47a1                	li	a5,8
ffffffffc02005b0:	00f50b63          	beq	a0,a5,ffffffffc02005c6 <cons_putc+0x26>
ffffffffc02005b4:	4581                	li	a1,0
ffffffffc02005b6:	4601                	li	a2,0
ffffffffc02005b8:	4885                	li	a7,1
ffffffffc02005ba:	00000073          	ecall
ffffffffc02005be:	e315                	bnez	a4,ffffffffc02005e2 <cons_putc+0x42>
ffffffffc02005c0:	60e2                	ld	ra,24(sp)
ffffffffc02005c2:	6105                	addi	sp,sp,32
ffffffffc02005c4:	8082                	ret
ffffffffc02005c6:	4521                	li	a0,8
ffffffffc02005c8:	4581                	li	a1,0
ffffffffc02005ca:	4601                	li	a2,0
ffffffffc02005cc:	4885                	li	a7,1
ffffffffc02005ce:	00000073          	ecall
ffffffffc02005d2:	02000513          	li	a0,32
ffffffffc02005d6:	00000073          	ecall
ffffffffc02005da:	4521                	li	a0,8
ffffffffc02005dc:	00000073          	ecall
ffffffffc02005e0:	d365                	beqz	a4,ffffffffc02005c0 <cons_putc+0x20>
ffffffffc02005e2:	60e2                	ld	ra,24(sp)
ffffffffc02005e4:	6105                	addi	sp,sp,32
ffffffffc02005e6:	a559                	j	ffffffffc0200c6c <intr_enable>
ffffffffc02005e8:	e42a                	sd	a0,8(sp)
ffffffffc02005ea:	688000ef          	jal	ra,ffffffffc0200c72 <intr_disable>
ffffffffc02005ee:	6522                	ld	a0,8(sp)
ffffffffc02005f0:	4705                	li	a4,1
ffffffffc02005f2:	bf75                	j	ffffffffc02005ae <cons_putc+0xe>

ffffffffc02005f4 <cons_getc>:
ffffffffc02005f4:	1101                	addi	sp,sp,-32
ffffffffc02005f6:	ec06                	sd	ra,24(sp)
ffffffffc02005f8:	100027f3          	csrr	a5,sstatus
ffffffffc02005fc:	8b89                	andi	a5,a5,2
ffffffffc02005fe:	4801                	li	a6,0
ffffffffc0200600:	e3d5                	bnez	a5,ffffffffc02006a4 <cons_getc+0xb0>
ffffffffc0200602:	00091697          	auipc	a3,0x91
ffffffffc0200606:	e5e68693          	addi	a3,a3,-418 # ffffffffc0291460 <cons>
ffffffffc020060a:	07f00713          	li	a4,127
ffffffffc020060e:	20000313          	li	t1,512
ffffffffc0200612:	a021                	j	ffffffffc020061a <cons_getc+0x26>
ffffffffc0200614:	0ff57513          	zext.b	a0,a0
ffffffffc0200618:	ef91                	bnez	a5,ffffffffc0200634 <cons_getc+0x40>
ffffffffc020061a:	4501                	li	a0,0
ffffffffc020061c:	4581                	li	a1,0
ffffffffc020061e:	4601                	li	a2,0
ffffffffc0200620:	4889                	li	a7,2
ffffffffc0200622:	00000073          	ecall
ffffffffc0200626:	0005079b          	sext.w	a5,a0
ffffffffc020062a:	0207c763          	bltz	a5,ffffffffc0200658 <cons_getc+0x64>
ffffffffc020062e:	fee793e3          	bne	a5,a4,ffffffffc0200614 <cons_getc+0x20>
ffffffffc0200632:	4521                	li	a0,8
ffffffffc0200634:	2046a783          	lw	a5,516(a3)
ffffffffc0200638:	02079613          	slli	a2,a5,0x20
ffffffffc020063c:	9201                	srli	a2,a2,0x20
ffffffffc020063e:	2785                	addiw	a5,a5,1
ffffffffc0200640:	9636                	add	a2,a2,a3
ffffffffc0200642:	20f6a223          	sw	a5,516(a3)
ffffffffc0200646:	00a60023          	sb	a0,0(a2)
ffffffffc020064a:	fc6798e3          	bne	a5,t1,ffffffffc020061a <cons_getc+0x26>
ffffffffc020064e:	00091797          	auipc	a5,0x91
ffffffffc0200652:	0007ab23          	sw	zero,22(a5) # ffffffffc0291664 <cons+0x204>
ffffffffc0200656:	b7d1                	j	ffffffffc020061a <cons_getc+0x26>
ffffffffc0200658:	2006a783          	lw	a5,512(a3)
ffffffffc020065c:	2046a703          	lw	a4,516(a3)
ffffffffc0200660:	4501                	li	a0,0
ffffffffc0200662:	00f70f63          	beq	a4,a5,ffffffffc0200680 <cons_getc+0x8c>
ffffffffc0200666:	0017861b          	addiw	a2,a5,1
ffffffffc020066a:	1782                	slli	a5,a5,0x20
ffffffffc020066c:	9381                	srli	a5,a5,0x20
ffffffffc020066e:	97b6                	add	a5,a5,a3
ffffffffc0200670:	20c6a023          	sw	a2,512(a3)
ffffffffc0200674:	20000713          	li	a4,512
ffffffffc0200678:	0007c503          	lbu	a0,0(a5)
ffffffffc020067c:	00e60763          	beq	a2,a4,ffffffffc020068a <cons_getc+0x96>
ffffffffc0200680:	00081b63          	bnez	a6,ffffffffc0200696 <cons_getc+0xa2>
ffffffffc0200684:	60e2                	ld	ra,24(sp)
ffffffffc0200686:	6105                	addi	sp,sp,32
ffffffffc0200688:	8082                	ret
ffffffffc020068a:	00091797          	auipc	a5,0x91
ffffffffc020068e:	fc07ab23          	sw	zero,-42(a5) # ffffffffc0291660 <cons+0x200>
ffffffffc0200692:	fe0809e3          	beqz	a6,ffffffffc0200684 <cons_getc+0x90>
ffffffffc0200696:	e42a                	sd	a0,8(sp)
ffffffffc0200698:	5d4000ef          	jal	ra,ffffffffc0200c6c <intr_enable>
ffffffffc020069c:	60e2                	ld	ra,24(sp)
ffffffffc020069e:	6522                	ld	a0,8(sp)
ffffffffc02006a0:	6105                	addi	sp,sp,32
ffffffffc02006a2:	8082                	ret
ffffffffc02006a4:	5ce000ef          	jal	ra,ffffffffc0200c72 <intr_disable>
ffffffffc02006a8:	4805                	li	a6,1
ffffffffc02006aa:	bfa1                	j	ffffffffc0200602 <cons_getc+0xe>

ffffffffc02006ac <dtb_init>:
ffffffffc02006ac:	7119                	addi	sp,sp,-128
ffffffffc02006ae:	0000b517          	auipc	a0,0xb
ffffffffc02006b2:	17a50513          	addi	a0,a0,378 # ffffffffc020b828 <commands+0xa8>
ffffffffc02006b6:	fc86                	sd	ra,120(sp)
ffffffffc02006b8:	f8a2                	sd	s0,112(sp)
ffffffffc02006ba:	e8d2                	sd	s4,80(sp)
ffffffffc02006bc:	f4a6                	sd	s1,104(sp)
ffffffffc02006be:	f0ca                	sd	s2,96(sp)
ffffffffc02006c0:	ecce                	sd	s3,88(sp)
ffffffffc02006c2:	e4d6                	sd	s5,72(sp)
ffffffffc02006c4:	e0da                	sd	s6,64(sp)
ffffffffc02006c6:	fc5e                	sd	s7,56(sp)
ffffffffc02006c8:	f862                	sd	s8,48(sp)
ffffffffc02006ca:	f466                	sd	s9,40(sp)
ffffffffc02006cc:	f06a                	sd	s10,32(sp)
ffffffffc02006ce:	ec6e                	sd	s11,24(sp)
ffffffffc02006d0:	ad7ff0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc02006d4:	00014597          	auipc	a1,0x14
ffffffffc02006d8:	92c5b583          	ld	a1,-1748(a1) # ffffffffc0214000 <boot_hartid>
ffffffffc02006dc:	0000b517          	auipc	a0,0xb
ffffffffc02006e0:	15c50513          	addi	a0,a0,348 # ffffffffc020b838 <commands+0xb8>
ffffffffc02006e4:	ac3ff0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc02006e8:	00014417          	auipc	s0,0x14
ffffffffc02006ec:	92040413          	addi	s0,s0,-1760 # ffffffffc0214008 <boot_dtb>
ffffffffc02006f0:	600c                	ld	a1,0(s0)
ffffffffc02006f2:	0000b517          	auipc	a0,0xb
ffffffffc02006f6:	15650513          	addi	a0,a0,342 # ffffffffc020b848 <commands+0xc8>
ffffffffc02006fa:	aadff0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc02006fe:	00043a03          	ld	s4,0(s0)
ffffffffc0200702:	0000b517          	auipc	a0,0xb
ffffffffc0200706:	15e50513          	addi	a0,a0,350 # ffffffffc020b860 <commands+0xe0>
ffffffffc020070a:	120a0463          	beqz	s4,ffffffffc0200832 <dtb_init+0x186>
ffffffffc020070e:	57f5                	li	a5,-3
ffffffffc0200710:	07fa                	slli	a5,a5,0x1e
ffffffffc0200712:	00fa0733          	add	a4,s4,a5
ffffffffc0200716:	431c                	lw	a5,0(a4)
ffffffffc0200718:	00ff0637          	lui	a2,0xff0
ffffffffc020071c:	6b41                	lui	s6,0x10
ffffffffc020071e:	0087d59b          	srliw	a1,a5,0x8
ffffffffc0200722:	0187969b          	slliw	a3,a5,0x18
ffffffffc0200726:	0187d51b          	srliw	a0,a5,0x18
ffffffffc020072a:	0105959b          	slliw	a1,a1,0x10
ffffffffc020072e:	0107d79b          	srliw	a5,a5,0x10
ffffffffc0200732:	8df1                	and	a1,a1,a2
ffffffffc0200734:	8ec9                	or	a3,a3,a0
ffffffffc0200736:	0087979b          	slliw	a5,a5,0x8
ffffffffc020073a:	1b7d                	addi	s6,s6,-1
ffffffffc020073c:	0167f7b3          	and	a5,a5,s6
ffffffffc0200740:	8dd5                	or	a1,a1,a3
ffffffffc0200742:	8ddd                	or	a1,a1,a5
ffffffffc0200744:	d00e07b7          	lui	a5,0xd00e0
ffffffffc0200748:	2581                	sext.w	a1,a1
ffffffffc020074a:	eed78793          	addi	a5,a5,-275 # ffffffffd00dfeed <end+0xfe495dd>
ffffffffc020074e:	10f59163          	bne	a1,a5,ffffffffc0200850 <dtb_init+0x1a4>
ffffffffc0200752:	471c                	lw	a5,8(a4)
ffffffffc0200754:	4754                	lw	a3,12(a4)
ffffffffc0200756:	4c81                	li	s9,0
ffffffffc0200758:	0087d59b          	srliw	a1,a5,0x8
ffffffffc020075c:	0086d51b          	srliw	a0,a3,0x8
ffffffffc0200760:	0186941b          	slliw	s0,a3,0x18
ffffffffc0200764:	0186d89b          	srliw	a7,a3,0x18
ffffffffc0200768:	01879a1b          	slliw	s4,a5,0x18
ffffffffc020076c:	0187d81b          	srliw	a6,a5,0x18
ffffffffc0200770:	0105151b          	slliw	a0,a0,0x10
ffffffffc0200774:	0106d69b          	srliw	a3,a3,0x10
ffffffffc0200778:	0105959b          	slliw	a1,a1,0x10
ffffffffc020077c:	0107d79b          	srliw	a5,a5,0x10
ffffffffc0200780:	8d71                	and	a0,a0,a2
ffffffffc0200782:	01146433          	or	s0,s0,a7
ffffffffc0200786:	0086969b          	slliw	a3,a3,0x8
ffffffffc020078a:	010a6a33          	or	s4,s4,a6
ffffffffc020078e:	8e6d                	and	a2,a2,a1
ffffffffc0200790:	0087979b          	slliw	a5,a5,0x8
ffffffffc0200794:	8c49                	or	s0,s0,a0
ffffffffc0200796:	0166f6b3          	and	a3,a3,s6
ffffffffc020079a:	00ca6a33          	or	s4,s4,a2
ffffffffc020079e:	0167f7b3          	and	a5,a5,s6
ffffffffc02007a2:	8c55                	or	s0,s0,a3
ffffffffc02007a4:	00fa6a33          	or	s4,s4,a5
ffffffffc02007a8:	1402                	slli	s0,s0,0x20
ffffffffc02007aa:	1a02                	slli	s4,s4,0x20
ffffffffc02007ac:	9001                	srli	s0,s0,0x20
ffffffffc02007ae:	020a5a13          	srli	s4,s4,0x20
ffffffffc02007b2:	943a                	add	s0,s0,a4
ffffffffc02007b4:	9a3a                	add	s4,s4,a4
ffffffffc02007b6:	00ff0c37          	lui	s8,0xff0
ffffffffc02007ba:	4b8d                	li	s7,3
ffffffffc02007bc:	0000b917          	auipc	s2,0xb
ffffffffc02007c0:	0f490913          	addi	s2,s2,244 # ffffffffc020b8b0 <commands+0x130>
ffffffffc02007c4:	49bd                	li	s3,15
ffffffffc02007c6:	4d91                	li	s11,4
ffffffffc02007c8:	4d05                	li	s10,1
ffffffffc02007ca:	0000b497          	auipc	s1,0xb
ffffffffc02007ce:	0de48493          	addi	s1,s1,222 # ffffffffc020b8a8 <commands+0x128>
ffffffffc02007d2:	000a2703          	lw	a4,0(s4)
ffffffffc02007d6:	004a0a93          	addi	s5,s4,4
ffffffffc02007da:	0087569b          	srliw	a3,a4,0x8
ffffffffc02007de:	0187179b          	slliw	a5,a4,0x18
ffffffffc02007e2:	0187561b          	srliw	a2,a4,0x18
ffffffffc02007e6:	0106969b          	slliw	a3,a3,0x10
ffffffffc02007ea:	0107571b          	srliw	a4,a4,0x10
ffffffffc02007ee:	8fd1                	or	a5,a5,a2
ffffffffc02007f0:	0186f6b3          	and	a3,a3,s8
ffffffffc02007f4:	0087171b          	slliw	a4,a4,0x8
ffffffffc02007f8:	8fd5                	or	a5,a5,a3
ffffffffc02007fa:	00eb7733          	and	a4,s6,a4
ffffffffc02007fe:	8fd9                	or	a5,a5,a4
ffffffffc0200800:	2781                	sext.w	a5,a5
ffffffffc0200802:	09778c63          	beq	a5,s7,ffffffffc020089a <dtb_init+0x1ee>
ffffffffc0200806:	00fbea63          	bltu	s7,a5,ffffffffc020081a <dtb_init+0x16e>
ffffffffc020080a:	07a78663          	beq	a5,s10,ffffffffc0200876 <dtb_init+0x1ca>
ffffffffc020080e:	4709                	li	a4,2
ffffffffc0200810:	00e79763          	bne	a5,a4,ffffffffc020081e <dtb_init+0x172>
ffffffffc0200814:	4c81                	li	s9,0
ffffffffc0200816:	8a56                	mv	s4,s5
ffffffffc0200818:	bf6d                	j	ffffffffc02007d2 <dtb_init+0x126>
ffffffffc020081a:	ffb78ee3          	beq	a5,s11,ffffffffc0200816 <dtb_init+0x16a>
ffffffffc020081e:	0000b517          	auipc	a0,0xb
ffffffffc0200822:	10a50513          	addi	a0,a0,266 # ffffffffc020b928 <commands+0x1a8>
ffffffffc0200826:	981ff0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc020082a:	0000b517          	auipc	a0,0xb
ffffffffc020082e:	13650513          	addi	a0,a0,310 # ffffffffc020b960 <commands+0x1e0>
ffffffffc0200832:	7446                	ld	s0,112(sp)
ffffffffc0200834:	70e6                	ld	ra,120(sp)
ffffffffc0200836:	74a6                	ld	s1,104(sp)
ffffffffc0200838:	7906                	ld	s2,96(sp)
ffffffffc020083a:	69e6                	ld	s3,88(sp)
ffffffffc020083c:	6a46                	ld	s4,80(sp)
ffffffffc020083e:	6aa6                	ld	s5,72(sp)
ffffffffc0200840:	6b06                	ld	s6,64(sp)
ffffffffc0200842:	7be2                	ld	s7,56(sp)
ffffffffc0200844:	7c42                	ld	s8,48(sp)
ffffffffc0200846:	7ca2                	ld	s9,40(sp)
ffffffffc0200848:	7d02                	ld	s10,32(sp)
ffffffffc020084a:	6de2                	ld	s11,24(sp)
ffffffffc020084c:	6109                	addi	sp,sp,128
ffffffffc020084e:	baa1                	j	ffffffffc02001a6 <cprintf>
ffffffffc0200850:	7446                	ld	s0,112(sp)
ffffffffc0200852:	70e6                	ld	ra,120(sp)
ffffffffc0200854:	74a6                	ld	s1,104(sp)
ffffffffc0200856:	7906                	ld	s2,96(sp)
ffffffffc0200858:	69e6                	ld	s3,88(sp)
ffffffffc020085a:	6a46                	ld	s4,80(sp)
ffffffffc020085c:	6aa6                	ld	s5,72(sp)
ffffffffc020085e:	6b06                	ld	s6,64(sp)
ffffffffc0200860:	7be2                	ld	s7,56(sp)
ffffffffc0200862:	7c42                	ld	s8,48(sp)
ffffffffc0200864:	7ca2                	ld	s9,40(sp)
ffffffffc0200866:	7d02                	ld	s10,32(sp)
ffffffffc0200868:	6de2                	ld	s11,24(sp)
ffffffffc020086a:	0000b517          	auipc	a0,0xb
ffffffffc020086e:	01650513          	addi	a0,a0,22 # ffffffffc020b880 <commands+0x100>
ffffffffc0200872:	6109                	addi	sp,sp,128
ffffffffc0200874:	ba0d                	j	ffffffffc02001a6 <cprintf>
ffffffffc0200876:	8556                	mv	a0,s5
ffffffffc0200878:	38f0a0ef          	jal	ra,ffffffffc020b406 <strlen>
ffffffffc020087c:	8a2a                	mv	s4,a0
ffffffffc020087e:	4619                	li	a2,6
ffffffffc0200880:	85a6                	mv	a1,s1
ffffffffc0200882:	8556                	mv	a0,s5
ffffffffc0200884:	2a01                	sext.w	s4,s4
ffffffffc0200886:	3e70a0ef          	jal	ra,ffffffffc020b46c <strncmp>
ffffffffc020088a:	e111                	bnez	a0,ffffffffc020088e <dtb_init+0x1e2>
ffffffffc020088c:	4c85                	li	s9,1
ffffffffc020088e:	0a91                	addi	s5,s5,4
ffffffffc0200890:	9ad2                	add	s5,s5,s4
ffffffffc0200892:	ffcafa93          	andi	s5,s5,-4
ffffffffc0200896:	8a56                	mv	s4,s5
ffffffffc0200898:	bf2d                	j	ffffffffc02007d2 <dtb_init+0x126>
ffffffffc020089a:	004a2783          	lw	a5,4(s4)
ffffffffc020089e:	00ca0693          	addi	a3,s4,12
ffffffffc02008a2:	0087d71b          	srliw	a4,a5,0x8
ffffffffc02008a6:	01879a9b          	slliw	s5,a5,0x18
ffffffffc02008aa:	0187d61b          	srliw	a2,a5,0x18
ffffffffc02008ae:	0107171b          	slliw	a4,a4,0x10
ffffffffc02008b2:	0107d79b          	srliw	a5,a5,0x10
ffffffffc02008b6:	00caeab3          	or	s5,s5,a2
ffffffffc02008ba:	01877733          	and	a4,a4,s8
ffffffffc02008be:	0087979b          	slliw	a5,a5,0x8
ffffffffc02008c2:	00eaeab3          	or	s5,s5,a4
ffffffffc02008c6:	00fb77b3          	and	a5,s6,a5
ffffffffc02008ca:	00faeab3          	or	s5,s5,a5
ffffffffc02008ce:	2a81                	sext.w	s5,s5
ffffffffc02008d0:	000c9c63          	bnez	s9,ffffffffc02008e8 <dtb_init+0x23c>
ffffffffc02008d4:	1a82                	slli	s5,s5,0x20
ffffffffc02008d6:	00368793          	addi	a5,a3,3
ffffffffc02008da:	020ada93          	srli	s5,s5,0x20
ffffffffc02008de:	9abe                	add	s5,s5,a5
ffffffffc02008e0:	ffcafa93          	andi	s5,s5,-4
ffffffffc02008e4:	8a56                	mv	s4,s5
ffffffffc02008e6:	b5f5                	j	ffffffffc02007d2 <dtb_init+0x126>
ffffffffc02008e8:	008a2783          	lw	a5,8(s4)
ffffffffc02008ec:	85ca                	mv	a1,s2
ffffffffc02008ee:	e436                	sd	a3,8(sp)
ffffffffc02008f0:	0087d51b          	srliw	a0,a5,0x8
ffffffffc02008f4:	0187d61b          	srliw	a2,a5,0x18
ffffffffc02008f8:	0187971b          	slliw	a4,a5,0x18
ffffffffc02008fc:	0105151b          	slliw	a0,a0,0x10
ffffffffc0200900:	0107d79b          	srliw	a5,a5,0x10
ffffffffc0200904:	8f51                	or	a4,a4,a2
ffffffffc0200906:	01857533          	and	a0,a0,s8
ffffffffc020090a:	0087979b          	slliw	a5,a5,0x8
ffffffffc020090e:	8d59                	or	a0,a0,a4
ffffffffc0200910:	00fb77b3          	and	a5,s6,a5
ffffffffc0200914:	8d5d                	or	a0,a0,a5
ffffffffc0200916:	1502                	slli	a0,a0,0x20
ffffffffc0200918:	9101                	srli	a0,a0,0x20
ffffffffc020091a:	9522                	add	a0,a0,s0
ffffffffc020091c:	3330a0ef          	jal	ra,ffffffffc020b44e <strcmp>
ffffffffc0200920:	66a2                	ld	a3,8(sp)
ffffffffc0200922:	f94d                	bnez	a0,ffffffffc02008d4 <dtb_init+0x228>
ffffffffc0200924:	fb59f8e3          	bgeu	s3,s5,ffffffffc02008d4 <dtb_init+0x228>
ffffffffc0200928:	00ca3783          	ld	a5,12(s4)
ffffffffc020092c:	014a3703          	ld	a4,20(s4)
ffffffffc0200930:	0000b517          	auipc	a0,0xb
ffffffffc0200934:	f8850513          	addi	a0,a0,-120 # ffffffffc020b8b8 <commands+0x138>
ffffffffc0200938:	4207d613          	srai	a2,a5,0x20
ffffffffc020093c:	0087d31b          	srliw	t1,a5,0x8
ffffffffc0200940:	42075593          	srai	a1,a4,0x20
ffffffffc0200944:	0187de1b          	srliw	t3,a5,0x18
ffffffffc0200948:	0186581b          	srliw	a6,a2,0x18
ffffffffc020094c:	0187941b          	slliw	s0,a5,0x18
ffffffffc0200950:	0107d89b          	srliw	a7,a5,0x10
ffffffffc0200954:	0187d693          	srli	a3,a5,0x18
ffffffffc0200958:	01861f1b          	slliw	t5,a2,0x18
ffffffffc020095c:	0087579b          	srliw	a5,a4,0x8
ffffffffc0200960:	0103131b          	slliw	t1,t1,0x10
ffffffffc0200964:	0106561b          	srliw	a2,a2,0x10
ffffffffc0200968:	010f6f33          	or	t5,t5,a6
ffffffffc020096c:	0187529b          	srliw	t0,a4,0x18
ffffffffc0200970:	0185df9b          	srliw	t6,a1,0x18
ffffffffc0200974:	01837333          	and	t1,t1,s8
ffffffffc0200978:	01c46433          	or	s0,s0,t3
ffffffffc020097c:	0186f6b3          	and	a3,a3,s8
ffffffffc0200980:	01859e1b          	slliw	t3,a1,0x18
ffffffffc0200984:	01871e9b          	slliw	t4,a4,0x18
ffffffffc0200988:	0107581b          	srliw	a6,a4,0x10
ffffffffc020098c:	0086161b          	slliw	a2,a2,0x8
ffffffffc0200990:	8361                	srli	a4,a4,0x18
ffffffffc0200992:	0107979b          	slliw	a5,a5,0x10
ffffffffc0200996:	0105d59b          	srliw	a1,a1,0x10
ffffffffc020099a:	01e6e6b3          	or	a3,a3,t5
ffffffffc020099e:	00cb7633          	and	a2,s6,a2
ffffffffc02009a2:	0088181b          	slliw	a6,a6,0x8
ffffffffc02009a6:	0085959b          	slliw	a1,a1,0x8
ffffffffc02009aa:	00646433          	or	s0,s0,t1
ffffffffc02009ae:	0187f7b3          	and	a5,a5,s8
ffffffffc02009b2:	01fe6333          	or	t1,t3,t6
ffffffffc02009b6:	01877c33          	and	s8,a4,s8
ffffffffc02009ba:	0088989b          	slliw	a7,a7,0x8
ffffffffc02009be:	011b78b3          	and	a7,s6,a7
ffffffffc02009c2:	005eeeb3          	or	t4,t4,t0
ffffffffc02009c6:	00c6e733          	or	a4,a3,a2
ffffffffc02009ca:	006c6c33          	or	s8,s8,t1
ffffffffc02009ce:	010b76b3          	and	a3,s6,a6
ffffffffc02009d2:	00bb7b33          	and	s6,s6,a1
ffffffffc02009d6:	01d7e7b3          	or	a5,a5,t4
ffffffffc02009da:	016c6b33          	or	s6,s8,s6
ffffffffc02009de:	01146433          	or	s0,s0,a7
ffffffffc02009e2:	8fd5                	or	a5,a5,a3
ffffffffc02009e4:	1702                	slli	a4,a4,0x20
ffffffffc02009e6:	1b02                	slli	s6,s6,0x20
ffffffffc02009e8:	1782                	slli	a5,a5,0x20
ffffffffc02009ea:	9301                	srli	a4,a4,0x20
ffffffffc02009ec:	1402                	slli	s0,s0,0x20
ffffffffc02009ee:	020b5b13          	srli	s6,s6,0x20
ffffffffc02009f2:	0167eb33          	or	s6,a5,s6
ffffffffc02009f6:	8c59                	or	s0,s0,a4
ffffffffc02009f8:	faeff0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc02009fc:	85a2                	mv	a1,s0
ffffffffc02009fe:	0000b517          	auipc	a0,0xb
ffffffffc0200a02:	eda50513          	addi	a0,a0,-294 # ffffffffc020b8d8 <commands+0x158>
ffffffffc0200a06:	fa0ff0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc0200a0a:	014b5613          	srli	a2,s6,0x14
ffffffffc0200a0e:	85da                	mv	a1,s6
ffffffffc0200a10:	0000b517          	auipc	a0,0xb
ffffffffc0200a14:	ee050513          	addi	a0,a0,-288 # ffffffffc020b8f0 <commands+0x170>
ffffffffc0200a18:	f8eff0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc0200a1c:	008b05b3          	add	a1,s6,s0
ffffffffc0200a20:	15fd                	addi	a1,a1,-1
ffffffffc0200a22:	0000b517          	auipc	a0,0xb
ffffffffc0200a26:	eee50513          	addi	a0,a0,-274 # ffffffffc020b910 <commands+0x190>
ffffffffc0200a2a:	f7cff0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc0200a2e:	0000b517          	auipc	a0,0xb
ffffffffc0200a32:	f3250513          	addi	a0,a0,-206 # ffffffffc020b960 <commands+0x1e0>
ffffffffc0200a36:	00096797          	auipc	a5,0x96
ffffffffc0200a3a:	e487b123          	sd	s0,-446(a5) # ffffffffc0296878 <memory_base>
ffffffffc0200a3e:	00096797          	auipc	a5,0x96
ffffffffc0200a42:	e567b123          	sd	s6,-446(a5) # ffffffffc0296880 <memory_size>
ffffffffc0200a46:	b3f5                	j	ffffffffc0200832 <dtb_init+0x186>

ffffffffc0200a48 <get_memory_base>:
ffffffffc0200a48:	00096517          	auipc	a0,0x96
ffffffffc0200a4c:	e3053503          	ld	a0,-464(a0) # ffffffffc0296878 <memory_base>
ffffffffc0200a50:	8082                	ret

ffffffffc0200a52 <get_memory_size>:
ffffffffc0200a52:	00096517          	auipc	a0,0x96
ffffffffc0200a56:	e2e53503          	ld	a0,-466(a0) # ffffffffc0296880 <memory_size>
ffffffffc0200a5a:	8082                	ret

ffffffffc0200a5c <ide_init>:
ffffffffc0200a5c:	1141                	addi	sp,sp,-16
ffffffffc0200a5e:	00091597          	auipc	a1,0x91
ffffffffc0200a62:	c5a58593          	addi	a1,a1,-934 # ffffffffc02916b8 <ide_devices+0x50>
ffffffffc0200a66:	4505                	li	a0,1
ffffffffc0200a68:	e022                	sd	s0,0(sp)
ffffffffc0200a6a:	00091797          	auipc	a5,0x91
ffffffffc0200a6e:	be07af23          	sw	zero,-1026(a5) # ffffffffc0291668 <ide_devices>
ffffffffc0200a72:	00091797          	auipc	a5,0x91
ffffffffc0200a76:	c407a323          	sw	zero,-954(a5) # ffffffffc02916b8 <ide_devices+0x50>
ffffffffc0200a7a:	00091797          	auipc	a5,0x91
ffffffffc0200a7e:	c807a723          	sw	zero,-882(a5) # ffffffffc0291708 <ide_devices+0xa0>
ffffffffc0200a82:	00091797          	auipc	a5,0x91
ffffffffc0200a86:	cc07ab23          	sw	zero,-810(a5) # ffffffffc0291758 <ide_devices+0xf0>
ffffffffc0200a8a:	e406                	sd	ra,8(sp)
ffffffffc0200a8c:	00091417          	auipc	s0,0x91
ffffffffc0200a90:	bdc40413          	addi	s0,s0,-1060 # ffffffffc0291668 <ide_devices>
ffffffffc0200a94:	23a000ef          	jal	ra,ffffffffc0200cce <ramdisk_init>
ffffffffc0200a98:	483c                	lw	a5,80(s0)
ffffffffc0200a9a:	cf99                	beqz	a5,ffffffffc0200ab8 <ide_init+0x5c>
ffffffffc0200a9c:	00091597          	auipc	a1,0x91
ffffffffc0200aa0:	c6c58593          	addi	a1,a1,-916 # ffffffffc0291708 <ide_devices+0xa0>
ffffffffc0200aa4:	4509                	li	a0,2
ffffffffc0200aa6:	228000ef          	jal	ra,ffffffffc0200cce <ramdisk_init>
ffffffffc0200aaa:	0a042783          	lw	a5,160(s0)
ffffffffc0200aae:	c785                	beqz	a5,ffffffffc0200ad6 <ide_init+0x7a>
ffffffffc0200ab0:	60a2                	ld	ra,8(sp)
ffffffffc0200ab2:	6402                	ld	s0,0(sp)
ffffffffc0200ab4:	0141                	addi	sp,sp,16
ffffffffc0200ab6:	8082                	ret
ffffffffc0200ab8:	0000b697          	auipc	a3,0xb
ffffffffc0200abc:	ec068693          	addi	a3,a3,-320 # ffffffffc020b978 <commands+0x1f8>
ffffffffc0200ac0:	0000b617          	auipc	a2,0xb
ffffffffc0200ac4:	ed060613          	addi	a2,a2,-304 # ffffffffc020b990 <commands+0x210>
ffffffffc0200ac8:	45c5                	li	a1,17
ffffffffc0200aca:	0000b517          	auipc	a0,0xb
ffffffffc0200ace:	ede50513          	addi	a0,a0,-290 # ffffffffc020b9a8 <commands+0x228>
ffffffffc0200ad2:	9cdff0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0200ad6:	0000b697          	auipc	a3,0xb
ffffffffc0200ada:	eea68693          	addi	a3,a3,-278 # ffffffffc020b9c0 <commands+0x240>
ffffffffc0200ade:	0000b617          	auipc	a2,0xb
ffffffffc0200ae2:	eb260613          	addi	a2,a2,-334 # ffffffffc020b990 <commands+0x210>
ffffffffc0200ae6:	45d1                	li	a1,20
ffffffffc0200ae8:	0000b517          	auipc	a0,0xb
ffffffffc0200aec:	ec050513          	addi	a0,a0,-320 # ffffffffc020b9a8 <commands+0x228>
ffffffffc0200af0:	9afff0ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc0200af4 <ide_device_valid>:
ffffffffc0200af4:	478d                	li	a5,3
ffffffffc0200af6:	00a7ef63          	bltu	a5,a0,ffffffffc0200b14 <ide_device_valid+0x20>
ffffffffc0200afa:	00251793          	slli	a5,a0,0x2
ffffffffc0200afe:	953e                	add	a0,a0,a5
ffffffffc0200b00:	0512                	slli	a0,a0,0x4
ffffffffc0200b02:	00091797          	auipc	a5,0x91
ffffffffc0200b06:	b6678793          	addi	a5,a5,-1178 # ffffffffc0291668 <ide_devices>
ffffffffc0200b0a:	953e                	add	a0,a0,a5
ffffffffc0200b0c:	4108                	lw	a0,0(a0)
ffffffffc0200b0e:	00a03533          	snez	a0,a0
ffffffffc0200b12:	8082                	ret
ffffffffc0200b14:	4501                	li	a0,0
ffffffffc0200b16:	8082                	ret

ffffffffc0200b18 <ide_device_size>:
ffffffffc0200b18:	478d                	li	a5,3
ffffffffc0200b1a:	02a7e163          	bltu	a5,a0,ffffffffc0200b3c <ide_device_size+0x24>
ffffffffc0200b1e:	00251793          	slli	a5,a0,0x2
ffffffffc0200b22:	953e                	add	a0,a0,a5
ffffffffc0200b24:	0512                	slli	a0,a0,0x4
ffffffffc0200b26:	00091797          	auipc	a5,0x91
ffffffffc0200b2a:	b4278793          	addi	a5,a5,-1214 # ffffffffc0291668 <ide_devices>
ffffffffc0200b2e:	97aa                	add	a5,a5,a0
ffffffffc0200b30:	4398                	lw	a4,0(a5)
ffffffffc0200b32:	4501                	li	a0,0
ffffffffc0200b34:	c709                	beqz	a4,ffffffffc0200b3e <ide_device_size+0x26>
ffffffffc0200b36:	0087e503          	lwu	a0,8(a5)
ffffffffc0200b3a:	8082                	ret
ffffffffc0200b3c:	4501                	li	a0,0
ffffffffc0200b3e:	8082                	ret

ffffffffc0200b40 <ide_read_secs>:
ffffffffc0200b40:	1141                	addi	sp,sp,-16
ffffffffc0200b42:	e406                	sd	ra,8(sp)
ffffffffc0200b44:	08000793          	li	a5,128
ffffffffc0200b48:	04d7e763          	bltu	a5,a3,ffffffffc0200b96 <ide_read_secs+0x56>
ffffffffc0200b4c:	478d                	li	a5,3
ffffffffc0200b4e:	0005081b          	sext.w	a6,a0
ffffffffc0200b52:	04a7e263          	bltu	a5,a0,ffffffffc0200b96 <ide_read_secs+0x56>
ffffffffc0200b56:	00281793          	slli	a5,a6,0x2
ffffffffc0200b5a:	97c2                	add	a5,a5,a6
ffffffffc0200b5c:	0792                	slli	a5,a5,0x4
ffffffffc0200b5e:	00091817          	auipc	a6,0x91
ffffffffc0200b62:	b0a80813          	addi	a6,a6,-1270 # ffffffffc0291668 <ide_devices>
ffffffffc0200b66:	97c2                	add	a5,a5,a6
ffffffffc0200b68:	0007a883          	lw	a7,0(a5)
ffffffffc0200b6c:	02088563          	beqz	a7,ffffffffc0200b96 <ide_read_secs+0x56>
ffffffffc0200b70:	100008b7          	lui	a7,0x10000
ffffffffc0200b74:	0515f163          	bgeu	a1,a7,ffffffffc0200bb6 <ide_read_secs+0x76>
ffffffffc0200b78:	1582                	slli	a1,a1,0x20
ffffffffc0200b7a:	9181                	srli	a1,a1,0x20
ffffffffc0200b7c:	00d58733          	add	a4,a1,a3
ffffffffc0200b80:	02e8eb63          	bltu	a7,a4,ffffffffc0200bb6 <ide_read_secs+0x76>
ffffffffc0200b84:	00251713          	slli	a4,a0,0x2
ffffffffc0200b88:	60a2                	ld	ra,8(sp)
ffffffffc0200b8a:	63bc                	ld	a5,64(a5)
ffffffffc0200b8c:	953a                	add	a0,a0,a4
ffffffffc0200b8e:	0512                	slli	a0,a0,0x4
ffffffffc0200b90:	9542                	add	a0,a0,a6
ffffffffc0200b92:	0141                	addi	sp,sp,16
ffffffffc0200b94:	8782                	jr	a5
ffffffffc0200b96:	0000b697          	auipc	a3,0xb
ffffffffc0200b9a:	e4268693          	addi	a3,a3,-446 # ffffffffc020b9d8 <commands+0x258>
ffffffffc0200b9e:	0000b617          	auipc	a2,0xb
ffffffffc0200ba2:	df260613          	addi	a2,a2,-526 # ffffffffc020b990 <commands+0x210>
ffffffffc0200ba6:	02200593          	li	a1,34
ffffffffc0200baa:	0000b517          	auipc	a0,0xb
ffffffffc0200bae:	dfe50513          	addi	a0,a0,-514 # ffffffffc020b9a8 <commands+0x228>
ffffffffc0200bb2:	8edff0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0200bb6:	0000b697          	auipc	a3,0xb
ffffffffc0200bba:	e4a68693          	addi	a3,a3,-438 # ffffffffc020ba00 <commands+0x280>
ffffffffc0200bbe:	0000b617          	auipc	a2,0xb
ffffffffc0200bc2:	dd260613          	addi	a2,a2,-558 # ffffffffc020b990 <commands+0x210>
ffffffffc0200bc6:	02300593          	li	a1,35
ffffffffc0200bca:	0000b517          	auipc	a0,0xb
ffffffffc0200bce:	dde50513          	addi	a0,a0,-546 # ffffffffc020b9a8 <commands+0x228>
ffffffffc0200bd2:	8cdff0ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc0200bd6 <ide_write_secs>:
ffffffffc0200bd6:	1141                	addi	sp,sp,-16
ffffffffc0200bd8:	e406                	sd	ra,8(sp)
ffffffffc0200bda:	08000793          	li	a5,128
ffffffffc0200bde:	04d7e763          	bltu	a5,a3,ffffffffc0200c2c <ide_write_secs+0x56>
ffffffffc0200be2:	478d                	li	a5,3
ffffffffc0200be4:	0005081b          	sext.w	a6,a0
ffffffffc0200be8:	04a7e263          	bltu	a5,a0,ffffffffc0200c2c <ide_write_secs+0x56>
ffffffffc0200bec:	00281793          	slli	a5,a6,0x2
ffffffffc0200bf0:	97c2                	add	a5,a5,a6
ffffffffc0200bf2:	0792                	slli	a5,a5,0x4
ffffffffc0200bf4:	00091817          	auipc	a6,0x91
ffffffffc0200bf8:	a7480813          	addi	a6,a6,-1420 # ffffffffc0291668 <ide_devices>
ffffffffc0200bfc:	97c2                	add	a5,a5,a6
ffffffffc0200bfe:	0007a883          	lw	a7,0(a5)
ffffffffc0200c02:	02088563          	beqz	a7,ffffffffc0200c2c <ide_write_secs+0x56>
ffffffffc0200c06:	100008b7          	lui	a7,0x10000
ffffffffc0200c0a:	0515f163          	bgeu	a1,a7,ffffffffc0200c4c <ide_write_secs+0x76>
ffffffffc0200c0e:	1582                	slli	a1,a1,0x20
ffffffffc0200c10:	9181                	srli	a1,a1,0x20
ffffffffc0200c12:	00d58733          	add	a4,a1,a3
ffffffffc0200c16:	02e8eb63          	bltu	a7,a4,ffffffffc0200c4c <ide_write_secs+0x76>
ffffffffc0200c1a:	00251713          	slli	a4,a0,0x2
ffffffffc0200c1e:	60a2                	ld	ra,8(sp)
ffffffffc0200c20:	67bc                	ld	a5,72(a5)
ffffffffc0200c22:	953a                	add	a0,a0,a4
ffffffffc0200c24:	0512                	slli	a0,a0,0x4
ffffffffc0200c26:	9542                	add	a0,a0,a6
ffffffffc0200c28:	0141                	addi	sp,sp,16
ffffffffc0200c2a:	8782                	jr	a5
ffffffffc0200c2c:	0000b697          	auipc	a3,0xb
ffffffffc0200c30:	dac68693          	addi	a3,a3,-596 # ffffffffc020b9d8 <commands+0x258>
ffffffffc0200c34:	0000b617          	auipc	a2,0xb
ffffffffc0200c38:	d5c60613          	addi	a2,a2,-676 # ffffffffc020b990 <commands+0x210>
ffffffffc0200c3c:	02900593          	li	a1,41
ffffffffc0200c40:	0000b517          	auipc	a0,0xb
ffffffffc0200c44:	d6850513          	addi	a0,a0,-664 # ffffffffc020b9a8 <commands+0x228>
ffffffffc0200c48:	857ff0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0200c4c:	0000b697          	auipc	a3,0xb
ffffffffc0200c50:	db468693          	addi	a3,a3,-588 # ffffffffc020ba00 <commands+0x280>
ffffffffc0200c54:	0000b617          	auipc	a2,0xb
ffffffffc0200c58:	d3c60613          	addi	a2,a2,-708 # ffffffffc020b990 <commands+0x210>
ffffffffc0200c5c:	02a00593          	li	a1,42
ffffffffc0200c60:	0000b517          	auipc	a0,0xb
ffffffffc0200c64:	d4850513          	addi	a0,a0,-696 # ffffffffc020b9a8 <commands+0x228>
ffffffffc0200c68:	837ff0ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc0200c6c <intr_enable>:
ffffffffc0200c6c:	100167f3          	csrrsi	a5,sstatus,2
ffffffffc0200c70:	8082                	ret

ffffffffc0200c72 <intr_disable>:
ffffffffc0200c72:	100177f3          	csrrci	a5,sstatus,2
ffffffffc0200c76:	8082                	ret

ffffffffc0200c78 <pic_init>:
ffffffffc0200c78:	8082                	ret

ffffffffc0200c7a <ramdisk_write>:
ffffffffc0200c7a:	00856703          	lwu	a4,8(a0)
ffffffffc0200c7e:	1141                	addi	sp,sp,-16
ffffffffc0200c80:	e406                	sd	ra,8(sp)
ffffffffc0200c82:	8f0d                	sub	a4,a4,a1
ffffffffc0200c84:	87ae                	mv	a5,a1
ffffffffc0200c86:	85b2                	mv	a1,a2
ffffffffc0200c88:	00e6f363          	bgeu	a3,a4,ffffffffc0200c8e <ramdisk_write+0x14>
ffffffffc0200c8c:	8736                	mv	a4,a3
ffffffffc0200c8e:	6908                	ld	a0,16(a0)
ffffffffc0200c90:	07a6                	slli	a5,a5,0x9
ffffffffc0200c92:	00971613          	slli	a2,a4,0x9
ffffffffc0200c96:	953e                	add	a0,a0,a5
ffffffffc0200c98:	0630a0ef          	jal	ra,ffffffffc020b4fa <memcpy>
ffffffffc0200c9c:	60a2                	ld	ra,8(sp)
ffffffffc0200c9e:	4501                	li	a0,0
ffffffffc0200ca0:	0141                	addi	sp,sp,16
ffffffffc0200ca2:	8082                	ret

ffffffffc0200ca4 <ramdisk_read>:
ffffffffc0200ca4:	00856783          	lwu	a5,8(a0)
ffffffffc0200ca8:	1141                	addi	sp,sp,-16
ffffffffc0200caa:	e406                	sd	ra,8(sp)
ffffffffc0200cac:	8f8d                	sub	a5,a5,a1
ffffffffc0200cae:	872a                	mv	a4,a0
ffffffffc0200cb0:	8532                	mv	a0,a2
ffffffffc0200cb2:	00f6f363          	bgeu	a3,a5,ffffffffc0200cb8 <ramdisk_read+0x14>
ffffffffc0200cb6:	87b6                	mv	a5,a3
ffffffffc0200cb8:	6b18                	ld	a4,16(a4)
ffffffffc0200cba:	05a6                	slli	a1,a1,0x9
ffffffffc0200cbc:	00979613          	slli	a2,a5,0x9
ffffffffc0200cc0:	95ba                	add	a1,a1,a4
ffffffffc0200cc2:	0390a0ef          	jal	ra,ffffffffc020b4fa <memcpy>
ffffffffc0200cc6:	60a2                	ld	ra,8(sp)
ffffffffc0200cc8:	4501                	li	a0,0
ffffffffc0200cca:	0141                	addi	sp,sp,16
ffffffffc0200ccc:	8082                	ret

ffffffffc0200cce <ramdisk_init>:
ffffffffc0200cce:	1101                	addi	sp,sp,-32
ffffffffc0200cd0:	e822                	sd	s0,16(sp)
ffffffffc0200cd2:	842e                	mv	s0,a1
ffffffffc0200cd4:	e426                	sd	s1,8(sp)
ffffffffc0200cd6:	05000613          	li	a2,80
ffffffffc0200cda:	84aa                	mv	s1,a0
ffffffffc0200cdc:	4581                	li	a1,0
ffffffffc0200cde:	8522                	mv	a0,s0
ffffffffc0200ce0:	ec06                	sd	ra,24(sp)
ffffffffc0200ce2:	e04a                	sd	s2,0(sp)
ffffffffc0200ce4:	7c40a0ef          	jal	ra,ffffffffc020b4a8 <memset>
ffffffffc0200ce8:	4785                	li	a5,1
ffffffffc0200cea:	06f48b63          	beq	s1,a5,ffffffffc0200d60 <ramdisk_init+0x92>
ffffffffc0200cee:	4789                	li	a5,2
ffffffffc0200cf0:	00090617          	auipc	a2,0x90
ffffffffc0200cf4:	32060613          	addi	a2,a2,800 # ffffffffc0291010 <arena>
ffffffffc0200cf8:	0001b917          	auipc	s2,0x1b
ffffffffc0200cfc:	01890913          	addi	s2,s2,24 # ffffffffc021bd10 <_binary_bin_sfs_img_start>
ffffffffc0200d00:	08f49563          	bne	s1,a5,ffffffffc0200d8a <ramdisk_init+0xbc>
ffffffffc0200d04:	06c90863          	beq	s2,a2,ffffffffc0200d74 <ramdisk_init+0xa6>
ffffffffc0200d08:	412604b3          	sub	s1,a2,s2
ffffffffc0200d0c:	86a6                	mv	a3,s1
ffffffffc0200d0e:	85ca                	mv	a1,s2
ffffffffc0200d10:	167d                	addi	a2,a2,-1
ffffffffc0200d12:	0000b517          	auipc	a0,0xb
ffffffffc0200d16:	d4650513          	addi	a0,a0,-698 # ffffffffc020ba58 <commands+0x2d8>
ffffffffc0200d1a:	c8cff0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc0200d1e:	57fd                	li	a5,-1
ffffffffc0200d20:	1782                	slli	a5,a5,0x20
ffffffffc0200d22:	0785                	addi	a5,a5,1
ffffffffc0200d24:	0094d49b          	srliw	s1,s1,0x9
ffffffffc0200d28:	e01c                	sd	a5,0(s0)
ffffffffc0200d2a:	c404                	sw	s1,8(s0)
ffffffffc0200d2c:	01243823          	sd	s2,16(s0)
ffffffffc0200d30:	02040513          	addi	a0,s0,32
ffffffffc0200d34:	0000b597          	auipc	a1,0xb
ffffffffc0200d38:	d7c58593          	addi	a1,a1,-644 # ffffffffc020bab0 <commands+0x330>
ffffffffc0200d3c:	7000a0ef          	jal	ra,ffffffffc020b43c <strcpy>
ffffffffc0200d40:	00000797          	auipc	a5,0x0
ffffffffc0200d44:	f6478793          	addi	a5,a5,-156 # ffffffffc0200ca4 <ramdisk_read>
ffffffffc0200d48:	e03c                	sd	a5,64(s0)
ffffffffc0200d4a:	00000797          	auipc	a5,0x0
ffffffffc0200d4e:	f3078793          	addi	a5,a5,-208 # ffffffffc0200c7a <ramdisk_write>
ffffffffc0200d52:	60e2                	ld	ra,24(sp)
ffffffffc0200d54:	e43c                	sd	a5,72(s0)
ffffffffc0200d56:	6442                	ld	s0,16(sp)
ffffffffc0200d58:	64a2                	ld	s1,8(sp)
ffffffffc0200d5a:	6902                	ld	s2,0(sp)
ffffffffc0200d5c:	6105                	addi	sp,sp,32
ffffffffc0200d5e:	8082                	ret
ffffffffc0200d60:	0001b617          	auipc	a2,0x1b
ffffffffc0200d64:	fb060613          	addi	a2,a2,-80 # ffffffffc021bd10 <_binary_bin_sfs_img_start>
ffffffffc0200d68:	00013917          	auipc	s2,0x13
ffffffffc0200d6c:	2a890913          	addi	s2,s2,680 # ffffffffc0214010 <_binary_bin_swap_img_start>
ffffffffc0200d70:	f8c91ce3          	bne	s2,a2,ffffffffc0200d08 <ramdisk_init+0x3a>
ffffffffc0200d74:	6442                	ld	s0,16(sp)
ffffffffc0200d76:	60e2                	ld	ra,24(sp)
ffffffffc0200d78:	64a2                	ld	s1,8(sp)
ffffffffc0200d7a:	6902                	ld	s2,0(sp)
ffffffffc0200d7c:	0000b517          	auipc	a0,0xb
ffffffffc0200d80:	cc450513          	addi	a0,a0,-828 # ffffffffc020ba40 <commands+0x2c0>
ffffffffc0200d84:	6105                	addi	sp,sp,32
ffffffffc0200d86:	c20ff06f          	j	ffffffffc02001a6 <cprintf>
ffffffffc0200d8a:	0000b617          	auipc	a2,0xb
ffffffffc0200d8e:	cf660613          	addi	a2,a2,-778 # ffffffffc020ba80 <commands+0x300>
ffffffffc0200d92:	03200593          	li	a1,50
ffffffffc0200d96:	0000b517          	auipc	a0,0xb
ffffffffc0200d9a:	d0250513          	addi	a0,a0,-766 # ffffffffc020ba98 <commands+0x318>
ffffffffc0200d9e:	f00ff0ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc0200da2 <idt_init>:
ffffffffc0200da2:	14005073          	csrwi	sscratch,0
ffffffffc0200da6:	00000797          	auipc	a5,0x0
ffffffffc0200daa:	43a78793          	addi	a5,a5,1082 # ffffffffc02011e0 <__alltraps>
ffffffffc0200dae:	10579073          	csrw	stvec,a5
ffffffffc0200db2:	000407b7          	lui	a5,0x40
ffffffffc0200db6:	1007a7f3          	csrrs	a5,sstatus,a5
ffffffffc0200dba:	8082                	ret

ffffffffc0200dbc <print_regs>:
ffffffffc0200dbc:	610c                	ld	a1,0(a0)
ffffffffc0200dbe:	1141                	addi	sp,sp,-16
ffffffffc0200dc0:	e022                	sd	s0,0(sp)
ffffffffc0200dc2:	842a                	mv	s0,a0
ffffffffc0200dc4:	0000b517          	auipc	a0,0xb
ffffffffc0200dc8:	cfc50513          	addi	a0,a0,-772 # ffffffffc020bac0 <commands+0x340>
ffffffffc0200dcc:	e406                	sd	ra,8(sp)
ffffffffc0200dce:	bd8ff0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc0200dd2:	640c                	ld	a1,8(s0)
ffffffffc0200dd4:	0000b517          	auipc	a0,0xb
ffffffffc0200dd8:	d0450513          	addi	a0,a0,-764 # ffffffffc020bad8 <commands+0x358>
ffffffffc0200ddc:	bcaff0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc0200de0:	680c                	ld	a1,16(s0)
ffffffffc0200de2:	0000b517          	auipc	a0,0xb
ffffffffc0200de6:	d0e50513          	addi	a0,a0,-754 # ffffffffc020baf0 <commands+0x370>
ffffffffc0200dea:	bbcff0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc0200dee:	6c0c                	ld	a1,24(s0)
ffffffffc0200df0:	0000b517          	auipc	a0,0xb
ffffffffc0200df4:	d1850513          	addi	a0,a0,-744 # ffffffffc020bb08 <commands+0x388>
ffffffffc0200df8:	baeff0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc0200dfc:	700c                	ld	a1,32(s0)
ffffffffc0200dfe:	0000b517          	auipc	a0,0xb
ffffffffc0200e02:	d2250513          	addi	a0,a0,-734 # ffffffffc020bb20 <commands+0x3a0>
ffffffffc0200e06:	ba0ff0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc0200e0a:	740c                	ld	a1,40(s0)
ffffffffc0200e0c:	0000b517          	auipc	a0,0xb
ffffffffc0200e10:	d2c50513          	addi	a0,a0,-724 # ffffffffc020bb38 <commands+0x3b8>
ffffffffc0200e14:	b92ff0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc0200e18:	780c                	ld	a1,48(s0)
ffffffffc0200e1a:	0000b517          	auipc	a0,0xb
ffffffffc0200e1e:	d3650513          	addi	a0,a0,-714 # ffffffffc020bb50 <commands+0x3d0>
ffffffffc0200e22:	b84ff0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc0200e26:	7c0c                	ld	a1,56(s0)
ffffffffc0200e28:	0000b517          	auipc	a0,0xb
ffffffffc0200e2c:	d4050513          	addi	a0,a0,-704 # ffffffffc020bb68 <commands+0x3e8>
ffffffffc0200e30:	b76ff0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc0200e34:	602c                	ld	a1,64(s0)
ffffffffc0200e36:	0000b517          	auipc	a0,0xb
ffffffffc0200e3a:	d4a50513          	addi	a0,a0,-694 # ffffffffc020bb80 <commands+0x400>
ffffffffc0200e3e:	b68ff0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc0200e42:	642c                	ld	a1,72(s0)
ffffffffc0200e44:	0000b517          	auipc	a0,0xb
ffffffffc0200e48:	d5450513          	addi	a0,a0,-684 # ffffffffc020bb98 <commands+0x418>
ffffffffc0200e4c:	b5aff0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc0200e50:	682c                	ld	a1,80(s0)
ffffffffc0200e52:	0000b517          	auipc	a0,0xb
ffffffffc0200e56:	d5e50513          	addi	a0,a0,-674 # ffffffffc020bbb0 <commands+0x430>
ffffffffc0200e5a:	b4cff0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc0200e5e:	6c2c                	ld	a1,88(s0)
ffffffffc0200e60:	0000b517          	auipc	a0,0xb
ffffffffc0200e64:	d6850513          	addi	a0,a0,-664 # ffffffffc020bbc8 <commands+0x448>
ffffffffc0200e68:	b3eff0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc0200e6c:	702c                	ld	a1,96(s0)
ffffffffc0200e6e:	0000b517          	auipc	a0,0xb
ffffffffc0200e72:	d7250513          	addi	a0,a0,-654 # ffffffffc020bbe0 <commands+0x460>
ffffffffc0200e76:	b30ff0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc0200e7a:	742c                	ld	a1,104(s0)
ffffffffc0200e7c:	0000b517          	auipc	a0,0xb
ffffffffc0200e80:	d7c50513          	addi	a0,a0,-644 # ffffffffc020bbf8 <commands+0x478>
ffffffffc0200e84:	b22ff0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc0200e88:	782c                	ld	a1,112(s0)
ffffffffc0200e8a:	0000b517          	auipc	a0,0xb
ffffffffc0200e8e:	d8650513          	addi	a0,a0,-634 # ffffffffc020bc10 <commands+0x490>
ffffffffc0200e92:	b14ff0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc0200e96:	7c2c                	ld	a1,120(s0)
ffffffffc0200e98:	0000b517          	auipc	a0,0xb
ffffffffc0200e9c:	d9050513          	addi	a0,a0,-624 # ffffffffc020bc28 <commands+0x4a8>
ffffffffc0200ea0:	b06ff0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc0200ea4:	604c                	ld	a1,128(s0)
ffffffffc0200ea6:	0000b517          	auipc	a0,0xb
ffffffffc0200eaa:	d9a50513          	addi	a0,a0,-614 # ffffffffc020bc40 <commands+0x4c0>
ffffffffc0200eae:	af8ff0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc0200eb2:	644c                	ld	a1,136(s0)
ffffffffc0200eb4:	0000b517          	auipc	a0,0xb
ffffffffc0200eb8:	da450513          	addi	a0,a0,-604 # ffffffffc020bc58 <commands+0x4d8>
ffffffffc0200ebc:	aeaff0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc0200ec0:	684c                	ld	a1,144(s0)
ffffffffc0200ec2:	0000b517          	auipc	a0,0xb
ffffffffc0200ec6:	dae50513          	addi	a0,a0,-594 # ffffffffc020bc70 <commands+0x4f0>
ffffffffc0200eca:	adcff0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc0200ece:	6c4c                	ld	a1,152(s0)
ffffffffc0200ed0:	0000b517          	auipc	a0,0xb
ffffffffc0200ed4:	db850513          	addi	a0,a0,-584 # ffffffffc020bc88 <commands+0x508>
ffffffffc0200ed8:	aceff0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc0200edc:	704c                	ld	a1,160(s0)
ffffffffc0200ede:	0000b517          	auipc	a0,0xb
ffffffffc0200ee2:	dc250513          	addi	a0,a0,-574 # ffffffffc020bca0 <commands+0x520>
ffffffffc0200ee6:	ac0ff0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc0200eea:	744c                	ld	a1,168(s0)
ffffffffc0200eec:	0000b517          	auipc	a0,0xb
ffffffffc0200ef0:	dcc50513          	addi	a0,a0,-564 # ffffffffc020bcb8 <commands+0x538>
ffffffffc0200ef4:	ab2ff0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc0200ef8:	784c                	ld	a1,176(s0)
ffffffffc0200efa:	0000b517          	auipc	a0,0xb
ffffffffc0200efe:	dd650513          	addi	a0,a0,-554 # ffffffffc020bcd0 <commands+0x550>
ffffffffc0200f02:	aa4ff0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc0200f06:	7c4c                	ld	a1,184(s0)
ffffffffc0200f08:	0000b517          	auipc	a0,0xb
ffffffffc0200f0c:	de050513          	addi	a0,a0,-544 # ffffffffc020bce8 <commands+0x568>
ffffffffc0200f10:	a96ff0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc0200f14:	606c                	ld	a1,192(s0)
ffffffffc0200f16:	0000b517          	auipc	a0,0xb
ffffffffc0200f1a:	dea50513          	addi	a0,a0,-534 # ffffffffc020bd00 <commands+0x580>
ffffffffc0200f1e:	a88ff0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc0200f22:	646c                	ld	a1,200(s0)
ffffffffc0200f24:	0000b517          	auipc	a0,0xb
ffffffffc0200f28:	df450513          	addi	a0,a0,-524 # ffffffffc020bd18 <commands+0x598>
ffffffffc0200f2c:	a7aff0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc0200f30:	686c                	ld	a1,208(s0)
ffffffffc0200f32:	0000b517          	auipc	a0,0xb
ffffffffc0200f36:	dfe50513          	addi	a0,a0,-514 # ffffffffc020bd30 <commands+0x5b0>
ffffffffc0200f3a:	a6cff0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc0200f3e:	6c6c                	ld	a1,216(s0)
ffffffffc0200f40:	0000b517          	auipc	a0,0xb
ffffffffc0200f44:	e0850513          	addi	a0,a0,-504 # ffffffffc020bd48 <commands+0x5c8>
ffffffffc0200f48:	a5eff0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc0200f4c:	706c                	ld	a1,224(s0)
ffffffffc0200f4e:	0000b517          	auipc	a0,0xb
ffffffffc0200f52:	e1250513          	addi	a0,a0,-494 # ffffffffc020bd60 <commands+0x5e0>
ffffffffc0200f56:	a50ff0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc0200f5a:	746c                	ld	a1,232(s0)
ffffffffc0200f5c:	0000b517          	auipc	a0,0xb
ffffffffc0200f60:	e1c50513          	addi	a0,a0,-484 # ffffffffc020bd78 <commands+0x5f8>
ffffffffc0200f64:	a42ff0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc0200f68:	786c                	ld	a1,240(s0)
ffffffffc0200f6a:	0000b517          	auipc	a0,0xb
ffffffffc0200f6e:	e2650513          	addi	a0,a0,-474 # ffffffffc020bd90 <commands+0x610>
ffffffffc0200f72:	a34ff0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc0200f76:	7c6c                	ld	a1,248(s0)
ffffffffc0200f78:	6402                	ld	s0,0(sp)
ffffffffc0200f7a:	60a2                	ld	ra,8(sp)
ffffffffc0200f7c:	0000b517          	auipc	a0,0xb
ffffffffc0200f80:	e2c50513          	addi	a0,a0,-468 # ffffffffc020bda8 <commands+0x628>
ffffffffc0200f84:	0141                	addi	sp,sp,16
ffffffffc0200f86:	a20ff06f          	j	ffffffffc02001a6 <cprintf>

ffffffffc0200f8a <print_trapframe>:
ffffffffc0200f8a:	1141                	addi	sp,sp,-16
ffffffffc0200f8c:	e022                	sd	s0,0(sp)
ffffffffc0200f8e:	85aa                	mv	a1,a0
ffffffffc0200f90:	842a                	mv	s0,a0
ffffffffc0200f92:	0000b517          	auipc	a0,0xb
ffffffffc0200f96:	e2e50513          	addi	a0,a0,-466 # ffffffffc020bdc0 <commands+0x640>
ffffffffc0200f9a:	e406                	sd	ra,8(sp)
ffffffffc0200f9c:	a0aff0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc0200fa0:	8522                	mv	a0,s0
ffffffffc0200fa2:	e1bff0ef          	jal	ra,ffffffffc0200dbc <print_regs>
ffffffffc0200fa6:	10043583          	ld	a1,256(s0)
ffffffffc0200faa:	0000b517          	auipc	a0,0xb
ffffffffc0200fae:	e2e50513          	addi	a0,a0,-466 # ffffffffc020bdd8 <commands+0x658>
ffffffffc0200fb2:	9f4ff0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc0200fb6:	10843583          	ld	a1,264(s0)
ffffffffc0200fba:	0000b517          	auipc	a0,0xb
ffffffffc0200fbe:	e3650513          	addi	a0,a0,-458 # ffffffffc020bdf0 <commands+0x670>
ffffffffc0200fc2:	9e4ff0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc0200fc6:	11043583          	ld	a1,272(s0)
ffffffffc0200fca:	0000b517          	auipc	a0,0xb
ffffffffc0200fce:	e3e50513          	addi	a0,a0,-450 # ffffffffc020be08 <commands+0x688>
ffffffffc0200fd2:	9d4ff0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc0200fd6:	11843583          	ld	a1,280(s0)
ffffffffc0200fda:	6402                	ld	s0,0(sp)
ffffffffc0200fdc:	60a2                	ld	ra,8(sp)
ffffffffc0200fde:	0000b517          	auipc	a0,0xb
ffffffffc0200fe2:	e3a50513          	addi	a0,a0,-454 # ffffffffc020be18 <commands+0x698>
ffffffffc0200fe6:	0141                	addi	sp,sp,16
ffffffffc0200fe8:	9beff06f          	j	ffffffffc02001a6 <cprintf>

ffffffffc0200fec <interrupt_handler>:
ffffffffc0200fec:	11853783          	ld	a5,280(a0)
ffffffffc0200ff0:	472d                	li	a4,11
ffffffffc0200ff2:	0786                	slli	a5,a5,0x1
ffffffffc0200ff4:	8385                	srli	a5,a5,0x1
ffffffffc0200ff6:	06f76c63          	bltu	a4,a5,ffffffffc020106e <interrupt_handler+0x82>
ffffffffc0200ffa:	0000b717          	auipc	a4,0xb
ffffffffc0200ffe:	ed670713          	addi	a4,a4,-298 # ffffffffc020bed0 <commands+0x750>
ffffffffc0201002:	078a                	slli	a5,a5,0x2
ffffffffc0201004:	97ba                	add	a5,a5,a4
ffffffffc0201006:	439c                	lw	a5,0(a5)
ffffffffc0201008:	97ba                	add	a5,a5,a4
ffffffffc020100a:	8782                	jr	a5
ffffffffc020100c:	0000b517          	auipc	a0,0xb
ffffffffc0201010:	e8450513          	addi	a0,a0,-380 # ffffffffc020be90 <commands+0x710>
ffffffffc0201014:	992ff06f          	j	ffffffffc02001a6 <cprintf>
ffffffffc0201018:	0000b517          	auipc	a0,0xb
ffffffffc020101c:	e5850513          	addi	a0,a0,-424 # ffffffffc020be70 <commands+0x6f0>
ffffffffc0201020:	986ff06f          	j	ffffffffc02001a6 <cprintf>
ffffffffc0201024:	0000b517          	auipc	a0,0xb
ffffffffc0201028:	e0c50513          	addi	a0,a0,-500 # ffffffffc020be30 <commands+0x6b0>
ffffffffc020102c:	97aff06f          	j	ffffffffc02001a6 <cprintf>
ffffffffc0201030:	0000b517          	auipc	a0,0xb
ffffffffc0201034:	e2050513          	addi	a0,a0,-480 # ffffffffc020be50 <commands+0x6d0>
ffffffffc0201038:	96eff06f          	j	ffffffffc02001a6 <cprintf>
ffffffffc020103c:	1141                	addi	sp,sp,-16
ffffffffc020103e:	e406                	sd	ra,8(sp)
ffffffffc0201040:	d3aff0ef          	jal	ra,ffffffffc020057a <clock_set_next_event>
ffffffffc0201044:	00096717          	auipc	a4,0x96
ffffffffc0201048:	82c70713          	addi	a4,a4,-2004 # ffffffffc0296870 <ticks>
ffffffffc020104c:	631c                	ld	a5,0(a4)
ffffffffc020104e:	0785                	addi	a5,a5,1
ffffffffc0201050:	e31c                	sd	a5,0(a4)
ffffffffc0201052:	4f6060ef          	jal	ra,ffffffffc0207548 <run_timer_list>
ffffffffc0201056:	d9eff0ef          	jal	ra,ffffffffc02005f4 <cons_getc>
ffffffffc020105a:	60a2                	ld	ra,8(sp)
ffffffffc020105c:	0141                	addi	sp,sp,16
ffffffffc020105e:	3bb0706f          	j	ffffffffc0208c18 <dev_stdin_write>
ffffffffc0201062:	0000b517          	auipc	a0,0xb
ffffffffc0201066:	e4e50513          	addi	a0,a0,-434 # ffffffffc020beb0 <commands+0x730>
ffffffffc020106a:	93cff06f          	j	ffffffffc02001a6 <cprintf>
ffffffffc020106e:	bf31                	j	ffffffffc0200f8a <print_trapframe>

ffffffffc0201070 <exception_handler>:
ffffffffc0201070:	11853783          	ld	a5,280(a0)
ffffffffc0201074:	1141                	addi	sp,sp,-16
ffffffffc0201076:	e022                	sd	s0,0(sp)
ffffffffc0201078:	e406                	sd	ra,8(sp)
ffffffffc020107a:	473d                	li	a4,15
ffffffffc020107c:	842a                	mv	s0,a0
ffffffffc020107e:	0af76b63          	bltu	a4,a5,ffffffffc0201134 <exception_handler+0xc4>
ffffffffc0201082:	0000b717          	auipc	a4,0xb
ffffffffc0201086:	00e70713          	addi	a4,a4,14 # ffffffffc020c090 <commands+0x910>
ffffffffc020108a:	078a                	slli	a5,a5,0x2
ffffffffc020108c:	97ba                	add	a5,a5,a4
ffffffffc020108e:	439c                	lw	a5,0(a5)
ffffffffc0201090:	97ba                	add	a5,a5,a4
ffffffffc0201092:	8782                	jr	a5
ffffffffc0201094:	0000b517          	auipc	a0,0xb
ffffffffc0201098:	f5450513          	addi	a0,a0,-172 # ffffffffc020bfe8 <commands+0x868>
ffffffffc020109c:	90aff0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc02010a0:	10843783          	ld	a5,264(s0)
ffffffffc02010a4:	60a2                	ld	ra,8(sp)
ffffffffc02010a6:	0791                	addi	a5,a5,4
ffffffffc02010a8:	10f43423          	sd	a5,264(s0)
ffffffffc02010ac:	6402                	ld	s0,0(sp)
ffffffffc02010ae:	0141                	addi	sp,sp,16
ffffffffc02010b0:	6ae0606f          	j	ffffffffc020775e <syscall>
ffffffffc02010b4:	0000b517          	auipc	a0,0xb
ffffffffc02010b8:	f5450513          	addi	a0,a0,-172 # ffffffffc020c008 <commands+0x888>
ffffffffc02010bc:	6402                	ld	s0,0(sp)
ffffffffc02010be:	60a2                	ld	ra,8(sp)
ffffffffc02010c0:	0141                	addi	sp,sp,16
ffffffffc02010c2:	8e4ff06f          	j	ffffffffc02001a6 <cprintf>
ffffffffc02010c6:	0000b517          	auipc	a0,0xb
ffffffffc02010ca:	f6250513          	addi	a0,a0,-158 # ffffffffc020c028 <commands+0x8a8>
ffffffffc02010ce:	b7fd                	j	ffffffffc02010bc <exception_handler+0x4c>
ffffffffc02010d0:	0000b517          	auipc	a0,0xb
ffffffffc02010d4:	f7850513          	addi	a0,a0,-136 # ffffffffc020c048 <commands+0x8c8>
ffffffffc02010d8:	b7d5                	j	ffffffffc02010bc <exception_handler+0x4c>
ffffffffc02010da:	0000b517          	auipc	a0,0xb
ffffffffc02010de:	f8650513          	addi	a0,a0,-122 # ffffffffc020c060 <commands+0x8e0>
ffffffffc02010e2:	bfe9                	j	ffffffffc02010bc <exception_handler+0x4c>
ffffffffc02010e4:	0000b517          	auipc	a0,0xb
ffffffffc02010e8:	f9450513          	addi	a0,a0,-108 # ffffffffc020c078 <commands+0x8f8>
ffffffffc02010ec:	bfc1                	j	ffffffffc02010bc <exception_handler+0x4c>
ffffffffc02010ee:	0000b517          	auipc	a0,0xb
ffffffffc02010f2:	e1250513          	addi	a0,a0,-494 # ffffffffc020bf00 <commands+0x780>
ffffffffc02010f6:	b7d9                	j	ffffffffc02010bc <exception_handler+0x4c>
ffffffffc02010f8:	0000b517          	auipc	a0,0xb
ffffffffc02010fc:	e2850513          	addi	a0,a0,-472 # ffffffffc020bf20 <commands+0x7a0>
ffffffffc0201100:	bf75                	j	ffffffffc02010bc <exception_handler+0x4c>
ffffffffc0201102:	0000b517          	auipc	a0,0xb
ffffffffc0201106:	e3e50513          	addi	a0,a0,-450 # ffffffffc020bf40 <commands+0x7c0>
ffffffffc020110a:	bf4d                	j	ffffffffc02010bc <exception_handler+0x4c>
ffffffffc020110c:	0000b517          	auipc	a0,0xb
ffffffffc0201110:	e4c50513          	addi	a0,a0,-436 # ffffffffc020bf58 <commands+0x7d8>
ffffffffc0201114:	b765                	j	ffffffffc02010bc <exception_handler+0x4c>
ffffffffc0201116:	0000b517          	auipc	a0,0xb
ffffffffc020111a:	e5250513          	addi	a0,a0,-430 # ffffffffc020bf68 <commands+0x7e8>
ffffffffc020111e:	bf79                	j	ffffffffc02010bc <exception_handler+0x4c>
ffffffffc0201120:	0000b517          	auipc	a0,0xb
ffffffffc0201124:	e6850513          	addi	a0,a0,-408 # ffffffffc020bf88 <commands+0x808>
ffffffffc0201128:	bf51                	j	ffffffffc02010bc <exception_handler+0x4c>
ffffffffc020112a:	0000b517          	auipc	a0,0xb
ffffffffc020112e:	ea650513          	addi	a0,a0,-346 # ffffffffc020bfd0 <commands+0x850>
ffffffffc0201132:	b769                	j	ffffffffc02010bc <exception_handler+0x4c>
ffffffffc0201134:	8522                	mv	a0,s0
ffffffffc0201136:	6402                	ld	s0,0(sp)
ffffffffc0201138:	60a2                	ld	ra,8(sp)
ffffffffc020113a:	0141                	addi	sp,sp,16
ffffffffc020113c:	b5b9                	j	ffffffffc0200f8a <print_trapframe>
ffffffffc020113e:	0000b617          	auipc	a2,0xb
ffffffffc0201142:	e6260613          	addi	a2,a2,-414 # ffffffffc020bfa0 <commands+0x820>
ffffffffc0201146:	0b100593          	li	a1,177
ffffffffc020114a:	0000b517          	auipc	a0,0xb
ffffffffc020114e:	e6e50513          	addi	a0,a0,-402 # ffffffffc020bfb8 <commands+0x838>
ffffffffc0201152:	b4cff0ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc0201156 <trap>:
ffffffffc0201156:	1101                	addi	sp,sp,-32
ffffffffc0201158:	e822                	sd	s0,16(sp)
ffffffffc020115a:	00095417          	auipc	s0,0x95
ffffffffc020115e:	76640413          	addi	s0,s0,1894 # ffffffffc02968c0 <current>
ffffffffc0201162:	6018                	ld	a4,0(s0)
ffffffffc0201164:	ec06                	sd	ra,24(sp)
ffffffffc0201166:	e426                	sd	s1,8(sp)
ffffffffc0201168:	e04a                	sd	s2,0(sp)
ffffffffc020116a:	11853683          	ld	a3,280(a0)
ffffffffc020116e:	cf1d                	beqz	a4,ffffffffc02011ac <trap+0x56>
ffffffffc0201170:	10053483          	ld	s1,256(a0)
ffffffffc0201174:	0a073903          	ld	s2,160(a4)
ffffffffc0201178:	f348                	sd	a0,160(a4)
ffffffffc020117a:	1004f493          	andi	s1,s1,256
ffffffffc020117e:	0206c463          	bltz	a3,ffffffffc02011a6 <trap+0x50>
ffffffffc0201182:	eefff0ef          	jal	ra,ffffffffc0201070 <exception_handler>
ffffffffc0201186:	601c                	ld	a5,0(s0)
ffffffffc0201188:	0b27b023          	sd	s2,160(a5) # 400a0 <_binary_bin_swap_img_size+0x383a0>
ffffffffc020118c:	e499                	bnez	s1,ffffffffc020119a <trap+0x44>
ffffffffc020118e:	0b07a703          	lw	a4,176(a5)
ffffffffc0201192:	8b05                	andi	a4,a4,1
ffffffffc0201194:	e329                	bnez	a4,ffffffffc02011d6 <trap+0x80>
ffffffffc0201196:	6f9c                	ld	a5,24(a5)
ffffffffc0201198:	eb85                	bnez	a5,ffffffffc02011c8 <trap+0x72>
ffffffffc020119a:	60e2                	ld	ra,24(sp)
ffffffffc020119c:	6442                	ld	s0,16(sp)
ffffffffc020119e:	64a2                	ld	s1,8(sp)
ffffffffc02011a0:	6902                	ld	s2,0(sp)
ffffffffc02011a2:	6105                	addi	sp,sp,32
ffffffffc02011a4:	8082                	ret
ffffffffc02011a6:	e47ff0ef          	jal	ra,ffffffffc0200fec <interrupt_handler>
ffffffffc02011aa:	bff1                	j	ffffffffc0201186 <trap+0x30>
ffffffffc02011ac:	0006c863          	bltz	a3,ffffffffc02011bc <trap+0x66>
ffffffffc02011b0:	6442                	ld	s0,16(sp)
ffffffffc02011b2:	60e2                	ld	ra,24(sp)
ffffffffc02011b4:	64a2                	ld	s1,8(sp)
ffffffffc02011b6:	6902                	ld	s2,0(sp)
ffffffffc02011b8:	6105                	addi	sp,sp,32
ffffffffc02011ba:	bd5d                	j	ffffffffc0201070 <exception_handler>
ffffffffc02011bc:	6442                	ld	s0,16(sp)
ffffffffc02011be:	60e2                	ld	ra,24(sp)
ffffffffc02011c0:	64a2                	ld	s1,8(sp)
ffffffffc02011c2:	6902                	ld	s2,0(sp)
ffffffffc02011c4:	6105                	addi	sp,sp,32
ffffffffc02011c6:	b51d                	j	ffffffffc0200fec <interrupt_handler>
ffffffffc02011c8:	6442                	ld	s0,16(sp)
ffffffffc02011ca:	60e2                	ld	ra,24(sp)
ffffffffc02011cc:	64a2                	ld	s1,8(sp)
ffffffffc02011ce:	6902                	ld	s2,0(sp)
ffffffffc02011d0:	6105                	addi	sp,sp,32
ffffffffc02011d2:	16a0606f          	j	ffffffffc020733c <schedule>
ffffffffc02011d6:	555d                	li	a0,-9
ffffffffc02011d8:	5dd040ef          	jal	ra,ffffffffc0205fb4 <do_exit>
ffffffffc02011dc:	601c                	ld	a5,0(s0)
ffffffffc02011de:	bf65                	j	ffffffffc0201196 <trap+0x40>

ffffffffc02011e0 <__alltraps>:
ffffffffc02011e0:	14011173          	csrrw	sp,sscratch,sp
ffffffffc02011e4:	00011463          	bnez	sp,ffffffffc02011ec <__alltraps+0xc>
ffffffffc02011e8:	14002173          	csrr	sp,sscratch
ffffffffc02011ec:	712d                	addi	sp,sp,-288
ffffffffc02011ee:	e002                	sd	zero,0(sp)
ffffffffc02011f0:	e406                	sd	ra,8(sp)
ffffffffc02011f2:	ec0e                	sd	gp,24(sp)
ffffffffc02011f4:	f012                	sd	tp,32(sp)
ffffffffc02011f6:	f416                	sd	t0,40(sp)
ffffffffc02011f8:	f81a                	sd	t1,48(sp)
ffffffffc02011fa:	fc1e                	sd	t2,56(sp)
ffffffffc02011fc:	e0a2                	sd	s0,64(sp)
ffffffffc02011fe:	e4a6                	sd	s1,72(sp)
ffffffffc0201200:	e8aa                	sd	a0,80(sp)
ffffffffc0201202:	ecae                	sd	a1,88(sp)
ffffffffc0201204:	f0b2                	sd	a2,96(sp)
ffffffffc0201206:	f4b6                	sd	a3,104(sp)
ffffffffc0201208:	f8ba                	sd	a4,112(sp)
ffffffffc020120a:	fcbe                	sd	a5,120(sp)
ffffffffc020120c:	e142                	sd	a6,128(sp)
ffffffffc020120e:	e546                	sd	a7,136(sp)
ffffffffc0201210:	e94a                	sd	s2,144(sp)
ffffffffc0201212:	ed4e                	sd	s3,152(sp)
ffffffffc0201214:	f152                	sd	s4,160(sp)
ffffffffc0201216:	f556                	sd	s5,168(sp)
ffffffffc0201218:	f95a                	sd	s6,176(sp)
ffffffffc020121a:	fd5e                	sd	s7,184(sp)
ffffffffc020121c:	e1e2                	sd	s8,192(sp)
ffffffffc020121e:	e5e6                	sd	s9,200(sp)
ffffffffc0201220:	e9ea                	sd	s10,208(sp)
ffffffffc0201222:	edee                	sd	s11,216(sp)
ffffffffc0201224:	f1f2                	sd	t3,224(sp)
ffffffffc0201226:	f5f6                	sd	t4,232(sp)
ffffffffc0201228:	f9fa                	sd	t5,240(sp)
ffffffffc020122a:	fdfe                	sd	t6,248(sp)
ffffffffc020122c:	14001473          	csrrw	s0,sscratch,zero
ffffffffc0201230:	100024f3          	csrr	s1,sstatus
ffffffffc0201234:	14102973          	csrr	s2,sepc
ffffffffc0201238:	143029f3          	csrr	s3,stval
ffffffffc020123c:	14202a73          	csrr	s4,scause
ffffffffc0201240:	e822                	sd	s0,16(sp)
ffffffffc0201242:	e226                	sd	s1,256(sp)
ffffffffc0201244:	e64a                	sd	s2,264(sp)
ffffffffc0201246:	ea4e                	sd	s3,272(sp)
ffffffffc0201248:	ee52                	sd	s4,280(sp)
ffffffffc020124a:	850a                	mv	a0,sp
ffffffffc020124c:	f0bff0ef          	jal	ra,ffffffffc0201156 <trap>

ffffffffc0201250 <__trapret>:
ffffffffc0201250:	6492                	ld	s1,256(sp)
ffffffffc0201252:	6932                	ld	s2,264(sp)
ffffffffc0201254:	1004f413          	andi	s0,s1,256
ffffffffc0201258:	e401                	bnez	s0,ffffffffc0201260 <__trapret+0x10>
ffffffffc020125a:	1200                	addi	s0,sp,288
ffffffffc020125c:	14041073          	csrw	sscratch,s0
ffffffffc0201260:	10049073          	csrw	sstatus,s1
ffffffffc0201264:	14191073          	csrw	sepc,s2
ffffffffc0201268:	60a2                	ld	ra,8(sp)
ffffffffc020126a:	61e2                	ld	gp,24(sp)
ffffffffc020126c:	7202                	ld	tp,32(sp)
ffffffffc020126e:	72a2                	ld	t0,40(sp)
ffffffffc0201270:	7342                	ld	t1,48(sp)
ffffffffc0201272:	73e2                	ld	t2,56(sp)
ffffffffc0201274:	6406                	ld	s0,64(sp)
ffffffffc0201276:	64a6                	ld	s1,72(sp)
ffffffffc0201278:	6546                	ld	a0,80(sp)
ffffffffc020127a:	65e6                	ld	a1,88(sp)
ffffffffc020127c:	7606                	ld	a2,96(sp)
ffffffffc020127e:	76a6                	ld	a3,104(sp)
ffffffffc0201280:	7746                	ld	a4,112(sp)
ffffffffc0201282:	77e6                	ld	a5,120(sp)
ffffffffc0201284:	680a                	ld	a6,128(sp)
ffffffffc0201286:	68aa                	ld	a7,136(sp)
ffffffffc0201288:	694a                	ld	s2,144(sp)
ffffffffc020128a:	69ea                	ld	s3,152(sp)
ffffffffc020128c:	7a0a                	ld	s4,160(sp)
ffffffffc020128e:	7aaa                	ld	s5,168(sp)
ffffffffc0201290:	7b4a                	ld	s6,176(sp)
ffffffffc0201292:	7bea                	ld	s7,184(sp)
ffffffffc0201294:	6c0e                	ld	s8,192(sp)
ffffffffc0201296:	6cae                	ld	s9,200(sp)
ffffffffc0201298:	6d4e                	ld	s10,208(sp)
ffffffffc020129a:	6dee                	ld	s11,216(sp)
ffffffffc020129c:	7e0e                	ld	t3,224(sp)
ffffffffc020129e:	7eae                	ld	t4,232(sp)
ffffffffc02012a0:	7f4e                	ld	t5,240(sp)
ffffffffc02012a2:	7fee                	ld	t6,248(sp)
ffffffffc02012a4:	6142                	ld	sp,16(sp)
ffffffffc02012a6:	10200073          	sret

ffffffffc02012aa <forkrets>:
ffffffffc02012aa:	812a                	mv	sp,a0
ffffffffc02012ac:	b755                	j	ffffffffc0201250 <__trapret>

ffffffffc02012ae <default_init>:
ffffffffc02012ae:	00090797          	auipc	a5,0x90
ffffffffc02012b2:	4fa78793          	addi	a5,a5,1274 # ffffffffc02917a8 <free_area>
ffffffffc02012b6:	e79c                	sd	a5,8(a5)
ffffffffc02012b8:	e39c                	sd	a5,0(a5)
ffffffffc02012ba:	0007a823          	sw	zero,16(a5)
ffffffffc02012be:	8082                	ret

ffffffffc02012c0 <default_nr_free_pages>:
ffffffffc02012c0:	00090517          	auipc	a0,0x90
ffffffffc02012c4:	4f856503          	lwu	a0,1272(a0) # ffffffffc02917b8 <free_area+0x10>
ffffffffc02012c8:	8082                	ret

ffffffffc02012ca <default_check>:
ffffffffc02012ca:	715d                	addi	sp,sp,-80
ffffffffc02012cc:	e0a2                	sd	s0,64(sp)
ffffffffc02012ce:	00090417          	auipc	s0,0x90
ffffffffc02012d2:	4da40413          	addi	s0,s0,1242 # ffffffffc02917a8 <free_area>
ffffffffc02012d6:	641c                	ld	a5,8(s0)
ffffffffc02012d8:	e486                	sd	ra,72(sp)
ffffffffc02012da:	fc26                	sd	s1,56(sp)
ffffffffc02012dc:	f84a                	sd	s2,48(sp)
ffffffffc02012de:	f44e                	sd	s3,40(sp)
ffffffffc02012e0:	f052                	sd	s4,32(sp)
ffffffffc02012e2:	ec56                	sd	s5,24(sp)
ffffffffc02012e4:	e85a                	sd	s6,16(sp)
ffffffffc02012e6:	e45e                	sd	s7,8(sp)
ffffffffc02012e8:	e062                	sd	s8,0(sp)
ffffffffc02012ea:	2a878d63          	beq	a5,s0,ffffffffc02015a4 <default_check+0x2da>
ffffffffc02012ee:	4481                	li	s1,0
ffffffffc02012f0:	4901                	li	s2,0
ffffffffc02012f2:	ff07b703          	ld	a4,-16(a5)
ffffffffc02012f6:	8b09                	andi	a4,a4,2
ffffffffc02012f8:	2a070a63          	beqz	a4,ffffffffc02015ac <default_check+0x2e2>
ffffffffc02012fc:	ff87a703          	lw	a4,-8(a5)
ffffffffc0201300:	679c                	ld	a5,8(a5)
ffffffffc0201302:	2905                	addiw	s2,s2,1
ffffffffc0201304:	9cb9                	addw	s1,s1,a4
ffffffffc0201306:	fe8796e3          	bne	a5,s0,ffffffffc02012f2 <default_check+0x28>
ffffffffc020130a:	89a6                	mv	s3,s1
ffffffffc020130c:	6df000ef          	jal	ra,ffffffffc02021ea <nr_free_pages>
ffffffffc0201310:	6f351e63          	bne	a0,s3,ffffffffc0201a0c <default_check+0x742>
ffffffffc0201314:	4505                	li	a0,1
ffffffffc0201316:	657000ef          	jal	ra,ffffffffc020216c <alloc_pages>
ffffffffc020131a:	8aaa                	mv	s5,a0
ffffffffc020131c:	42050863          	beqz	a0,ffffffffc020174c <default_check+0x482>
ffffffffc0201320:	4505                	li	a0,1
ffffffffc0201322:	64b000ef          	jal	ra,ffffffffc020216c <alloc_pages>
ffffffffc0201326:	89aa                	mv	s3,a0
ffffffffc0201328:	70050263          	beqz	a0,ffffffffc0201a2c <default_check+0x762>
ffffffffc020132c:	4505                	li	a0,1
ffffffffc020132e:	63f000ef          	jal	ra,ffffffffc020216c <alloc_pages>
ffffffffc0201332:	8a2a                	mv	s4,a0
ffffffffc0201334:	48050c63          	beqz	a0,ffffffffc02017cc <default_check+0x502>
ffffffffc0201338:	293a8a63          	beq	s5,s3,ffffffffc02015cc <default_check+0x302>
ffffffffc020133c:	28aa8863          	beq	s5,a0,ffffffffc02015cc <default_check+0x302>
ffffffffc0201340:	28a98663          	beq	s3,a0,ffffffffc02015cc <default_check+0x302>
ffffffffc0201344:	000aa783          	lw	a5,0(s5)
ffffffffc0201348:	2a079263          	bnez	a5,ffffffffc02015ec <default_check+0x322>
ffffffffc020134c:	0009a783          	lw	a5,0(s3)
ffffffffc0201350:	28079e63          	bnez	a5,ffffffffc02015ec <default_check+0x322>
ffffffffc0201354:	411c                	lw	a5,0(a0)
ffffffffc0201356:	28079b63          	bnez	a5,ffffffffc02015ec <default_check+0x322>
ffffffffc020135a:	00095797          	auipc	a5,0x95
ffffffffc020135e:	54e7b783          	ld	a5,1358(a5) # ffffffffc02968a8 <pages>
ffffffffc0201362:	40fa8733          	sub	a4,s5,a5
ffffffffc0201366:	0000e617          	auipc	a2,0xe
ffffffffc020136a:	42a63603          	ld	a2,1066(a2) # ffffffffc020f790 <nbase>
ffffffffc020136e:	8719                	srai	a4,a4,0x6
ffffffffc0201370:	9732                	add	a4,a4,a2
ffffffffc0201372:	00095697          	auipc	a3,0x95
ffffffffc0201376:	52e6b683          	ld	a3,1326(a3) # ffffffffc02968a0 <npage>
ffffffffc020137a:	06b2                	slli	a3,a3,0xc
ffffffffc020137c:	0732                	slli	a4,a4,0xc
ffffffffc020137e:	28d77763          	bgeu	a4,a3,ffffffffc020160c <default_check+0x342>
ffffffffc0201382:	40f98733          	sub	a4,s3,a5
ffffffffc0201386:	8719                	srai	a4,a4,0x6
ffffffffc0201388:	9732                	add	a4,a4,a2
ffffffffc020138a:	0732                	slli	a4,a4,0xc
ffffffffc020138c:	4cd77063          	bgeu	a4,a3,ffffffffc020184c <default_check+0x582>
ffffffffc0201390:	40f507b3          	sub	a5,a0,a5
ffffffffc0201394:	8799                	srai	a5,a5,0x6
ffffffffc0201396:	97b2                	add	a5,a5,a2
ffffffffc0201398:	07b2                	slli	a5,a5,0xc
ffffffffc020139a:	30d7f963          	bgeu	a5,a3,ffffffffc02016ac <default_check+0x3e2>
ffffffffc020139e:	4505                	li	a0,1
ffffffffc02013a0:	00043c03          	ld	s8,0(s0)
ffffffffc02013a4:	00843b83          	ld	s7,8(s0)
ffffffffc02013a8:	01042b03          	lw	s6,16(s0)
ffffffffc02013ac:	e400                	sd	s0,8(s0)
ffffffffc02013ae:	e000                	sd	s0,0(s0)
ffffffffc02013b0:	00090797          	auipc	a5,0x90
ffffffffc02013b4:	4007a423          	sw	zero,1032(a5) # ffffffffc02917b8 <free_area+0x10>
ffffffffc02013b8:	5b5000ef          	jal	ra,ffffffffc020216c <alloc_pages>
ffffffffc02013bc:	2c051863          	bnez	a0,ffffffffc020168c <default_check+0x3c2>
ffffffffc02013c0:	4585                	li	a1,1
ffffffffc02013c2:	8556                	mv	a0,s5
ffffffffc02013c4:	5e7000ef          	jal	ra,ffffffffc02021aa <free_pages>
ffffffffc02013c8:	4585                	li	a1,1
ffffffffc02013ca:	854e                	mv	a0,s3
ffffffffc02013cc:	5df000ef          	jal	ra,ffffffffc02021aa <free_pages>
ffffffffc02013d0:	4585                	li	a1,1
ffffffffc02013d2:	8552                	mv	a0,s4
ffffffffc02013d4:	5d7000ef          	jal	ra,ffffffffc02021aa <free_pages>
ffffffffc02013d8:	4818                	lw	a4,16(s0)
ffffffffc02013da:	478d                	li	a5,3
ffffffffc02013dc:	28f71863          	bne	a4,a5,ffffffffc020166c <default_check+0x3a2>
ffffffffc02013e0:	4505                	li	a0,1
ffffffffc02013e2:	58b000ef          	jal	ra,ffffffffc020216c <alloc_pages>
ffffffffc02013e6:	89aa                	mv	s3,a0
ffffffffc02013e8:	26050263          	beqz	a0,ffffffffc020164c <default_check+0x382>
ffffffffc02013ec:	4505                	li	a0,1
ffffffffc02013ee:	57f000ef          	jal	ra,ffffffffc020216c <alloc_pages>
ffffffffc02013f2:	8aaa                	mv	s5,a0
ffffffffc02013f4:	3a050c63          	beqz	a0,ffffffffc02017ac <default_check+0x4e2>
ffffffffc02013f8:	4505                	li	a0,1
ffffffffc02013fa:	573000ef          	jal	ra,ffffffffc020216c <alloc_pages>
ffffffffc02013fe:	8a2a                	mv	s4,a0
ffffffffc0201400:	38050663          	beqz	a0,ffffffffc020178c <default_check+0x4c2>
ffffffffc0201404:	4505                	li	a0,1
ffffffffc0201406:	567000ef          	jal	ra,ffffffffc020216c <alloc_pages>
ffffffffc020140a:	36051163          	bnez	a0,ffffffffc020176c <default_check+0x4a2>
ffffffffc020140e:	4585                	li	a1,1
ffffffffc0201410:	854e                	mv	a0,s3
ffffffffc0201412:	599000ef          	jal	ra,ffffffffc02021aa <free_pages>
ffffffffc0201416:	641c                	ld	a5,8(s0)
ffffffffc0201418:	20878a63          	beq	a5,s0,ffffffffc020162c <default_check+0x362>
ffffffffc020141c:	4505                	li	a0,1
ffffffffc020141e:	54f000ef          	jal	ra,ffffffffc020216c <alloc_pages>
ffffffffc0201422:	30a99563          	bne	s3,a0,ffffffffc020172c <default_check+0x462>
ffffffffc0201426:	4505                	li	a0,1
ffffffffc0201428:	545000ef          	jal	ra,ffffffffc020216c <alloc_pages>
ffffffffc020142c:	2e051063          	bnez	a0,ffffffffc020170c <default_check+0x442>
ffffffffc0201430:	481c                	lw	a5,16(s0)
ffffffffc0201432:	2a079d63          	bnez	a5,ffffffffc02016ec <default_check+0x422>
ffffffffc0201436:	854e                	mv	a0,s3
ffffffffc0201438:	4585                	li	a1,1
ffffffffc020143a:	01843023          	sd	s8,0(s0)
ffffffffc020143e:	01743423          	sd	s7,8(s0)
ffffffffc0201442:	01642823          	sw	s6,16(s0)
ffffffffc0201446:	565000ef          	jal	ra,ffffffffc02021aa <free_pages>
ffffffffc020144a:	4585                	li	a1,1
ffffffffc020144c:	8556                	mv	a0,s5
ffffffffc020144e:	55d000ef          	jal	ra,ffffffffc02021aa <free_pages>
ffffffffc0201452:	4585                	li	a1,1
ffffffffc0201454:	8552                	mv	a0,s4
ffffffffc0201456:	555000ef          	jal	ra,ffffffffc02021aa <free_pages>
ffffffffc020145a:	4515                	li	a0,5
ffffffffc020145c:	511000ef          	jal	ra,ffffffffc020216c <alloc_pages>
ffffffffc0201460:	89aa                	mv	s3,a0
ffffffffc0201462:	26050563          	beqz	a0,ffffffffc02016cc <default_check+0x402>
ffffffffc0201466:	651c                	ld	a5,8(a0)
ffffffffc0201468:	8385                	srli	a5,a5,0x1
ffffffffc020146a:	8b85                	andi	a5,a5,1
ffffffffc020146c:	54079063          	bnez	a5,ffffffffc02019ac <default_check+0x6e2>
ffffffffc0201470:	4505                	li	a0,1
ffffffffc0201472:	00043b03          	ld	s6,0(s0)
ffffffffc0201476:	00843a83          	ld	s5,8(s0)
ffffffffc020147a:	e000                	sd	s0,0(s0)
ffffffffc020147c:	e400                	sd	s0,8(s0)
ffffffffc020147e:	4ef000ef          	jal	ra,ffffffffc020216c <alloc_pages>
ffffffffc0201482:	50051563          	bnez	a0,ffffffffc020198c <default_check+0x6c2>
ffffffffc0201486:	08098a13          	addi	s4,s3,128
ffffffffc020148a:	8552                	mv	a0,s4
ffffffffc020148c:	458d                	li	a1,3
ffffffffc020148e:	01042b83          	lw	s7,16(s0)
ffffffffc0201492:	00090797          	auipc	a5,0x90
ffffffffc0201496:	3207a323          	sw	zero,806(a5) # ffffffffc02917b8 <free_area+0x10>
ffffffffc020149a:	511000ef          	jal	ra,ffffffffc02021aa <free_pages>
ffffffffc020149e:	4511                	li	a0,4
ffffffffc02014a0:	4cd000ef          	jal	ra,ffffffffc020216c <alloc_pages>
ffffffffc02014a4:	4c051463          	bnez	a0,ffffffffc020196c <default_check+0x6a2>
ffffffffc02014a8:	0889b783          	ld	a5,136(s3)
ffffffffc02014ac:	8385                	srli	a5,a5,0x1
ffffffffc02014ae:	8b85                	andi	a5,a5,1
ffffffffc02014b0:	48078e63          	beqz	a5,ffffffffc020194c <default_check+0x682>
ffffffffc02014b4:	0909a703          	lw	a4,144(s3)
ffffffffc02014b8:	478d                	li	a5,3
ffffffffc02014ba:	48f71963          	bne	a4,a5,ffffffffc020194c <default_check+0x682>
ffffffffc02014be:	450d                	li	a0,3
ffffffffc02014c0:	4ad000ef          	jal	ra,ffffffffc020216c <alloc_pages>
ffffffffc02014c4:	8c2a                	mv	s8,a0
ffffffffc02014c6:	46050363          	beqz	a0,ffffffffc020192c <default_check+0x662>
ffffffffc02014ca:	4505                	li	a0,1
ffffffffc02014cc:	4a1000ef          	jal	ra,ffffffffc020216c <alloc_pages>
ffffffffc02014d0:	42051e63          	bnez	a0,ffffffffc020190c <default_check+0x642>
ffffffffc02014d4:	418a1c63          	bne	s4,s8,ffffffffc02018ec <default_check+0x622>
ffffffffc02014d8:	4585                	li	a1,1
ffffffffc02014da:	854e                	mv	a0,s3
ffffffffc02014dc:	4cf000ef          	jal	ra,ffffffffc02021aa <free_pages>
ffffffffc02014e0:	458d                	li	a1,3
ffffffffc02014e2:	8552                	mv	a0,s4
ffffffffc02014e4:	4c7000ef          	jal	ra,ffffffffc02021aa <free_pages>
ffffffffc02014e8:	0089b783          	ld	a5,8(s3)
ffffffffc02014ec:	04098c13          	addi	s8,s3,64
ffffffffc02014f0:	8385                	srli	a5,a5,0x1
ffffffffc02014f2:	8b85                	andi	a5,a5,1
ffffffffc02014f4:	3c078c63          	beqz	a5,ffffffffc02018cc <default_check+0x602>
ffffffffc02014f8:	0109a703          	lw	a4,16(s3)
ffffffffc02014fc:	4785                	li	a5,1
ffffffffc02014fe:	3cf71763          	bne	a4,a5,ffffffffc02018cc <default_check+0x602>
ffffffffc0201502:	008a3783          	ld	a5,8(s4)
ffffffffc0201506:	8385                	srli	a5,a5,0x1
ffffffffc0201508:	8b85                	andi	a5,a5,1
ffffffffc020150a:	3a078163          	beqz	a5,ffffffffc02018ac <default_check+0x5e2>
ffffffffc020150e:	010a2703          	lw	a4,16(s4)
ffffffffc0201512:	478d                	li	a5,3
ffffffffc0201514:	38f71c63          	bne	a4,a5,ffffffffc02018ac <default_check+0x5e2>
ffffffffc0201518:	4505                	li	a0,1
ffffffffc020151a:	453000ef          	jal	ra,ffffffffc020216c <alloc_pages>
ffffffffc020151e:	36a99763          	bne	s3,a0,ffffffffc020188c <default_check+0x5c2>
ffffffffc0201522:	4585                	li	a1,1
ffffffffc0201524:	487000ef          	jal	ra,ffffffffc02021aa <free_pages>
ffffffffc0201528:	4509                	li	a0,2
ffffffffc020152a:	443000ef          	jal	ra,ffffffffc020216c <alloc_pages>
ffffffffc020152e:	32aa1f63          	bne	s4,a0,ffffffffc020186c <default_check+0x5a2>
ffffffffc0201532:	4589                	li	a1,2
ffffffffc0201534:	477000ef          	jal	ra,ffffffffc02021aa <free_pages>
ffffffffc0201538:	4585                	li	a1,1
ffffffffc020153a:	8562                	mv	a0,s8
ffffffffc020153c:	46f000ef          	jal	ra,ffffffffc02021aa <free_pages>
ffffffffc0201540:	4515                	li	a0,5
ffffffffc0201542:	42b000ef          	jal	ra,ffffffffc020216c <alloc_pages>
ffffffffc0201546:	89aa                	mv	s3,a0
ffffffffc0201548:	48050263          	beqz	a0,ffffffffc02019cc <default_check+0x702>
ffffffffc020154c:	4505                	li	a0,1
ffffffffc020154e:	41f000ef          	jal	ra,ffffffffc020216c <alloc_pages>
ffffffffc0201552:	2c051d63          	bnez	a0,ffffffffc020182c <default_check+0x562>
ffffffffc0201556:	481c                	lw	a5,16(s0)
ffffffffc0201558:	2a079a63          	bnez	a5,ffffffffc020180c <default_check+0x542>
ffffffffc020155c:	4595                	li	a1,5
ffffffffc020155e:	854e                	mv	a0,s3
ffffffffc0201560:	01742823          	sw	s7,16(s0)
ffffffffc0201564:	01643023          	sd	s6,0(s0)
ffffffffc0201568:	01543423          	sd	s5,8(s0)
ffffffffc020156c:	43f000ef          	jal	ra,ffffffffc02021aa <free_pages>
ffffffffc0201570:	641c                	ld	a5,8(s0)
ffffffffc0201572:	00878963          	beq	a5,s0,ffffffffc0201584 <default_check+0x2ba>
ffffffffc0201576:	ff87a703          	lw	a4,-8(a5)
ffffffffc020157a:	679c                	ld	a5,8(a5)
ffffffffc020157c:	397d                	addiw	s2,s2,-1
ffffffffc020157e:	9c99                	subw	s1,s1,a4
ffffffffc0201580:	fe879be3          	bne	a5,s0,ffffffffc0201576 <default_check+0x2ac>
ffffffffc0201584:	26091463          	bnez	s2,ffffffffc02017ec <default_check+0x522>
ffffffffc0201588:	46049263          	bnez	s1,ffffffffc02019ec <default_check+0x722>
ffffffffc020158c:	60a6                	ld	ra,72(sp)
ffffffffc020158e:	6406                	ld	s0,64(sp)
ffffffffc0201590:	74e2                	ld	s1,56(sp)
ffffffffc0201592:	7942                	ld	s2,48(sp)
ffffffffc0201594:	79a2                	ld	s3,40(sp)
ffffffffc0201596:	7a02                	ld	s4,32(sp)
ffffffffc0201598:	6ae2                	ld	s5,24(sp)
ffffffffc020159a:	6b42                	ld	s6,16(sp)
ffffffffc020159c:	6ba2                	ld	s7,8(sp)
ffffffffc020159e:	6c02                	ld	s8,0(sp)
ffffffffc02015a0:	6161                	addi	sp,sp,80
ffffffffc02015a2:	8082                	ret
ffffffffc02015a4:	4981                	li	s3,0
ffffffffc02015a6:	4481                	li	s1,0
ffffffffc02015a8:	4901                	li	s2,0
ffffffffc02015aa:	b38d                	j	ffffffffc020130c <default_check+0x42>
ffffffffc02015ac:	0000b697          	auipc	a3,0xb
ffffffffc02015b0:	b2468693          	addi	a3,a3,-1244 # ffffffffc020c0d0 <commands+0x950>
ffffffffc02015b4:	0000a617          	auipc	a2,0xa
ffffffffc02015b8:	3dc60613          	addi	a2,a2,988 # ffffffffc020b990 <commands+0x210>
ffffffffc02015bc:	0ef00593          	li	a1,239
ffffffffc02015c0:	0000b517          	auipc	a0,0xb
ffffffffc02015c4:	b2050513          	addi	a0,a0,-1248 # ffffffffc020c0e0 <commands+0x960>
ffffffffc02015c8:	ed7fe0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc02015cc:	0000b697          	auipc	a3,0xb
ffffffffc02015d0:	bac68693          	addi	a3,a3,-1108 # ffffffffc020c178 <commands+0x9f8>
ffffffffc02015d4:	0000a617          	auipc	a2,0xa
ffffffffc02015d8:	3bc60613          	addi	a2,a2,956 # ffffffffc020b990 <commands+0x210>
ffffffffc02015dc:	0bc00593          	li	a1,188
ffffffffc02015e0:	0000b517          	auipc	a0,0xb
ffffffffc02015e4:	b0050513          	addi	a0,a0,-1280 # ffffffffc020c0e0 <commands+0x960>
ffffffffc02015e8:	eb7fe0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc02015ec:	0000b697          	auipc	a3,0xb
ffffffffc02015f0:	bb468693          	addi	a3,a3,-1100 # ffffffffc020c1a0 <commands+0xa20>
ffffffffc02015f4:	0000a617          	auipc	a2,0xa
ffffffffc02015f8:	39c60613          	addi	a2,a2,924 # ffffffffc020b990 <commands+0x210>
ffffffffc02015fc:	0bd00593          	li	a1,189
ffffffffc0201600:	0000b517          	auipc	a0,0xb
ffffffffc0201604:	ae050513          	addi	a0,a0,-1312 # ffffffffc020c0e0 <commands+0x960>
ffffffffc0201608:	e97fe0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc020160c:	0000b697          	auipc	a3,0xb
ffffffffc0201610:	bd468693          	addi	a3,a3,-1068 # ffffffffc020c1e0 <commands+0xa60>
ffffffffc0201614:	0000a617          	auipc	a2,0xa
ffffffffc0201618:	37c60613          	addi	a2,a2,892 # ffffffffc020b990 <commands+0x210>
ffffffffc020161c:	0bf00593          	li	a1,191
ffffffffc0201620:	0000b517          	auipc	a0,0xb
ffffffffc0201624:	ac050513          	addi	a0,a0,-1344 # ffffffffc020c0e0 <commands+0x960>
ffffffffc0201628:	e77fe0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc020162c:	0000b697          	auipc	a3,0xb
ffffffffc0201630:	c3c68693          	addi	a3,a3,-964 # ffffffffc020c268 <commands+0xae8>
ffffffffc0201634:	0000a617          	auipc	a2,0xa
ffffffffc0201638:	35c60613          	addi	a2,a2,860 # ffffffffc020b990 <commands+0x210>
ffffffffc020163c:	0d800593          	li	a1,216
ffffffffc0201640:	0000b517          	auipc	a0,0xb
ffffffffc0201644:	aa050513          	addi	a0,a0,-1376 # ffffffffc020c0e0 <commands+0x960>
ffffffffc0201648:	e57fe0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc020164c:	0000b697          	auipc	a3,0xb
ffffffffc0201650:	acc68693          	addi	a3,a3,-1332 # ffffffffc020c118 <commands+0x998>
ffffffffc0201654:	0000a617          	auipc	a2,0xa
ffffffffc0201658:	33c60613          	addi	a2,a2,828 # ffffffffc020b990 <commands+0x210>
ffffffffc020165c:	0d100593          	li	a1,209
ffffffffc0201660:	0000b517          	auipc	a0,0xb
ffffffffc0201664:	a8050513          	addi	a0,a0,-1408 # ffffffffc020c0e0 <commands+0x960>
ffffffffc0201668:	e37fe0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc020166c:	0000b697          	auipc	a3,0xb
ffffffffc0201670:	bec68693          	addi	a3,a3,-1044 # ffffffffc020c258 <commands+0xad8>
ffffffffc0201674:	0000a617          	auipc	a2,0xa
ffffffffc0201678:	31c60613          	addi	a2,a2,796 # ffffffffc020b990 <commands+0x210>
ffffffffc020167c:	0cf00593          	li	a1,207
ffffffffc0201680:	0000b517          	auipc	a0,0xb
ffffffffc0201684:	a6050513          	addi	a0,a0,-1440 # ffffffffc020c0e0 <commands+0x960>
ffffffffc0201688:	e17fe0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc020168c:	0000b697          	auipc	a3,0xb
ffffffffc0201690:	bb468693          	addi	a3,a3,-1100 # ffffffffc020c240 <commands+0xac0>
ffffffffc0201694:	0000a617          	auipc	a2,0xa
ffffffffc0201698:	2fc60613          	addi	a2,a2,764 # ffffffffc020b990 <commands+0x210>
ffffffffc020169c:	0ca00593          	li	a1,202
ffffffffc02016a0:	0000b517          	auipc	a0,0xb
ffffffffc02016a4:	a4050513          	addi	a0,a0,-1472 # ffffffffc020c0e0 <commands+0x960>
ffffffffc02016a8:	df7fe0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc02016ac:	0000b697          	auipc	a3,0xb
ffffffffc02016b0:	b7468693          	addi	a3,a3,-1164 # ffffffffc020c220 <commands+0xaa0>
ffffffffc02016b4:	0000a617          	auipc	a2,0xa
ffffffffc02016b8:	2dc60613          	addi	a2,a2,732 # ffffffffc020b990 <commands+0x210>
ffffffffc02016bc:	0c100593          	li	a1,193
ffffffffc02016c0:	0000b517          	auipc	a0,0xb
ffffffffc02016c4:	a2050513          	addi	a0,a0,-1504 # ffffffffc020c0e0 <commands+0x960>
ffffffffc02016c8:	dd7fe0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc02016cc:	0000b697          	auipc	a3,0xb
ffffffffc02016d0:	be468693          	addi	a3,a3,-1052 # ffffffffc020c2b0 <commands+0xb30>
ffffffffc02016d4:	0000a617          	auipc	a2,0xa
ffffffffc02016d8:	2bc60613          	addi	a2,a2,700 # ffffffffc020b990 <commands+0x210>
ffffffffc02016dc:	0f700593          	li	a1,247
ffffffffc02016e0:	0000b517          	auipc	a0,0xb
ffffffffc02016e4:	a0050513          	addi	a0,a0,-1536 # ffffffffc020c0e0 <commands+0x960>
ffffffffc02016e8:	db7fe0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc02016ec:	0000b697          	auipc	a3,0xb
ffffffffc02016f0:	bb468693          	addi	a3,a3,-1100 # ffffffffc020c2a0 <commands+0xb20>
ffffffffc02016f4:	0000a617          	auipc	a2,0xa
ffffffffc02016f8:	29c60613          	addi	a2,a2,668 # ffffffffc020b990 <commands+0x210>
ffffffffc02016fc:	0de00593          	li	a1,222
ffffffffc0201700:	0000b517          	auipc	a0,0xb
ffffffffc0201704:	9e050513          	addi	a0,a0,-1568 # ffffffffc020c0e0 <commands+0x960>
ffffffffc0201708:	d97fe0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc020170c:	0000b697          	auipc	a3,0xb
ffffffffc0201710:	b3468693          	addi	a3,a3,-1228 # ffffffffc020c240 <commands+0xac0>
ffffffffc0201714:	0000a617          	auipc	a2,0xa
ffffffffc0201718:	27c60613          	addi	a2,a2,636 # ffffffffc020b990 <commands+0x210>
ffffffffc020171c:	0dc00593          	li	a1,220
ffffffffc0201720:	0000b517          	auipc	a0,0xb
ffffffffc0201724:	9c050513          	addi	a0,a0,-1600 # ffffffffc020c0e0 <commands+0x960>
ffffffffc0201728:	d77fe0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc020172c:	0000b697          	auipc	a3,0xb
ffffffffc0201730:	b5468693          	addi	a3,a3,-1196 # ffffffffc020c280 <commands+0xb00>
ffffffffc0201734:	0000a617          	auipc	a2,0xa
ffffffffc0201738:	25c60613          	addi	a2,a2,604 # ffffffffc020b990 <commands+0x210>
ffffffffc020173c:	0db00593          	li	a1,219
ffffffffc0201740:	0000b517          	auipc	a0,0xb
ffffffffc0201744:	9a050513          	addi	a0,a0,-1632 # ffffffffc020c0e0 <commands+0x960>
ffffffffc0201748:	d57fe0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc020174c:	0000b697          	auipc	a3,0xb
ffffffffc0201750:	9cc68693          	addi	a3,a3,-1588 # ffffffffc020c118 <commands+0x998>
ffffffffc0201754:	0000a617          	auipc	a2,0xa
ffffffffc0201758:	23c60613          	addi	a2,a2,572 # ffffffffc020b990 <commands+0x210>
ffffffffc020175c:	0b800593          	li	a1,184
ffffffffc0201760:	0000b517          	auipc	a0,0xb
ffffffffc0201764:	98050513          	addi	a0,a0,-1664 # ffffffffc020c0e0 <commands+0x960>
ffffffffc0201768:	d37fe0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc020176c:	0000b697          	auipc	a3,0xb
ffffffffc0201770:	ad468693          	addi	a3,a3,-1324 # ffffffffc020c240 <commands+0xac0>
ffffffffc0201774:	0000a617          	auipc	a2,0xa
ffffffffc0201778:	21c60613          	addi	a2,a2,540 # ffffffffc020b990 <commands+0x210>
ffffffffc020177c:	0d500593          	li	a1,213
ffffffffc0201780:	0000b517          	auipc	a0,0xb
ffffffffc0201784:	96050513          	addi	a0,a0,-1696 # ffffffffc020c0e0 <commands+0x960>
ffffffffc0201788:	d17fe0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc020178c:	0000b697          	auipc	a3,0xb
ffffffffc0201790:	9cc68693          	addi	a3,a3,-1588 # ffffffffc020c158 <commands+0x9d8>
ffffffffc0201794:	0000a617          	auipc	a2,0xa
ffffffffc0201798:	1fc60613          	addi	a2,a2,508 # ffffffffc020b990 <commands+0x210>
ffffffffc020179c:	0d300593          	li	a1,211
ffffffffc02017a0:	0000b517          	auipc	a0,0xb
ffffffffc02017a4:	94050513          	addi	a0,a0,-1728 # ffffffffc020c0e0 <commands+0x960>
ffffffffc02017a8:	cf7fe0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc02017ac:	0000b697          	auipc	a3,0xb
ffffffffc02017b0:	98c68693          	addi	a3,a3,-1652 # ffffffffc020c138 <commands+0x9b8>
ffffffffc02017b4:	0000a617          	auipc	a2,0xa
ffffffffc02017b8:	1dc60613          	addi	a2,a2,476 # ffffffffc020b990 <commands+0x210>
ffffffffc02017bc:	0d200593          	li	a1,210
ffffffffc02017c0:	0000b517          	auipc	a0,0xb
ffffffffc02017c4:	92050513          	addi	a0,a0,-1760 # ffffffffc020c0e0 <commands+0x960>
ffffffffc02017c8:	cd7fe0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc02017cc:	0000b697          	auipc	a3,0xb
ffffffffc02017d0:	98c68693          	addi	a3,a3,-1652 # ffffffffc020c158 <commands+0x9d8>
ffffffffc02017d4:	0000a617          	auipc	a2,0xa
ffffffffc02017d8:	1bc60613          	addi	a2,a2,444 # ffffffffc020b990 <commands+0x210>
ffffffffc02017dc:	0ba00593          	li	a1,186
ffffffffc02017e0:	0000b517          	auipc	a0,0xb
ffffffffc02017e4:	90050513          	addi	a0,a0,-1792 # ffffffffc020c0e0 <commands+0x960>
ffffffffc02017e8:	cb7fe0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc02017ec:	0000b697          	auipc	a3,0xb
ffffffffc02017f0:	c1468693          	addi	a3,a3,-1004 # ffffffffc020c400 <commands+0xc80>
ffffffffc02017f4:	0000a617          	auipc	a2,0xa
ffffffffc02017f8:	19c60613          	addi	a2,a2,412 # ffffffffc020b990 <commands+0x210>
ffffffffc02017fc:	12400593          	li	a1,292
ffffffffc0201800:	0000b517          	auipc	a0,0xb
ffffffffc0201804:	8e050513          	addi	a0,a0,-1824 # ffffffffc020c0e0 <commands+0x960>
ffffffffc0201808:	c97fe0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc020180c:	0000b697          	auipc	a3,0xb
ffffffffc0201810:	a9468693          	addi	a3,a3,-1388 # ffffffffc020c2a0 <commands+0xb20>
ffffffffc0201814:	0000a617          	auipc	a2,0xa
ffffffffc0201818:	17c60613          	addi	a2,a2,380 # ffffffffc020b990 <commands+0x210>
ffffffffc020181c:	11900593          	li	a1,281
ffffffffc0201820:	0000b517          	auipc	a0,0xb
ffffffffc0201824:	8c050513          	addi	a0,a0,-1856 # ffffffffc020c0e0 <commands+0x960>
ffffffffc0201828:	c77fe0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc020182c:	0000b697          	auipc	a3,0xb
ffffffffc0201830:	a1468693          	addi	a3,a3,-1516 # ffffffffc020c240 <commands+0xac0>
ffffffffc0201834:	0000a617          	auipc	a2,0xa
ffffffffc0201838:	15c60613          	addi	a2,a2,348 # ffffffffc020b990 <commands+0x210>
ffffffffc020183c:	11700593          	li	a1,279
ffffffffc0201840:	0000b517          	auipc	a0,0xb
ffffffffc0201844:	8a050513          	addi	a0,a0,-1888 # ffffffffc020c0e0 <commands+0x960>
ffffffffc0201848:	c57fe0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc020184c:	0000b697          	auipc	a3,0xb
ffffffffc0201850:	9b468693          	addi	a3,a3,-1612 # ffffffffc020c200 <commands+0xa80>
ffffffffc0201854:	0000a617          	auipc	a2,0xa
ffffffffc0201858:	13c60613          	addi	a2,a2,316 # ffffffffc020b990 <commands+0x210>
ffffffffc020185c:	0c000593          	li	a1,192
ffffffffc0201860:	0000b517          	auipc	a0,0xb
ffffffffc0201864:	88050513          	addi	a0,a0,-1920 # ffffffffc020c0e0 <commands+0x960>
ffffffffc0201868:	c37fe0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc020186c:	0000b697          	auipc	a3,0xb
ffffffffc0201870:	b5468693          	addi	a3,a3,-1196 # ffffffffc020c3c0 <commands+0xc40>
ffffffffc0201874:	0000a617          	auipc	a2,0xa
ffffffffc0201878:	11c60613          	addi	a2,a2,284 # ffffffffc020b990 <commands+0x210>
ffffffffc020187c:	11100593          	li	a1,273
ffffffffc0201880:	0000b517          	auipc	a0,0xb
ffffffffc0201884:	86050513          	addi	a0,a0,-1952 # ffffffffc020c0e0 <commands+0x960>
ffffffffc0201888:	c17fe0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc020188c:	0000b697          	auipc	a3,0xb
ffffffffc0201890:	b1468693          	addi	a3,a3,-1260 # ffffffffc020c3a0 <commands+0xc20>
ffffffffc0201894:	0000a617          	auipc	a2,0xa
ffffffffc0201898:	0fc60613          	addi	a2,a2,252 # ffffffffc020b990 <commands+0x210>
ffffffffc020189c:	10f00593          	li	a1,271
ffffffffc02018a0:	0000b517          	auipc	a0,0xb
ffffffffc02018a4:	84050513          	addi	a0,a0,-1984 # ffffffffc020c0e0 <commands+0x960>
ffffffffc02018a8:	bf7fe0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc02018ac:	0000b697          	auipc	a3,0xb
ffffffffc02018b0:	acc68693          	addi	a3,a3,-1332 # ffffffffc020c378 <commands+0xbf8>
ffffffffc02018b4:	0000a617          	auipc	a2,0xa
ffffffffc02018b8:	0dc60613          	addi	a2,a2,220 # ffffffffc020b990 <commands+0x210>
ffffffffc02018bc:	10d00593          	li	a1,269
ffffffffc02018c0:	0000b517          	auipc	a0,0xb
ffffffffc02018c4:	82050513          	addi	a0,a0,-2016 # ffffffffc020c0e0 <commands+0x960>
ffffffffc02018c8:	bd7fe0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc02018cc:	0000b697          	auipc	a3,0xb
ffffffffc02018d0:	a8468693          	addi	a3,a3,-1404 # ffffffffc020c350 <commands+0xbd0>
ffffffffc02018d4:	0000a617          	auipc	a2,0xa
ffffffffc02018d8:	0bc60613          	addi	a2,a2,188 # ffffffffc020b990 <commands+0x210>
ffffffffc02018dc:	10c00593          	li	a1,268
ffffffffc02018e0:	0000b517          	auipc	a0,0xb
ffffffffc02018e4:	80050513          	addi	a0,a0,-2048 # ffffffffc020c0e0 <commands+0x960>
ffffffffc02018e8:	bb7fe0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc02018ec:	0000b697          	auipc	a3,0xb
ffffffffc02018f0:	a5468693          	addi	a3,a3,-1452 # ffffffffc020c340 <commands+0xbc0>
ffffffffc02018f4:	0000a617          	auipc	a2,0xa
ffffffffc02018f8:	09c60613          	addi	a2,a2,156 # ffffffffc020b990 <commands+0x210>
ffffffffc02018fc:	10700593          	li	a1,263
ffffffffc0201900:	0000a517          	auipc	a0,0xa
ffffffffc0201904:	7e050513          	addi	a0,a0,2016 # ffffffffc020c0e0 <commands+0x960>
ffffffffc0201908:	b97fe0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc020190c:	0000b697          	auipc	a3,0xb
ffffffffc0201910:	93468693          	addi	a3,a3,-1740 # ffffffffc020c240 <commands+0xac0>
ffffffffc0201914:	0000a617          	auipc	a2,0xa
ffffffffc0201918:	07c60613          	addi	a2,a2,124 # ffffffffc020b990 <commands+0x210>
ffffffffc020191c:	10600593          	li	a1,262
ffffffffc0201920:	0000a517          	auipc	a0,0xa
ffffffffc0201924:	7c050513          	addi	a0,a0,1984 # ffffffffc020c0e0 <commands+0x960>
ffffffffc0201928:	b77fe0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc020192c:	0000b697          	auipc	a3,0xb
ffffffffc0201930:	9f468693          	addi	a3,a3,-1548 # ffffffffc020c320 <commands+0xba0>
ffffffffc0201934:	0000a617          	auipc	a2,0xa
ffffffffc0201938:	05c60613          	addi	a2,a2,92 # ffffffffc020b990 <commands+0x210>
ffffffffc020193c:	10500593          	li	a1,261
ffffffffc0201940:	0000a517          	auipc	a0,0xa
ffffffffc0201944:	7a050513          	addi	a0,a0,1952 # ffffffffc020c0e0 <commands+0x960>
ffffffffc0201948:	b57fe0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc020194c:	0000b697          	auipc	a3,0xb
ffffffffc0201950:	9a468693          	addi	a3,a3,-1628 # ffffffffc020c2f0 <commands+0xb70>
ffffffffc0201954:	0000a617          	auipc	a2,0xa
ffffffffc0201958:	03c60613          	addi	a2,a2,60 # ffffffffc020b990 <commands+0x210>
ffffffffc020195c:	10400593          	li	a1,260
ffffffffc0201960:	0000a517          	auipc	a0,0xa
ffffffffc0201964:	78050513          	addi	a0,a0,1920 # ffffffffc020c0e0 <commands+0x960>
ffffffffc0201968:	b37fe0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc020196c:	0000b697          	auipc	a3,0xb
ffffffffc0201970:	96c68693          	addi	a3,a3,-1684 # ffffffffc020c2d8 <commands+0xb58>
ffffffffc0201974:	0000a617          	auipc	a2,0xa
ffffffffc0201978:	01c60613          	addi	a2,a2,28 # ffffffffc020b990 <commands+0x210>
ffffffffc020197c:	10300593          	li	a1,259
ffffffffc0201980:	0000a517          	auipc	a0,0xa
ffffffffc0201984:	76050513          	addi	a0,a0,1888 # ffffffffc020c0e0 <commands+0x960>
ffffffffc0201988:	b17fe0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc020198c:	0000b697          	auipc	a3,0xb
ffffffffc0201990:	8b468693          	addi	a3,a3,-1868 # ffffffffc020c240 <commands+0xac0>
ffffffffc0201994:	0000a617          	auipc	a2,0xa
ffffffffc0201998:	ffc60613          	addi	a2,a2,-4 # ffffffffc020b990 <commands+0x210>
ffffffffc020199c:	0fd00593          	li	a1,253
ffffffffc02019a0:	0000a517          	auipc	a0,0xa
ffffffffc02019a4:	74050513          	addi	a0,a0,1856 # ffffffffc020c0e0 <commands+0x960>
ffffffffc02019a8:	af7fe0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc02019ac:	0000b697          	auipc	a3,0xb
ffffffffc02019b0:	91468693          	addi	a3,a3,-1772 # ffffffffc020c2c0 <commands+0xb40>
ffffffffc02019b4:	0000a617          	auipc	a2,0xa
ffffffffc02019b8:	fdc60613          	addi	a2,a2,-36 # ffffffffc020b990 <commands+0x210>
ffffffffc02019bc:	0f800593          	li	a1,248
ffffffffc02019c0:	0000a517          	auipc	a0,0xa
ffffffffc02019c4:	72050513          	addi	a0,a0,1824 # ffffffffc020c0e0 <commands+0x960>
ffffffffc02019c8:	ad7fe0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc02019cc:	0000b697          	auipc	a3,0xb
ffffffffc02019d0:	a1468693          	addi	a3,a3,-1516 # ffffffffc020c3e0 <commands+0xc60>
ffffffffc02019d4:	0000a617          	auipc	a2,0xa
ffffffffc02019d8:	fbc60613          	addi	a2,a2,-68 # ffffffffc020b990 <commands+0x210>
ffffffffc02019dc:	11600593          	li	a1,278
ffffffffc02019e0:	0000a517          	auipc	a0,0xa
ffffffffc02019e4:	70050513          	addi	a0,a0,1792 # ffffffffc020c0e0 <commands+0x960>
ffffffffc02019e8:	ab7fe0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc02019ec:	0000b697          	auipc	a3,0xb
ffffffffc02019f0:	a2468693          	addi	a3,a3,-1500 # ffffffffc020c410 <commands+0xc90>
ffffffffc02019f4:	0000a617          	auipc	a2,0xa
ffffffffc02019f8:	f9c60613          	addi	a2,a2,-100 # ffffffffc020b990 <commands+0x210>
ffffffffc02019fc:	12500593          	li	a1,293
ffffffffc0201a00:	0000a517          	auipc	a0,0xa
ffffffffc0201a04:	6e050513          	addi	a0,a0,1760 # ffffffffc020c0e0 <commands+0x960>
ffffffffc0201a08:	a97fe0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0201a0c:	0000a697          	auipc	a3,0xa
ffffffffc0201a10:	6ec68693          	addi	a3,a3,1772 # ffffffffc020c0f8 <commands+0x978>
ffffffffc0201a14:	0000a617          	auipc	a2,0xa
ffffffffc0201a18:	f7c60613          	addi	a2,a2,-132 # ffffffffc020b990 <commands+0x210>
ffffffffc0201a1c:	0f200593          	li	a1,242
ffffffffc0201a20:	0000a517          	auipc	a0,0xa
ffffffffc0201a24:	6c050513          	addi	a0,a0,1728 # ffffffffc020c0e0 <commands+0x960>
ffffffffc0201a28:	a77fe0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0201a2c:	0000a697          	auipc	a3,0xa
ffffffffc0201a30:	70c68693          	addi	a3,a3,1804 # ffffffffc020c138 <commands+0x9b8>
ffffffffc0201a34:	0000a617          	auipc	a2,0xa
ffffffffc0201a38:	f5c60613          	addi	a2,a2,-164 # ffffffffc020b990 <commands+0x210>
ffffffffc0201a3c:	0b900593          	li	a1,185
ffffffffc0201a40:	0000a517          	auipc	a0,0xa
ffffffffc0201a44:	6a050513          	addi	a0,a0,1696 # ffffffffc020c0e0 <commands+0x960>
ffffffffc0201a48:	a57fe0ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc0201a4c <default_free_pages>:
ffffffffc0201a4c:	1141                	addi	sp,sp,-16
ffffffffc0201a4e:	e406                	sd	ra,8(sp)
ffffffffc0201a50:	14058463          	beqz	a1,ffffffffc0201b98 <default_free_pages+0x14c>
ffffffffc0201a54:	00659693          	slli	a3,a1,0x6
ffffffffc0201a58:	96aa                	add	a3,a3,a0
ffffffffc0201a5a:	87aa                	mv	a5,a0
ffffffffc0201a5c:	02d50263          	beq	a0,a3,ffffffffc0201a80 <default_free_pages+0x34>
ffffffffc0201a60:	6798                	ld	a4,8(a5)
ffffffffc0201a62:	8b05                	andi	a4,a4,1
ffffffffc0201a64:	10071a63          	bnez	a4,ffffffffc0201b78 <default_free_pages+0x12c>
ffffffffc0201a68:	6798                	ld	a4,8(a5)
ffffffffc0201a6a:	8b09                	andi	a4,a4,2
ffffffffc0201a6c:	10071663          	bnez	a4,ffffffffc0201b78 <default_free_pages+0x12c>
ffffffffc0201a70:	0007b423          	sd	zero,8(a5)
ffffffffc0201a74:	0007a023          	sw	zero,0(a5)
ffffffffc0201a78:	04078793          	addi	a5,a5,64
ffffffffc0201a7c:	fed792e3          	bne	a5,a3,ffffffffc0201a60 <default_free_pages+0x14>
ffffffffc0201a80:	2581                	sext.w	a1,a1
ffffffffc0201a82:	c90c                	sw	a1,16(a0)
ffffffffc0201a84:	00850893          	addi	a7,a0,8
ffffffffc0201a88:	4789                	li	a5,2
ffffffffc0201a8a:	40f8b02f          	amoor.d	zero,a5,(a7)
ffffffffc0201a8e:	00090697          	auipc	a3,0x90
ffffffffc0201a92:	d1a68693          	addi	a3,a3,-742 # ffffffffc02917a8 <free_area>
ffffffffc0201a96:	4a98                	lw	a4,16(a3)
ffffffffc0201a98:	669c                	ld	a5,8(a3)
ffffffffc0201a9a:	01850613          	addi	a2,a0,24
ffffffffc0201a9e:	9db9                	addw	a1,a1,a4
ffffffffc0201aa0:	ca8c                	sw	a1,16(a3)
ffffffffc0201aa2:	0ad78463          	beq	a5,a3,ffffffffc0201b4a <default_free_pages+0xfe>
ffffffffc0201aa6:	fe878713          	addi	a4,a5,-24
ffffffffc0201aaa:	0006b803          	ld	a6,0(a3)
ffffffffc0201aae:	4581                	li	a1,0
ffffffffc0201ab0:	00e56a63          	bltu	a0,a4,ffffffffc0201ac4 <default_free_pages+0x78>
ffffffffc0201ab4:	6798                	ld	a4,8(a5)
ffffffffc0201ab6:	04d70c63          	beq	a4,a3,ffffffffc0201b0e <default_free_pages+0xc2>
ffffffffc0201aba:	87ba                	mv	a5,a4
ffffffffc0201abc:	fe878713          	addi	a4,a5,-24
ffffffffc0201ac0:	fee57ae3          	bgeu	a0,a4,ffffffffc0201ab4 <default_free_pages+0x68>
ffffffffc0201ac4:	c199                	beqz	a1,ffffffffc0201aca <default_free_pages+0x7e>
ffffffffc0201ac6:	0106b023          	sd	a6,0(a3)
ffffffffc0201aca:	6398                	ld	a4,0(a5)
ffffffffc0201acc:	e390                	sd	a2,0(a5)
ffffffffc0201ace:	e710                	sd	a2,8(a4)
ffffffffc0201ad0:	f11c                	sd	a5,32(a0)
ffffffffc0201ad2:	ed18                	sd	a4,24(a0)
ffffffffc0201ad4:	00d70d63          	beq	a4,a3,ffffffffc0201aee <default_free_pages+0xa2>
ffffffffc0201ad8:	ff872583          	lw	a1,-8(a4)
ffffffffc0201adc:	fe870613          	addi	a2,a4,-24
ffffffffc0201ae0:	02059813          	slli	a6,a1,0x20
ffffffffc0201ae4:	01a85793          	srli	a5,a6,0x1a
ffffffffc0201ae8:	97b2                	add	a5,a5,a2
ffffffffc0201aea:	02f50c63          	beq	a0,a5,ffffffffc0201b22 <default_free_pages+0xd6>
ffffffffc0201aee:	711c                	ld	a5,32(a0)
ffffffffc0201af0:	00d78c63          	beq	a5,a3,ffffffffc0201b08 <default_free_pages+0xbc>
ffffffffc0201af4:	4910                	lw	a2,16(a0)
ffffffffc0201af6:	fe878693          	addi	a3,a5,-24
ffffffffc0201afa:	02061593          	slli	a1,a2,0x20
ffffffffc0201afe:	01a5d713          	srli	a4,a1,0x1a
ffffffffc0201b02:	972a                	add	a4,a4,a0
ffffffffc0201b04:	04e68a63          	beq	a3,a4,ffffffffc0201b58 <default_free_pages+0x10c>
ffffffffc0201b08:	60a2                	ld	ra,8(sp)
ffffffffc0201b0a:	0141                	addi	sp,sp,16
ffffffffc0201b0c:	8082                	ret
ffffffffc0201b0e:	e790                	sd	a2,8(a5)
ffffffffc0201b10:	f114                	sd	a3,32(a0)
ffffffffc0201b12:	6798                	ld	a4,8(a5)
ffffffffc0201b14:	ed1c                	sd	a5,24(a0)
ffffffffc0201b16:	02d70763          	beq	a4,a3,ffffffffc0201b44 <default_free_pages+0xf8>
ffffffffc0201b1a:	8832                	mv	a6,a2
ffffffffc0201b1c:	4585                	li	a1,1
ffffffffc0201b1e:	87ba                	mv	a5,a4
ffffffffc0201b20:	bf71                	j	ffffffffc0201abc <default_free_pages+0x70>
ffffffffc0201b22:	491c                	lw	a5,16(a0)
ffffffffc0201b24:	9dbd                	addw	a1,a1,a5
ffffffffc0201b26:	feb72c23          	sw	a1,-8(a4)
ffffffffc0201b2a:	57f5                	li	a5,-3
ffffffffc0201b2c:	60f8b02f          	amoand.d	zero,a5,(a7)
ffffffffc0201b30:	01853803          	ld	a6,24(a0)
ffffffffc0201b34:	710c                	ld	a1,32(a0)
ffffffffc0201b36:	8532                	mv	a0,a2
ffffffffc0201b38:	00b83423          	sd	a1,8(a6)
ffffffffc0201b3c:	671c                	ld	a5,8(a4)
ffffffffc0201b3e:	0105b023          	sd	a6,0(a1)
ffffffffc0201b42:	b77d                	j	ffffffffc0201af0 <default_free_pages+0xa4>
ffffffffc0201b44:	e290                	sd	a2,0(a3)
ffffffffc0201b46:	873e                	mv	a4,a5
ffffffffc0201b48:	bf41                	j	ffffffffc0201ad8 <default_free_pages+0x8c>
ffffffffc0201b4a:	60a2                	ld	ra,8(sp)
ffffffffc0201b4c:	e390                	sd	a2,0(a5)
ffffffffc0201b4e:	e790                	sd	a2,8(a5)
ffffffffc0201b50:	f11c                	sd	a5,32(a0)
ffffffffc0201b52:	ed1c                	sd	a5,24(a0)
ffffffffc0201b54:	0141                	addi	sp,sp,16
ffffffffc0201b56:	8082                	ret
ffffffffc0201b58:	ff87a703          	lw	a4,-8(a5)
ffffffffc0201b5c:	ff078693          	addi	a3,a5,-16
ffffffffc0201b60:	9e39                	addw	a2,a2,a4
ffffffffc0201b62:	c910                	sw	a2,16(a0)
ffffffffc0201b64:	5775                	li	a4,-3
ffffffffc0201b66:	60e6b02f          	amoand.d	zero,a4,(a3)
ffffffffc0201b6a:	6398                	ld	a4,0(a5)
ffffffffc0201b6c:	679c                	ld	a5,8(a5)
ffffffffc0201b6e:	60a2                	ld	ra,8(sp)
ffffffffc0201b70:	e71c                	sd	a5,8(a4)
ffffffffc0201b72:	e398                	sd	a4,0(a5)
ffffffffc0201b74:	0141                	addi	sp,sp,16
ffffffffc0201b76:	8082                	ret
ffffffffc0201b78:	0000b697          	auipc	a3,0xb
ffffffffc0201b7c:	8b068693          	addi	a3,a3,-1872 # ffffffffc020c428 <commands+0xca8>
ffffffffc0201b80:	0000a617          	auipc	a2,0xa
ffffffffc0201b84:	e1060613          	addi	a2,a2,-496 # ffffffffc020b990 <commands+0x210>
ffffffffc0201b88:	08200593          	li	a1,130
ffffffffc0201b8c:	0000a517          	auipc	a0,0xa
ffffffffc0201b90:	55450513          	addi	a0,a0,1364 # ffffffffc020c0e0 <commands+0x960>
ffffffffc0201b94:	90bfe0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0201b98:	0000b697          	auipc	a3,0xb
ffffffffc0201b9c:	88868693          	addi	a3,a3,-1912 # ffffffffc020c420 <commands+0xca0>
ffffffffc0201ba0:	0000a617          	auipc	a2,0xa
ffffffffc0201ba4:	df060613          	addi	a2,a2,-528 # ffffffffc020b990 <commands+0x210>
ffffffffc0201ba8:	07f00593          	li	a1,127
ffffffffc0201bac:	0000a517          	auipc	a0,0xa
ffffffffc0201bb0:	53450513          	addi	a0,a0,1332 # ffffffffc020c0e0 <commands+0x960>
ffffffffc0201bb4:	8ebfe0ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc0201bb8 <default_alloc_pages>:
ffffffffc0201bb8:	c941                	beqz	a0,ffffffffc0201c48 <default_alloc_pages+0x90>
ffffffffc0201bba:	00090597          	auipc	a1,0x90
ffffffffc0201bbe:	bee58593          	addi	a1,a1,-1042 # ffffffffc02917a8 <free_area>
ffffffffc0201bc2:	0105a803          	lw	a6,16(a1)
ffffffffc0201bc6:	872a                	mv	a4,a0
ffffffffc0201bc8:	02081793          	slli	a5,a6,0x20
ffffffffc0201bcc:	9381                	srli	a5,a5,0x20
ffffffffc0201bce:	00a7ee63          	bltu	a5,a0,ffffffffc0201bea <default_alloc_pages+0x32>
ffffffffc0201bd2:	87ae                	mv	a5,a1
ffffffffc0201bd4:	a801                	j	ffffffffc0201be4 <default_alloc_pages+0x2c>
ffffffffc0201bd6:	ff87a683          	lw	a3,-8(a5)
ffffffffc0201bda:	02069613          	slli	a2,a3,0x20
ffffffffc0201bde:	9201                	srli	a2,a2,0x20
ffffffffc0201be0:	00e67763          	bgeu	a2,a4,ffffffffc0201bee <default_alloc_pages+0x36>
ffffffffc0201be4:	679c                	ld	a5,8(a5)
ffffffffc0201be6:	feb798e3          	bne	a5,a1,ffffffffc0201bd6 <default_alloc_pages+0x1e>
ffffffffc0201bea:	4501                	li	a0,0
ffffffffc0201bec:	8082                	ret
ffffffffc0201bee:	0007b883          	ld	a7,0(a5)
ffffffffc0201bf2:	0087b303          	ld	t1,8(a5)
ffffffffc0201bf6:	fe878513          	addi	a0,a5,-24
ffffffffc0201bfa:	00070e1b          	sext.w	t3,a4
ffffffffc0201bfe:	0068b423          	sd	t1,8(a7) # 10000008 <_binary_bin_sfs_img_size+0xff8ad08>
ffffffffc0201c02:	01133023          	sd	a7,0(t1)
ffffffffc0201c06:	02c77863          	bgeu	a4,a2,ffffffffc0201c36 <default_alloc_pages+0x7e>
ffffffffc0201c0a:	071a                	slli	a4,a4,0x6
ffffffffc0201c0c:	972a                	add	a4,a4,a0
ffffffffc0201c0e:	41c686bb          	subw	a3,a3,t3
ffffffffc0201c12:	cb14                	sw	a3,16(a4)
ffffffffc0201c14:	00870613          	addi	a2,a4,8
ffffffffc0201c18:	4689                	li	a3,2
ffffffffc0201c1a:	40d6302f          	amoor.d	zero,a3,(a2)
ffffffffc0201c1e:	0088b683          	ld	a3,8(a7)
ffffffffc0201c22:	01870613          	addi	a2,a4,24
ffffffffc0201c26:	0105a803          	lw	a6,16(a1)
ffffffffc0201c2a:	e290                	sd	a2,0(a3)
ffffffffc0201c2c:	00c8b423          	sd	a2,8(a7)
ffffffffc0201c30:	f314                	sd	a3,32(a4)
ffffffffc0201c32:	01173c23          	sd	a7,24(a4)
ffffffffc0201c36:	41c8083b          	subw	a6,a6,t3
ffffffffc0201c3a:	0105a823          	sw	a6,16(a1)
ffffffffc0201c3e:	5775                	li	a4,-3
ffffffffc0201c40:	17c1                	addi	a5,a5,-16
ffffffffc0201c42:	60e7b02f          	amoand.d	zero,a4,(a5)
ffffffffc0201c46:	8082                	ret
ffffffffc0201c48:	1141                	addi	sp,sp,-16
ffffffffc0201c4a:	0000a697          	auipc	a3,0xa
ffffffffc0201c4e:	7d668693          	addi	a3,a3,2006 # ffffffffc020c420 <commands+0xca0>
ffffffffc0201c52:	0000a617          	auipc	a2,0xa
ffffffffc0201c56:	d3e60613          	addi	a2,a2,-706 # ffffffffc020b990 <commands+0x210>
ffffffffc0201c5a:	06100593          	li	a1,97
ffffffffc0201c5e:	0000a517          	auipc	a0,0xa
ffffffffc0201c62:	48250513          	addi	a0,a0,1154 # ffffffffc020c0e0 <commands+0x960>
ffffffffc0201c66:	e406                	sd	ra,8(sp)
ffffffffc0201c68:	837fe0ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc0201c6c <default_init_memmap>:
ffffffffc0201c6c:	1141                	addi	sp,sp,-16
ffffffffc0201c6e:	e406                	sd	ra,8(sp)
ffffffffc0201c70:	c5f1                	beqz	a1,ffffffffc0201d3c <default_init_memmap+0xd0>
ffffffffc0201c72:	00659693          	slli	a3,a1,0x6
ffffffffc0201c76:	96aa                	add	a3,a3,a0
ffffffffc0201c78:	87aa                	mv	a5,a0
ffffffffc0201c7a:	00d50f63          	beq	a0,a3,ffffffffc0201c98 <default_init_memmap+0x2c>
ffffffffc0201c7e:	6798                	ld	a4,8(a5)
ffffffffc0201c80:	8b05                	andi	a4,a4,1
ffffffffc0201c82:	cf49                	beqz	a4,ffffffffc0201d1c <default_init_memmap+0xb0>
ffffffffc0201c84:	0007a823          	sw	zero,16(a5)
ffffffffc0201c88:	0007b423          	sd	zero,8(a5)
ffffffffc0201c8c:	0007a023          	sw	zero,0(a5)
ffffffffc0201c90:	04078793          	addi	a5,a5,64
ffffffffc0201c94:	fed795e3          	bne	a5,a3,ffffffffc0201c7e <default_init_memmap+0x12>
ffffffffc0201c98:	2581                	sext.w	a1,a1
ffffffffc0201c9a:	c90c                	sw	a1,16(a0)
ffffffffc0201c9c:	4789                	li	a5,2
ffffffffc0201c9e:	00850713          	addi	a4,a0,8
ffffffffc0201ca2:	40f7302f          	amoor.d	zero,a5,(a4)
ffffffffc0201ca6:	00090697          	auipc	a3,0x90
ffffffffc0201caa:	b0268693          	addi	a3,a3,-1278 # ffffffffc02917a8 <free_area>
ffffffffc0201cae:	4a98                	lw	a4,16(a3)
ffffffffc0201cb0:	669c                	ld	a5,8(a3)
ffffffffc0201cb2:	01850613          	addi	a2,a0,24
ffffffffc0201cb6:	9db9                	addw	a1,a1,a4
ffffffffc0201cb8:	ca8c                	sw	a1,16(a3)
ffffffffc0201cba:	04d78a63          	beq	a5,a3,ffffffffc0201d0e <default_init_memmap+0xa2>
ffffffffc0201cbe:	fe878713          	addi	a4,a5,-24
ffffffffc0201cc2:	0006b803          	ld	a6,0(a3)
ffffffffc0201cc6:	4581                	li	a1,0
ffffffffc0201cc8:	00e56a63          	bltu	a0,a4,ffffffffc0201cdc <default_init_memmap+0x70>
ffffffffc0201ccc:	6798                	ld	a4,8(a5)
ffffffffc0201cce:	02d70263          	beq	a4,a3,ffffffffc0201cf2 <default_init_memmap+0x86>
ffffffffc0201cd2:	87ba                	mv	a5,a4
ffffffffc0201cd4:	fe878713          	addi	a4,a5,-24
ffffffffc0201cd8:	fee57ae3          	bgeu	a0,a4,ffffffffc0201ccc <default_init_memmap+0x60>
ffffffffc0201cdc:	c199                	beqz	a1,ffffffffc0201ce2 <default_init_memmap+0x76>
ffffffffc0201cde:	0106b023          	sd	a6,0(a3)
ffffffffc0201ce2:	6398                	ld	a4,0(a5)
ffffffffc0201ce4:	60a2                	ld	ra,8(sp)
ffffffffc0201ce6:	e390                	sd	a2,0(a5)
ffffffffc0201ce8:	e710                	sd	a2,8(a4)
ffffffffc0201cea:	f11c                	sd	a5,32(a0)
ffffffffc0201cec:	ed18                	sd	a4,24(a0)
ffffffffc0201cee:	0141                	addi	sp,sp,16
ffffffffc0201cf0:	8082                	ret
ffffffffc0201cf2:	e790                	sd	a2,8(a5)
ffffffffc0201cf4:	f114                	sd	a3,32(a0)
ffffffffc0201cf6:	6798                	ld	a4,8(a5)
ffffffffc0201cf8:	ed1c                	sd	a5,24(a0)
ffffffffc0201cfa:	00d70663          	beq	a4,a3,ffffffffc0201d06 <default_init_memmap+0x9a>
ffffffffc0201cfe:	8832                	mv	a6,a2
ffffffffc0201d00:	4585                	li	a1,1
ffffffffc0201d02:	87ba                	mv	a5,a4
ffffffffc0201d04:	bfc1                	j	ffffffffc0201cd4 <default_init_memmap+0x68>
ffffffffc0201d06:	60a2                	ld	ra,8(sp)
ffffffffc0201d08:	e290                	sd	a2,0(a3)
ffffffffc0201d0a:	0141                	addi	sp,sp,16
ffffffffc0201d0c:	8082                	ret
ffffffffc0201d0e:	60a2                	ld	ra,8(sp)
ffffffffc0201d10:	e390                	sd	a2,0(a5)
ffffffffc0201d12:	e790                	sd	a2,8(a5)
ffffffffc0201d14:	f11c                	sd	a5,32(a0)
ffffffffc0201d16:	ed1c                	sd	a5,24(a0)
ffffffffc0201d18:	0141                	addi	sp,sp,16
ffffffffc0201d1a:	8082                	ret
ffffffffc0201d1c:	0000a697          	auipc	a3,0xa
ffffffffc0201d20:	73468693          	addi	a3,a3,1844 # ffffffffc020c450 <commands+0xcd0>
ffffffffc0201d24:	0000a617          	auipc	a2,0xa
ffffffffc0201d28:	c6c60613          	addi	a2,a2,-916 # ffffffffc020b990 <commands+0x210>
ffffffffc0201d2c:	04800593          	li	a1,72
ffffffffc0201d30:	0000a517          	auipc	a0,0xa
ffffffffc0201d34:	3b050513          	addi	a0,a0,944 # ffffffffc020c0e0 <commands+0x960>
ffffffffc0201d38:	f66fe0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0201d3c:	0000a697          	auipc	a3,0xa
ffffffffc0201d40:	6e468693          	addi	a3,a3,1764 # ffffffffc020c420 <commands+0xca0>
ffffffffc0201d44:	0000a617          	auipc	a2,0xa
ffffffffc0201d48:	c4c60613          	addi	a2,a2,-948 # ffffffffc020b990 <commands+0x210>
ffffffffc0201d4c:	04500593          	li	a1,69
ffffffffc0201d50:	0000a517          	auipc	a0,0xa
ffffffffc0201d54:	39050513          	addi	a0,a0,912 # ffffffffc020c0e0 <commands+0x960>
ffffffffc0201d58:	f46fe0ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc0201d5c <slob_free>:
ffffffffc0201d5c:	c94d                	beqz	a0,ffffffffc0201e0e <slob_free+0xb2>
ffffffffc0201d5e:	1141                	addi	sp,sp,-16
ffffffffc0201d60:	e022                	sd	s0,0(sp)
ffffffffc0201d62:	e406                	sd	ra,8(sp)
ffffffffc0201d64:	842a                	mv	s0,a0
ffffffffc0201d66:	e9c1                	bnez	a1,ffffffffc0201df6 <slob_free+0x9a>
ffffffffc0201d68:	100027f3          	csrr	a5,sstatus
ffffffffc0201d6c:	8b89                	andi	a5,a5,2
ffffffffc0201d6e:	4501                	li	a0,0
ffffffffc0201d70:	ebd9                	bnez	a5,ffffffffc0201e06 <slob_free+0xaa>
ffffffffc0201d72:	0008f617          	auipc	a2,0x8f
ffffffffc0201d76:	2de60613          	addi	a2,a2,734 # ffffffffc0291050 <slobfree>
ffffffffc0201d7a:	621c                	ld	a5,0(a2)
ffffffffc0201d7c:	873e                	mv	a4,a5
ffffffffc0201d7e:	679c                	ld	a5,8(a5)
ffffffffc0201d80:	02877a63          	bgeu	a4,s0,ffffffffc0201db4 <slob_free+0x58>
ffffffffc0201d84:	00f46463          	bltu	s0,a5,ffffffffc0201d8c <slob_free+0x30>
ffffffffc0201d88:	fef76ae3          	bltu	a4,a5,ffffffffc0201d7c <slob_free+0x20>
ffffffffc0201d8c:	400c                	lw	a1,0(s0)
ffffffffc0201d8e:	00459693          	slli	a3,a1,0x4
ffffffffc0201d92:	96a2                	add	a3,a3,s0
ffffffffc0201d94:	02d78a63          	beq	a5,a3,ffffffffc0201dc8 <slob_free+0x6c>
ffffffffc0201d98:	4314                	lw	a3,0(a4)
ffffffffc0201d9a:	e41c                	sd	a5,8(s0)
ffffffffc0201d9c:	00469793          	slli	a5,a3,0x4
ffffffffc0201da0:	97ba                	add	a5,a5,a4
ffffffffc0201da2:	02f40e63          	beq	s0,a5,ffffffffc0201dde <slob_free+0x82>
ffffffffc0201da6:	e700                	sd	s0,8(a4)
ffffffffc0201da8:	e218                	sd	a4,0(a2)
ffffffffc0201daa:	e129                	bnez	a0,ffffffffc0201dec <slob_free+0x90>
ffffffffc0201dac:	60a2                	ld	ra,8(sp)
ffffffffc0201dae:	6402                	ld	s0,0(sp)
ffffffffc0201db0:	0141                	addi	sp,sp,16
ffffffffc0201db2:	8082                	ret
ffffffffc0201db4:	fcf764e3          	bltu	a4,a5,ffffffffc0201d7c <slob_free+0x20>
ffffffffc0201db8:	fcf472e3          	bgeu	s0,a5,ffffffffc0201d7c <slob_free+0x20>
ffffffffc0201dbc:	400c                	lw	a1,0(s0)
ffffffffc0201dbe:	00459693          	slli	a3,a1,0x4
ffffffffc0201dc2:	96a2                	add	a3,a3,s0
ffffffffc0201dc4:	fcd79ae3          	bne	a5,a3,ffffffffc0201d98 <slob_free+0x3c>
ffffffffc0201dc8:	4394                	lw	a3,0(a5)
ffffffffc0201dca:	679c                	ld	a5,8(a5)
ffffffffc0201dcc:	9db5                	addw	a1,a1,a3
ffffffffc0201dce:	c00c                	sw	a1,0(s0)
ffffffffc0201dd0:	4314                	lw	a3,0(a4)
ffffffffc0201dd2:	e41c                	sd	a5,8(s0)
ffffffffc0201dd4:	00469793          	slli	a5,a3,0x4
ffffffffc0201dd8:	97ba                	add	a5,a5,a4
ffffffffc0201dda:	fcf416e3          	bne	s0,a5,ffffffffc0201da6 <slob_free+0x4a>
ffffffffc0201dde:	401c                	lw	a5,0(s0)
ffffffffc0201de0:	640c                	ld	a1,8(s0)
ffffffffc0201de2:	e218                	sd	a4,0(a2)
ffffffffc0201de4:	9ebd                	addw	a3,a3,a5
ffffffffc0201de6:	c314                	sw	a3,0(a4)
ffffffffc0201de8:	e70c                	sd	a1,8(a4)
ffffffffc0201dea:	d169                	beqz	a0,ffffffffc0201dac <slob_free+0x50>
ffffffffc0201dec:	6402                	ld	s0,0(sp)
ffffffffc0201dee:	60a2                	ld	ra,8(sp)
ffffffffc0201df0:	0141                	addi	sp,sp,16
ffffffffc0201df2:	e7bfe06f          	j	ffffffffc0200c6c <intr_enable>
ffffffffc0201df6:	25bd                	addiw	a1,a1,15
ffffffffc0201df8:	8191                	srli	a1,a1,0x4
ffffffffc0201dfa:	c10c                	sw	a1,0(a0)
ffffffffc0201dfc:	100027f3          	csrr	a5,sstatus
ffffffffc0201e00:	8b89                	andi	a5,a5,2
ffffffffc0201e02:	4501                	li	a0,0
ffffffffc0201e04:	d7bd                	beqz	a5,ffffffffc0201d72 <slob_free+0x16>
ffffffffc0201e06:	e6dfe0ef          	jal	ra,ffffffffc0200c72 <intr_disable>
ffffffffc0201e0a:	4505                	li	a0,1
ffffffffc0201e0c:	b79d                	j	ffffffffc0201d72 <slob_free+0x16>
ffffffffc0201e0e:	8082                	ret

ffffffffc0201e10 <__slob_get_free_pages.constprop.0>:
ffffffffc0201e10:	4785                	li	a5,1
ffffffffc0201e12:	1141                	addi	sp,sp,-16
ffffffffc0201e14:	00a7953b          	sllw	a0,a5,a0
ffffffffc0201e18:	e406                	sd	ra,8(sp)
ffffffffc0201e1a:	352000ef          	jal	ra,ffffffffc020216c <alloc_pages>
ffffffffc0201e1e:	c91d                	beqz	a0,ffffffffc0201e54 <__slob_get_free_pages.constprop.0+0x44>
ffffffffc0201e20:	00095697          	auipc	a3,0x95
ffffffffc0201e24:	a886b683          	ld	a3,-1400(a3) # ffffffffc02968a8 <pages>
ffffffffc0201e28:	8d15                	sub	a0,a0,a3
ffffffffc0201e2a:	8519                	srai	a0,a0,0x6
ffffffffc0201e2c:	0000e697          	auipc	a3,0xe
ffffffffc0201e30:	9646b683          	ld	a3,-1692(a3) # ffffffffc020f790 <nbase>
ffffffffc0201e34:	9536                	add	a0,a0,a3
ffffffffc0201e36:	00c51793          	slli	a5,a0,0xc
ffffffffc0201e3a:	83b1                	srli	a5,a5,0xc
ffffffffc0201e3c:	00095717          	auipc	a4,0x95
ffffffffc0201e40:	a6473703          	ld	a4,-1436(a4) # ffffffffc02968a0 <npage>
ffffffffc0201e44:	0532                	slli	a0,a0,0xc
ffffffffc0201e46:	00e7fa63          	bgeu	a5,a4,ffffffffc0201e5a <__slob_get_free_pages.constprop.0+0x4a>
ffffffffc0201e4a:	00095697          	auipc	a3,0x95
ffffffffc0201e4e:	a6e6b683          	ld	a3,-1426(a3) # ffffffffc02968b8 <va_pa_offset>
ffffffffc0201e52:	9536                	add	a0,a0,a3
ffffffffc0201e54:	60a2                	ld	ra,8(sp)
ffffffffc0201e56:	0141                	addi	sp,sp,16
ffffffffc0201e58:	8082                	ret
ffffffffc0201e5a:	86aa                	mv	a3,a0
ffffffffc0201e5c:	0000a617          	auipc	a2,0xa
ffffffffc0201e60:	65460613          	addi	a2,a2,1620 # ffffffffc020c4b0 <default_pmm_manager+0x38>
ffffffffc0201e64:	07100593          	li	a1,113
ffffffffc0201e68:	0000a517          	auipc	a0,0xa
ffffffffc0201e6c:	67050513          	addi	a0,a0,1648 # ffffffffc020c4d8 <default_pmm_manager+0x60>
ffffffffc0201e70:	e2efe0ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc0201e74 <slob_alloc.constprop.0>:
ffffffffc0201e74:	1101                	addi	sp,sp,-32
ffffffffc0201e76:	ec06                	sd	ra,24(sp)
ffffffffc0201e78:	e822                	sd	s0,16(sp)
ffffffffc0201e7a:	e426                	sd	s1,8(sp)
ffffffffc0201e7c:	e04a                	sd	s2,0(sp)
ffffffffc0201e7e:	01050713          	addi	a4,a0,16
ffffffffc0201e82:	6785                	lui	a5,0x1
ffffffffc0201e84:	0cf77363          	bgeu	a4,a5,ffffffffc0201f4a <slob_alloc.constprop.0+0xd6>
ffffffffc0201e88:	00f50493          	addi	s1,a0,15
ffffffffc0201e8c:	8091                	srli	s1,s1,0x4
ffffffffc0201e8e:	2481                	sext.w	s1,s1
ffffffffc0201e90:	10002673          	csrr	a2,sstatus
ffffffffc0201e94:	8a09                	andi	a2,a2,2
ffffffffc0201e96:	e25d                	bnez	a2,ffffffffc0201f3c <slob_alloc.constprop.0+0xc8>
ffffffffc0201e98:	0008f917          	auipc	s2,0x8f
ffffffffc0201e9c:	1b890913          	addi	s2,s2,440 # ffffffffc0291050 <slobfree>
ffffffffc0201ea0:	00093683          	ld	a3,0(s2)
ffffffffc0201ea4:	669c                	ld	a5,8(a3)
ffffffffc0201ea6:	4398                	lw	a4,0(a5)
ffffffffc0201ea8:	08975e63          	bge	a4,s1,ffffffffc0201f44 <slob_alloc.constprop.0+0xd0>
ffffffffc0201eac:	00f68b63          	beq	a3,a5,ffffffffc0201ec2 <slob_alloc.constprop.0+0x4e>
ffffffffc0201eb0:	6780                	ld	s0,8(a5)
ffffffffc0201eb2:	4018                	lw	a4,0(s0)
ffffffffc0201eb4:	02975a63          	bge	a4,s1,ffffffffc0201ee8 <slob_alloc.constprop.0+0x74>
ffffffffc0201eb8:	00093683          	ld	a3,0(s2)
ffffffffc0201ebc:	87a2                	mv	a5,s0
ffffffffc0201ebe:	fef699e3          	bne	a3,a5,ffffffffc0201eb0 <slob_alloc.constprop.0+0x3c>
ffffffffc0201ec2:	ee31                	bnez	a2,ffffffffc0201f1e <slob_alloc.constprop.0+0xaa>
ffffffffc0201ec4:	4501                	li	a0,0
ffffffffc0201ec6:	f4bff0ef          	jal	ra,ffffffffc0201e10 <__slob_get_free_pages.constprop.0>
ffffffffc0201eca:	842a                	mv	s0,a0
ffffffffc0201ecc:	cd05                	beqz	a0,ffffffffc0201f04 <slob_alloc.constprop.0+0x90>
ffffffffc0201ece:	6585                	lui	a1,0x1
ffffffffc0201ed0:	e8dff0ef          	jal	ra,ffffffffc0201d5c <slob_free>
ffffffffc0201ed4:	10002673          	csrr	a2,sstatus
ffffffffc0201ed8:	8a09                	andi	a2,a2,2
ffffffffc0201eda:	ee05                	bnez	a2,ffffffffc0201f12 <slob_alloc.constprop.0+0x9e>
ffffffffc0201edc:	00093783          	ld	a5,0(s2)
ffffffffc0201ee0:	6780                	ld	s0,8(a5)
ffffffffc0201ee2:	4018                	lw	a4,0(s0)
ffffffffc0201ee4:	fc974ae3          	blt	a4,s1,ffffffffc0201eb8 <slob_alloc.constprop.0+0x44>
ffffffffc0201ee8:	04e48763          	beq	s1,a4,ffffffffc0201f36 <slob_alloc.constprop.0+0xc2>
ffffffffc0201eec:	00449693          	slli	a3,s1,0x4
ffffffffc0201ef0:	96a2                	add	a3,a3,s0
ffffffffc0201ef2:	e794                	sd	a3,8(a5)
ffffffffc0201ef4:	640c                	ld	a1,8(s0)
ffffffffc0201ef6:	9f05                	subw	a4,a4,s1
ffffffffc0201ef8:	c298                	sw	a4,0(a3)
ffffffffc0201efa:	e68c                	sd	a1,8(a3)
ffffffffc0201efc:	c004                	sw	s1,0(s0)
ffffffffc0201efe:	00f93023          	sd	a5,0(s2)
ffffffffc0201f02:	e20d                	bnez	a2,ffffffffc0201f24 <slob_alloc.constprop.0+0xb0>
ffffffffc0201f04:	60e2                	ld	ra,24(sp)
ffffffffc0201f06:	8522                	mv	a0,s0
ffffffffc0201f08:	6442                	ld	s0,16(sp)
ffffffffc0201f0a:	64a2                	ld	s1,8(sp)
ffffffffc0201f0c:	6902                	ld	s2,0(sp)
ffffffffc0201f0e:	6105                	addi	sp,sp,32
ffffffffc0201f10:	8082                	ret
ffffffffc0201f12:	d61fe0ef          	jal	ra,ffffffffc0200c72 <intr_disable>
ffffffffc0201f16:	00093783          	ld	a5,0(s2)
ffffffffc0201f1a:	4605                	li	a2,1
ffffffffc0201f1c:	b7d1                	j	ffffffffc0201ee0 <slob_alloc.constprop.0+0x6c>
ffffffffc0201f1e:	d4ffe0ef          	jal	ra,ffffffffc0200c6c <intr_enable>
ffffffffc0201f22:	b74d                	j	ffffffffc0201ec4 <slob_alloc.constprop.0+0x50>
ffffffffc0201f24:	d49fe0ef          	jal	ra,ffffffffc0200c6c <intr_enable>
ffffffffc0201f28:	60e2                	ld	ra,24(sp)
ffffffffc0201f2a:	8522                	mv	a0,s0
ffffffffc0201f2c:	6442                	ld	s0,16(sp)
ffffffffc0201f2e:	64a2                	ld	s1,8(sp)
ffffffffc0201f30:	6902                	ld	s2,0(sp)
ffffffffc0201f32:	6105                	addi	sp,sp,32
ffffffffc0201f34:	8082                	ret
ffffffffc0201f36:	6418                	ld	a4,8(s0)
ffffffffc0201f38:	e798                	sd	a4,8(a5)
ffffffffc0201f3a:	b7d1                	j	ffffffffc0201efe <slob_alloc.constprop.0+0x8a>
ffffffffc0201f3c:	d37fe0ef          	jal	ra,ffffffffc0200c72 <intr_disable>
ffffffffc0201f40:	4605                	li	a2,1
ffffffffc0201f42:	bf99                	j	ffffffffc0201e98 <slob_alloc.constprop.0+0x24>
ffffffffc0201f44:	843e                	mv	s0,a5
ffffffffc0201f46:	87b6                	mv	a5,a3
ffffffffc0201f48:	b745                	j	ffffffffc0201ee8 <slob_alloc.constprop.0+0x74>
ffffffffc0201f4a:	0000a697          	auipc	a3,0xa
ffffffffc0201f4e:	59e68693          	addi	a3,a3,1438 # ffffffffc020c4e8 <default_pmm_manager+0x70>
ffffffffc0201f52:	0000a617          	auipc	a2,0xa
ffffffffc0201f56:	a3e60613          	addi	a2,a2,-1474 # ffffffffc020b990 <commands+0x210>
ffffffffc0201f5a:	06300593          	li	a1,99
ffffffffc0201f5e:	0000a517          	auipc	a0,0xa
ffffffffc0201f62:	5aa50513          	addi	a0,a0,1450 # ffffffffc020c508 <default_pmm_manager+0x90>
ffffffffc0201f66:	d38fe0ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc0201f6a <kmalloc_init>:
ffffffffc0201f6a:	1141                	addi	sp,sp,-16
ffffffffc0201f6c:	0000a517          	auipc	a0,0xa
ffffffffc0201f70:	5b450513          	addi	a0,a0,1460 # ffffffffc020c520 <default_pmm_manager+0xa8>
ffffffffc0201f74:	e406                	sd	ra,8(sp)
ffffffffc0201f76:	a30fe0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc0201f7a:	60a2                	ld	ra,8(sp)
ffffffffc0201f7c:	0000a517          	auipc	a0,0xa
ffffffffc0201f80:	5bc50513          	addi	a0,a0,1468 # ffffffffc020c538 <default_pmm_manager+0xc0>
ffffffffc0201f84:	0141                	addi	sp,sp,16
ffffffffc0201f86:	a20fe06f          	j	ffffffffc02001a6 <cprintf>

ffffffffc0201f8a <kallocated>:
ffffffffc0201f8a:	4501                	li	a0,0
ffffffffc0201f8c:	8082                	ret

ffffffffc0201f8e <kmalloc>:
ffffffffc0201f8e:	1101                	addi	sp,sp,-32
ffffffffc0201f90:	e04a                	sd	s2,0(sp)
ffffffffc0201f92:	6905                	lui	s2,0x1
ffffffffc0201f94:	e822                	sd	s0,16(sp)
ffffffffc0201f96:	ec06                	sd	ra,24(sp)
ffffffffc0201f98:	e426                	sd	s1,8(sp)
ffffffffc0201f9a:	fef90793          	addi	a5,s2,-17 # fef <_binary_bin_swap_img_size-0x6d11>
ffffffffc0201f9e:	842a                	mv	s0,a0
ffffffffc0201fa0:	04a7f963          	bgeu	a5,a0,ffffffffc0201ff2 <kmalloc+0x64>
ffffffffc0201fa4:	4561                	li	a0,24
ffffffffc0201fa6:	ecfff0ef          	jal	ra,ffffffffc0201e74 <slob_alloc.constprop.0>
ffffffffc0201faa:	84aa                	mv	s1,a0
ffffffffc0201fac:	c929                	beqz	a0,ffffffffc0201ffe <kmalloc+0x70>
ffffffffc0201fae:	0004079b          	sext.w	a5,s0
ffffffffc0201fb2:	4501                	li	a0,0
ffffffffc0201fb4:	00f95763          	bge	s2,a5,ffffffffc0201fc2 <kmalloc+0x34>
ffffffffc0201fb8:	6705                	lui	a4,0x1
ffffffffc0201fba:	8785                	srai	a5,a5,0x1
ffffffffc0201fbc:	2505                	addiw	a0,a0,1
ffffffffc0201fbe:	fef74ee3          	blt	a4,a5,ffffffffc0201fba <kmalloc+0x2c>
ffffffffc0201fc2:	c088                	sw	a0,0(s1)
ffffffffc0201fc4:	e4dff0ef          	jal	ra,ffffffffc0201e10 <__slob_get_free_pages.constprop.0>
ffffffffc0201fc8:	e488                	sd	a0,8(s1)
ffffffffc0201fca:	842a                	mv	s0,a0
ffffffffc0201fcc:	c525                	beqz	a0,ffffffffc0202034 <kmalloc+0xa6>
ffffffffc0201fce:	100027f3          	csrr	a5,sstatus
ffffffffc0201fd2:	8b89                	andi	a5,a5,2
ffffffffc0201fd4:	ef8d                	bnez	a5,ffffffffc020200e <kmalloc+0x80>
ffffffffc0201fd6:	00095797          	auipc	a5,0x95
ffffffffc0201fda:	8b278793          	addi	a5,a5,-1870 # ffffffffc0296888 <bigblocks>
ffffffffc0201fde:	6398                	ld	a4,0(a5)
ffffffffc0201fe0:	e384                	sd	s1,0(a5)
ffffffffc0201fe2:	e898                	sd	a4,16(s1)
ffffffffc0201fe4:	60e2                	ld	ra,24(sp)
ffffffffc0201fe6:	8522                	mv	a0,s0
ffffffffc0201fe8:	6442                	ld	s0,16(sp)
ffffffffc0201fea:	64a2                	ld	s1,8(sp)
ffffffffc0201fec:	6902                	ld	s2,0(sp)
ffffffffc0201fee:	6105                	addi	sp,sp,32
ffffffffc0201ff0:	8082                	ret
ffffffffc0201ff2:	0541                	addi	a0,a0,16
ffffffffc0201ff4:	e81ff0ef          	jal	ra,ffffffffc0201e74 <slob_alloc.constprop.0>
ffffffffc0201ff8:	01050413          	addi	s0,a0,16
ffffffffc0201ffc:	f565                	bnez	a0,ffffffffc0201fe4 <kmalloc+0x56>
ffffffffc0201ffe:	4401                	li	s0,0
ffffffffc0202000:	60e2                	ld	ra,24(sp)
ffffffffc0202002:	8522                	mv	a0,s0
ffffffffc0202004:	6442                	ld	s0,16(sp)
ffffffffc0202006:	64a2                	ld	s1,8(sp)
ffffffffc0202008:	6902                	ld	s2,0(sp)
ffffffffc020200a:	6105                	addi	sp,sp,32
ffffffffc020200c:	8082                	ret
ffffffffc020200e:	c65fe0ef          	jal	ra,ffffffffc0200c72 <intr_disable>
ffffffffc0202012:	00095797          	auipc	a5,0x95
ffffffffc0202016:	87678793          	addi	a5,a5,-1930 # ffffffffc0296888 <bigblocks>
ffffffffc020201a:	6398                	ld	a4,0(a5)
ffffffffc020201c:	e384                	sd	s1,0(a5)
ffffffffc020201e:	e898                	sd	a4,16(s1)
ffffffffc0202020:	c4dfe0ef          	jal	ra,ffffffffc0200c6c <intr_enable>
ffffffffc0202024:	6480                	ld	s0,8(s1)
ffffffffc0202026:	60e2                	ld	ra,24(sp)
ffffffffc0202028:	64a2                	ld	s1,8(sp)
ffffffffc020202a:	8522                	mv	a0,s0
ffffffffc020202c:	6442                	ld	s0,16(sp)
ffffffffc020202e:	6902                	ld	s2,0(sp)
ffffffffc0202030:	6105                	addi	sp,sp,32
ffffffffc0202032:	8082                	ret
ffffffffc0202034:	45e1                	li	a1,24
ffffffffc0202036:	8526                	mv	a0,s1
ffffffffc0202038:	d25ff0ef          	jal	ra,ffffffffc0201d5c <slob_free>
ffffffffc020203c:	b765                	j	ffffffffc0201fe4 <kmalloc+0x56>

ffffffffc020203e <kfree>:
ffffffffc020203e:	c169                	beqz	a0,ffffffffc0202100 <kfree+0xc2>
ffffffffc0202040:	1101                	addi	sp,sp,-32
ffffffffc0202042:	e822                	sd	s0,16(sp)
ffffffffc0202044:	ec06                	sd	ra,24(sp)
ffffffffc0202046:	e426                	sd	s1,8(sp)
ffffffffc0202048:	03451793          	slli	a5,a0,0x34
ffffffffc020204c:	842a                	mv	s0,a0
ffffffffc020204e:	e3d9                	bnez	a5,ffffffffc02020d4 <kfree+0x96>
ffffffffc0202050:	100027f3          	csrr	a5,sstatus
ffffffffc0202054:	8b89                	andi	a5,a5,2
ffffffffc0202056:	e7d9                	bnez	a5,ffffffffc02020e4 <kfree+0xa6>
ffffffffc0202058:	00095797          	auipc	a5,0x95
ffffffffc020205c:	8307b783          	ld	a5,-2000(a5) # ffffffffc0296888 <bigblocks>
ffffffffc0202060:	4601                	li	a2,0
ffffffffc0202062:	cbad                	beqz	a5,ffffffffc02020d4 <kfree+0x96>
ffffffffc0202064:	00095697          	auipc	a3,0x95
ffffffffc0202068:	82468693          	addi	a3,a3,-2012 # ffffffffc0296888 <bigblocks>
ffffffffc020206c:	a021                	j	ffffffffc0202074 <kfree+0x36>
ffffffffc020206e:	01048693          	addi	a3,s1,16
ffffffffc0202072:	c3a5                	beqz	a5,ffffffffc02020d2 <kfree+0x94>
ffffffffc0202074:	6798                	ld	a4,8(a5)
ffffffffc0202076:	84be                	mv	s1,a5
ffffffffc0202078:	6b9c                	ld	a5,16(a5)
ffffffffc020207a:	fe871ae3          	bne	a4,s0,ffffffffc020206e <kfree+0x30>
ffffffffc020207e:	e29c                	sd	a5,0(a3)
ffffffffc0202080:	ee2d                	bnez	a2,ffffffffc02020fa <kfree+0xbc>
ffffffffc0202082:	c02007b7          	lui	a5,0xc0200
ffffffffc0202086:	4098                	lw	a4,0(s1)
ffffffffc0202088:	08f46963          	bltu	s0,a5,ffffffffc020211a <kfree+0xdc>
ffffffffc020208c:	00095697          	auipc	a3,0x95
ffffffffc0202090:	82c6b683          	ld	a3,-2004(a3) # ffffffffc02968b8 <va_pa_offset>
ffffffffc0202094:	8c15                	sub	s0,s0,a3
ffffffffc0202096:	8031                	srli	s0,s0,0xc
ffffffffc0202098:	00095797          	auipc	a5,0x95
ffffffffc020209c:	8087b783          	ld	a5,-2040(a5) # ffffffffc02968a0 <npage>
ffffffffc02020a0:	06f47163          	bgeu	s0,a5,ffffffffc0202102 <kfree+0xc4>
ffffffffc02020a4:	0000d517          	auipc	a0,0xd
ffffffffc02020a8:	6ec53503          	ld	a0,1772(a0) # ffffffffc020f790 <nbase>
ffffffffc02020ac:	8c09                	sub	s0,s0,a0
ffffffffc02020ae:	041a                	slli	s0,s0,0x6
ffffffffc02020b0:	00094517          	auipc	a0,0x94
ffffffffc02020b4:	7f853503          	ld	a0,2040(a0) # ffffffffc02968a8 <pages>
ffffffffc02020b8:	4585                	li	a1,1
ffffffffc02020ba:	9522                	add	a0,a0,s0
ffffffffc02020bc:	00e595bb          	sllw	a1,a1,a4
ffffffffc02020c0:	0ea000ef          	jal	ra,ffffffffc02021aa <free_pages>
ffffffffc02020c4:	6442                	ld	s0,16(sp)
ffffffffc02020c6:	60e2                	ld	ra,24(sp)
ffffffffc02020c8:	8526                	mv	a0,s1
ffffffffc02020ca:	64a2                	ld	s1,8(sp)
ffffffffc02020cc:	45e1                	li	a1,24
ffffffffc02020ce:	6105                	addi	sp,sp,32
ffffffffc02020d0:	b171                	j	ffffffffc0201d5c <slob_free>
ffffffffc02020d2:	e20d                	bnez	a2,ffffffffc02020f4 <kfree+0xb6>
ffffffffc02020d4:	ff040513          	addi	a0,s0,-16
ffffffffc02020d8:	6442                	ld	s0,16(sp)
ffffffffc02020da:	60e2                	ld	ra,24(sp)
ffffffffc02020dc:	64a2                	ld	s1,8(sp)
ffffffffc02020de:	4581                	li	a1,0
ffffffffc02020e0:	6105                	addi	sp,sp,32
ffffffffc02020e2:	b9ad                	j	ffffffffc0201d5c <slob_free>
ffffffffc02020e4:	b8ffe0ef          	jal	ra,ffffffffc0200c72 <intr_disable>
ffffffffc02020e8:	00094797          	auipc	a5,0x94
ffffffffc02020ec:	7a07b783          	ld	a5,1952(a5) # ffffffffc0296888 <bigblocks>
ffffffffc02020f0:	4605                	li	a2,1
ffffffffc02020f2:	fbad                	bnez	a5,ffffffffc0202064 <kfree+0x26>
ffffffffc02020f4:	b79fe0ef          	jal	ra,ffffffffc0200c6c <intr_enable>
ffffffffc02020f8:	bff1                	j	ffffffffc02020d4 <kfree+0x96>
ffffffffc02020fa:	b73fe0ef          	jal	ra,ffffffffc0200c6c <intr_enable>
ffffffffc02020fe:	b751                	j	ffffffffc0202082 <kfree+0x44>
ffffffffc0202100:	8082                	ret
ffffffffc0202102:	0000a617          	auipc	a2,0xa
ffffffffc0202106:	47e60613          	addi	a2,a2,1150 # ffffffffc020c580 <default_pmm_manager+0x108>
ffffffffc020210a:	06900593          	li	a1,105
ffffffffc020210e:	0000a517          	auipc	a0,0xa
ffffffffc0202112:	3ca50513          	addi	a0,a0,970 # ffffffffc020c4d8 <default_pmm_manager+0x60>
ffffffffc0202116:	b88fe0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc020211a:	86a2                	mv	a3,s0
ffffffffc020211c:	0000a617          	auipc	a2,0xa
ffffffffc0202120:	43c60613          	addi	a2,a2,1084 # ffffffffc020c558 <default_pmm_manager+0xe0>
ffffffffc0202124:	07700593          	li	a1,119
ffffffffc0202128:	0000a517          	auipc	a0,0xa
ffffffffc020212c:	3b050513          	addi	a0,a0,944 # ffffffffc020c4d8 <default_pmm_manager+0x60>
ffffffffc0202130:	b6efe0ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc0202134 <pa2page.part.0>:
ffffffffc0202134:	1141                	addi	sp,sp,-16
ffffffffc0202136:	0000a617          	auipc	a2,0xa
ffffffffc020213a:	44a60613          	addi	a2,a2,1098 # ffffffffc020c580 <default_pmm_manager+0x108>
ffffffffc020213e:	06900593          	li	a1,105
ffffffffc0202142:	0000a517          	auipc	a0,0xa
ffffffffc0202146:	39650513          	addi	a0,a0,918 # ffffffffc020c4d8 <default_pmm_manager+0x60>
ffffffffc020214a:	e406                	sd	ra,8(sp)
ffffffffc020214c:	b52fe0ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc0202150 <pte2page.part.0>:
ffffffffc0202150:	1141                	addi	sp,sp,-16
ffffffffc0202152:	0000a617          	auipc	a2,0xa
ffffffffc0202156:	44e60613          	addi	a2,a2,1102 # ffffffffc020c5a0 <default_pmm_manager+0x128>
ffffffffc020215a:	07f00593          	li	a1,127
ffffffffc020215e:	0000a517          	auipc	a0,0xa
ffffffffc0202162:	37a50513          	addi	a0,a0,890 # ffffffffc020c4d8 <default_pmm_manager+0x60>
ffffffffc0202166:	e406                	sd	ra,8(sp)
ffffffffc0202168:	b36fe0ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc020216c <alloc_pages>:
ffffffffc020216c:	100027f3          	csrr	a5,sstatus
ffffffffc0202170:	8b89                	andi	a5,a5,2
ffffffffc0202172:	e799                	bnez	a5,ffffffffc0202180 <alloc_pages+0x14>
ffffffffc0202174:	00094797          	auipc	a5,0x94
ffffffffc0202178:	73c7b783          	ld	a5,1852(a5) # ffffffffc02968b0 <pmm_manager>
ffffffffc020217c:	6f9c                	ld	a5,24(a5)
ffffffffc020217e:	8782                	jr	a5
ffffffffc0202180:	1141                	addi	sp,sp,-16
ffffffffc0202182:	e406                	sd	ra,8(sp)
ffffffffc0202184:	e022                	sd	s0,0(sp)
ffffffffc0202186:	842a                	mv	s0,a0
ffffffffc0202188:	aebfe0ef          	jal	ra,ffffffffc0200c72 <intr_disable>
ffffffffc020218c:	00094797          	auipc	a5,0x94
ffffffffc0202190:	7247b783          	ld	a5,1828(a5) # ffffffffc02968b0 <pmm_manager>
ffffffffc0202194:	6f9c                	ld	a5,24(a5)
ffffffffc0202196:	8522                	mv	a0,s0
ffffffffc0202198:	9782                	jalr	a5
ffffffffc020219a:	842a                	mv	s0,a0
ffffffffc020219c:	ad1fe0ef          	jal	ra,ffffffffc0200c6c <intr_enable>
ffffffffc02021a0:	60a2                	ld	ra,8(sp)
ffffffffc02021a2:	8522                	mv	a0,s0
ffffffffc02021a4:	6402                	ld	s0,0(sp)
ffffffffc02021a6:	0141                	addi	sp,sp,16
ffffffffc02021a8:	8082                	ret

ffffffffc02021aa <free_pages>:
ffffffffc02021aa:	100027f3          	csrr	a5,sstatus
ffffffffc02021ae:	8b89                	andi	a5,a5,2
ffffffffc02021b0:	e799                	bnez	a5,ffffffffc02021be <free_pages+0x14>
ffffffffc02021b2:	00094797          	auipc	a5,0x94
ffffffffc02021b6:	6fe7b783          	ld	a5,1790(a5) # ffffffffc02968b0 <pmm_manager>
ffffffffc02021ba:	739c                	ld	a5,32(a5)
ffffffffc02021bc:	8782                	jr	a5
ffffffffc02021be:	1101                	addi	sp,sp,-32
ffffffffc02021c0:	ec06                	sd	ra,24(sp)
ffffffffc02021c2:	e822                	sd	s0,16(sp)
ffffffffc02021c4:	e426                	sd	s1,8(sp)
ffffffffc02021c6:	842a                	mv	s0,a0
ffffffffc02021c8:	84ae                	mv	s1,a1
ffffffffc02021ca:	aa9fe0ef          	jal	ra,ffffffffc0200c72 <intr_disable>
ffffffffc02021ce:	00094797          	auipc	a5,0x94
ffffffffc02021d2:	6e27b783          	ld	a5,1762(a5) # ffffffffc02968b0 <pmm_manager>
ffffffffc02021d6:	739c                	ld	a5,32(a5)
ffffffffc02021d8:	85a6                	mv	a1,s1
ffffffffc02021da:	8522                	mv	a0,s0
ffffffffc02021dc:	9782                	jalr	a5
ffffffffc02021de:	6442                	ld	s0,16(sp)
ffffffffc02021e0:	60e2                	ld	ra,24(sp)
ffffffffc02021e2:	64a2                	ld	s1,8(sp)
ffffffffc02021e4:	6105                	addi	sp,sp,32
ffffffffc02021e6:	a87fe06f          	j	ffffffffc0200c6c <intr_enable>

ffffffffc02021ea <nr_free_pages>:
ffffffffc02021ea:	100027f3          	csrr	a5,sstatus
ffffffffc02021ee:	8b89                	andi	a5,a5,2
ffffffffc02021f0:	e799                	bnez	a5,ffffffffc02021fe <nr_free_pages+0x14>
ffffffffc02021f2:	00094797          	auipc	a5,0x94
ffffffffc02021f6:	6be7b783          	ld	a5,1726(a5) # ffffffffc02968b0 <pmm_manager>
ffffffffc02021fa:	779c                	ld	a5,40(a5)
ffffffffc02021fc:	8782                	jr	a5
ffffffffc02021fe:	1141                	addi	sp,sp,-16
ffffffffc0202200:	e406                	sd	ra,8(sp)
ffffffffc0202202:	e022                	sd	s0,0(sp)
ffffffffc0202204:	a6ffe0ef          	jal	ra,ffffffffc0200c72 <intr_disable>
ffffffffc0202208:	00094797          	auipc	a5,0x94
ffffffffc020220c:	6a87b783          	ld	a5,1704(a5) # ffffffffc02968b0 <pmm_manager>
ffffffffc0202210:	779c                	ld	a5,40(a5)
ffffffffc0202212:	9782                	jalr	a5
ffffffffc0202214:	842a                	mv	s0,a0
ffffffffc0202216:	a57fe0ef          	jal	ra,ffffffffc0200c6c <intr_enable>
ffffffffc020221a:	60a2                	ld	ra,8(sp)
ffffffffc020221c:	8522                	mv	a0,s0
ffffffffc020221e:	6402                	ld	s0,0(sp)
ffffffffc0202220:	0141                	addi	sp,sp,16
ffffffffc0202222:	8082                	ret

ffffffffc0202224 <get_pte>:
ffffffffc0202224:	01e5d793          	srli	a5,a1,0x1e
ffffffffc0202228:	1ff7f793          	andi	a5,a5,511
ffffffffc020222c:	7139                	addi	sp,sp,-64
ffffffffc020222e:	078e                	slli	a5,a5,0x3
ffffffffc0202230:	f426                	sd	s1,40(sp)
ffffffffc0202232:	00f504b3          	add	s1,a0,a5
ffffffffc0202236:	6094                	ld	a3,0(s1)
ffffffffc0202238:	f04a                	sd	s2,32(sp)
ffffffffc020223a:	ec4e                	sd	s3,24(sp)
ffffffffc020223c:	e852                	sd	s4,16(sp)
ffffffffc020223e:	fc06                	sd	ra,56(sp)
ffffffffc0202240:	f822                	sd	s0,48(sp)
ffffffffc0202242:	e456                	sd	s5,8(sp)
ffffffffc0202244:	e05a                	sd	s6,0(sp)
ffffffffc0202246:	0016f793          	andi	a5,a3,1
ffffffffc020224a:	892e                	mv	s2,a1
ffffffffc020224c:	8a32                	mv	s4,a2
ffffffffc020224e:	00094997          	auipc	s3,0x94
ffffffffc0202252:	65298993          	addi	s3,s3,1618 # ffffffffc02968a0 <npage>
ffffffffc0202256:	efbd                	bnez	a5,ffffffffc02022d4 <get_pte+0xb0>
ffffffffc0202258:	14060c63          	beqz	a2,ffffffffc02023b0 <get_pte+0x18c>
ffffffffc020225c:	100027f3          	csrr	a5,sstatus
ffffffffc0202260:	8b89                	andi	a5,a5,2
ffffffffc0202262:	14079963          	bnez	a5,ffffffffc02023b4 <get_pte+0x190>
ffffffffc0202266:	00094797          	auipc	a5,0x94
ffffffffc020226a:	64a7b783          	ld	a5,1610(a5) # ffffffffc02968b0 <pmm_manager>
ffffffffc020226e:	6f9c                	ld	a5,24(a5)
ffffffffc0202270:	4505                	li	a0,1
ffffffffc0202272:	9782                	jalr	a5
ffffffffc0202274:	842a                	mv	s0,a0
ffffffffc0202276:	12040d63          	beqz	s0,ffffffffc02023b0 <get_pte+0x18c>
ffffffffc020227a:	00094b17          	auipc	s6,0x94
ffffffffc020227e:	62eb0b13          	addi	s6,s6,1582 # ffffffffc02968a8 <pages>
ffffffffc0202282:	000b3503          	ld	a0,0(s6)
ffffffffc0202286:	00080ab7          	lui	s5,0x80
ffffffffc020228a:	00094997          	auipc	s3,0x94
ffffffffc020228e:	61698993          	addi	s3,s3,1558 # ffffffffc02968a0 <npage>
ffffffffc0202292:	40a40533          	sub	a0,s0,a0
ffffffffc0202296:	8519                	srai	a0,a0,0x6
ffffffffc0202298:	9556                	add	a0,a0,s5
ffffffffc020229a:	0009b703          	ld	a4,0(s3)
ffffffffc020229e:	00c51793          	slli	a5,a0,0xc
ffffffffc02022a2:	4685                	li	a3,1
ffffffffc02022a4:	c014                	sw	a3,0(s0)
ffffffffc02022a6:	83b1                	srli	a5,a5,0xc
ffffffffc02022a8:	0532                	slli	a0,a0,0xc
ffffffffc02022aa:	16e7f763          	bgeu	a5,a4,ffffffffc0202418 <get_pte+0x1f4>
ffffffffc02022ae:	00094797          	auipc	a5,0x94
ffffffffc02022b2:	60a7b783          	ld	a5,1546(a5) # ffffffffc02968b8 <va_pa_offset>
ffffffffc02022b6:	6605                	lui	a2,0x1
ffffffffc02022b8:	4581                	li	a1,0
ffffffffc02022ba:	953e                	add	a0,a0,a5
ffffffffc02022bc:	1ec090ef          	jal	ra,ffffffffc020b4a8 <memset>
ffffffffc02022c0:	000b3683          	ld	a3,0(s6)
ffffffffc02022c4:	40d406b3          	sub	a3,s0,a3
ffffffffc02022c8:	8699                	srai	a3,a3,0x6
ffffffffc02022ca:	96d6                	add	a3,a3,s5
ffffffffc02022cc:	06aa                	slli	a3,a3,0xa
ffffffffc02022ce:	0116e693          	ori	a3,a3,17
ffffffffc02022d2:	e094                	sd	a3,0(s1)
ffffffffc02022d4:	77fd                	lui	a5,0xfffff
ffffffffc02022d6:	068a                	slli	a3,a3,0x2
ffffffffc02022d8:	0009b703          	ld	a4,0(s3)
ffffffffc02022dc:	8efd                	and	a3,a3,a5
ffffffffc02022de:	00c6d793          	srli	a5,a3,0xc
ffffffffc02022e2:	10e7ff63          	bgeu	a5,a4,ffffffffc0202400 <get_pte+0x1dc>
ffffffffc02022e6:	00094a97          	auipc	s5,0x94
ffffffffc02022ea:	5d2a8a93          	addi	s5,s5,1490 # ffffffffc02968b8 <va_pa_offset>
ffffffffc02022ee:	000ab403          	ld	s0,0(s5)
ffffffffc02022f2:	01595793          	srli	a5,s2,0x15
ffffffffc02022f6:	1ff7f793          	andi	a5,a5,511
ffffffffc02022fa:	96a2                	add	a3,a3,s0
ffffffffc02022fc:	00379413          	slli	s0,a5,0x3
ffffffffc0202300:	9436                	add	s0,s0,a3
ffffffffc0202302:	6014                	ld	a3,0(s0)
ffffffffc0202304:	0016f793          	andi	a5,a3,1
ffffffffc0202308:	ebad                	bnez	a5,ffffffffc020237a <get_pte+0x156>
ffffffffc020230a:	0a0a0363          	beqz	s4,ffffffffc02023b0 <get_pte+0x18c>
ffffffffc020230e:	100027f3          	csrr	a5,sstatus
ffffffffc0202312:	8b89                	andi	a5,a5,2
ffffffffc0202314:	efcd                	bnez	a5,ffffffffc02023ce <get_pte+0x1aa>
ffffffffc0202316:	00094797          	auipc	a5,0x94
ffffffffc020231a:	59a7b783          	ld	a5,1434(a5) # ffffffffc02968b0 <pmm_manager>
ffffffffc020231e:	6f9c                	ld	a5,24(a5)
ffffffffc0202320:	4505                	li	a0,1
ffffffffc0202322:	9782                	jalr	a5
ffffffffc0202324:	84aa                	mv	s1,a0
ffffffffc0202326:	c4c9                	beqz	s1,ffffffffc02023b0 <get_pte+0x18c>
ffffffffc0202328:	00094b17          	auipc	s6,0x94
ffffffffc020232c:	580b0b13          	addi	s6,s6,1408 # ffffffffc02968a8 <pages>
ffffffffc0202330:	000b3503          	ld	a0,0(s6)
ffffffffc0202334:	00080a37          	lui	s4,0x80
ffffffffc0202338:	0009b703          	ld	a4,0(s3)
ffffffffc020233c:	40a48533          	sub	a0,s1,a0
ffffffffc0202340:	8519                	srai	a0,a0,0x6
ffffffffc0202342:	9552                	add	a0,a0,s4
ffffffffc0202344:	00c51793          	slli	a5,a0,0xc
ffffffffc0202348:	4685                	li	a3,1
ffffffffc020234a:	c094                	sw	a3,0(s1)
ffffffffc020234c:	83b1                	srli	a5,a5,0xc
ffffffffc020234e:	0532                	slli	a0,a0,0xc
ffffffffc0202350:	0ee7f163          	bgeu	a5,a4,ffffffffc0202432 <get_pte+0x20e>
ffffffffc0202354:	000ab783          	ld	a5,0(s5)
ffffffffc0202358:	6605                	lui	a2,0x1
ffffffffc020235a:	4581                	li	a1,0
ffffffffc020235c:	953e                	add	a0,a0,a5
ffffffffc020235e:	14a090ef          	jal	ra,ffffffffc020b4a8 <memset>
ffffffffc0202362:	000b3683          	ld	a3,0(s6)
ffffffffc0202366:	40d486b3          	sub	a3,s1,a3
ffffffffc020236a:	8699                	srai	a3,a3,0x6
ffffffffc020236c:	96d2                	add	a3,a3,s4
ffffffffc020236e:	06aa                	slli	a3,a3,0xa
ffffffffc0202370:	0116e693          	ori	a3,a3,17
ffffffffc0202374:	e014                	sd	a3,0(s0)
ffffffffc0202376:	0009b703          	ld	a4,0(s3)
ffffffffc020237a:	068a                	slli	a3,a3,0x2
ffffffffc020237c:	757d                	lui	a0,0xfffff
ffffffffc020237e:	8ee9                	and	a3,a3,a0
ffffffffc0202380:	00c6d793          	srli	a5,a3,0xc
ffffffffc0202384:	06e7f263          	bgeu	a5,a4,ffffffffc02023e8 <get_pte+0x1c4>
ffffffffc0202388:	000ab503          	ld	a0,0(s5)
ffffffffc020238c:	00c95913          	srli	s2,s2,0xc
ffffffffc0202390:	1ff97913          	andi	s2,s2,511
ffffffffc0202394:	96aa                	add	a3,a3,a0
ffffffffc0202396:	00391513          	slli	a0,s2,0x3
ffffffffc020239a:	9536                	add	a0,a0,a3
ffffffffc020239c:	70e2                	ld	ra,56(sp)
ffffffffc020239e:	7442                	ld	s0,48(sp)
ffffffffc02023a0:	74a2                	ld	s1,40(sp)
ffffffffc02023a2:	7902                	ld	s2,32(sp)
ffffffffc02023a4:	69e2                	ld	s3,24(sp)
ffffffffc02023a6:	6a42                	ld	s4,16(sp)
ffffffffc02023a8:	6aa2                	ld	s5,8(sp)
ffffffffc02023aa:	6b02                	ld	s6,0(sp)
ffffffffc02023ac:	6121                	addi	sp,sp,64
ffffffffc02023ae:	8082                	ret
ffffffffc02023b0:	4501                	li	a0,0
ffffffffc02023b2:	b7ed                	j	ffffffffc020239c <get_pte+0x178>
ffffffffc02023b4:	8bffe0ef          	jal	ra,ffffffffc0200c72 <intr_disable>
ffffffffc02023b8:	00094797          	auipc	a5,0x94
ffffffffc02023bc:	4f87b783          	ld	a5,1272(a5) # ffffffffc02968b0 <pmm_manager>
ffffffffc02023c0:	6f9c                	ld	a5,24(a5)
ffffffffc02023c2:	4505                	li	a0,1
ffffffffc02023c4:	9782                	jalr	a5
ffffffffc02023c6:	842a                	mv	s0,a0
ffffffffc02023c8:	8a5fe0ef          	jal	ra,ffffffffc0200c6c <intr_enable>
ffffffffc02023cc:	b56d                	j	ffffffffc0202276 <get_pte+0x52>
ffffffffc02023ce:	8a5fe0ef          	jal	ra,ffffffffc0200c72 <intr_disable>
ffffffffc02023d2:	00094797          	auipc	a5,0x94
ffffffffc02023d6:	4de7b783          	ld	a5,1246(a5) # ffffffffc02968b0 <pmm_manager>
ffffffffc02023da:	6f9c                	ld	a5,24(a5)
ffffffffc02023dc:	4505                	li	a0,1
ffffffffc02023de:	9782                	jalr	a5
ffffffffc02023e0:	84aa                	mv	s1,a0
ffffffffc02023e2:	88bfe0ef          	jal	ra,ffffffffc0200c6c <intr_enable>
ffffffffc02023e6:	b781                	j	ffffffffc0202326 <get_pte+0x102>
ffffffffc02023e8:	0000a617          	auipc	a2,0xa
ffffffffc02023ec:	0c860613          	addi	a2,a2,200 # ffffffffc020c4b0 <default_pmm_manager+0x38>
ffffffffc02023f0:	13200593          	li	a1,306
ffffffffc02023f4:	0000a517          	auipc	a0,0xa
ffffffffc02023f8:	1d450513          	addi	a0,a0,468 # ffffffffc020c5c8 <default_pmm_manager+0x150>
ffffffffc02023fc:	8a2fe0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0202400:	0000a617          	auipc	a2,0xa
ffffffffc0202404:	0b060613          	addi	a2,a2,176 # ffffffffc020c4b0 <default_pmm_manager+0x38>
ffffffffc0202408:	12500593          	li	a1,293
ffffffffc020240c:	0000a517          	auipc	a0,0xa
ffffffffc0202410:	1bc50513          	addi	a0,a0,444 # ffffffffc020c5c8 <default_pmm_manager+0x150>
ffffffffc0202414:	88afe0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0202418:	86aa                	mv	a3,a0
ffffffffc020241a:	0000a617          	auipc	a2,0xa
ffffffffc020241e:	09660613          	addi	a2,a2,150 # ffffffffc020c4b0 <default_pmm_manager+0x38>
ffffffffc0202422:	12100593          	li	a1,289
ffffffffc0202426:	0000a517          	auipc	a0,0xa
ffffffffc020242a:	1a250513          	addi	a0,a0,418 # ffffffffc020c5c8 <default_pmm_manager+0x150>
ffffffffc020242e:	870fe0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0202432:	86aa                	mv	a3,a0
ffffffffc0202434:	0000a617          	auipc	a2,0xa
ffffffffc0202438:	07c60613          	addi	a2,a2,124 # ffffffffc020c4b0 <default_pmm_manager+0x38>
ffffffffc020243c:	12f00593          	li	a1,303
ffffffffc0202440:	0000a517          	auipc	a0,0xa
ffffffffc0202444:	18850513          	addi	a0,a0,392 # ffffffffc020c5c8 <default_pmm_manager+0x150>
ffffffffc0202448:	856fe0ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc020244c <boot_map_segment>:
ffffffffc020244c:	6785                	lui	a5,0x1
ffffffffc020244e:	7139                	addi	sp,sp,-64
ffffffffc0202450:	00d5c833          	xor	a6,a1,a3
ffffffffc0202454:	17fd                	addi	a5,a5,-1
ffffffffc0202456:	fc06                	sd	ra,56(sp)
ffffffffc0202458:	f822                	sd	s0,48(sp)
ffffffffc020245a:	f426                	sd	s1,40(sp)
ffffffffc020245c:	f04a                	sd	s2,32(sp)
ffffffffc020245e:	ec4e                	sd	s3,24(sp)
ffffffffc0202460:	e852                	sd	s4,16(sp)
ffffffffc0202462:	e456                	sd	s5,8(sp)
ffffffffc0202464:	00f87833          	and	a6,a6,a5
ffffffffc0202468:	08081563          	bnez	a6,ffffffffc02024f2 <boot_map_segment+0xa6>
ffffffffc020246c:	00f5f4b3          	and	s1,a1,a5
ffffffffc0202470:	963e                	add	a2,a2,a5
ffffffffc0202472:	94b2                	add	s1,s1,a2
ffffffffc0202474:	797d                	lui	s2,0xfffff
ffffffffc0202476:	80b1                	srli	s1,s1,0xc
ffffffffc0202478:	0125f5b3          	and	a1,a1,s2
ffffffffc020247c:	0126f6b3          	and	a3,a3,s2
ffffffffc0202480:	c0a1                	beqz	s1,ffffffffc02024c0 <boot_map_segment+0x74>
ffffffffc0202482:	00176713          	ori	a4,a4,1
ffffffffc0202486:	04b2                	slli	s1,s1,0xc
ffffffffc0202488:	02071993          	slli	s3,a4,0x20
ffffffffc020248c:	8a2a                	mv	s4,a0
ffffffffc020248e:	842e                	mv	s0,a1
ffffffffc0202490:	94ae                	add	s1,s1,a1
ffffffffc0202492:	40b68933          	sub	s2,a3,a1
ffffffffc0202496:	0209d993          	srli	s3,s3,0x20
ffffffffc020249a:	6a85                	lui	s5,0x1
ffffffffc020249c:	4605                	li	a2,1
ffffffffc020249e:	85a2                	mv	a1,s0
ffffffffc02024a0:	8552                	mv	a0,s4
ffffffffc02024a2:	d83ff0ef          	jal	ra,ffffffffc0202224 <get_pte>
ffffffffc02024a6:	008907b3          	add	a5,s2,s0
ffffffffc02024aa:	c505                	beqz	a0,ffffffffc02024d2 <boot_map_segment+0x86>
ffffffffc02024ac:	83b1                	srli	a5,a5,0xc
ffffffffc02024ae:	07aa                	slli	a5,a5,0xa
ffffffffc02024b0:	0137e7b3          	or	a5,a5,s3
ffffffffc02024b4:	0017e793          	ori	a5,a5,1
ffffffffc02024b8:	e11c                	sd	a5,0(a0)
ffffffffc02024ba:	9456                	add	s0,s0,s5
ffffffffc02024bc:	fe8490e3          	bne	s1,s0,ffffffffc020249c <boot_map_segment+0x50>
ffffffffc02024c0:	70e2                	ld	ra,56(sp)
ffffffffc02024c2:	7442                	ld	s0,48(sp)
ffffffffc02024c4:	74a2                	ld	s1,40(sp)
ffffffffc02024c6:	7902                	ld	s2,32(sp)
ffffffffc02024c8:	69e2                	ld	s3,24(sp)
ffffffffc02024ca:	6a42                	ld	s4,16(sp)
ffffffffc02024cc:	6aa2                	ld	s5,8(sp)
ffffffffc02024ce:	6121                	addi	sp,sp,64
ffffffffc02024d0:	8082                	ret
ffffffffc02024d2:	0000a697          	auipc	a3,0xa
ffffffffc02024d6:	11e68693          	addi	a3,a3,286 # ffffffffc020c5f0 <default_pmm_manager+0x178>
ffffffffc02024da:	00009617          	auipc	a2,0x9
ffffffffc02024de:	4b660613          	addi	a2,a2,1206 # ffffffffc020b990 <commands+0x210>
ffffffffc02024e2:	09c00593          	li	a1,156
ffffffffc02024e6:	0000a517          	auipc	a0,0xa
ffffffffc02024ea:	0e250513          	addi	a0,a0,226 # ffffffffc020c5c8 <default_pmm_manager+0x150>
ffffffffc02024ee:	fb1fd0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc02024f2:	0000a697          	auipc	a3,0xa
ffffffffc02024f6:	0e668693          	addi	a3,a3,230 # ffffffffc020c5d8 <default_pmm_manager+0x160>
ffffffffc02024fa:	00009617          	auipc	a2,0x9
ffffffffc02024fe:	49660613          	addi	a2,a2,1174 # ffffffffc020b990 <commands+0x210>
ffffffffc0202502:	09500593          	li	a1,149
ffffffffc0202506:	0000a517          	auipc	a0,0xa
ffffffffc020250a:	0c250513          	addi	a0,a0,194 # ffffffffc020c5c8 <default_pmm_manager+0x150>
ffffffffc020250e:	f91fd0ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc0202512 <get_page>:
ffffffffc0202512:	1141                	addi	sp,sp,-16
ffffffffc0202514:	e022                	sd	s0,0(sp)
ffffffffc0202516:	8432                	mv	s0,a2
ffffffffc0202518:	4601                	li	a2,0
ffffffffc020251a:	e406                	sd	ra,8(sp)
ffffffffc020251c:	d09ff0ef          	jal	ra,ffffffffc0202224 <get_pte>
ffffffffc0202520:	c011                	beqz	s0,ffffffffc0202524 <get_page+0x12>
ffffffffc0202522:	e008                	sd	a0,0(s0)
ffffffffc0202524:	c511                	beqz	a0,ffffffffc0202530 <get_page+0x1e>
ffffffffc0202526:	611c                	ld	a5,0(a0)
ffffffffc0202528:	4501                	li	a0,0
ffffffffc020252a:	0017f713          	andi	a4,a5,1
ffffffffc020252e:	e709                	bnez	a4,ffffffffc0202538 <get_page+0x26>
ffffffffc0202530:	60a2                	ld	ra,8(sp)
ffffffffc0202532:	6402                	ld	s0,0(sp)
ffffffffc0202534:	0141                	addi	sp,sp,16
ffffffffc0202536:	8082                	ret
ffffffffc0202538:	078a                	slli	a5,a5,0x2
ffffffffc020253a:	83b1                	srli	a5,a5,0xc
ffffffffc020253c:	00094717          	auipc	a4,0x94
ffffffffc0202540:	36473703          	ld	a4,868(a4) # ffffffffc02968a0 <npage>
ffffffffc0202544:	00e7ff63          	bgeu	a5,a4,ffffffffc0202562 <get_page+0x50>
ffffffffc0202548:	60a2                	ld	ra,8(sp)
ffffffffc020254a:	6402                	ld	s0,0(sp)
ffffffffc020254c:	fff80537          	lui	a0,0xfff80
ffffffffc0202550:	97aa                	add	a5,a5,a0
ffffffffc0202552:	079a                	slli	a5,a5,0x6
ffffffffc0202554:	00094517          	auipc	a0,0x94
ffffffffc0202558:	35453503          	ld	a0,852(a0) # ffffffffc02968a8 <pages>
ffffffffc020255c:	953e                	add	a0,a0,a5
ffffffffc020255e:	0141                	addi	sp,sp,16
ffffffffc0202560:	8082                	ret
ffffffffc0202562:	bd3ff0ef          	jal	ra,ffffffffc0202134 <pa2page.part.0>

ffffffffc0202566 <unmap_range>:
ffffffffc0202566:	7159                	addi	sp,sp,-112
ffffffffc0202568:	00c5e7b3          	or	a5,a1,a2
ffffffffc020256c:	f486                	sd	ra,104(sp)
ffffffffc020256e:	f0a2                	sd	s0,96(sp)
ffffffffc0202570:	eca6                	sd	s1,88(sp)
ffffffffc0202572:	e8ca                	sd	s2,80(sp)
ffffffffc0202574:	e4ce                	sd	s3,72(sp)
ffffffffc0202576:	e0d2                	sd	s4,64(sp)
ffffffffc0202578:	fc56                	sd	s5,56(sp)
ffffffffc020257a:	f85a                	sd	s6,48(sp)
ffffffffc020257c:	f45e                	sd	s7,40(sp)
ffffffffc020257e:	f062                	sd	s8,32(sp)
ffffffffc0202580:	ec66                	sd	s9,24(sp)
ffffffffc0202582:	e86a                	sd	s10,16(sp)
ffffffffc0202584:	17d2                	slli	a5,a5,0x34
ffffffffc0202586:	e3ed                	bnez	a5,ffffffffc0202668 <unmap_range+0x102>
ffffffffc0202588:	002007b7          	lui	a5,0x200
ffffffffc020258c:	842e                	mv	s0,a1
ffffffffc020258e:	0ef5ed63          	bltu	a1,a5,ffffffffc0202688 <unmap_range+0x122>
ffffffffc0202592:	8932                	mv	s2,a2
ffffffffc0202594:	0ec5fa63          	bgeu	a1,a2,ffffffffc0202688 <unmap_range+0x122>
ffffffffc0202598:	4785                	li	a5,1
ffffffffc020259a:	07fe                	slli	a5,a5,0x1f
ffffffffc020259c:	0ec7e663          	bltu	a5,a2,ffffffffc0202688 <unmap_range+0x122>
ffffffffc02025a0:	89aa                	mv	s3,a0
ffffffffc02025a2:	6a05                	lui	s4,0x1
ffffffffc02025a4:	00094c97          	auipc	s9,0x94
ffffffffc02025a8:	2fcc8c93          	addi	s9,s9,764 # ffffffffc02968a0 <npage>
ffffffffc02025ac:	00094c17          	auipc	s8,0x94
ffffffffc02025b0:	2fcc0c13          	addi	s8,s8,764 # ffffffffc02968a8 <pages>
ffffffffc02025b4:	fff80bb7          	lui	s7,0xfff80
ffffffffc02025b8:	00094d17          	auipc	s10,0x94
ffffffffc02025bc:	2f8d0d13          	addi	s10,s10,760 # ffffffffc02968b0 <pmm_manager>
ffffffffc02025c0:	00200b37          	lui	s6,0x200
ffffffffc02025c4:	ffe00ab7          	lui	s5,0xffe00
ffffffffc02025c8:	4601                	li	a2,0
ffffffffc02025ca:	85a2                	mv	a1,s0
ffffffffc02025cc:	854e                	mv	a0,s3
ffffffffc02025ce:	c57ff0ef          	jal	ra,ffffffffc0202224 <get_pte>
ffffffffc02025d2:	84aa                	mv	s1,a0
ffffffffc02025d4:	cd29                	beqz	a0,ffffffffc020262e <unmap_range+0xc8>
ffffffffc02025d6:	611c                	ld	a5,0(a0)
ffffffffc02025d8:	e395                	bnez	a5,ffffffffc02025fc <unmap_range+0x96>
ffffffffc02025da:	9452                	add	s0,s0,s4
ffffffffc02025dc:	ff2466e3          	bltu	s0,s2,ffffffffc02025c8 <unmap_range+0x62>
ffffffffc02025e0:	70a6                	ld	ra,104(sp)
ffffffffc02025e2:	7406                	ld	s0,96(sp)
ffffffffc02025e4:	64e6                	ld	s1,88(sp)
ffffffffc02025e6:	6946                	ld	s2,80(sp)
ffffffffc02025e8:	69a6                	ld	s3,72(sp)
ffffffffc02025ea:	6a06                	ld	s4,64(sp)
ffffffffc02025ec:	7ae2                	ld	s5,56(sp)
ffffffffc02025ee:	7b42                	ld	s6,48(sp)
ffffffffc02025f0:	7ba2                	ld	s7,40(sp)
ffffffffc02025f2:	7c02                	ld	s8,32(sp)
ffffffffc02025f4:	6ce2                	ld	s9,24(sp)
ffffffffc02025f6:	6d42                	ld	s10,16(sp)
ffffffffc02025f8:	6165                	addi	sp,sp,112
ffffffffc02025fa:	8082                	ret
ffffffffc02025fc:	0017f713          	andi	a4,a5,1
ffffffffc0202600:	df69                	beqz	a4,ffffffffc02025da <unmap_range+0x74>
ffffffffc0202602:	000cb703          	ld	a4,0(s9)
ffffffffc0202606:	078a                	slli	a5,a5,0x2
ffffffffc0202608:	83b1                	srli	a5,a5,0xc
ffffffffc020260a:	08e7ff63          	bgeu	a5,a4,ffffffffc02026a8 <unmap_range+0x142>
ffffffffc020260e:	000c3503          	ld	a0,0(s8)
ffffffffc0202612:	97de                	add	a5,a5,s7
ffffffffc0202614:	079a                	slli	a5,a5,0x6
ffffffffc0202616:	953e                	add	a0,a0,a5
ffffffffc0202618:	411c                	lw	a5,0(a0)
ffffffffc020261a:	fff7871b          	addiw	a4,a5,-1
ffffffffc020261e:	c118                	sw	a4,0(a0)
ffffffffc0202620:	cf11                	beqz	a4,ffffffffc020263c <unmap_range+0xd6>
ffffffffc0202622:	0004b023          	sd	zero,0(s1)
ffffffffc0202626:	12040073          	sfence.vma	s0
ffffffffc020262a:	9452                	add	s0,s0,s4
ffffffffc020262c:	bf45                	j	ffffffffc02025dc <unmap_range+0x76>
ffffffffc020262e:	945a                	add	s0,s0,s6
ffffffffc0202630:	01547433          	and	s0,s0,s5
ffffffffc0202634:	d455                	beqz	s0,ffffffffc02025e0 <unmap_range+0x7a>
ffffffffc0202636:	f92469e3          	bltu	s0,s2,ffffffffc02025c8 <unmap_range+0x62>
ffffffffc020263a:	b75d                	j	ffffffffc02025e0 <unmap_range+0x7a>
ffffffffc020263c:	100027f3          	csrr	a5,sstatus
ffffffffc0202640:	8b89                	andi	a5,a5,2
ffffffffc0202642:	e799                	bnez	a5,ffffffffc0202650 <unmap_range+0xea>
ffffffffc0202644:	000d3783          	ld	a5,0(s10)
ffffffffc0202648:	4585                	li	a1,1
ffffffffc020264a:	739c                	ld	a5,32(a5)
ffffffffc020264c:	9782                	jalr	a5
ffffffffc020264e:	bfd1                	j	ffffffffc0202622 <unmap_range+0xbc>
ffffffffc0202650:	e42a                	sd	a0,8(sp)
ffffffffc0202652:	e20fe0ef          	jal	ra,ffffffffc0200c72 <intr_disable>
ffffffffc0202656:	000d3783          	ld	a5,0(s10)
ffffffffc020265a:	6522                	ld	a0,8(sp)
ffffffffc020265c:	4585                	li	a1,1
ffffffffc020265e:	739c                	ld	a5,32(a5)
ffffffffc0202660:	9782                	jalr	a5
ffffffffc0202662:	e0afe0ef          	jal	ra,ffffffffc0200c6c <intr_enable>
ffffffffc0202666:	bf75                	j	ffffffffc0202622 <unmap_range+0xbc>
ffffffffc0202668:	0000a697          	auipc	a3,0xa
ffffffffc020266c:	f9868693          	addi	a3,a3,-104 # ffffffffc020c600 <default_pmm_manager+0x188>
ffffffffc0202670:	00009617          	auipc	a2,0x9
ffffffffc0202674:	32060613          	addi	a2,a2,800 # ffffffffc020b990 <commands+0x210>
ffffffffc0202678:	15a00593          	li	a1,346
ffffffffc020267c:	0000a517          	auipc	a0,0xa
ffffffffc0202680:	f4c50513          	addi	a0,a0,-180 # ffffffffc020c5c8 <default_pmm_manager+0x150>
ffffffffc0202684:	e1bfd0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0202688:	0000a697          	auipc	a3,0xa
ffffffffc020268c:	fa868693          	addi	a3,a3,-88 # ffffffffc020c630 <default_pmm_manager+0x1b8>
ffffffffc0202690:	00009617          	auipc	a2,0x9
ffffffffc0202694:	30060613          	addi	a2,a2,768 # ffffffffc020b990 <commands+0x210>
ffffffffc0202698:	15b00593          	li	a1,347
ffffffffc020269c:	0000a517          	auipc	a0,0xa
ffffffffc02026a0:	f2c50513          	addi	a0,a0,-212 # ffffffffc020c5c8 <default_pmm_manager+0x150>
ffffffffc02026a4:	dfbfd0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc02026a8:	a8dff0ef          	jal	ra,ffffffffc0202134 <pa2page.part.0>

ffffffffc02026ac <exit_range>:
ffffffffc02026ac:	7119                	addi	sp,sp,-128
ffffffffc02026ae:	00c5e7b3          	or	a5,a1,a2
ffffffffc02026b2:	fc86                	sd	ra,120(sp)
ffffffffc02026b4:	f8a2                	sd	s0,112(sp)
ffffffffc02026b6:	f4a6                	sd	s1,104(sp)
ffffffffc02026b8:	f0ca                	sd	s2,96(sp)
ffffffffc02026ba:	ecce                	sd	s3,88(sp)
ffffffffc02026bc:	e8d2                	sd	s4,80(sp)
ffffffffc02026be:	e4d6                	sd	s5,72(sp)
ffffffffc02026c0:	e0da                	sd	s6,64(sp)
ffffffffc02026c2:	fc5e                	sd	s7,56(sp)
ffffffffc02026c4:	f862                	sd	s8,48(sp)
ffffffffc02026c6:	f466                	sd	s9,40(sp)
ffffffffc02026c8:	f06a                	sd	s10,32(sp)
ffffffffc02026ca:	ec6e                	sd	s11,24(sp)
ffffffffc02026cc:	17d2                	slli	a5,a5,0x34
ffffffffc02026ce:	20079a63          	bnez	a5,ffffffffc02028e2 <exit_range+0x236>
ffffffffc02026d2:	002007b7          	lui	a5,0x200
ffffffffc02026d6:	24f5e463          	bltu	a1,a5,ffffffffc020291e <exit_range+0x272>
ffffffffc02026da:	8ab2                	mv	s5,a2
ffffffffc02026dc:	24c5f163          	bgeu	a1,a2,ffffffffc020291e <exit_range+0x272>
ffffffffc02026e0:	4785                	li	a5,1
ffffffffc02026e2:	07fe                	slli	a5,a5,0x1f
ffffffffc02026e4:	22c7ed63          	bltu	a5,a2,ffffffffc020291e <exit_range+0x272>
ffffffffc02026e8:	c00009b7          	lui	s3,0xc0000
ffffffffc02026ec:	0135f9b3          	and	s3,a1,s3
ffffffffc02026f0:	ffe00937          	lui	s2,0xffe00
ffffffffc02026f4:	400007b7          	lui	a5,0x40000
ffffffffc02026f8:	5cfd                	li	s9,-1
ffffffffc02026fa:	8c2a                	mv	s8,a0
ffffffffc02026fc:	0125f933          	and	s2,a1,s2
ffffffffc0202700:	99be                	add	s3,s3,a5
ffffffffc0202702:	00094d17          	auipc	s10,0x94
ffffffffc0202706:	19ed0d13          	addi	s10,s10,414 # ffffffffc02968a0 <npage>
ffffffffc020270a:	00ccdc93          	srli	s9,s9,0xc
ffffffffc020270e:	00094717          	auipc	a4,0x94
ffffffffc0202712:	19a70713          	addi	a4,a4,410 # ffffffffc02968a8 <pages>
ffffffffc0202716:	00094d97          	auipc	s11,0x94
ffffffffc020271a:	19ad8d93          	addi	s11,s11,410 # ffffffffc02968b0 <pmm_manager>
ffffffffc020271e:	c0000437          	lui	s0,0xc0000
ffffffffc0202722:	944e                	add	s0,s0,s3
ffffffffc0202724:	8079                	srli	s0,s0,0x1e
ffffffffc0202726:	1ff47413          	andi	s0,s0,511
ffffffffc020272a:	040e                	slli	s0,s0,0x3
ffffffffc020272c:	9462                	add	s0,s0,s8
ffffffffc020272e:	00043a03          	ld	s4,0(s0) # ffffffffc0000000 <_binary_bin_sfs_img_size+0xffffffffbff8ad00>
ffffffffc0202732:	001a7793          	andi	a5,s4,1
ffffffffc0202736:	eb99                	bnez	a5,ffffffffc020274c <exit_range+0xa0>
ffffffffc0202738:	12098463          	beqz	s3,ffffffffc0202860 <exit_range+0x1b4>
ffffffffc020273c:	400007b7          	lui	a5,0x40000
ffffffffc0202740:	97ce                	add	a5,a5,s3
ffffffffc0202742:	894e                	mv	s2,s3
ffffffffc0202744:	1159fe63          	bgeu	s3,s5,ffffffffc0202860 <exit_range+0x1b4>
ffffffffc0202748:	89be                	mv	s3,a5
ffffffffc020274a:	bfd1                	j	ffffffffc020271e <exit_range+0x72>
ffffffffc020274c:	000d3783          	ld	a5,0(s10)
ffffffffc0202750:	0a0a                	slli	s4,s4,0x2
ffffffffc0202752:	00ca5a13          	srli	s4,s4,0xc
ffffffffc0202756:	1cfa7263          	bgeu	s4,a5,ffffffffc020291a <exit_range+0x26e>
ffffffffc020275a:	fff80637          	lui	a2,0xfff80
ffffffffc020275e:	9652                	add	a2,a2,s4
ffffffffc0202760:	000806b7          	lui	a3,0x80
ffffffffc0202764:	96b2                	add	a3,a3,a2
ffffffffc0202766:	0196f5b3          	and	a1,a3,s9
ffffffffc020276a:	061a                	slli	a2,a2,0x6
ffffffffc020276c:	06b2                	slli	a3,a3,0xc
ffffffffc020276e:	18f5fa63          	bgeu	a1,a5,ffffffffc0202902 <exit_range+0x256>
ffffffffc0202772:	00094817          	auipc	a6,0x94
ffffffffc0202776:	14680813          	addi	a6,a6,326 # ffffffffc02968b8 <va_pa_offset>
ffffffffc020277a:	00083b03          	ld	s6,0(a6)
ffffffffc020277e:	4b85                	li	s7,1
ffffffffc0202780:	fff80e37          	lui	t3,0xfff80
ffffffffc0202784:	9b36                	add	s6,s6,a3
ffffffffc0202786:	00080337          	lui	t1,0x80
ffffffffc020278a:	6885                	lui	a7,0x1
ffffffffc020278c:	a819                	j	ffffffffc02027a2 <exit_range+0xf6>
ffffffffc020278e:	4b81                	li	s7,0
ffffffffc0202790:	002007b7          	lui	a5,0x200
ffffffffc0202794:	993e                	add	s2,s2,a5
ffffffffc0202796:	08090c63          	beqz	s2,ffffffffc020282e <exit_range+0x182>
ffffffffc020279a:	09397a63          	bgeu	s2,s3,ffffffffc020282e <exit_range+0x182>
ffffffffc020279e:	0f597063          	bgeu	s2,s5,ffffffffc020287e <exit_range+0x1d2>
ffffffffc02027a2:	01595493          	srli	s1,s2,0x15
ffffffffc02027a6:	1ff4f493          	andi	s1,s1,511
ffffffffc02027aa:	048e                	slli	s1,s1,0x3
ffffffffc02027ac:	94da                	add	s1,s1,s6
ffffffffc02027ae:	609c                	ld	a5,0(s1)
ffffffffc02027b0:	0017f693          	andi	a3,a5,1
ffffffffc02027b4:	dee9                	beqz	a3,ffffffffc020278e <exit_range+0xe2>
ffffffffc02027b6:	000d3583          	ld	a1,0(s10)
ffffffffc02027ba:	078a                	slli	a5,a5,0x2
ffffffffc02027bc:	83b1                	srli	a5,a5,0xc
ffffffffc02027be:	14b7fe63          	bgeu	a5,a1,ffffffffc020291a <exit_range+0x26e>
ffffffffc02027c2:	97f2                	add	a5,a5,t3
ffffffffc02027c4:	006786b3          	add	a3,a5,t1
ffffffffc02027c8:	0196feb3          	and	t4,a3,s9
ffffffffc02027cc:	00679513          	slli	a0,a5,0x6
ffffffffc02027d0:	06b2                	slli	a3,a3,0xc
ffffffffc02027d2:	12bef863          	bgeu	t4,a1,ffffffffc0202902 <exit_range+0x256>
ffffffffc02027d6:	00083783          	ld	a5,0(a6)
ffffffffc02027da:	96be                	add	a3,a3,a5
ffffffffc02027dc:	011685b3          	add	a1,a3,a7
ffffffffc02027e0:	629c                	ld	a5,0(a3)
ffffffffc02027e2:	8b85                	andi	a5,a5,1
ffffffffc02027e4:	f7d5                	bnez	a5,ffffffffc0202790 <exit_range+0xe4>
ffffffffc02027e6:	06a1                	addi	a3,a3,8
ffffffffc02027e8:	fed59ce3          	bne	a1,a3,ffffffffc02027e0 <exit_range+0x134>
ffffffffc02027ec:	631c                	ld	a5,0(a4)
ffffffffc02027ee:	953e                	add	a0,a0,a5
ffffffffc02027f0:	100027f3          	csrr	a5,sstatus
ffffffffc02027f4:	8b89                	andi	a5,a5,2
ffffffffc02027f6:	e7d9                	bnez	a5,ffffffffc0202884 <exit_range+0x1d8>
ffffffffc02027f8:	000db783          	ld	a5,0(s11)
ffffffffc02027fc:	4585                	li	a1,1
ffffffffc02027fe:	e032                	sd	a2,0(sp)
ffffffffc0202800:	739c                	ld	a5,32(a5)
ffffffffc0202802:	9782                	jalr	a5
ffffffffc0202804:	6602                	ld	a2,0(sp)
ffffffffc0202806:	00094817          	auipc	a6,0x94
ffffffffc020280a:	0b280813          	addi	a6,a6,178 # ffffffffc02968b8 <va_pa_offset>
ffffffffc020280e:	fff80e37          	lui	t3,0xfff80
ffffffffc0202812:	00080337          	lui	t1,0x80
ffffffffc0202816:	6885                	lui	a7,0x1
ffffffffc0202818:	00094717          	auipc	a4,0x94
ffffffffc020281c:	09070713          	addi	a4,a4,144 # ffffffffc02968a8 <pages>
ffffffffc0202820:	0004b023          	sd	zero,0(s1)
ffffffffc0202824:	002007b7          	lui	a5,0x200
ffffffffc0202828:	993e                	add	s2,s2,a5
ffffffffc020282a:	f60918e3          	bnez	s2,ffffffffc020279a <exit_range+0xee>
ffffffffc020282e:	f00b85e3          	beqz	s7,ffffffffc0202738 <exit_range+0x8c>
ffffffffc0202832:	000d3783          	ld	a5,0(s10)
ffffffffc0202836:	0efa7263          	bgeu	s4,a5,ffffffffc020291a <exit_range+0x26e>
ffffffffc020283a:	6308                	ld	a0,0(a4)
ffffffffc020283c:	9532                	add	a0,a0,a2
ffffffffc020283e:	100027f3          	csrr	a5,sstatus
ffffffffc0202842:	8b89                	andi	a5,a5,2
ffffffffc0202844:	efad                	bnez	a5,ffffffffc02028be <exit_range+0x212>
ffffffffc0202846:	000db783          	ld	a5,0(s11)
ffffffffc020284a:	4585                	li	a1,1
ffffffffc020284c:	739c                	ld	a5,32(a5)
ffffffffc020284e:	9782                	jalr	a5
ffffffffc0202850:	00094717          	auipc	a4,0x94
ffffffffc0202854:	05870713          	addi	a4,a4,88 # ffffffffc02968a8 <pages>
ffffffffc0202858:	00043023          	sd	zero,0(s0)
ffffffffc020285c:	ee0990e3          	bnez	s3,ffffffffc020273c <exit_range+0x90>
ffffffffc0202860:	70e6                	ld	ra,120(sp)
ffffffffc0202862:	7446                	ld	s0,112(sp)
ffffffffc0202864:	74a6                	ld	s1,104(sp)
ffffffffc0202866:	7906                	ld	s2,96(sp)
ffffffffc0202868:	69e6                	ld	s3,88(sp)
ffffffffc020286a:	6a46                	ld	s4,80(sp)
ffffffffc020286c:	6aa6                	ld	s5,72(sp)
ffffffffc020286e:	6b06                	ld	s6,64(sp)
ffffffffc0202870:	7be2                	ld	s7,56(sp)
ffffffffc0202872:	7c42                	ld	s8,48(sp)
ffffffffc0202874:	7ca2                	ld	s9,40(sp)
ffffffffc0202876:	7d02                	ld	s10,32(sp)
ffffffffc0202878:	6de2                	ld	s11,24(sp)
ffffffffc020287a:	6109                	addi	sp,sp,128
ffffffffc020287c:	8082                	ret
ffffffffc020287e:	ea0b8fe3          	beqz	s7,ffffffffc020273c <exit_range+0x90>
ffffffffc0202882:	bf45                	j	ffffffffc0202832 <exit_range+0x186>
ffffffffc0202884:	e032                	sd	a2,0(sp)
ffffffffc0202886:	e42a                	sd	a0,8(sp)
ffffffffc0202888:	beafe0ef          	jal	ra,ffffffffc0200c72 <intr_disable>
ffffffffc020288c:	000db783          	ld	a5,0(s11)
ffffffffc0202890:	6522                	ld	a0,8(sp)
ffffffffc0202892:	4585                	li	a1,1
ffffffffc0202894:	739c                	ld	a5,32(a5)
ffffffffc0202896:	9782                	jalr	a5
ffffffffc0202898:	bd4fe0ef          	jal	ra,ffffffffc0200c6c <intr_enable>
ffffffffc020289c:	6602                	ld	a2,0(sp)
ffffffffc020289e:	00094717          	auipc	a4,0x94
ffffffffc02028a2:	00a70713          	addi	a4,a4,10 # ffffffffc02968a8 <pages>
ffffffffc02028a6:	6885                	lui	a7,0x1
ffffffffc02028a8:	00080337          	lui	t1,0x80
ffffffffc02028ac:	fff80e37          	lui	t3,0xfff80
ffffffffc02028b0:	00094817          	auipc	a6,0x94
ffffffffc02028b4:	00880813          	addi	a6,a6,8 # ffffffffc02968b8 <va_pa_offset>
ffffffffc02028b8:	0004b023          	sd	zero,0(s1)
ffffffffc02028bc:	b7a5                	j	ffffffffc0202824 <exit_range+0x178>
ffffffffc02028be:	e02a                	sd	a0,0(sp)
ffffffffc02028c0:	bb2fe0ef          	jal	ra,ffffffffc0200c72 <intr_disable>
ffffffffc02028c4:	000db783          	ld	a5,0(s11)
ffffffffc02028c8:	6502                	ld	a0,0(sp)
ffffffffc02028ca:	4585                	li	a1,1
ffffffffc02028cc:	739c                	ld	a5,32(a5)
ffffffffc02028ce:	9782                	jalr	a5
ffffffffc02028d0:	b9cfe0ef          	jal	ra,ffffffffc0200c6c <intr_enable>
ffffffffc02028d4:	00094717          	auipc	a4,0x94
ffffffffc02028d8:	fd470713          	addi	a4,a4,-44 # ffffffffc02968a8 <pages>
ffffffffc02028dc:	00043023          	sd	zero,0(s0)
ffffffffc02028e0:	bfb5                	j	ffffffffc020285c <exit_range+0x1b0>
ffffffffc02028e2:	0000a697          	auipc	a3,0xa
ffffffffc02028e6:	d1e68693          	addi	a3,a3,-738 # ffffffffc020c600 <default_pmm_manager+0x188>
ffffffffc02028ea:	00009617          	auipc	a2,0x9
ffffffffc02028ee:	0a660613          	addi	a2,a2,166 # ffffffffc020b990 <commands+0x210>
ffffffffc02028f2:	16f00593          	li	a1,367
ffffffffc02028f6:	0000a517          	auipc	a0,0xa
ffffffffc02028fa:	cd250513          	addi	a0,a0,-814 # ffffffffc020c5c8 <default_pmm_manager+0x150>
ffffffffc02028fe:	ba1fd0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0202902:	0000a617          	auipc	a2,0xa
ffffffffc0202906:	bae60613          	addi	a2,a2,-1106 # ffffffffc020c4b0 <default_pmm_manager+0x38>
ffffffffc020290a:	07100593          	li	a1,113
ffffffffc020290e:	0000a517          	auipc	a0,0xa
ffffffffc0202912:	bca50513          	addi	a0,a0,-1078 # ffffffffc020c4d8 <default_pmm_manager+0x60>
ffffffffc0202916:	b89fd0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc020291a:	81bff0ef          	jal	ra,ffffffffc0202134 <pa2page.part.0>
ffffffffc020291e:	0000a697          	auipc	a3,0xa
ffffffffc0202922:	d1268693          	addi	a3,a3,-750 # ffffffffc020c630 <default_pmm_manager+0x1b8>
ffffffffc0202926:	00009617          	auipc	a2,0x9
ffffffffc020292a:	06a60613          	addi	a2,a2,106 # ffffffffc020b990 <commands+0x210>
ffffffffc020292e:	17000593          	li	a1,368
ffffffffc0202932:	0000a517          	auipc	a0,0xa
ffffffffc0202936:	c9650513          	addi	a0,a0,-874 # ffffffffc020c5c8 <default_pmm_manager+0x150>
ffffffffc020293a:	b65fd0ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc020293e <page_remove>:
ffffffffc020293e:	7179                	addi	sp,sp,-48
ffffffffc0202940:	4601                	li	a2,0
ffffffffc0202942:	ec26                	sd	s1,24(sp)
ffffffffc0202944:	f406                	sd	ra,40(sp)
ffffffffc0202946:	f022                	sd	s0,32(sp)
ffffffffc0202948:	84ae                	mv	s1,a1
ffffffffc020294a:	8dbff0ef          	jal	ra,ffffffffc0202224 <get_pte>
ffffffffc020294e:	c511                	beqz	a0,ffffffffc020295a <page_remove+0x1c>
ffffffffc0202950:	611c                	ld	a5,0(a0)
ffffffffc0202952:	842a                	mv	s0,a0
ffffffffc0202954:	0017f713          	andi	a4,a5,1
ffffffffc0202958:	e711                	bnez	a4,ffffffffc0202964 <page_remove+0x26>
ffffffffc020295a:	70a2                	ld	ra,40(sp)
ffffffffc020295c:	7402                	ld	s0,32(sp)
ffffffffc020295e:	64e2                	ld	s1,24(sp)
ffffffffc0202960:	6145                	addi	sp,sp,48
ffffffffc0202962:	8082                	ret
ffffffffc0202964:	078a                	slli	a5,a5,0x2
ffffffffc0202966:	83b1                	srli	a5,a5,0xc
ffffffffc0202968:	00094717          	auipc	a4,0x94
ffffffffc020296c:	f3873703          	ld	a4,-200(a4) # ffffffffc02968a0 <npage>
ffffffffc0202970:	06e7f363          	bgeu	a5,a4,ffffffffc02029d6 <page_remove+0x98>
ffffffffc0202974:	fff80537          	lui	a0,0xfff80
ffffffffc0202978:	97aa                	add	a5,a5,a0
ffffffffc020297a:	079a                	slli	a5,a5,0x6
ffffffffc020297c:	00094517          	auipc	a0,0x94
ffffffffc0202980:	f2c53503          	ld	a0,-212(a0) # ffffffffc02968a8 <pages>
ffffffffc0202984:	953e                	add	a0,a0,a5
ffffffffc0202986:	411c                	lw	a5,0(a0)
ffffffffc0202988:	fff7871b          	addiw	a4,a5,-1
ffffffffc020298c:	c118                	sw	a4,0(a0)
ffffffffc020298e:	cb11                	beqz	a4,ffffffffc02029a2 <page_remove+0x64>
ffffffffc0202990:	00043023          	sd	zero,0(s0)
ffffffffc0202994:	12048073          	sfence.vma	s1
ffffffffc0202998:	70a2                	ld	ra,40(sp)
ffffffffc020299a:	7402                	ld	s0,32(sp)
ffffffffc020299c:	64e2                	ld	s1,24(sp)
ffffffffc020299e:	6145                	addi	sp,sp,48
ffffffffc02029a0:	8082                	ret
ffffffffc02029a2:	100027f3          	csrr	a5,sstatus
ffffffffc02029a6:	8b89                	andi	a5,a5,2
ffffffffc02029a8:	eb89                	bnez	a5,ffffffffc02029ba <page_remove+0x7c>
ffffffffc02029aa:	00094797          	auipc	a5,0x94
ffffffffc02029ae:	f067b783          	ld	a5,-250(a5) # ffffffffc02968b0 <pmm_manager>
ffffffffc02029b2:	739c                	ld	a5,32(a5)
ffffffffc02029b4:	4585                	li	a1,1
ffffffffc02029b6:	9782                	jalr	a5
ffffffffc02029b8:	bfe1                	j	ffffffffc0202990 <page_remove+0x52>
ffffffffc02029ba:	e42a                	sd	a0,8(sp)
ffffffffc02029bc:	ab6fe0ef          	jal	ra,ffffffffc0200c72 <intr_disable>
ffffffffc02029c0:	00094797          	auipc	a5,0x94
ffffffffc02029c4:	ef07b783          	ld	a5,-272(a5) # ffffffffc02968b0 <pmm_manager>
ffffffffc02029c8:	739c                	ld	a5,32(a5)
ffffffffc02029ca:	6522                	ld	a0,8(sp)
ffffffffc02029cc:	4585                	li	a1,1
ffffffffc02029ce:	9782                	jalr	a5
ffffffffc02029d0:	a9cfe0ef          	jal	ra,ffffffffc0200c6c <intr_enable>
ffffffffc02029d4:	bf75                	j	ffffffffc0202990 <page_remove+0x52>
ffffffffc02029d6:	f5eff0ef          	jal	ra,ffffffffc0202134 <pa2page.part.0>

ffffffffc02029da <page_insert>:
ffffffffc02029da:	7139                	addi	sp,sp,-64
ffffffffc02029dc:	e852                	sd	s4,16(sp)
ffffffffc02029de:	8a32                	mv	s4,a2
ffffffffc02029e0:	f822                	sd	s0,48(sp)
ffffffffc02029e2:	4605                	li	a2,1
ffffffffc02029e4:	842e                	mv	s0,a1
ffffffffc02029e6:	85d2                	mv	a1,s4
ffffffffc02029e8:	f426                	sd	s1,40(sp)
ffffffffc02029ea:	fc06                	sd	ra,56(sp)
ffffffffc02029ec:	f04a                	sd	s2,32(sp)
ffffffffc02029ee:	ec4e                	sd	s3,24(sp)
ffffffffc02029f0:	e456                	sd	s5,8(sp)
ffffffffc02029f2:	84b6                	mv	s1,a3
ffffffffc02029f4:	831ff0ef          	jal	ra,ffffffffc0202224 <get_pte>
ffffffffc02029f8:	c961                	beqz	a0,ffffffffc0202ac8 <page_insert+0xee>
ffffffffc02029fa:	4014                	lw	a3,0(s0)
ffffffffc02029fc:	611c                	ld	a5,0(a0)
ffffffffc02029fe:	89aa                	mv	s3,a0
ffffffffc0202a00:	0016871b          	addiw	a4,a3,1
ffffffffc0202a04:	c018                	sw	a4,0(s0)
ffffffffc0202a06:	0017f713          	andi	a4,a5,1
ffffffffc0202a0a:	ef05                	bnez	a4,ffffffffc0202a42 <page_insert+0x68>
ffffffffc0202a0c:	00094717          	auipc	a4,0x94
ffffffffc0202a10:	e9c73703          	ld	a4,-356(a4) # ffffffffc02968a8 <pages>
ffffffffc0202a14:	8c19                	sub	s0,s0,a4
ffffffffc0202a16:	000807b7          	lui	a5,0x80
ffffffffc0202a1a:	8419                	srai	s0,s0,0x6
ffffffffc0202a1c:	943e                	add	s0,s0,a5
ffffffffc0202a1e:	042a                	slli	s0,s0,0xa
ffffffffc0202a20:	8cc1                	or	s1,s1,s0
ffffffffc0202a22:	0014e493          	ori	s1,s1,1
ffffffffc0202a26:	0099b023          	sd	s1,0(s3) # ffffffffc0000000 <_binary_bin_sfs_img_size+0xffffffffbff8ad00>
ffffffffc0202a2a:	120a0073          	sfence.vma	s4
ffffffffc0202a2e:	4501                	li	a0,0
ffffffffc0202a30:	70e2                	ld	ra,56(sp)
ffffffffc0202a32:	7442                	ld	s0,48(sp)
ffffffffc0202a34:	74a2                	ld	s1,40(sp)
ffffffffc0202a36:	7902                	ld	s2,32(sp)
ffffffffc0202a38:	69e2                	ld	s3,24(sp)
ffffffffc0202a3a:	6a42                	ld	s4,16(sp)
ffffffffc0202a3c:	6aa2                	ld	s5,8(sp)
ffffffffc0202a3e:	6121                	addi	sp,sp,64
ffffffffc0202a40:	8082                	ret
ffffffffc0202a42:	078a                	slli	a5,a5,0x2
ffffffffc0202a44:	83b1                	srli	a5,a5,0xc
ffffffffc0202a46:	00094717          	auipc	a4,0x94
ffffffffc0202a4a:	e5a73703          	ld	a4,-422(a4) # ffffffffc02968a0 <npage>
ffffffffc0202a4e:	06e7ff63          	bgeu	a5,a4,ffffffffc0202acc <page_insert+0xf2>
ffffffffc0202a52:	00094a97          	auipc	s5,0x94
ffffffffc0202a56:	e56a8a93          	addi	s5,s5,-426 # ffffffffc02968a8 <pages>
ffffffffc0202a5a:	000ab703          	ld	a4,0(s5)
ffffffffc0202a5e:	fff80937          	lui	s2,0xfff80
ffffffffc0202a62:	993e                	add	s2,s2,a5
ffffffffc0202a64:	091a                	slli	s2,s2,0x6
ffffffffc0202a66:	993a                	add	s2,s2,a4
ffffffffc0202a68:	01240c63          	beq	s0,s2,ffffffffc0202a80 <page_insert+0xa6>
ffffffffc0202a6c:	00092783          	lw	a5,0(s2) # fffffffffff80000 <end+0x3fce96f0>
ffffffffc0202a70:	fff7869b          	addiw	a3,a5,-1
ffffffffc0202a74:	00d92023          	sw	a3,0(s2)
ffffffffc0202a78:	c691                	beqz	a3,ffffffffc0202a84 <page_insert+0xaa>
ffffffffc0202a7a:	120a0073          	sfence.vma	s4
ffffffffc0202a7e:	bf59                	j	ffffffffc0202a14 <page_insert+0x3a>
ffffffffc0202a80:	c014                	sw	a3,0(s0)
ffffffffc0202a82:	bf49                	j	ffffffffc0202a14 <page_insert+0x3a>
ffffffffc0202a84:	100027f3          	csrr	a5,sstatus
ffffffffc0202a88:	8b89                	andi	a5,a5,2
ffffffffc0202a8a:	ef91                	bnez	a5,ffffffffc0202aa6 <page_insert+0xcc>
ffffffffc0202a8c:	00094797          	auipc	a5,0x94
ffffffffc0202a90:	e247b783          	ld	a5,-476(a5) # ffffffffc02968b0 <pmm_manager>
ffffffffc0202a94:	739c                	ld	a5,32(a5)
ffffffffc0202a96:	4585                	li	a1,1
ffffffffc0202a98:	854a                	mv	a0,s2
ffffffffc0202a9a:	9782                	jalr	a5
ffffffffc0202a9c:	000ab703          	ld	a4,0(s5)
ffffffffc0202aa0:	120a0073          	sfence.vma	s4
ffffffffc0202aa4:	bf85                	j	ffffffffc0202a14 <page_insert+0x3a>
ffffffffc0202aa6:	9ccfe0ef          	jal	ra,ffffffffc0200c72 <intr_disable>
ffffffffc0202aaa:	00094797          	auipc	a5,0x94
ffffffffc0202aae:	e067b783          	ld	a5,-506(a5) # ffffffffc02968b0 <pmm_manager>
ffffffffc0202ab2:	739c                	ld	a5,32(a5)
ffffffffc0202ab4:	4585                	li	a1,1
ffffffffc0202ab6:	854a                	mv	a0,s2
ffffffffc0202ab8:	9782                	jalr	a5
ffffffffc0202aba:	9b2fe0ef          	jal	ra,ffffffffc0200c6c <intr_enable>
ffffffffc0202abe:	000ab703          	ld	a4,0(s5)
ffffffffc0202ac2:	120a0073          	sfence.vma	s4
ffffffffc0202ac6:	b7b9                	j	ffffffffc0202a14 <page_insert+0x3a>
ffffffffc0202ac8:	5571                	li	a0,-4
ffffffffc0202aca:	b79d                	j	ffffffffc0202a30 <page_insert+0x56>
ffffffffc0202acc:	e68ff0ef          	jal	ra,ffffffffc0202134 <pa2page.part.0>

ffffffffc0202ad0 <pmm_init>:
ffffffffc0202ad0:	0000a797          	auipc	a5,0xa
ffffffffc0202ad4:	9a878793          	addi	a5,a5,-1624 # ffffffffc020c478 <default_pmm_manager>
ffffffffc0202ad8:	638c                	ld	a1,0(a5)
ffffffffc0202ada:	7159                	addi	sp,sp,-112
ffffffffc0202adc:	f85a                	sd	s6,48(sp)
ffffffffc0202ade:	0000a517          	auipc	a0,0xa
ffffffffc0202ae2:	b6a50513          	addi	a0,a0,-1174 # ffffffffc020c648 <default_pmm_manager+0x1d0>
ffffffffc0202ae6:	00094b17          	auipc	s6,0x94
ffffffffc0202aea:	dcab0b13          	addi	s6,s6,-566 # ffffffffc02968b0 <pmm_manager>
ffffffffc0202aee:	f486                	sd	ra,104(sp)
ffffffffc0202af0:	e8ca                	sd	s2,80(sp)
ffffffffc0202af2:	e4ce                	sd	s3,72(sp)
ffffffffc0202af4:	f0a2                	sd	s0,96(sp)
ffffffffc0202af6:	eca6                	sd	s1,88(sp)
ffffffffc0202af8:	e0d2                	sd	s4,64(sp)
ffffffffc0202afa:	fc56                	sd	s5,56(sp)
ffffffffc0202afc:	f45e                	sd	s7,40(sp)
ffffffffc0202afe:	f062                	sd	s8,32(sp)
ffffffffc0202b00:	ec66                	sd	s9,24(sp)
ffffffffc0202b02:	00fb3023          	sd	a5,0(s6)
ffffffffc0202b06:	ea0fd0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc0202b0a:	000b3783          	ld	a5,0(s6)
ffffffffc0202b0e:	00094997          	auipc	s3,0x94
ffffffffc0202b12:	daa98993          	addi	s3,s3,-598 # ffffffffc02968b8 <va_pa_offset>
ffffffffc0202b16:	679c                	ld	a5,8(a5)
ffffffffc0202b18:	9782                	jalr	a5
ffffffffc0202b1a:	57f5                	li	a5,-3
ffffffffc0202b1c:	07fa                	slli	a5,a5,0x1e
ffffffffc0202b1e:	00f9b023          	sd	a5,0(s3)
ffffffffc0202b22:	f27fd0ef          	jal	ra,ffffffffc0200a48 <get_memory_base>
ffffffffc0202b26:	892a                	mv	s2,a0
ffffffffc0202b28:	f2bfd0ef          	jal	ra,ffffffffc0200a52 <get_memory_size>
ffffffffc0202b2c:	280502e3          	beqz	a0,ffffffffc02035b0 <pmm_init+0xae0>
ffffffffc0202b30:	84aa                	mv	s1,a0
ffffffffc0202b32:	0000a517          	auipc	a0,0xa
ffffffffc0202b36:	b4e50513          	addi	a0,a0,-1202 # ffffffffc020c680 <default_pmm_manager+0x208>
ffffffffc0202b3a:	e6cfd0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc0202b3e:	00990433          	add	s0,s2,s1
ffffffffc0202b42:	fff40693          	addi	a3,s0,-1
ffffffffc0202b46:	864a                	mv	a2,s2
ffffffffc0202b48:	85a6                	mv	a1,s1
ffffffffc0202b4a:	0000a517          	auipc	a0,0xa
ffffffffc0202b4e:	b4e50513          	addi	a0,a0,-1202 # ffffffffc020c698 <default_pmm_manager+0x220>
ffffffffc0202b52:	e54fd0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc0202b56:	c8000737          	lui	a4,0xc8000
ffffffffc0202b5a:	87a2                	mv	a5,s0
ffffffffc0202b5c:	5e876e63          	bltu	a4,s0,ffffffffc0203158 <pmm_init+0x688>
ffffffffc0202b60:	757d                	lui	a0,0xfffff
ffffffffc0202b62:	00095617          	auipc	a2,0x95
ffffffffc0202b66:	dad60613          	addi	a2,a2,-595 # ffffffffc029790f <end+0xfff>
ffffffffc0202b6a:	8e69                	and	a2,a2,a0
ffffffffc0202b6c:	00094497          	auipc	s1,0x94
ffffffffc0202b70:	d3448493          	addi	s1,s1,-716 # ffffffffc02968a0 <npage>
ffffffffc0202b74:	00c7d513          	srli	a0,a5,0xc
ffffffffc0202b78:	00094b97          	auipc	s7,0x94
ffffffffc0202b7c:	d30b8b93          	addi	s7,s7,-720 # ffffffffc02968a8 <pages>
ffffffffc0202b80:	e088                	sd	a0,0(s1)
ffffffffc0202b82:	00cbb023          	sd	a2,0(s7)
ffffffffc0202b86:	000807b7          	lui	a5,0x80
ffffffffc0202b8a:	86b2                	mv	a3,a2
ffffffffc0202b8c:	02f50863          	beq	a0,a5,ffffffffc0202bbc <pmm_init+0xec>
ffffffffc0202b90:	4781                	li	a5,0
ffffffffc0202b92:	4585                	li	a1,1
ffffffffc0202b94:	fff806b7          	lui	a3,0xfff80
ffffffffc0202b98:	00679513          	slli	a0,a5,0x6
ffffffffc0202b9c:	9532                	add	a0,a0,a2
ffffffffc0202b9e:	00850713          	addi	a4,a0,8 # fffffffffffff008 <end+0x3fd686f8>
ffffffffc0202ba2:	40b7302f          	amoor.d	zero,a1,(a4)
ffffffffc0202ba6:	6088                	ld	a0,0(s1)
ffffffffc0202ba8:	0785                	addi	a5,a5,1
ffffffffc0202baa:	000bb603          	ld	a2,0(s7)
ffffffffc0202bae:	00d50733          	add	a4,a0,a3
ffffffffc0202bb2:	fee7e3e3          	bltu	a5,a4,ffffffffc0202b98 <pmm_init+0xc8>
ffffffffc0202bb6:	071a                	slli	a4,a4,0x6
ffffffffc0202bb8:	00e606b3          	add	a3,a2,a4
ffffffffc0202bbc:	c02007b7          	lui	a5,0xc0200
ffffffffc0202bc0:	3af6eae3          	bltu	a3,a5,ffffffffc0203774 <pmm_init+0xca4>
ffffffffc0202bc4:	0009b583          	ld	a1,0(s3)
ffffffffc0202bc8:	77fd                	lui	a5,0xfffff
ffffffffc0202bca:	8c7d                	and	s0,s0,a5
ffffffffc0202bcc:	8e8d                	sub	a3,a3,a1
ffffffffc0202bce:	5e86e363          	bltu	a3,s0,ffffffffc02031b4 <pmm_init+0x6e4>
ffffffffc0202bd2:	0000a517          	auipc	a0,0xa
ffffffffc0202bd6:	aee50513          	addi	a0,a0,-1298 # ffffffffc020c6c0 <default_pmm_manager+0x248>
ffffffffc0202bda:	dccfd0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc0202bde:	000b3783          	ld	a5,0(s6)
ffffffffc0202be2:	7b9c                	ld	a5,48(a5)
ffffffffc0202be4:	9782                	jalr	a5
ffffffffc0202be6:	0000a517          	auipc	a0,0xa
ffffffffc0202bea:	af250513          	addi	a0,a0,-1294 # ffffffffc020c6d8 <default_pmm_manager+0x260>
ffffffffc0202bee:	db8fd0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc0202bf2:	100027f3          	csrr	a5,sstatus
ffffffffc0202bf6:	8b89                	andi	a5,a5,2
ffffffffc0202bf8:	5a079363          	bnez	a5,ffffffffc020319e <pmm_init+0x6ce>
ffffffffc0202bfc:	000b3783          	ld	a5,0(s6)
ffffffffc0202c00:	4505                	li	a0,1
ffffffffc0202c02:	6f9c                	ld	a5,24(a5)
ffffffffc0202c04:	9782                	jalr	a5
ffffffffc0202c06:	842a                	mv	s0,a0
ffffffffc0202c08:	180408e3          	beqz	s0,ffffffffc0203598 <pmm_init+0xac8>
ffffffffc0202c0c:	000bb683          	ld	a3,0(s7)
ffffffffc0202c10:	5a7d                	li	s4,-1
ffffffffc0202c12:	6098                	ld	a4,0(s1)
ffffffffc0202c14:	40d406b3          	sub	a3,s0,a3
ffffffffc0202c18:	8699                	srai	a3,a3,0x6
ffffffffc0202c1a:	00080437          	lui	s0,0x80
ffffffffc0202c1e:	96a2                	add	a3,a3,s0
ffffffffc0202c20:	00ca5793          	srli	a5,s4,0xc
ffffffffc0202c24:	8ff5                	and	a5,a5,a3
ffffffffc0202c26:	06b2                	slli	a3,a3,0xc
ffffffffc0202c28:	30e7fde3          	bgeu	a5,a4,ffffffffc0203742 <pmm_init+0xc72>
ffffffffc0202c2c:	0009b403          	ld	s0,0(s3)
ffffffffc0202c30:	6605                	lui	a2,0x1
ffffffffc0202c32:	4581                	li	a1,0
ffffffffc0202c34:	9436                	add	s0,s0,a3
ffffffffc0202c36:	8522                	mv	a0,s0
ffffffffc0202c38:	071080ef          	jal	ra,ffffffffc020b4a8 <memset>
ffffffffc0202c3c:	0009b683          	ld	a3,0(s3)
ffffffffc0202c40:	77fd                	lui	a5,0xfffff
ffffffffc0202c42:	0000a917          	auipc	s2,0xa
ffffffffc0202c46:	8cf90913          	addi	s2,s2,-1841 # ffffffffc020c511 <default_pmm_manager+0x99>
ffffffffc0202c4a:	00f97933          	and	s2,s2,a5
ffffffffc0202c4e:	c0200ab7          	lui	s5,0xc0200
ffffffffc0202c52:	3fe00637          	lui	a2,0x3fe00
ffffffffc0202c56:	964a                	add	a2,a2,s2
ffffffffc0202c58:	4729                	li	a4,10
ffffffffc0202c5a:	40da86b3          	sub	a3,s5,a3
ffffffffc0202c5e:	c02005b7          	lui	a1,0xc0200
ffffffffc0202c62:	8522                	mv	a0,s0
ffffffffc0202c64:	fe8ff0ef          	jal	ra,ffffffffc020244c <boot_map_segment>
ffffffffc0202c68:	c8000637          	lui	a2,0xc8000
ffffffffc0202c6c:	41260633          	sub	a2,a2,s2
ffffffffc0202c70:	3f596ce3          	bltu	s2,s5,ffffffffc0203868 <pmm_init+0xd98>
ffffffffc0202c74:	0009b683          	ld	a3,0(s3)
ffffffffc0202c78:	85ca                	mv	a1,s2
ffffffffc0202c7a:	4719                	li	a4,6
ffffffffc0202c7c:	40d906b3          	sub	a3,s2,a3
ffffffffc0202c80:	8522                	mv	a0,s0
ffffffffc0202c82:	00094917          	auipc	s2,0x94
ffffffffc0202c86:	c1690913          	addi	s2,s2,-1002 # ffffffffc0296898 <boot_pgdir_va>
ffffffffc0202c8a:	fc2ff0ef          	jal	ra,ffffffffc020244c <boot_map_segment>
ffffffffc0202c8e:	00893023          	sd	s0,0(s2)
ffffffffc0202c92:	2d5464e3          	bltu	s0,s5,ffffffffc020375a <pmm_init+0xc8a>
ffffffffc0202c96:	0009b783          	ld	a5,0(s3)
ffffffffc0202c9a:	1a7e                	slli	s4,s4,0x3f
ffffffffc0202c9c:	8c1d                	sub	s0,s0,a5
ffffffffc0202c9e:	00c45793          	srli	a5,s0,0xc
ffffffffc0202ca2:	00094717          	auipc	a4,0x94
ffffffffc0202ca6:	be873723          	sd	s0,-1042(a4) # ffffffffc0296890 <boot_pgdir_pa>
ffffffffc0202caa:	0147ea33          	or	s4,a5,s4
ffffffffc0202cae:	180a1073          	csrw	satp,s4
ffffffffc0202cb2:	12000073          	sfence.vma
ffffffffc0202cb6:	0000a517          	auipc	a0,0xa
ffffffffc0202cba:	a6250513          	addi	a0,a0,-1438 # ffffffffc020c718 <default_pmm_manager+0x2a0>
ffffffffc0202cbe:	ce8fd0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc0202cc2:	0000e717          	auipc	a4,0xe
ffffffffc0202cc6:	33e70713          	addi	a4,a4,830 # ffffffffc0211000 <bootstack>
ffffffffc0202cca:	0000e797          	auipc	a5,0xe
ffffffffc0202cce:	33678793          	addi	a5,a5,822 # ffffffffc0211000 <bootstack>
ffffffffc0202cd2:	5cf70d63          	beq	a4,a5,ffffffffc02032ac <pmm_init+0x7dc>
ffffffffc0202cd6:	100027f3          	csrr	a5,sstatus
ffffffffc0202cda:	8b89                	andi	a5,a5,2
ffffffffc0202cdc:	4a079763          	bnez	a5,ffffffffc020318a <pmm_init+0x6ba>
ffffffffc0202ce0:	000b3783          	ld	a5,0(s6)
ffffffffc0202ce4:	779c                	ld	a5,40(a5)
ffffffffc0202ce6:	9782                	jalr	a5
ffffffffc0202ce8:	842a                	mv	s0,a0
ffffffffc0202cea:	6098                	ld	a4,0(s1)
ffffffffc0202cec:	c80007b7          	lui	a5,0xc8000
ffffffffc0202cf0:	83b1                	srli	a5,a5,0xc
ffffffffc0202cf2:	08e7e3e3          	bltu	a5,a4,ffffffffc0203578 <pmm_init+0xaa8>
ffffffffc0202cf6:	00093503          	ld	a0,0(s2)
ffffffffc0202cfa:	04050fe3          	beqz	a0,ffffffffc0203558 <pmm_init+0xa88>
ffffffffc0202cfe:	03451793          	slli	a5,a0,0x34
ffffffffc0202d02:	04079be3          	bnez	a5,ffffffffc0203558 <pmm_init+0xa88>
ffffffffc0202d06:	4601                	li	a2,0
ffffffffc0202d08:	4581                	li	a1,0
ffffffffc0202d0a:	809ff0ef          	jal	ra,ffffffffc0202512 <get_page>
ffffffffc0202d0e:	2e0511e3          	bnez	a0,ffffffffc02037f0 <pmm_init+0xd20>
ffffffffc0202d12:	100027f3          	csrr	a5,sstatus
ffffffffc0202d16:	8b89                	andi	a5,a5,2
ffffffffc0202d18:	44079e63          	bnez	a5,ffffffffc0203174 <pmm_init+0x6a4>
ffffffffc0202d1c:	000b3783          	ld	a5,0(s6)
ffffffffc0202d20:	4505                	li	a0,1
ffffffffc0202d22:	6f9c                	ld	a5,24(a5)
ffffffffc0202d24:	9782                	jalr	a5
ffffffffc0202d26:	8a2a                	mv	s4,a0
ffffffffc0202d28:	00093503          	ld	a0,0(s2)
ffffffffc0202d2c:	4681                	li	a3,0
ffffffffc0202d2e:	4601                	li	a2,0
ffffffffc0202d30:	85d2                	mv	a1,s4
ffffffffc0202d32:	ca9ff0ef          	jal	ra,ffffffffc02029da <page_insert>
ffffffffc0202d36:	26051be3          	bnez	a0,ffffffffc02037ac <pmm_init+0xcdc>
ffffffffc0202d3a:	00093503          	ld	a0,0(s2)
ffffffffc0202d3e:	4601                	li	a2,0
ffffffffc0202d40:	4581                	li	a1,0
ffffffffc0202d42:	ce2ff0ef          	jal	ra,ffffffffc0202224 <get_pte>
ffffffffc0202d46:	280505e3          	beqz	a0,ffffffffc02037d0 <pmm_init+0xd00>
ffffffffc0202d4a:	611c                	ld	a5,0(a0)
ffffffffc0202d4c:	0017f713          	andi	a4,a5,1
ffffffffc0202d50:	26070ee3          	beqz	a4,ffffffffc02037cc <pmm_init+0xcfc>
ffffffffc0202d54:	6098                	ld	a4,0(s1)
ffffffffc0202d56:	078a                	slli	a5,a5,0x2
ffffffffc0202d58:	83b1                	srli	a5,a5,0xc
ffffffffc0202d5a:	62e7f363          	bgeu	a5,a4,ffffffffc0203380 <pmm_init+0x8b0>
ffffffffc0202d5e:	000bb683          	ld	a3,0(s7)
ffffffffc0202d62:	fff80637          	lui	a2,0xfff80
ffffffffc0202d66:	97b2                	add	a5,a5,a2
ffffffffc0202d68:	079a                	slli	a5,a5,0x6
ffffffffc0202d6a:	97b6                	add	a5,a5,a3
ffffffffc0202d6c:	2afa12e3          	bne	s4,a5,ffffffffc0203810 <pmm_init+0xd40>
ffffffffc0202d70:	000a2683          	lw	a3,0(s4) # 1000 <_binary_bin_swap_img_size-0x6d00>
ffffffffc0202d74:	4785                	li	a5,1
ffffffffc0202d76:	2cf699e3          	bne	a3,a5,ffffffffc0203848 <pmm_init+0xd78>
ffffffffc0202d7a:	00093503          	ld	a0,0(s2)
ffffffffc0202d7e:	77fd                	lui	a5,0xfffff
ffffffffc0202d80:	6114                	ld	a3,0(a0)
ffffffffc0202d82:	068a                	slli	a3,a3,0x2
ffffffffc0202d84:	8efd                	and	a3,a3,a5
ffffffffc0202d86:	00c6d613          	srli	a2,a3,0xc
ffffffffc0202d8a:	2ae673e3          	bgeu	a2,a4,ffffffffc0203830 <pmm_init+0xd60>
ffffffffc0202d8e:	0009bc03          	ld	s8,0(s3)
ffffffffc0202d92:	96e2                	add	a3,a3,s8
ffffffffc0202d94:	0006ba83          	ld	s5,0(a3) # fffffffffff80000 <end+0x3fce96f0>
ffffffffc0202d98:	0a8a                	slli	s5,s5,0x2
ffffffffc0202d9a:	00fafab3          	and	s5,s5,a5
ffffffffc0202d9e:	00cad793          	srli	a5,s5,0xc
ffffffffc0202da2:	06e7f3e3          	bgeu	a5,a4,ffffffffc0203608 <pmm_init+0xb38>
ffffffffc0202da6:	4601                	li	a2,0
ffffffffc0202da8:	6585                	lui	a1,0x1
ffffffffc0202daa:	9ae2                	add	s5,s5,s8
ffffffffc0202dac:	c78ff0ef          	jal	ra,ffffffffc0202224 <get_pte>
ffffffffc0202db0:	0aa1                	addi	s5,s5,8
ffffffffc0202db2:	03551be3          	bne	a0,s5,ffffffffc02035e8 <pmm_init+0xb18>
ffffffffc0202db6:	100027f3          	csrr	a5,sstatus
ffffffffc0202dba:	8b89                	andi	a5,a5,2
ffffffffc0202dbc:	3a079163          	bnez	a5,ffffffffc020315e <pmm_init+0x68e>
ffffffffc0202dc0:	000b3783          	ld	a5,0(s6)
ffffffffc0202dc4:	4505                	li	a0,1
ffffffffc0202dc6:	6f9c                	ld	a5,24(a5)
ffffffffc0202dc8:	9782                	jalr	a5
ffffffffc0202dca:	8c2a                	mv	s8,a0
ffffffffc0202dcc:	00093503          	ld	a0,0(s2)
ffffffffc0202dd0:	46d1                	li	a3,20
ffffffffc0202dd2:	6605                	lui	a2,0x1
ffffffffc0202dd4:	85e2                	mv	a1,s8
ffffffffc0202dd6:	c05ff0ef          	jal	ra,ffffffffc02029da <page_insert>
ffffffffc0202dda:	1a0519e3          	bnez	a0,ffffffffc020378c <pmm_init+0xcbc>
ffffffffc0202dde:	00093503          	ld	a0,0(s2)
ffffffffc0202de2:	4601                	li	a2,0
ffffffffc0202de4:	6585                	lui	a1,0x1
ffffffffc0202de6:	c3eff0ef          	jal	ra,ffffffffc0202224 <get_pte>
ffffffffc0202dea:	10050ce3          	beqz	a0,ffffffffc0203702 <pmm_init+0xc32>
ffffffffc0202dee:	611c                	ld	a5,0(a0)
ffffffffc0202df0:	0107f713          	andi	a4,a5,16
ffffffffc0202df4:	0e0707e3          	beqz	a4,ffffffffc02036e2 <pmm_init+0xc12>
ffffffffc0202df8:	8b91                	andi	a5,a5,4
ffffffffc0202dfa:	0c0784e3          	beqz	a5,ffffffffc02036c2 <pmm_init+0xbf2>
ffffffffc0202dfe:	00093503          	ld	a0,0(s2)
ffffffffc0202e02:	611c                	ld	a5,0(a0)
ffffffffc0202e04:	8bc1                	andi	a5,a5,16
ffffffffc0202e06:	08078ee3          	beqz	a5,ffffffffc02036a2 <pmm_init+0xbd2>
ffffffffc0202e0a:	000c2703          	lw	a4,0(s8)
ffffffffc0202e0e:	4785                	li	a5,1
ffffffffc0202e10:	06f719e3          	bne	a4,a5,ffffffffc0203682 <pmm_init+0xbb2>
ffffffffc0202e14:	4681                	li	a3,0
ffffffffc0202e16:	6605                	lui	a2,0x1
ffffffffc0202e18:	85d2                	mv	a1,s4
ffffffffc0202e1a:	bc1ff0ef          	jal	ra,ffffffffc02029da <page_insert>
ffffffffc0202e1e:	040512e3          	bnez	a0,ffffffffc0203662 <pmm_init+0xb92>
ffffffffc0202e22:	000a2703          	lw	a4,0(s4)
ffffffffc0202e26:	4789                	li	a5,2
ffffffffc0202e28:	00f71de3          	bne	a4,a5,ffffffffc0203642 <pmm_init+0xb72>
ffffffffc0202e2c:	000c2783          	lw	a5,0(s8)
ffffffffc0202e30:	7e079963          	bnez	a5,ffffffffc0203622 <pmm_init+0xb52>
ffffffffc0202e34:	00093503          	ld	a0,0(s2)
ffffffffc0202e38:	4601                	li	a2,0
ffffffffc0202e3a:	6585                	lui	a1,0x1
ffffffffc0202e3c:	be8ff0ef          	jal	ra,ffffffffc0202224 <get_pte>
ffffffffc0202e40:	54050263          	beqz	a0,ffffffffc0203384 <pmm_init+0x8b4>
ffffffffc0202e44:	6118                	ld	a4,0(a0)
ffffffffc0202e46:	00177793          	andi	a5,a4,1
ffffffffc0202e4a:	180781e3          	beqz	a5,ffffffffc02037cc <pmm_init+0xcfc>
ffffffffc0202e4e:	6094                	ld	a3,0(s1)
ffffffffc0202e50:	00271793          	slli	a5,a4,0x2
ffffffffc0202e54:	83b1                	srli	a5,a5,0xc
ffffffffc0202e56:	52d7f563          	bgeu	a5,a3,ffffffffc0203380 <pmm_init+0x8b0>
ffffffffc0202e5a:	000bb683          	ld	a3,0(s7)
ffffffffc0202e5e:	fff80ab7          	lui	s5,0xfff80
ffffffffc0202e62:	97d6                	add	a5,a5,s5
ffffffffc0202e64:	079a                	slli	a5,a5,0x6
ffffffffc0202e66:	97b6                	add	a5,a5,a3
ffffffffc0202e68:	58fa1e63          	bne	s4,a5,ffffffffc0203404 <pmm_init+0x934>
ffffffffc0202e6c:	8b41                	andi	a4,a4,16
ffffffffc0202e6e:	56071b63          	bnez	a4,ffffffffc02033e4 <pmm_init+0x914>
ffffffffc0202e72:	00093503          	ld	a0,0(s2)
ffffffffc0202e76:	4581                	li	a1,0
ffffffffc0202e78:	ac7ff0ef          	jal	ra,ffffffffc020293e <page_remove>
ffffffffc0202e7c:	000a2c83          	lw	s9,0(s4)
ffffffffc0202e80:	4785                	li	a5,1
ffffffffc0202e82:	5cfc9163          	bne	s9,a5,ffffffffc0203444 <pmm_init+0x974>
ffffffffc0202e86:	000c2783          	lw	a5,0(s8)
ffffffffc0202e8a:	58079d63          	bnez	a5,ffffffffc0203424 <pmm_init+0x954>
ffffffffc0202e8e:	00093503          	ld	a0,0(s2)
ffffffffc0202e92:	6585                	lui	a1,0x1
ffffffffc0202e94:	aabff0ef          	jal	ra,ffffffffc020293e <page_remove>
ffffffffc0202e98:	000a2783          	lw	a5,0(s4)
ffffffffc0202e9c:	200793e3          	bnez	a5,ffffffffc02038a2 <pmm_init+0xdd2>
ffffffffc0202ea0:	000c2783          	lw	a5,0(s8)
ffffffffc0202ea4:	1c079fe3          	bnez	a5,ffffffffc0203882 <pmm_init+0xdb2>
ffffffffc0202ea8:	00093a03          	ld	s4,0(s2)
ffffffffc0202eac:	608c                	ld	a1,0(s1)
ffffffffc0202eae:	000a3683          	ld	a3,0(s4)
ffffffffc0202eb2:	068a                	slli	a3,a3,0x2
ffffffffc0202eb4:	82b1                	srli	a3,a3,0xc
ffffffffc0202eb6:	4cb6f563          	bgeu	a3,a1,ffffffffc0203380 <pmm_init+0x8b0>
ffffffffc0202eba:	000bb503          	ld	a0,0(s7)
ffffffffc0202ebe:	96d6                	add	a3,a3,s5
ffffffffc0202ec0:	069a                	slli	a3,a3,0x6
ffffffffc0202ec2:	00d507b3          	add	a5,a0,a3
ffffffffc0202ec6:	439c                	lw	a5,0(a5)
ffffffffc0202ec8:	4f979e63          	bne	a5,s9,ffffffffc02033c4 <pmm_init+0x8f4>
ffffffffc0202ecc:	8699                	srai	a3,a3,0x6
ffffffffc0202ece:	00080637          	lui	a2,0x80
ffffffffc0202ed2:	96b2                	add	a3,a3,a2
ffffffffc0202ed4:	00c69713          	slli	a4,a3,0xc
ffffffffc0202ed8:	8331                	srli	a4,a4,0xc
ffffffffc0202eda:	06b2                	slli	a3,a3,0xc
ffffffffc0202edc:	06b773e3          	bgeu	a4,a1,ffffffffc0203742 <pmm_init+0xc72>
ffffffffc0202ee0:	0009b703          	ld	a4,0(s3)
ffffffffc0202ee4:	96ba                	add	a3,a3,a4
ffffffffc0202ee6:	629c                	ld	a5,0(a3)
ffffffffc0202ee8:	078a                	slli	a5,a5,0x2
ffffffffc0202eea:	83b1                	srli	a5,a5,0xc
ffffffffc0202eec:	48b7fa63          	bgeu	a5,a1,ffffffffc0203380 <pmm_init+0x8b0>
ffffffffc0202ef0:	8f91                	sub	a5,a5,a2
ffffffffc0202ef2:	079a                	slli	a5,a5,0x6
ffffffffc0202ef4:	953e                	add	a0,a0,a5
ffffffffc0202ef6:	100027f3          	csrr	a5,sstatus
ffffffffc0202efa:	8b89                	andi	a5,a5,2
ffffffffc0202efc:	32079463          	bnez	a5,ffffffffc0203224 <pmm_init+0x754>
ffffffffc0202f00:	000b3783          	ld	a5,0(s6)
ffffffffc0202f04:	4585                	li	a1,1
ffffffffc0202f06:	739c                	ld	a5,32(a5)
ffffffffc0202f08:	9782                	jalr	a5
ffffffffc0202f0a:	000a3783          	ld	a5,0(s4)
ffffffffc0202f0e:	6098                	ld	a4,0(s1)
ffffffffc0202f10:	078a                	slli	a5,a5,0x2
ffffffffc0202f12:	83b1                	srli	a5,a5,0xc
ffffffffc0202f14:	46e7f663          	bgeu	a5,a4,ffffffffc0203380 <pmm_init+0x8b0>
ffffffffc0202f18:	000bb503          	ld	a0,0(s7)
ffffffffc0202f1c:	fff80737          	lui	a4,0xfff80
ffffffffc0202f20:	97ba                	add	a5,a5,a4
ffffffffc0202f22:	079a                	slli	a5,a5,0x6
ffffffffc0202f24:	953e                	add	a0,a0,a5
ffffffffc0202f26:	100027f3          	csrr	a5,sstatus
ffffffffc0202f2a:	8b89                	andi	a5,a5,2
ffffffffc0202f2c:	2e079063          	bnez	a5,ffffffffc020320c <pmm_init+0x73c>
ffffffffc0202f30:	000b3783          	ld	a5,0(s6)
ffffffffc0202f34:	4585                	li	a1,1
ffffffffc0202f36:	739c                	ld	a5,32(a5)
ffffffffc0202f38:	9782                	jalr	a5
ffffffffc0202f3a:	00093783          	ld	a5,0(s2)
ffffffffc0202f3e:	0007b023          	sd	zero,0(a5) # fffffffffffff000 <end+0x3fd686f0>
ffffffffc0202f42:	12000073          	sfence.vma
ffffffffc0202f46:	100027f3          	csrr	a5,sstatus
ffffffffc0202f4a:	8b89                	andi	a5,a5,2
ffffffffc0202f4c:	2a079663          	bnez	a5,ffffffffc02031f8 <pmm_init+0x728>
ffffffffc0202f50:	000b3783          	ld	a5,0(s6)
ffffffffc0202f54:	779c                	ld	a5,40(a5)
ffffffffc0202f56:	9782                	jalr	a5
ffffffffc0202f58:	8a2a                	mv	s4,a0
ffffffffc0202f5a:	7d441463          	bne	s0,s4,ffffffffc0203722 <pmm_init+0xc52>
ffffffffc0202f5e:	0000a517          	auipc	a0,0xa
ffffffffc0202f62:	b1250513          	addi	a0,a0,-1262 # ffffffffc020ca70 <default_pmm_manager+0x5f8>
ffffffffc0202f66:	a40fd0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc0202f6a:	100027f3          	csrr	a5,sstatus
ffffffffc0202f6e:	8b89                	andi	a5,a5,2
ffffffffc0202f70:	26079a63          	bnez	a5,ffffffffc02031e4 <pmm_init+0x714>
ffffffffc0202f74:	000b3783          	ld	a5,0(s6)
ffffffffc0202f78:	779c                	ld	a5,40(a5)
ffffffffc0202f7a:	9782                	jalr	a5
ffffffffc0202f7c:	8c2a                	mv	s8,a0
ffffffffc0202f7e:	6098                	ld	a4,0(s1)
ffffffffc0202f80:	c0200437          	lui	s0,0xc0200
ffffffffc0202f84:	7afd                	lui	s5,0xfffff
ffffffffc0202f86:	00c71793          	slli	a5,a4,0xc
ffffffffc0202f8a:	6a05                	lui	s4,0x1
ffffffffc0202f8c:	02f47c63          	bgeu	s0,a5,ffffffffc0202fc4 <pmm_init+0x4f4>
ffffffffc0202f90:	00c45793          	srli	a5,s0,0xc
ffffffffc0202f94:	00093503          	ld	a0,0(s2)
ffffffffc0202f98:	3ae7f763          	bgeu	a5,a4,ffffffffc0203346 <pmm_init+0x876>
ffffffffc0202f9c:	0009b583          	ld	a1,0(s3)
ffffffffc0202fa0:	4601                	li	a2,0
ffffffffc0202fa2:	95a2                	add	a1,a1,s0
ffffffffc0202fa4:	a80ff0ef          	jal	ra,ffffffffc0202224 <get_pte>
ffffffffc0202fa8:	36050f63          	beqz	a0,ffffffffc0203326 <pmm_init+0x856>
ffffffffc0202fac:	611c                	ld	a5,0(a0)
ffffffffc0202fae:	078a                	slli	a5,a5,0x2
ffffffffc0202fb0:	0157f7b3          	and	a5,a5,s5
ffffffffc0202fb4:	3a879663          	bne	a5,s0,ffffffffc0203360 <pmm_init+0x890>
ffffffffc0202fb8:	6098                	ld	a4,0(s1)
ffffffffc0202fba:	9452                	add	s0,s0,s4
ffffffffc0202fbc:	00c71793          	slli	a5,a4,0xc
ffffffffc0202fc0:	fcf468e3          	bltu	s0,a5,ffffffffc0202f90 <pmm_init+0x4c0>
ffffffffc0202fc4:	00093783          	ld	a5,0(s2)
ffffffffc0202fc8:	639c                	ld	a5,0(a5)
ffffffffc0202fca:	48079d63          	bnez	a5,ffffffffc0203464 <pmm_init+0x994>
ffffffffc0202fce:	100027f3          	csrr	a5,sstatus
ffffffffc0202fd2:	8b89                	andi	a5,a5,2
ffffffffc0202fd4:	26079463          	bnez	a5,ffffffffc020323c <pmm_init+0x76c>
ffffffffc0202fd8:	000b3783          	ld	a5,0(s6)
ffffffffc0202fdc:	4505                	li	a0,1
ffffffffc0202fde:	6f9c                	ld	a5,24(a5)
ffffffffc0202fe0:	9782                	jalr	a5
ffffffffc0202fe2:	8a2a                	mv	s4,a0
ffffffffc0202fe4:	00093503          	ld	a0,0(s2)
ffffffffc0202fe8:	4699                	li	a3,6
ffffffffc0202fea:	10000613          	li	a2,256
ffffffffc0202fee:	85d2                	mv	a1,s4
ffffffffc0202ff0:	9ebff0ef          	jal	ra,ffffffffc02029da <page_insert>
ffffffffc0202ff4:	4a051863          	bnez	a0,ffffffffc02034a4 <pmm_init+0x9d4>
ffffffffc0202ff8:	000a2703          	lw	a4,0(s4) # 1000 <_binary_bin_swap_img_size-0x6d00>
ffffffffc0202ffc:	4785                	li	a5,1
ffffffffc0202ffe:	48f71363          	bne	a4,a5,ffffffffc0203484 <pmm_init+0x9b4>
ffffffffc0203002:	00093503          	ld	a0,0(s2)
ffffffffc0203006:	6405                	lui	s0,0x1
ffffffffc0203008:	4699                	li	a3,6
ffffffffc020300a:	10040613          	addi	a2,s0,256 # 1100 <_binary_bin_swap_img_size-0x6c00>
ffffffffc020300e:	85d2                	mv	a1,s4
ffffffffc0203010:	9cbff0ef          	jal	ra,ffffffffc02029da <page_insert>
ffffffffc0203014:	38051863          	bnez	a0,ffffffffc02033a4 <pmm_init+0x8d4>
ffffffffc0203018:	000a2703          	lw	a4,0(s4)
ffffffffc020301c:	4789                	li	a5,2
ffffffffc020301e:	4ef71363          	bne	a4,a5,ffffffffc0203504 <pmm_init+0xa34>
ffffffffc0203022:	0000a597          	auipc	a1,0xa
ffffffffc0203026:	b9658593          	addi	a1,a1,-1130 # ffffffffc020cbb8 <default_pmm_manager+0x740>
ffffffffc020302a:	10000513          	li	a0,256
ffffffffc020302e:	40e080ef          	jal	ra,ffffffffc020b43c <strcpy>
ffffffffc0203032:	10040593          	addi	a1,s0,256
ffffffffc0203036:	10000513          	li	a0,256
ffffffffc020303a:	414080ef          	jal	ra,ffffffffc020b44e <strcmp>
ffffffffc020303e:	4a051363          	bnez	a0,ffffffffc02034e4 <pmm_init+0xa14>
ffffffffc0203042:	000bb683          	ld	a3,0(s7)
ffffffffc0203046:	00080737          	lui	a4,0x80
ffffffffc020304a:	547d                	li	s0,-1
ffffffffc020304c:	40da06b3          	sub	a3,s4,a3
ffffffffc0203050:	8699                	srai	a3,a3,0x6
ffffffffc0203052:	609c                	ld	a5,0(s1)
ffffffffc0203054:	96ba                	add	a3,a3,a4
ffffffffc0203056:	8031                	srli	s0,s0,0xc
ffffffffc0203058:	0086f733          	and	a4,a3,s0
ffffffffc020305c:	06b2                	slli	a3,a3,0xc
ffffffffc020305e:	6ef77263          	bgeu	a4,a5,ffffffffc0203742 <pmm_init+0xc72>
ffffffffc0203062:	0009b783          	ld	a5,0(s3)
ffffffffc0203066:	10000513          	li	a0,256
ffffffffc020306a:	96be                	add	a3,a3,a5
ffffffffc020306c:	10068023          	sb	zero,256(a3)
ffffffffc0203070:	396080ef          	jal	ra,ffffffffc020b406 <strlen>
ffffffffc0203074:	44051863          	bnez	a0,ffffffffc02034c4 <pmm_init+0x9f4>
ffffffffc0203078:	00093a83          	ld	s5,0(s2)
ffffffffc020307c:	609c                	ld	a5,0(s1)
ffffffffc020307e:	000ab683          	ld	a3,0(s5) # fffffffffffff000 <end+0x3fd686f0>
ffffffffc0203082:	068a                	slli	a3,a3,0x2
ffffffffc0203084:	82b1                	srli	a3,a3,0xc
ffffffffc0203086:	2ef6fd63          	bgeu	a3,a5,ffffffffc0203380 <pmm_init+0x8b0>
ffffffffc020308a:	8c75                	and	s0,s0,a3
ffffffffc020308c:	06b2                	slli	a3,a3,0xc
ffffffffc020308e:	6af47a63          	bgeu	s0,a5,ffffffffc0203742 <pmm_init+0xc72>
ffffffffc0203092:	0009b403          	ld	s0,0(s3)
ffffffffc0203096:	9436                	add	s0,s0,a3
ffffffffc0203098:	100027f3          	csrr	a5,sstatus
ffffffffc020309c:	8b89                	andi	a5,a5,2
ffffffffc020309e:	1e079c63          	bnez	a5,ffffffffc0203296 <pmm_init+0x7c6>
ffffffffc02030a2:	000b3783          	ld	a5,0(s6)
ffffffffc02030a6:	4585                	li	a1,1
ffffffffc02030a8:	8552                	mv	a0,s4
ffffffffc02030aa:	739c                	ld	a5,32(a5)
ffffffffc02030ac:	9782                	jalr	a5
ffffffffc02030ae:	601c                	ld	a5,0(s0)
ffffffffc02030b0:	6098                	ld	a4,0(s1)
ffffffffc02030b2:	078a                	slli	a5,a5,0x2
ffffffffc02030b4:	83b1                	srli	a5,a5,0xc
ffffffffc02030b6:	2ce7f563          	bgeu	a5,a4,ffffffffc0203380 <pmm_init+0x8b0>
ffffffffc02030ba:	000bb503          	ld	a0,0(s7)
ffffffffc02030be:	fff80737          	lui	a4,0xfff80
ffffffffc02030c2:	97ba                	add	a5,a5,a4
ffffffffc02030c4:	079a                	slli	a5,a5,0x6
ffffffffc02030c6:	953e                	add	a0,a0,a5
ffffffffc02030c8:	100027f3          	csrr	a5,sstatus
ffffffffc02030cc:	8b89                	andi	a5,a5,2
ffffffffc02030ce:	1a079863          	bnez	a5,ffffffffc020327e <pmm_init+0x7ae>
ffffffffc02030d2:	000b3783          	ld	a5,0(s6)
ffffffffc02030d6:	4585                	li	a1,1
ffffffffc02030d8:	739c                	ld	a5,32(a5)
ffffffffc02030da:	9782                	jalr	a5
ffffffffc02030dc:	000ab783          	ld	a5,0(s5)
ffffffffc02030e0:	6098                	ld	a4,0(s1)
ffffffffc02030e2:	078a                	slli	a5,a5,0x2
ffffffffc02030e4:	83b1                	srli	a5,a5,0xc
ffffffffc02030e6:	28e7fd63          	bgeu	a5,a4,ffffffffc0203380 <pmm_init+0x8b0>
ffffffffc02030ea:	000bb503          	ld	a0,0(s7)
ffffffffc02030ee:	fff80737          	lui	a4,0xfff80
ffffffffc02030f2:	97ba                	add	a5,a5,a4
ffffffffc02030f4:	079a                	slli	a5,a5,0x6
ffffffffc02030f6:	953e                	add	a0,a0,a5
ffffffffc02030f8:	100027f3          	csrr	a5,sstatus
ffffffffc02030fc:	8b89                	andi	a5,a5,2
ffffffffc02030fe:	16079463          	bnez	a5,ffffffffc0203266 <pmm_init+0x796>
ffffffffc0203102:	000b3783          	ld	a5,0(s6)
ffffffffc0203106:	4585                	li	a1,1
ffffffffc0203108:	739c                	ld	a5,32(a5)
ffffffffc020310a:	9782                	jalr	a5
ffffffffc020310c:	00093783          	ld	a5,0(s2)
ffffffffc0203110:	0007b023          	sd	zero,0(a5)
ffffffffc0203114:	12000073          	sfence.vma
ffffffffc0203118:	100027f3          	csrr	a5,sstatus
ffffffffc020311c:	8b89                	andi	a5,a5,2
ffffffffc020311e:	12079a63          	bnez	a5,ffffffffc0203252 <pmm_init+0x782>
ffffffffc0203122:	000b3783          	ld	a5,0(s6)
ffffffffc0203126:	779c                	ld	a5,40(a5)
ffffffffc0203128:	9782                	jalr	a5
ffffffffc020312a:	842a                	mv	s0,a0
ffffffffc020312c:	488c1e63          	bne	s8,s0,ffffffffc02035c8 <pmm_init+0xaf8>
ffffffffc0203130:	0000a517          	auipc	a0,0xa
ffffffffc0203134:	b0050513          	addi	a0,a0,-1280 # ffffffffc020cc30 <default_pmm_manager+0x7b8>
ffffffffc0203138:	86efd0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc020313c:	7406                	ld	s0,96(sp)
ffffffffc020313e:	70a6                	ld	ra,104(sp)
ffffffffc0203140:	64e6                	ld	s1,88(sp)
ffffffffc0203142:	6946                	ld	s2,80(sp)
ffffffffc0203144:	69a6                	ld	s3,72(sp)
ffffffffc0203146:	6a06                	ld	s4,64(sp)
ffffffffc0203148:	7ae2                	ld	s5,56(sp)
ffffffffc020314a:	7b42                	ld	s6,48(sp)
ffffffffc020314c:	7ba2                	ld	s7,40(sp)
ffffffffc020314e:	7c02                	ld	s8,32(sp)
ffffffffc0203150:	6ce2                	ld	s9,24(sp)
ffffffffc0203152:	6165                	addi	sp,sp,112
ffffffffc0203154:	e17fe06f          	j	ffffffffc0201f6a <kmalloc_init>
ffffffffc0203158:	c80007b7          	lui	a5,0xc8000
ffffffffc020315c:	b411                	j	ffffffffc0202b60 <pmm_init+0x90>
ffffffffc020315e:	b15fd0ef          	jal	ra,ffffffffc0200c72 <intr_disable>
ffffffffc0203162:	000b3783          	ld	a5,0(s6)
ffffffffc0203166:	4505                	li	a0,1
ffffffffc0203168:	6f9c                	ld	a5,24(a5)
ffffffffc020316a:	9782                	jalr	a5
ffffffffc020316c:	8c2a                	mv	s8,a0
ffffffffc020316e:	afffd0ef          	jal	ra,ffffffffc0200c6c <intr_enable>
ffffffffc0203172:	b9a9                	j	ffffffffc0202dcc <pmm_init+0x2fc>
ffffffffc0203174:	afffd0ef          	jal	ra,ffffffffc0200c72 <intr_disable>
ffffffffc0203178:	000b3783          	ld	a5,0(s6)
ffffffffc020317c:	4505                	li	a0,1
ffffffffc020317e:	6f9c                	ld	a5,24(a5)
ffffffffc0203180:	9782                	jalr	a5
ffffffffc0203182:	8a2a                	mv	s4,a0
ffffffffc0203184:	ae9fd0ef          	jal	ra,ffffffffc0200c6c <intr_enable>
ffffffffc0203188:	b645                	j	ffffffffc0202d28 <pmm_init+0x258>
ffffffffc020318a:	ae9fd0ef          	jal	ra,ffffffffc0200c72 <intr_disable>
ffffffffc020318e:	000b3783          	ld	a5,0(s6)
ffffffffc0203192:	779c                	ld	a5,40(a5)
ffffffffc0203194:	9782                	jalr	a5
ffffffffc0203196:	842a                	mv	s0,a0
ffffffffc0203198:	ad5fd0ef          	jal	ra,ffffffffc0200c6c <intr_enable>
ffffffffc020319c:	b6b9                	j	ffffffffc0202cea <pmm_init+0x21a>
ffffffffc020319e:	ad5fd0ef          	jal	ra,ffffffffc0200c72 <intr_disable>
ffffffffc02031a2:	000b3783          	ld	a5,0(s6)
ffffffffc02031a6:	4505                	li	a0,1
ffffffffc02031a8:	6f9c                	ld	a5,24(a5)
ffffffffc02031aa:	9782                	jalr	a5
ffffffffc02031ac:	842a                	mv	s0,a0
ffffffffc02031ae:	abffd0ef          	jal	ra,ffffffffc0200c6c <intr_enable>
ffffffffc02031b2:	bc99                	j	ffffffffc0202c08 <pmm_init+0x138>
ffffffffc02031b4:	6705                	lui	a4,0x1
ffffffffc02031b6:	177d                	addi	a4,a4,-1
ffffffffc02031b8:	96ba                	add	a3,a3,a4
ffffffffc02031ba:	8ff5                	and	a5,a5,a3
ffffffffc02031bc:	00c7d713          	srli	a4,a5,0xc
ffffffffc02031c0:	1ca77063          	bgeu	a4,a0,ffffffffc0203380 <pmm_init+0x8b0>
ffffffffc02031c4:	000b3683          	ld	a3,0(s6)
ffffffffc02031c8:	fff80537          	lui	a0,0xfff80
ffffffffc02031cc:	972a                	add	a4,a4,a0
ffffffffc02031ce:	6a94                	ld	a3,16(a3)
ffffffffc02031d0:	8c1d                	sub	s0,s0,a5
ffffffffc02031d2:	00671513          	slli	a0,a4,0x6
ffffffffc02031d6:	00c45593          	srli	a1,s0,0xc
ffffffffc02031da:	9532                	add	a0,a0,a2
ffffffffc02031dc:	9682                	jalr	a3
ffffffffc02031de:	0009b583          	ld	a1,0(s3)
ffffffffc02031e2:	bac5                	j	ffffffffc0202bd2 <pmm_init+0x102>
ffffffffc02031e4:	a8ffd0ef          	jal	ra,ffffffffc0200c72 <intr_disable>
ffffffffc02031e8:	000b3783          	ld	a5,0(s6)
ffffffffc02031ec:	779c                	ld	a5,40(a5)
ffffffffc02031ee:	9782                	jalr	a5
ffffffffc02031f0:	8c2a                	mv	s8,a0
ffffffffc02031f2:	a7bfd0ef          	jal	ra,ffffffffc0200c6c <intr_enable>
ffffffffc02031f6:	b361                	j	ffffffffc0202f7e <pmm_init+0x4ae>
ffffffffc02031f8:	a7bfd0ef          	jal	ra,ffffffffc0200c72 <intr_disable>
ffffffffc02031fc:	000b3783          	ld	a5,0(s6)
ffffffffc0203200:	779c                	ld	a5,40(a5)
ffffffffc0203202:	9782                	jalr	a5
ffffffffc0203204:	8a2a                	mv	s4,a0
ffffffffc0203206:	a67fd0ef          	jal	ra,ffffffffc0200c6c <intr_enable>
ffffffffc020320a:	bb81                	j	ffffffffc0202f5a <pmm_init+0x48a>
ffffffffc020320c:	e42a                	sd	a0,8(sp)
ffffffffc020320e:	a65fd0ef          	jal	ra,ffffffffc0200c72 <intr_disable>
ffffffffc0203212:	000b3783          	ld	a5,0(s6)
ffffffffc0203216:	6522                	ld	a0,8(sp)
ffffffffc0203218:	4585                	li	a1,1
ffffffffc020321a:	739c                	ld	a5,32(a5)
ffffffffc020321c:	9782                	jalr	a5
ffffffffc020321e:	a4ffd0ef          	jal	ra,ffffffffc0200c6c <intr_enable>
ffffffffc0203222:	bb21                	j	ffffffffc0202f3a <pmm_init+0x46a>
ffffffffc0203224:	e42a                	sd	a0,8(sp)
ffffffffc0203226:	a4dfd0ef          	jal	ra,ffffffffc0200c72 <intr_disable>
ffffffffc020322a:	000b3783          	ld	a5,0(s6)
ffffffffc020322e:	6522                	ld	a0,8(sp)
ffffffffc0203230:	4585                	li	a1,1
ffffffffc0203232:	739c                	ld	a5,32(a5)
ffffffffc0203234:	9782                	jalr	a5
ffffffffc0203236:	a37fd0ef          	jal	ra,ffffffffc0200c6c <intr_enable>
ffffffffc020323a:	b9c1                	j	ffffffffc0202f0a <pmm_init+0x43a>
ffffffffc020323c:	a37fd0ef          	jal	ra,ffffffffc0200c72 <intr_disable>
ffffffffc0203240:	000b3783          	ld	a5,0(s6)
ffffffffc0203244:	4505                	li	a0,1
ffffffffc0203246:	6f9c                	ld	a5,24(a5)
ffffffffc0203248:	9782                	jalr	a5
ffffffffc020324a:	8a2a                	mv	s4,a0
ffffffffc020324c:	a21fd0ef          	jal	ra,ffffffffc0200c6c <intr_enable>
ffffffffc0203250:	bb51                	j	ffffffffc0202fe4 <pmm_init+0x514>
ffffffffc0203252:	a21fd0ef          	jal	ra,ffffffffc0200c72 <intr_disable>
ffffffffc0203256:	000b3783          	ld	a5,0(s6)
ffffffffc020325a:	779c                	ld	a5,40(a5)
ffffffffc020325c:	9782                	jalr	a5
ffffffffc020325e:	842a                	mv	s0,a0
ffffffffc0203260:	a0dfd0ef          	jal	ra,ffffffffc0200c6c <intr_enable>
ffffffffc0203264:	b5e1                	j	ffffffffc020312c <pmm_init+0x65c>
ffffffffc0203266:	e42a                	sd	a0,8(sp)
ffffffffc0203268:	a0bfd0ef          	jal	ra,ffffffffc0200c72 <intr_disable>
ffffffffc020326c:	000b3783          	ld	a5,0(s6)
ffffffffc0203270:	6522                	ld	a0,8(sp)
ffffffffc0203272:	4585                	li	a1,1
ffffffffc0203274:	739c                	ld	a5,32(a5)
ffffffffc0203276:	9782                	jalr	a5
ffffffffc0203278:	9f5fd0ef          	jal	ra,ffffffffc0200c6c <intr_enable>
ffffffffc020327c:	bd41                	j	ffffffffc020310c <pmm_init+0x63c>
ffffffffc020327e:	e42a                	sd	a0,8(sp)
ffffffffc0203280:	9f3fd0ef          	jal	ra,ffffffffc0200c72 <intr_disable>
ffffffffc0203284:	000b3783          	ld	a5,0(s6)
ffffffffc0203288:	6522                	ld	a0,8(sp)
ffffffffc020328a:	4585                	li	a1,1
ffffffffc020328c:	739c                	ld	a5,32(a5)
ffffffffc020328e:	9782                	jalr	a5
ffffffffc0203290:	9ddfd0ef          	jal	ra,ffffffffc0200c6c <intr_enable>
ffffffffc0203294:	b5a1                	j	ffffffffc02030dc <pmm_init+0x60c>
ffffffffc0203296:	9ddfd0ef          	jal	ra,ffffffffc0200c72 <intr_disable>
ffffffffc020329a:	000b3783          	ld	a5,0(s6)
ffffffffc020329e:	4585                	li	a1,1
ffffffffc02032a0:	8552                	mv	a0,s4
ffffffffc02032a2:	739c                	ld	a5,32(a5)
ffffffffc02032a4:	9782                	jalr	a5
ffffffffc02032a6:	9c7fd0ef          	jal	ra,ffffffffc0200c6c <intr_enable>
ffffffffc02032aa:	b511                	j	ffffffffc02030ae <pmm_init+0x5de>
ffffffffc02032ac:	00010417          	auipc	s0,0x10
ffffffffc02032b0:	d5440413          	addi	s0,s0,-684 # ffffffffc0213000 <boot_page_table_sv39>
ffffffffc02032b4:	00010797          	auipc	a5,0x10
ffffffffc02032b8:	d4c78793          	addi	a5,a5,-692 # ffffffffc0213000 <boot_page_table_sv39>
ffffffffc02032bc:	a0f41de3          	bne	s0,a5,ffffffffc0202cd6 <pmm_init+0x206>
ffffffffc02032c0:	4581                	li	a1,0
ffffffffc02032c2:	6605                	lui	a2,0x1
ffffffffc02032c4:	8522                	mv	a0,s0
ffffffffc02032c6:	1e2080ef          	jal	ra,ffffffffc020b4a8 <memset>
ffffffffc02032ca:	0000d597          	auipc	a1,0xd
ffffffffc02032ce:	d3658593          	addi	a1,a1,-714 # ffffffffc0210000 <bootstackguard>
ffffffffc02032d2:	0000e797          	auipc	a5,0xe
ffffffffc02032d6:	d20786a3          	sb	zero,-723(a5) # ffffffffc0210fff <bootstackguard+0xfff>
ffffffffc02032da:	0000d797          	auipc	a5,0xd
ffffffffc02032de:	d2078323          	sb	zero,-730(a5) # ffffffffc0210000 <bootstackguard>
ffffffffc02032e2:	00093503          	ld	a0,0(s2)
ffffffffc02032e6:	2555ec63          	bltu	a1,s5,ffffffffc020353e <pmm_init+0xa6e>
ffffffffc02032ea:	0009b683          	ld	a3,0(s3)
ffffffffc02032ee:	4701                	li	a4,0
ffffffffc02032f0:	6605                	lui	a2,0x1
ffffffffc02032f2:	40d586b3          	sub	a3,a1,a3
ffffffffc02032f6:	956ff0ef          	jal	ra,ffffffffc020244c <boot_map_segment>
ffffffffc02032fa:	00093503          	ld	a0,0(s2)
ffffffffc02032fe:	23546363          	bltu	s0,s5,ffffffffc0203524 <pmm_init+0xa54>
ffffffffc0203302:	0009b683          	ld	a3,0(s3)
ffffffffc0203306:	4701                	li	a4,0
ffffffffc0203308:	6605                	lui	a2,0x1
ffffffffc020330a:	40d406b3          	sub	a3,s0,a3
ffffffffc020330e:	85a2                	mv	a1,s0
ffffffffc0203310:	93cff0ef          	jal	ra,ffffffffc020244c <boot_map_segment>
ffffffffc0203314:	12000073          	sfence.vma
ffffffffc0203318:	00009517          	auipc	a0,0x9
ffffffffc020331c:	42850513          	addi	a0,a0,1064 # ffffffffc020c740 <default_pmm_manager+0x2c8>
ffffffffc0203320:	e87fc0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc0203324:	ba4d                	j	ffffffffc0202cd6 <pmm_init+0x206>
ffffffffc0203326:	00009697          	auipc	a3,0x9
ffffffffc020332a:	76a68693          	addi	a3,a3,1898 # ffffffffc020ca90 <default_pmm_manager+0x618>
ffffffffc020332e:	00008617          	auipc	a2,0x8
ffffffffc0203332:	66260613          	addi	a2,a2,1634 # ffffffffc020b990 <commands+0x210>
ffffffffc0203336:	28e00593          	li	a1,654
ffffffffc020333a:	00009517          	auipc	a0,0x9
ffffffffc020333e:	28e50513          	addi	a0,a0,654 # ffffffffc020c5c8 <default_pmm_manager+0x150>
ffffffffc0203342:	95cfd0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0203346:	86a2                	mv	a3,s0
ffffffffc0203348:	00009617          	auipc	a2,0x9
ffffffffc020334c:	16860613          	addi	a2,a2,360 # ffffffffc020c4b0 <default_pmm_manager+0x38>
ffffffffc0203350:	28e00593          	li	a1,654
ffffffffc0203354:	00009517          	auipc	a0,0x9
ffffffffc0203358:	27450513          	addi	a0,a0,628 # ffffffffc020c5c8 <default_pmm_manager+0x150>
ffffffffc020335c:	942fd0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0203360:	00009697          	auipc	a3,0x9
ffffffffc0203364:	77068693          	addi	a3,a3,1904 # ffffffffc020cad0 <default_pmm_manager+0x658>
ffffffffc0203368:	00008617          	auipc	a2,0x8
ffffffffc020336c:	62860613          	addi	a2,a2,1576 # ffffffffc020b990 <commands+0x210>
ffffffffc0203370:	28f00593          	li	a1,655
ffffffffc0203374:	00009517          	auipc	a0,0x9
ffffffffc0203378:	25450513          	addi	a0,a0,596 # ffffffffc020c5c8 <default_pmm_manager+0x150>
ffffffffc020337c:	922fd0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0203380:	db5fe0ef          	jal	ra,ffffffffc0202134 <pa2page.part.0>
ffffffffc0203384:	00009697          	auipc	a3,0x9
ffffffffc0203388:	57468693          	addi	a3,a3,1396 # ffffffffc020c8f8 <default_pmm_manager+0x480>
ffffffffc020338c:	00008617          	auipc	a2,0x8
ffffffffc0203390:	60460613          	addi	a2,a2,1540 # ffffffffc020b990 <commands+0x210>
ffffffffc0203394:	26b00593          	li	a1,619
ffffffffc0203398:	00009517          	auipc	a0,0x9
ffffffffc020339c:	23050513          	addi	a0,a0,560 # ffffffffc020c5c8 <default_pmm_manager+0x150>
ffffffffc02033a0:	8fefd0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc02033a4:	00009697          	auipc	a3,0x9
ffffffffc02033a8:	7b468693          	addi	a3,a3,1972 # ffffffffc020cb58 <default_pmm_manager+0x6e0>
ffffffffc02033ac:	00008617          	auipc	a2,0x8
ffffffffc02033b0:	5e460613          	addi	a2,a2,1508 # ffffffffc020b990 <commands+0x210>
ffffffffc02033b4:	29800593          	li	a1,664
ffffffffc02033b8:	00009517          	auipc	a0,0x9
ffffffffc02033bc:	21050513          	addi	a0,a0,528 # ffffffffc020c5c8 <default_pmm_manager+0x150>
ffffffffc02033c0:	8defd0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc02033c4:	00009697          	auipc	a3,0x9
ffffffffc02033c8:	65468693          	addi	a3,a3,1620 # ffffffffc020ca18 <default_pmm_manager+0x5a0>
ffffffffc02033cc:	00008617          	auipc	a2,0x8
ffffffffc02033d0:	5c460613          	addi	a2,a2,1476 # ffffffffc020b990 <commands+0x210>
ffffffffc02033d4:	27700593          	li	a1,631
ffffffffc02033d8:	00009517          	auipc	a0,0x9
ffffffffc02033dc:	1f050513          	addi	a0,a0,496 # ffffffffc020c5c8 <default_pmm_manager+0x150>
ffffffffc02033e0:	8befd0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc02033e4:	00009697          	auipc	a3,0x9
ffffffffc02033e8:	60468693          	addi	a3,a3,1540 # ffffffffc020c9e8 <default_pmm_manager+0x570>
ffffffffc02033ec:	00008617          	auipc	a2,0x8
ffffffffc02033f0:	5a460613          	addi	a2,a2,1444 # ffffffffc020b990 <commands+0x210>
ffffffffc02033f4:	26d00593          	li	a1,621
ffffffffc02033f8:	00009517          	auipc	a0,0x9
ffffffffc02033fc:	1d050513          	addi	a0,a0,464 # ffffffffc020c5c8 <default_pmm_manager+0x150>
ffffffffc0203400:	89efd0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0203404:	00009697          	auipc	a3,0x9
ffffffffc0203408:	45468693          	addi	a3,a3,1108 # ffffffffc020c858 <default_pmm_manager+0x3e0>
ffffffffc020340c:	00008617          	auipc	a2,0x8
ffffffffc0203410:	58460613          	addi	a2,a2,1412 # ffffffffc020b990 <commands+0x210>
ffffffffc0203414:	26c00593          	li	a1,620
ffffffffc0203418:	00009517          	auipc	a0,0x9
ffffffffc020341c:	1b050513          	addi	a0,a0,432 # ffffffffc020c5c8 <default_pmm_manager+0x150>
ffffffffc0203420:	87efd0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0203424:	00009697          	auipc	a3,0x9
ffffffffc0203428:	5ac68693          	addi	a3,a3,1452 # ffffffffc020c9d0 <default_pmm_manager+0x558>
ffffffffc020342c:	00008617          	auipc	a2,0x8
ffffffffc0203430:	56460613          	addi	a2,a2,1380 # ffffffffc020b990 <commands+0x210>
ffffffffc0203434:	27100593          	li	a1,625
ffffffffc0203438:	00009517          	auipc	a0,0x9
ffffffffc020343c:	19050513          	addi	a0,a0,400 # ffffffffc020c5c8 <default_pmm_manager+0x150>
ffffffffc0203440:	85efd0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0203444:	00009697          	auipc	a3,0x9
ffffffffc0203448:	42c68693          	addi	a3,a3,1068 # ffffffffc020c870 <default_pmm_manager+0x3f8>
ffffffffc020344c:	00008617          	auipc	a2,0x8
ffffffffc0203450:	54460613          	addi	a2,a2,1348 # ffffffffc020b990 <commands+0x210>
ffffffffc0203454:	27000593          	li	a1,624
ffffffffc0203458:	00009517          	auipc	a0,0x9
ffffffffc020345c:	17050513          	addi	a0,a0,368 # ffffffffc020c5c8 <default_pmm_manager+0x150>
ffffffffc0203460:	83efd0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0203464:	00009697          	auipc	a3,0x9
ffffffffc0203468:	68468693          	addi	a3,a3,1668 # ffffffffc020cae8 <default_pmm_manager+0x670>
ffffffffc020346c:	00008617          	auipc	a2,0x8
ffffffffc0203470:	52460613          	addi	a2,a2,1316 # ffffffffc020b990 <commands+0x210>
ffffffffc0203474:	29200593          	li	a1,658
ffffffffc0203478:	00009517          	auipc	a0,0x9
ffffffffc020347c:	15050513          	addi	a0,a0,336 # ffffffffc020c5c8 <default_pmm_manager+0x150>
ffffffffc0203480:	81efd0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0203484:	00009697          	auipc	a3,0x9
ffffffffc0203488:	6bc68693          	addi	a3,a3,1724 # ffffffffc020cb40 <default_pmm_manager+0x6c8>
ffffffffc020348c:	00008617          	auipc	a2,0x8
ffffffffc0203490:	50460613          	addi	a2,a2,1284 # ffffffffc020b990 <commands+0x210>
ffffffffc0203494:	29700593          	li	a1,663
ffffffffc0203498:	00009517          	auipc	a0,0x9
ffffffffc020349c:	13050513          	addi	a0,a0,304 # ffffffffc020c5c8 <default_pmm_manager+0x150>
ffffffffc02034a0:	ffffc0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc02034a4:	00009697          	auipc	a3,0x9
ffffffffc02034a8:	65c68693          	addi	a3,a3,1628 # ffffffffc020cb00 <default_pmm_manager+0x688>
ffffffffc02034ac:	00008617          	auipc	a2,0x8
ffffffffc02034b0:	4e460613          	addi	a2,a2,1252 # ffffffffc020b990 <commands+0x210>
ffffffffc02034b4:	29600593          	li	a1,662
ffffffffc02034b8:	00009517          	auipc	a0,0x9
ffffffffc02034bc:	11050513          	addi	a0,a0,272 # ffffffffc020c5c8 <default_pmm_manager+0x150>
ffffffffc02034c0:	fdffc0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc02034c4:	00009697          	auipc	a3,0x9
ffffffffc02034c8:	74468693          	addi	a3,a3,1860 # ffffffffc020cc08 <default_pmm_manager+0x790>
ffffffffc02034cc:	00008617          	auipc	a2,0x8
ffffffffc02034d0:	4c460613          	addi	a2,a2,1220 # ffffffffc020b990 <commands+0x210>
ffffffffc02034d4:	2a000593          	li	a1,672
ffffffffc02034d8:	00009517          	auipc	a0,0x9
ffffffffc02034dc:	0f050513          	addi	a0,a0,240 # ffffffffc020c5c8 <default_pmm_manager+0x150>
ffffffffc02034e0:	fbffc0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc02034e4:	00009697          	auipc	a3,0x9
ffffffffc02034e8:	6ec68693          	addi	a3,a3,1772 # ffffffffc020cbd0 <default_pmm_manager+0x758>
ffffffffc02034ec:	00008617          	auipc	a2,0x8
ffffffffc02034f0:	4a460613          	addi	a2,a2,1188 # ffffffffc020b990 <commands+0x210>
ffffffffc02034f4:	29d00593          	li	a1,669
ffffffffc02034f8:	00009517          	auipc	a0,0x9
ffffffffc02034fc:	0d050513          	addi	a0,a0,208 # ffffffffc020c5c8 <default_pmm_manager+0x150>
ffffffffc0203500:	f9ffc0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0203504:	00009697          	auipc	a3,0x9
ffffffffc0203508:	69c68693          	addi	a3,a3,1692 # ffffffffc020cba0 <default_pmm_manager+0x728>
ffffffffc020350c:	00008617          	auipc	a2,0x8
ffffffffc0203510:	48460613          	addi	a2,a2,1156 # ffffffffc020b990 <commands+0x210>
ffffffffc0203514:	29900593          	li	a1,665
ffffffffc0203518:	00009517          	auipc	a0,0x9
ffffffffc020351c:	0b050513          	addi	a0,a0,176 # ffffffffc020c5c8 <default_pmm_manager+0x150>
ffffffffc0203520:	f7ffc0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0203524:	86a2                	mv	a3,s0
ffffffffc0203526:	00009617          	auipc	a2,0x9
ffffffffc020352a:	03260613          	addi	a2,a2,50 # ffffffffc020c558 <default_pmm_manager+0xe0>
ffffffffc020352e:	0dc00593          	li	a1,220
ffffffffc0203532:	00009517          	auipc	a0,0x9
ffffffffc0203536:	09650513          	addi	a0,a0,150 # ffffffffc020c5c8 <default_pmm_manager+0x150>
ffffffffc020353a:	f65fc0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc020353e:	86ae                	mv	a3,a1
ffffffffc0203540:	00009617          	auipc	a2,0x9
ffffffffc0203544:	01860613          	addi	a2,a2,24 # ffffffffc020c558 <default_pmm_manager+0xe0>
ffffffffc0203548:	0db00593          	li	a1,219
ffffffffc020354c:	00009517          	auipc	a0,0x9
ffffffffc0203550:	07c50513          	addi	a0,a0,124 # ffffffffc020c5c8 <default_pmm_manager+0x150>
ffffffffc0203554:	f4bfc0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0203558:	00009697          	auipc	a3,0x9
ffffffffc020355c:	23068693          	addi	a3,a3,560 # ffffffffc020c788 <default_pmm_manager+0x310>
ffffffffc0203560:	00008617          	auipc	a2,0x8
ffffffffc0203564:	43060613          	addi	a2,a2,1072 # ffffffffc020b990 <commands+0x210>
ffffffffc0203568:	25000593          	li	a1,592
ffffffffc020356c:	00009517          	auipc	a0,0x9
ffffffffc0203570:	05c50513          	addi	a0,a0,92 # ffffffffc020c5c8 <default_pmm_manager+0x150>
ffffffffc0203574:	f2bfc0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0203578:	00009697          	auipc	a3,0x9
ffffffffc020357c:	1f068693          	addi	a3,a3,496 # ffffffffc020c768 <default_pmm_manager+0x2f0>
ffffffffc0203580:	00008617          	auipc	a2,0x8
ffffffffc0203584:	41060613          	addi	a2,a2,1040 # ffffffffc020b990 <commands+0x210>
ffffffffc0203588:	24f00593          	li	a1,591
ffffffffc020358c:	00009517          	auipc	a0,0x9
ffffffffc0203590:	03c50513          	addi	a0,a0,60 # ffffffffc020c5c8 <default_pmm_manager+0x150>
ffffffffc0203594:	f0bfc0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0203598:	00009617          	auipc	a2,0x9
ffffffffc020359c:	16060613          	addi	a2,a2,352 # ffffffffc020c6f8 <default_pmm_manager+0x280>
ffffffffc02035a0:	0aa00593          	li	a1,170
ffffffffc02035a4:	00009517          	auipc	a0,0x9
ffffffffc02035a8:	02450513          	addi	a0,a0,36 # ffffffffc020c5c8 <default_pmm_manager+0x150>
ffffffffc02035ac:	ef3fc0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc02035b0:	00009617          	auipc	a2,0x9
ffffffffc02035b4:	0b060613          	addi	a2,a2,176 # ffffffffc020c660 <default_pmm_manager+0x1e8>
ffffffffc02035b8:	06500593          	li	a1,101
ffffffffc02035bc:	00009517          	auipc	a0,0x9
ffffffffc02035c0:	00c50513          	addi	a0,a0,12 # ffffffffc020c5c8 <default_pmm_manager+0x150>
ffffffffc02035c4:	edbfc0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc02035c8:	00009697          	auipc	a3,0x9
ffffffffc02035cc:	48068693          	addi	a3,a3,1152 # ffffffffc020ca48 <default_pmm_manager+0x5d0>
ffffffffc02035d0:	00008617          	auipc	a2,0x8
ffffffffc02035d4:	3c060613          	addi	a2,a2,960 # ffffffffc020b990 <commands+0x210>
ffffffffc02035d8:	2a900593          	li	a1,681
ffffffffc02035dc:	00009517          	auipc	a0,0x9
ffffffffc02035e0:	fec50513          	addi	a0,a0,-20 # ffffffffc020c5c8 <default_pmm_manager+0x150>
ffffffffc02035e4:	ebbfc0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc02035e8:	00009697          	auipc	a3,0x9
ffffffffc02035ec:	2a068693          	addi	a3,a3,672 # ffffffffc020c888 <default_pmm_manager+0x410>
ffffffffc02035f0:	00008617          	auipc	a2,0x8
ffffffffc02035f4:	3a060613          	addi	a2,a2,928 # ffffffffc020b990 <commands+0x210>
ffffffffc02035f8:	25e00593          	li	a1,606
ffffffffc02035fc:	00009517          	auipc	a0,0x9
ffffffffc0203600:	fcc50513          	addi	a0,a0,-52 # ffffffffc020c5c8 <default_pmm_manager+0x150>
ffffffffc0203604:	e9bfc0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0203608:	86d6                	mv	a3,s5
ffffffffc020360a:	00009617          	auipc	a2,0x9
ffffffffc020360e:	ea660613          	addi	a2,a2,-346 # ffffffffc020c4b0 <default_pmm_manager+0x38>
ffffffffc0203612:	25d00593          	li	a1,605
ffffffffc0203616:	00009517          	auipc	a0,0x9
ffffffffc020361a:	fb250513          	addi	a0,a0,-78 # ffffffffc020c5c8 <default_pmm_manager+0x150>
ffffffffc020361e:	e81fc0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0203622:	00009697          	auipc	a3,0x9
ffffffffc0203626:	3ae68693          	addi	a3,a3,942 # ffffffffc020c9d0 <default_pmm_manager+0x558>
ffffffffc020362a:	00008617          	auipc	a2,0x8
ffffffffc020362e:	36660613          	addi	a2,a2,870 # ffffffffc020b990 <commands+0x210>
ffffffffc0203632:	26a00593          	li	a1,618
ffffffffc0203636:	00009517          	auipc	a0,0x9
ffffffffc020363a:	f9250513          	addi	a0,a0,-110 # ffffffffc020c5c8 <default_pmm_manager+0x150>
ffffffffc020363e:	e61fc0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0203642:	00009697          	auipc	a3,0x9
ffffffffc0203646:	37668693          	addi	a3,a3,886 # ffffffffc020c9b8 <default_pmm_manager+0x540>
ffffffffc020364a:	00008617          	auipc	a2,0x8
ffffffffc020364e:	34660613          	addi	a2,a2,838 # ffffffffc020b990 <commands+0x210>
ffffffffc0203652:	26900593          	li	a1,617
ffffffffc0203656:	00009517          	auipc	a0,0x9
ffffffffc020365a:	f7250513          	addi	a0,a0,-142 # ffffffffc020c5c8 <default_pmm_manager+0x150>
ffffffffc020365e:	e41fc0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0203662:	00009697          	auipc	a3,0x9
ffffffffc0203666:	32668693          	addi	a3,a3,806 # ffffffffc020c988 <default_pmm_manager+0x510>
ffffffffc020366a:	00008617          	auipc	a2,0x8
ffffffffc020366e:	32660613          	addi	a2,a2,806 # ffffffffc020b990 <commands+0x210>
ffffffffc0203672:	26800593          	li	a1,616
ffffffffc0203676:	00009517          	auipc	a0,0x9
ffffffffc020367a:	f5250513          	addi	a0,a0,-174 # ffffffffc020c5c8 <default_pmm_manager+0x150>
ffffffffc020367e:	e21fc0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0203682:	00009697          	auipc	a3,0x9
ffffffffc0203686:	2ee68693          	addi	a3,a3,750 # ffffffffc020c970 <default_pmm_manager+0x4f8>
ffffffffc020368a:	00008617          	auipc	a2,0x8
ffffffffc020368e:	30660613          	addi	a2,a2,774 # ffffffffc020b990 <commands+0x210>
ffffffffc0203692:	26600593          	li	a1,614
ffffffffc0203696:	00009517          	auipc	a0,0x9
ffffffffc020369a:	f3250513          	addi	a0,a0,-206 # ffffffffc020c5c8 <default_pmm_manager+0x150>
ffffffffc020369e:	e01fc0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc02036a2:	00009697          	auipc	a3,0x9
ffffffffc02036a6:	2ae68693          	addi	a3,a3,686 # ffffffffc020c950 <default_pmm_manager+0x4d8>
ffffffffc02036aa:	00008617          	auipc	a2,0x8
ffffffffc02036ae:	2e660613          	addi	a2,a2,742 # ffffffffc020b990 <commands+0x210>
ffffffffc02036b2:	26500593          	li	a1,613
ffffffffc02036b6:	00009517          	auipc	a0,0x9
ffffffffc02036ba:	f1250513          	addi	a0,a0,-238 # ffffffffc020c5c8 <default_pmm_manager+0x150>
ffffffffc02036be:	de1fc0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc02036c2:	00009697          	auipc	a3,0x9
ffffffffc02036c6:	27e68693          	addi	a3,a3,638 # ffffffffc020c940 <default_pmm_manager+0x4c8>
ffffffffc02036ca:	00008617          	auipc	a2,0x8
ffffffffc02036ce:	2c660613          	addi	a2,a2,710 # ffffffffc020b990 <commands+0x210>
ffffffffc02036d2:	26400593          	li	a1,612
ffffffffc02036d6:	00009517          	auipc	a0,0x9
ffffffffc02036da:	ef250513          	addi	a0,a0,-270 # ffffffffc020c5c8 <default_pmm_manager+0x150>
ffffffffc02036de:	dc1fc0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc02036e2:	00009697          	auipc	a3,0x9
ffffffffc02036e6:	24e68693          	addi	a3,a3,590 # ffffffffc020c930 <default_pmm_manager+0x4b8>
ffffffffc02036ea:	00008617          	auipc	a2,0x8
ffffffffc02036ee:	2a660613          	addi	a2,a2,678 # ffffffffc020b990 <commands+0x210>
ffffffffc02036f2:	26300593          	li	a1,611
ffffffffc02036f6:	00009517          	auipc	a0,0x9
ffffffffc02036fa:	ed250513          	addi	a0,a0,-302 # ffffffffc020c5c8 <default_pmm_manager+0x150>
ffffffffc02036fe:	da1fc0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0203702:	00009697          	auipc	a3,0x9
ffffffffc0203706:	1f668693          	addi	a3,a3,502 # ffffffffc020c8f8 <default_pmm_manager+0x480>
ffffffffc020370a:	00008617          	auipc	a2,0x8
ffffffffc020370e:	28660613          	addi	a2,a2,646 # ffffffffc020b990 <commands+0x210>
ffffffffc0203712:	26200593          	li	a1,610
ffffffffc0203716:	00009517          	auipc	a0,0x9
ffffffffc020371a:	eb250513          	addi	a0,a0,-334 # ffffffffc020c5c8 <default_pmm_manager+0x150>
ffffffffc020371e:	d81fc0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0203722:	00009697          	auipc	a3,0x9
ffffffffc0203726:	32668693          	addi	a3,a3,806 # ffffffffc020ca48 <default_pmm_manager+0x5d0>
ffffffffc020372a:	00008617          	auipc	a2,0x8
ffffffffc020372e:	26660613          	addi	a2,a2,614 # ffffffffc020b990 <commands+0x210>
ffffffffc0203732:	27f00593          	li	a1,639
ffffffffc0203736:	00009517          	auipc	a0,0x9
ffffffffc020373a:	e9250513          	addi	a0,a0,-366 # ffffffffc020c5c8 <default_pmm_manager+0x150>
ffffffffc020373e:	d61fc0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0203742:	00009617          	auipc	a2,0x9
ffffffffc0203746:	d6e60613          	addi	a2,a2,-658 # ffffffffc020c4b0 <default_pmm_manager+0x38>
ffffffffc020374a:	07100593          	li	a1,113
ffffffffc020374e:	00009517          	auipc	a0,0x9
ffffffffc0203752:	d8a50513          	addi	a0,a0,-630 # ffffffffc020c4d8 <default_pmm_manager+0x60>
ffffffffc0203756:	d49fc0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc020375a:	86a2                	mv	a3,s0
ffffffffc020375c:	00009617          	auipc	a2,0x9
ffffffffc0203760:	dfc60613          	addi	a2,a2,-516 # ffffffffc020c558 <default_pmm_manager+0xe0>
ffffffffc0203764:	0ca00593          	li	a1,202
ffffffffc0203768:	00009517          	auipc	a0,0x9
ffffffffc020376c:	e6050513          	addi	a0,a0,-416 # ffffffffc020c5c8 <default_pmm_manager+0x150>
ffffffffc0203770:	d2ffc0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0203774:	00009617          	auipc	a2,0x9
ffffffffc0203778:	de460613          	addi	a2,a2,-540 # ffffffffc020c558 <default_pmm_manager+0xe0>
ffffffffc020377c:	08100593          	li	a1,129
ffffffffc0203780:	00009517          	auipc	a0,0x9
ffffffffc0203784:	e4850513          	addi	a0,a0,-440 # ffffffffc020c5c8 <default_pmm_manager+0x150>
ffffffffc0203788:	d17fc0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc020378c:	00009697          	auipc	a3,0x9
ffffffffc0203790:	12c68693          	addi	a3,a3,300 # ffffffffc020c8b8 <default_pmm_manager+0x440>
ffffffffc0203794:	00008617          	auipc	a2,0x8
ffffffffc0203798:	1fc60613          	addi	a2,a2,508 # ffffffffc020b990 <commands+0x210>
ffffffffc020379c:	26100593          	li	a1,609
ffffffffc02037a0:	00009517          	auipc	a0,0x9
ffffffffc02037a4:	e2850513          	addi	a0,a0,-472 # ffffffffc020c5c8 <default_pmm_manager+0x150>
ffffffffc02037a8:	cf7fc0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc02037ac:	00009697          	auipc	a3,0x9
ffffffffc02037b0:	04c68693          	addi	a3,a3,76 # ffffffffc020c7f8 <default_pmm_manager+0x380>
ffffffffc02037b4:	00008617          	auipc	a2,0x8
ffffffffc02037b8:	1dc60613          	addi	a2,a2,476 # ffffffffc020b990 <commands+0x210>
ffffffffc02037bc:	25500593          	li	a1,597
ffffffffc02037c0:	00009517          	auipc	a0,0x9
ffffffffc02037c4:	e0850513          	addi	a0,a0,-504 # ffffffffc020c5c8 <default_pmm_manager+0x150>
ffffffffc02037c8:	cd7fc0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc02037cc:	985fe0ef          	jal	ra,ffffffffc0202150 <pte2page.part.0>
ffffffffc02037d0:	00009697          	auipc	a3,0x9
ffffffffc02037d4:	05868693          	addi	a3,a3,88 # ffffffffc020c828 <default_pmm_manager+0x3b0>
ffffffffc02037d8:	00008617          	auipc	a2,0x8
ffffffffc02037dc:	1b860613          	addi	a2,a2,440 # ffffffffc020b990 <commands+0x210>
ffffffffc02037e0:	25800593          	li	a1,600
ffffffffc02037e4:	00009517          	auipc	a0,0x9
ffffffffc02037e8:	de450513          	addi	a0,a0,-540 # ffffffffc020c5c8 <default_pmm_manager+0x150>
ffffffffc02037ec:	cb3fc0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc02037f0:	00009697          	auipc	a3,0x9
ffffffffc02037f4:	fd868693          	addi	a3,a3,-40 # ffffffffc020c7c8 <default_pmm_manager+0x350>
ffffffffc02037f8:	00008617          	auipc	a2,0x8
ffffffffc02037fc:	19860613          	addi	a2,a2,408 # ffffffffc020b990 <commands+0x210>
ffffffffc0203800:	25100593          	li	a1,593
ffffffffc0203804:	00009517          	auipc	a0,0x9
ffffffffc0203808:	dc450513          	addi	a0,a0,-572 # ffffffffc020c5c8 <default_pmm_manager+0x150>
ffffffffc020380c:	c93fc0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0203810:	00009697          	auipc	a3,0x9
ffffffffc0203814:	04868693          	addi	a3,a3,72 # ffffffffc020c858 <default_pmm_manager+0x3e0>
ffffffffc0203818:	00008617          	auipc	a2,0x8
ffffffffc020381c:	17860613          	addi	a2,a2,376 # ffffffffc020b990 <commands+0x210>
ffffffffc0203820:	25900593          	li	a1,601
ffffffffc0203824:	00009517          	auipc	a0,0x9
ffffffffc0203828:	da450513          	addi	a0,a0,-604 # ffffffffc020c5c8 <default_pmm_manager+0x150>
ffffffffc020382c:	c73fc0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0203830:	00009617          	auipc	a2,0x9
ffffffffc0203834:	c8060613          	addi	a2,a2,-896 # ffffffffc020c4b0 <default_pmm_manager+0x38>
ffffffffc0203838:	25c00593          	li	a1,604
ffffffffc020383c:	00009517          	auipc	a0,0x9
ffffffffc0203840:	d8c50513          	addi	a0,a0,-628 # ffffffffc020c5c8 <default_pmm_manager+0x150>
ffffffffc0203844:	c5bfc0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0203848:	00009697          	auipc	a3,0x9
ffffffffc020384c:	02868693          	addi	a3,a3,40 # ffffffffc020c870 <default_pmm_manager+0x3f8>
ffffffffc0203850:	00008617          	auipc	a2,0x8
ffffffffc0203854:	14060613          	addi	a2,a2,320 # ffffffffc020b990 <commands+0x210>
ffffffffc0203858:	25a00593          	li	a1,602
ffffffffc020385c:	00009517          	auipc	a0,0x9
ffffffffc0203860:	d6c50513          	addi	a0,a0,-660 # ffffffffc020c5c8 <default_pmm_manager+0x150>
ffffffffc0203864:	c3bfc0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0203868:	86ca                	mv	a3,s2
ffffffffc020386a:	00009617          	auipc	a2,0x9
ffffffffc020386e:	cee60613          	addi	a2,a2,-786 # ffffffffc020c558 <default_pmm_manager+0xe0>
ffffffffc0203872:	0c600593          	li	a1,198
ffffffffc0203876:	00009517          	auipc	a0,0x9
ffffffffc020387a:	d5250513          	addi	a0,a0,-686 # ffffffffc020c5c8 <default_pmm_manager+0x150>
ffffffffc020387e:	c21fc0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0203882:	00009697          	auipc	a3,0x9
ffffffffc0203886:	14e68693          	addi	a3,a3,334 # ffffffffc020c9d0 <default_pmm_manager+0x558>
ffffffffc020388a:	00008617          	auipc	a2,0x8
ffffffffc020388e:	10660613          	addi	a2,a2,262 # ffffffffc020b990 <commands+0x210>
ffffffffc0203892:	27500593          	li	a1,629
ffffffffc0203896:	00009517          	auipc	a0,0x9
ffffffffc020389a:	d3250513          	addi	a0,a0,-718 # ffffffffc020c5c8 <default_pmm_manager+0x150>
ffffffffc020389e:	c01fc0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc02038a2:	00009697          	auipc	a3,0x9
ffffffffc02038a6:	15e68693          	addi	a3,a3,350 # ffffffffc020ca00 <default_pmm_manager+0x588>
ffffffffc02038aa:	00008617          	auipc	a2,0x8
ffffffffc02038ae:	0e660613          	addi	a2,a2,230 # ffffffffc020b990 <commands+0x210>
ffffffffc02038b2:	27400593          	li	a1,628
ffffffffc02038b6:	00009517          	auipc	a0,0x9
ffffffffc02038ba:	d1250513          	addi	a0,a0,-750 # ffffffffc020c5c8 <default_pmm_manager+0x150>
ffffffffc02038be:	be1fc0ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc02038c2 <copy_range>:
ffffffffc02038c2:	7159                	addi	sp,sp,-112
ffffffffc02038c4:	00d667b3          	or	a5,a2,a3
ffffffffc02038c8:	f486                	sd	ra,104(sp)
ffffffffc02038ca:	f0a2                	sd	s0,96(sp)
ffffffffc02038cc:	eca6                	sd	s1,88(sp)
ffffffffc02038ce:	e8ca                	sd	s2,80(sp)
ffffffffc02038d0:	e4ce                	sd	s3,72(sp)
ffffffffc02038d2:	e0d2                	sd	s4,64(sp)
ffffffffc02038d4:	fc56                	sd	s5,56(sp)
ffffffffc02038d6:	f85a                	sd	s6,48(sp)
ffffffffc02038d8:	f45e                	sd	s7,40(sp)
ffffffffc02038da:	f062                	sd	s8,32(sp)
ffffffffc02038dc:	ec66                	sd	s9,24(sp)
ffffffffc02038de:	e86a                	sd	s10,16(sp)
ffffffffc02038e0:	e46e                	sd	s11,8(sp)
ffffffffc02038e2:	17d2                	slli	a5,a5,0x34
ffffffffc02038e4:	20079f63          	bnez	a5,ffffffffc0203b02 <copy_range+0x240>
ffffffffc02038e8:	002007b7          	lui	a5,0x200
ffffffffc02038ec:	8432                	mv	s0,a2
ffffffffc02038ee:	1af66263          	bltu	a2,a5,ffffffffc0203a92 <copy_range+0x1d0>
ffffffffc02038f2:	8936                	mv	s2,a3
ffffffffc02038f4:	18d67f63          	bgeu	a2,a3,ffffffffc0203a92 <copy_range+0x1d0>
ffffffffc02038f8:	4785                	li	a5,1
ffffffffc02038fa:	07fe                	slli	a5,a5,0x1f
ffffffffc02038fc:	18d7eb63          	bltu	a5,a3,ffffffffc0203a92 <copy_range+0x1d0>
ffffffffc0203900:	5b7d                	li	s6,-1
ffffffffc0203902:	8aaa                	mv	s5,a0
ffffffffc0203904:	89ae                	mv	s3,a1
ffffffffc0203906:	6a05                	lui	s4,0x1
ffffffffc0203908:	00093c17          	auipc	s8,0x93
ffffffffc020390c:	f98c0c13          	addi	s8,s8,-104 # ffffffffc02968a0 <npage>
ffffffffc0203910:	00093b97          	auipc	s7,0x93
ffffffffc0203914:	f98b8b93          	addi	s7,s7,-104 # ffffffffc02968a8 <pages>
ffffffffc0203918:	00cb5b13          	srli	s6,s6,0xc
ffffffffc020391c:	00093c97          	auipc	s9,0x93
ffffffffc0203920:	f94c8c93          	addi	s9,s9,-108 # ffffffffc02968b0 <pmm_manager>
ffffffffc0203924:	4601                	li	a2,0
ffffffffc0203926:	85a2                	mv	a1,s0
ffffffffc0203928:	854e                	mv	a0,s3
ffffffffc020392a:	8fbfe0ef          	jal	ra,ffffffffc0202224 <get_pte>
ffffffffc020392e:	84aa                	mv	s1,a0
ffffffffc0203930:	0e050c63          	beqz	a0,ffffffffc0203a28 <copy_range+0x166>
ffffffffc0203934:	611c                	ld	a5,0(a0)
ffffffffc0203936:	8b85                	andi	a5,a5,1
ffffffffc0203938:	e785                	bnez	a5,ffffffffc0203960 <copy_range+0x9e>
ffffffffc020393a:	9452                	add	s0,s0,s4
ffffffffc020393c:	ff2464e3          	bltu	s0,s2,ffffffffc0203924 <copy_range+0x62>
ffffffffc0203940:	4501                	li	a0,0
ffffffffc0203942:	70a6                	ld	ra,104(sp)
ffffffffc0203944:	7406                	ld	s0,96(sp)
ffffffffc0203946:	64e6                	ld	s1,88(sp)
ffffffffc0203948:	6946                	ld	s2,80(sp)
ffffffffc020394a:	69a6                	ld	s3,72(sp)
ffffffffc020394c:	6a06                	ld	s4,64(sp)
ffffffffc020394e:	7ae2                	ld	s5,56(sp)
ffffffffc0203950:	7b42                	ld	s6,48(sp)
ffffffffc0203952:	7ba2                	ld	s7,40(sp)
ffffffffc0203954:	7c02                	ld	s8,32(sp)
ffffffffc0203956:	6ce2                	ld	s9,24(sp)
ffffffffc0203958:	6d42                	ld	s10,16(sp)
ffffffffc020395a:	6da2                	ld	s11,8(sp)
ffffffffc020395c:	6165                	addi	sp,sp,112
ffffffffc020395e:	8082                	ret
ffffffffc0203960:	4605                	li	a2,1
ffffffffc0203962:	85a2                	mv	a1,s0
ffffffffc0203964:	8556                	mv	a0,s5
ffffffffc0203966:	8bffe0ef          	jal	ra,ffffffffc0202224 <get_pte>
ffffffffc020396a:	c56d                	beqz	a0,ffffffffc0203a54 <copy_range+0x192>
ffffffffc020396c:	609c                	ld	a5,0(s1)
ffffffffc020396e:	0017f713          	andi	a4,a5,1
ffffffffc0203972:	01f7f493          	andi	s1,a5,31
ffffffffc0203976:	16070a63          	beqz	a4,ffffffffc0203aea <copy_range+0x228>
ffffffffc020397a:	000c3683          	ld	a3,0(s8)
ffffffffc020397e:	078a                	slli	a5,a5,0x2
ffffffffc0203980:	00c7d713          	srli	a4,a5,0xc
ffffffffc0203984:	14d77763          	bgeu	a4,a3,ffffffffc0203ad2 <copy_range+0x210>
ffffffffc0203988:	000bb783          	ld	a5,0(s7)
ffffffffc020398c:	fff806b7          	lui	a3,0xfff80
ffffffffc0203990:	9736                	add	a4,a4,a3
ffffffffc0203992:	071a                	slli	a4,a4,0x6
ffffffffc0203994:	00e78db3          	add	s11,a5,a4
ffffffffc0203998:	10002773          	csrr	a4,sstatus
ffffffffc020399c:	8b09                	andi	a4,a4,2
ffffffffc020399e:	e345                	bnez	a4,ffffffffc0203a3e <copy_range+0x17c>
ffffffffc02039a0:	000cb703          	ld	a4,0(s9)
ffffffffc02039a4:	4505                	li	a0,1
ffffffffc02039a6:	6f18                	ld	a4,24(a4)
ffffffffc02039a8:	9702                	jalr	a4
ffffffffc02039aa:	8d2a                	mv	s10,a0
ffffffffc02039ac:	0c0d8363          	beqz	s11,ffffffffc0203a72 <copy_range+0x1b0>
ffffffffc02039b0:	100d0163          	beqz	s10,ffffffffc0203ab2 <copy_range+0x1f0>
ffffffffc02039b4:	000bb703          	ld	a4,0(s7)
ffffffffc02039b8:	000805b7          	lui	a1,0x80
ffffffffc02039bc:	000c3603          	ld	a2,0(s8)
ffffffffc02039c0:	40ed86b3          	sub	a3,s11,a4
ffffffffc02039c4:	8699                	srai	a3,a3,0x6
ffffffffc02039c6:	96ae                	add	a3,a3,a1
ffffffffc02039c8:	0166f7b3          	and	a5,a3,s6
ffffffffc02039cc:	06b2                	slli	a3,a3,0xc
ffffffffc02039ce:	08c7f663          	bgeu	a5,a2,ffffffffc0203a5a <copy_range+0x198>
ffffffffc02039d2:	40ed07b3          	sub	a5,s10,a4
ffffffffc02039d6:	00093717          	auipc	a4,0x93
ffffffffc02039da:	ee270713          	addi	a4,a4,-286 # ffffffffc02968b8 <va_pa_offset>
ffffffffc02039de:	6308                	ld	a0,0(a4)
ffffffffc02039e0:	8799                	srai	a5,a5,0x6
ffffffffc02039e2:	97ae                	add	a5,a5,a1
ffffffffc02039e4:	0167f733          	and	a4,a5,s6
ffffffffc02039e8:	00a685b3          	add	a1,a3,a0
ffffffffc02039ec:	07b2                	slli	a5,a5,0xc
ffffffffc02039ee:	06c77563          	bgeu	a4,a2,ffffffffc0203a58 <copy_range+0x196>
ffffffffc02039f2:	6605                	lui	a2,0x1
ffffffffc02039f4:	953e                	add	a0,a0,a5
ffffffffc02039f6:	305070ef          	jal	ra,ffffffffc020b4fa <memcpy>
ffffffffc02039fa:	86a6                	mv	a3,s1
ffffffffc02039fc:	8622                	mv	a2,s0
ffffffffc02039fe:	85ea                	mv	a1,s10
ffffffffc0203a00:	8556                	mv	a0,s5
ffffffffc0203a02:	fd9fe0ef          	jal	ra,ffffffffc02029da <page_insert>
ffffffffc0203a06:	d915                	beqz	a0,ffffffffc020393a <copy_range+0x78>
ffffffffc0203a08:	00009697          	auipc	a3,0x9
ffffffffc0203a0c:	26868693          	addi	a3,a3,616 # ffffffffc020cc70 <default_pmm_manager+0x7f8>
ffffffffc0203a10:	00008617          	auipc	a2,0x8
ffffffffc0203a14:	f8060613          	addi	a2,a2,-128 # ffffffffc020b990 <commands+0x210>
ffffffffc0203a18:	1ed00593          	li	a1,493
ffffffffc0203a1c:	00009517          	auipc	a0,0x9
ffffffffc0203a20:	bac50513          	addi	a0,a0,-1108 # ffffffffc020c5c8 <default_pmm_manager+0x150>
ffffffffc0203a24:	a7bfc0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0203a28:	00200637          	lui	a2,0x200
ffffffffc0203a2c:	9432                	add	s0,s0,a2
ffffffffc0203a2e:	ffe00637          	lui	a2,0xffe00
ffffffffc0203a32:	8c71                	and	s0,s0,a2
ffffffffc0203a34:	f00406e3          	beqz	s0,ffffffffc0203940 <copy_range+0x7e>
ffffffffc0203a38:	ef2466e3          	bltu	s0,s2,ffffffffc0203924 <copy_range+0x62>
ffffffffc0203a3c:	b711                	j	ffffffffc0203940 <copy_range+0x7e>
ffffffffc0203a3e:	a34fd0ef          	jal	ra,ffffffffc0200c72 <intr_disable>
ffffffffc0203a42:	000cb703          	ld	a4,0(s9)
ffffffffc0203a46:	4505                	li	a0,1
ffffffffc0203a48:	6f18                	ld	a4,24(a4)
ffffffffc0203a4a:	9702                	jalr	a4
ffffffffc0203a4c:	8d2a                	mv	s10,a0
ffffffffc0203a4e:	a1efd0ef          	jal	ra,ffffffffc0200c6c <intr_enable>
ffffffffc0203a52:	bfa9                	j	ffffffffc02039ac <copy_range+0xea>
ffffffffc0203a54:	5571                	li	a0,-4
ffffffffc0203a56:	b5f5                	j	ffffffffc0203942 <copy_range+0x80>
ffffffffc0203a58:	86be                	mv	a3,a5
ffffffffc0203a5a:	00009617          	auipc	a2,0x9
ffffffffc0203a5e:	a5660613          	addi	a2,a2,-1450 # ffffffffc020c4b0 <default_pmm_manager+0x38>
ffffffffc0203a62:	07100593          	li	a1,113
ffffffffc0203a66:	00009517          	auipc	a0,0x9
ffffffffc0203a6a:	a7250513          	addi	a0,a0,-1422 # ffffffffc020c4d8 <default_pmm_manager+0x60>
ffffffffc0203a6e:	a31fc0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0203a72:	00009697          	auipc	a3,0x9
ffffffffc0203a76:	1de68693          	addi	a3,a3,478 # ffffffffc020cc50 <default_pmm_manager+0x7d8>
ffffffffc0203a7a:	00008617          	auipc	a2,0x8
ffffffffc0203a7e:	f1660613          	addi	a2,a2,-234 # ffffffffc020b990 <commands+0x210>
ffffffffc0203a82:	1ce00593          	li	a1,462
ffffffffc0203a86:	00009517          	auipc	a0,0x9
ffffffffc0203a8a:	b4250513          	addi	a0,a0,-1214 # ffffffffc020c5c8 <default_pmm_manager+0x150>
ffffffffc0203a8e:	a11fc0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0203a92:	00009697          	auipc	a3,0x9
ffffffffc0203a96:	b9e68693          	addi	a3,a3,-1122 # ffffffffc020c630 <default_pmm_manager+0x1b8>
ffffffffc0203a9a:	00008617          	auipc	a2,0x8
ffffffffc0203a9e:	ef660613          	addi	a2,a2,-266 # ffffffffc020b990 <commands+0x210>
ffffffffc0203aa2:	1b600593          	li	a1,438
ffffffffc0203aa6:	00009517          	auipc	a0,0x9
ffffffffc0203aaa:	b2250513          	addi	a0,a0,-1246 # ffffffffc020c5c8 <default_pmm_manager+0x150>
ffffffffc0203aae:	9f1fc0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0203ab2:	00009697          	auipc	a3,0x9
ffffffffc0203ab6:	1ae68693          	addi	a3,a3,430 # ffffffffc020cc60 <default_pmm_manager+0x7e8>
ffffffffc0203aba:	00008617          	auipc	a2,0x8
ffffffffc0203abe:	ed660613          	addi	a2,a2,-298 # ffffffffc020b990 <commands+0x210>
ffffffffc0203ac2:	1cf00593          	li	a1,463
ffffffffc0203ac6:	00009517          	auipc	a0,0x9
ffffffffc0203aca:	b0250513          	addi	a0,a0,-1278 # ffffffffc020c5c8 <default_pmm_manager+0x150>
ffffffffc0203ace:	9d1fc0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0203ad2:	00009617          	auipc	a2,0x9
ffffffffc0203ad6:	aae60613          	addi	a2,a2,-1362 # ffffffffc020c580 <default_pmm_manager+0x108>
ffffffffc0203ada:	06900593          	li	a1,105
ffffffffc0203ade:	00009517          	auipc	a0,0x9
ffffffffc0203ae2:	9fa50513          	addi	a0,a0,-1542 # ffffffffc020c4d8 <default_pmm_manager+0x60>
ffffffffc0203ae6:	9b9fc0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0203aea:	00009617          	auipc	a2,0x9
ffffffffc0203aee:	ab660613          	addi	a2,a2,-1354 # ffffffffc020c5a0 <default_pmm_manager+0x128>
ffffffffc0203af2:	07f00593          	li	a1,127
ffffffffc0203af6:	00009517          	auipc	a0,0x9
ffffffffc0203afa:	9e250513          	addi	a0,a0,-1566 # ffffffffc020c4d8 <default_pmm_manager+0x60>
ffffffffc0203afe:	9a1fc0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0203b02:	00009697          	auipc	a3,0x9
ffffffffc0203b06:	afe68693          	addi	a3,a3,-1282 # ffffffffc020c600 <default_pmm_manager+0x188>
ffffffffc0203b0a:	00008617          	auipc	a2,0x8
ffffffffc0203b0e:	e8660613          	addi	a2,a2,-378 # ffffffffc020b990 <commands+0x210>
ffffffffc0203b12:	1b500593          	li	a1,437
ffffffffc0203b16:	00009517          	auipc	a0,0x9
ffffffffc0203b1a:	ab250513          	addi	a0,a0,-1358 # ffffffffc020c5c8 <default_pmm_manager+0x150>
ffffffffc0203b1e:	981fc0ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc0203b22 <pgdir_alloc_page>:
ffffffffc0203b22:	7179                	addi	sp,sp,-48
ffffffffc0203b24:	ec26                	sd	s1,24(sp)
ffffffffc0203b26:	e84a                	sd	s2,16(sp)
ffffffffc0203b28:	e052                	sd	s4,0(sp)
ffffffffc0203b2a:	f406                	sd	ra,40(sp)
ffffffffc0203b2c:	f022                	sd	s0,32(sp)
ffffffffc0203b2e:	e44e                	sd	s3,8(sp)
ffffffffc0203b30:	8a2a                	mv	s4,a0
ffffffffc0203b32:	84ae                	mv	s1,a1
ffffffffc0203b34:	8932                	mv	s2,a2
ffffffffc0203b36:	100027f3          	csrr	a5,sstatus
ffffffffc0203b3a:	8b89                	andi	a5,a5,2
ffffffffc0203b3c:	00093997          	auipc	s3,0x93
ffffffffc0203b40:	d7498993          	addi	s3,s3,-652 # ffffffffc02968b0 <pmm_manager>
ffffffffc0203b44:	ef8d                	bnez	a5,ffffffffc0203b7e <pgdir_alloc_page+0x5c>
ffffffffc0203b46:	0009b783          	ld	a5,0(s3)
ffffffffc0203b4a:	4505                	li	a0,1
ffffffffc0203b4c:	6f9c                	ld	a5,24(a5)
ffffffffc0203b4e:	9782                	jalr	a5
ffffffffc0203b50:	842a                	mv	s0,a0
ffffffffc0203b52:	cc09                	beqz	s0,ffffffffc0203b6c <pgdir_alloc_page+0x4a>
ffffffffc0203b54:	86ca                	mv	a3,s2
ffffffffc0203b56:	8626                	mv	a2,s1
ffffffffc0203b58:	85a2                	mv	a1,s0
ffffffffc0203b5a:	8552                	mv	a0,s4
ffffffffc0203b5c:	e7ffe0ef          	jal	ra,ffffffffc02029da <page_insert>
ffffffffc0203b60:	e915                	bnez	a0,ffffffffc0203b94 <pgdir_alloc_page+0x72>
ffffffffc0203b62:	4018                	lw	a4,0(s0)
ffffffffc0203b64:	fc04                	sd	s1,56(s0)
ffffffffc0203b66:	4785                	li	a5,1
ffffffffc0203b68:	04f71e63          	bne	a4,a5,ffffffffc0203bc4 <pgdir_alloc_page+0xa2>
ffffffffc0203b6c:	70a2                	ld	ra,40(sp)
ffffffffc0203b6e:	8522                	mv	a0,s0
ffffffffc0203b70:	7402                	ld	s0,32(sp)
ffffffffc0203b72:	64e2                	ld	s1,24(sp)
ffffffffc0203b74:	6942                	ld	s2,16(sp)
ffffffffc0203b76:	69a2                	ld	s3,8(sp)
ffffffffc0203b78:	6a02                	ld	s4,0(sp)
ffffffffc0203b7a:	6145                	addi	sp,sp,48
ffffffffc0203b7c:	8082                	ret
ffffffffc0203b7e:	8f4fd0ef          	jal	ra,ffffffffc0200c72 <intr_disable>
ffffffffc0203b82:	0009b783          	ld	a5,0(s3)
ffffffffc0203b86:	4505                	li	a0,1
ffffffffc0203b88:	6f9c                	ld	a5,24(a5)
ffffffffc0203b8a:	9782                	jalr	a5
ffffffffc0203b8c:	842a                	mv	s0,a0
ffffffffc0203b8e:	8defd0ef          	jal	ra,ffffffffc0200c6c <intr_enable>
ffffffffc0203b92:	b7c1                	j	ffffffffc0203b52 <pgdir_alloc_page+0x30>
ffffffffc0203b94:	100027f3          	csrr	a5,sstatus
ffffffffc0203b98:	8b89                	andi	a5,a5,2
ffffffffc0203b9a:	eb89                	bnez	a5,ffffffffc0203bac <pgdir_alloc_page+0x8a>
ffffffffc0203b9c:	0009b783          	ld	a5,0(s3)
ffffffffc0203ba0:	8522                	mv	a0,s0
ffffffffc0203ba2:	4585                	li	a1,1
ffffffffc0203ba4:	739c                	ld	a5,32(a5)
ffffffffc0203ba6:	4401                	li	s0,0
ffffffffc0203ba8:	9782                	jalr	a5
ffffffffc0203baa:	b7c9                	j	ffffffffc0203b6c <pgdir_alloc_page+0x4a>
ffffffffc0203bac:	8c6fd0ef          	jal	ra,ffffffffc0200c72 <intr_disable>
ffffffffc0203bb0:	0009b783          	ld	a5,0(s3)
ffffffffc0203bb4:	8522                	mv	a0,s0
ffffffffc0203bb6:	4585                	li	a1,1
ffffffffc0203bb8:	739c                	ld	a5,32(a5)
ffffffffc0203bba:	4401                	li	s0,0
ffffffffc0203bbc:	9782                	jalr	a5
ffffffffc0203bbe:	8aefd0ef          	jal	ra,ffffffffc0200c6c <intr_enable>
ffffffffc0203bc2:	b76d                	j	ffffffffc0203b6c <pgdir_alloc_page+0x4a>
ffffffffc0203bc4:	00009697          	auipc	a3,0x9
ffffffffc0203bc8:	0bc68693          	addi	a3,a3,188 # ffffffffc020cc80 <default_pmm_manager+0x808>
ffffffffc0203bcc:	00008617          	auipc	a2,0x8
ffffffffc0203bd0:	dc460613          	addi	a2,a2,-572 # ffffffffc020b990 <commands+0x210>
ffffffffc0203bd4:	23600593          	li	a1,566
ffffffffc0203bd8:	00009517          	auipc	a0,0x9
ffffffffc0203bdc:	9f050513          	addi	a0,a0,-1552 # ffffffffc020c5c8 <default_pmm_manager+0x150>
ffffffffc0203be0:	8bffc0ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc0203be4 <check_vma_overlap.part.0>:
ffffffffc0203be4:	1141                	addi	sp,sp,-16
ffffffffc0203be6:	00009697          	auipc	a3,0x9
ffffffffc0203bea:	0b268693          	addi	a3,a3,178 # ffffffffc020cc98 <default_pmm_manager+0x820>
ffffffffc0203bee:	00008617          	auipc	a2,0x8
ffffffffc0203bf2:	da260613          	addi	a2,a2,-606 # ffffffffc020b990 <commands+0x210>
ffffffffc0203bf6:	07400593          	li	a1,116
ffffffffc0203bfa:	00009517          	auipc	a0,0x9
ffffffffc0203bfe:	0be50513          	addi	a0,a0,190 # ffffffffc020ccb8 <default_pmm_manager+0x840>
ffffffffc0203c02:	e406                	sd	ra,8(sp)
ffffffffc0203c04:	89bfc0ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc0203c08 <mm_create>:
ffffffffc0203c08:	1141                	addi	sp,sp,-16
ffffffffc0203c0a:	05800513          	li	a0,88
ffffffffc0203c0e:	e022                	sd	s0,0(sp)
ffffffffc0203c10:	e406                	sd	ra,8(sp)
ffffffffc0203c12:	b7cfe0ef          	jal	ra,ffffffffc0201f8e <kmalloc>
ffffffffc0203c16:	842a                	mv	s0,a0
ffffffffc0203c18:	c115                	beqz	a0,ffffffffc0203c3c <mm_create+0x34>
ffffffffc0203c1a:	e408                	sd	a0,8(s0)
ffffffffc0203c1c:	e008                	sd	a0,0(s0)
ffffffffc0203c1e:	00053823          	sd	zero,16(a0)
ffffffffc0203c22:	00053c23          	sd	zero,24(a0)
ffffffffc0203c26:	02052023          	sw	zero,32(a0)
ffffffffc0203c2a:	02053423          	sd	zero,40(a0)
ffffffffc0203c2e:	02052823          	sw	zero,48(a0)
ffffffffc0203c32:	4585                	li	a1,1
ffffffffc0203c34:	03850513          	addi	a0,a0,56
ffffffffc0203c38:	123000ef          	jal	ra,ffffffffc020455a <sem_init>
ffffffffc0203c3c:	60a2                	ld	ra,8(sp)
ffffffffc0203c3e:	8522                	mv	a0,s0
ffffffffc0203c40:	6402                	ld	s0,0(sp)
ffffffffc0203c42:	0141                	addi	sp,sp,16
ffffffffc0203c44:	8082                	ret

ffffffffc0203c46 <find_vma>:
ffffffffc0203c46:	86aa                	mv	a3,a0
ffffffffc0203c48:	c505                	beqz	a0,ffffffffc0203c70 <find_vma+0x2a>
ffffffffc0203c4a:	6908                	ld	a0,16(a0)
ffffffffc0203c4c:	c501                	beqz	a0,ffffffffc0203c54 <find_vma+0xe>
ffffffffc0203c4e:	651c                	ld	a5,8(a0)
ffffffffc0203c50:	02f5f263          	bgeu	a1,a5,ffffffffc0203c74 <find_vma+0x2e>
ffffffffc0203c54:	669c                	ld	a5,8(a3)
ffffffffc0203c56:	00f68d63          	beq	a3,a5,ffffffffc0203c70 <find_vma+0x2a>
ffffffffc0203c5a:	fe87b703          	ld	a4,-24(a5) # 1fffe8 <_binary_bin_sfs_img_size+0x18ace8>
ffffffffc0203c5e:	00e5e663          	bltu	a1,a4,ffffffffc0203c6a <find_vma+0x24>
ffffffffc0203c62:	ff07b703          	ld	a4,-16(a5)
ffffffffc0203c66:	00e5ec63          	bltu	a1,a4,ffffffffc0203c7e <find_vma+0x38>
ffffffffc0203c6a:	679c                	ld	a5,8(a5)
ffffffffc0203c6c:	fef697e3          	bne	a3,a5,ffffffffc0203c5a <find_vma+0x14>
ffffffffc0203c70:	4501                	li	a0,0
ffffffffc0203c72:	8082                	ret
ffffffffc0203c74:	691c                	ld	a5,16(a0)
ffffffffc0203c76:	fcf5ffe3          	bgeu	a1,a5,ffffffffc0203c54 <find_vma+0xe>
ffffffffc0203c7a:	ea88                	sd	a0,16(a3)
ffffffffc0203c7c:	8082                	ret
ffffffffc0203c7e:	fe078513          	addi	a0,a5,-32
ffffffffc0203c82:	ea88                	sd	a0,16(a3)
ffffffffc0203c84:	8082                	ret

ffffffffc0203c86 <insert_vma_struct>:
ffffffffc0203c86:	6590                	ld	a2,8(a1)
ffffffffc0203c88:	0105b803          	ld	a6,16(a1) # 80010 <_binary_bin_sfs_img_size+0xad10>
ffffffffc0203c8c:	1141                	addi	sp,sp,-16
ffffffffc0203c8e:	e406                	sd	ra,8(sp)
ffffffffc0203c90:	87aa                	mv	a5,a0
ffffffffc0203c92:	01066763          	bltu	a2,a6,ffffffffc0203ca0 <insert_vma_struct+0x1a>
ffffffffc0203c96:	a085                	j	ffffffffc0203cf6 <insert_vma_struct+0x70>
ffffffffc0203c98:	fe87b703          	ld	a4,-24(a5)
ffffffffc0203c9c:	04e66863          	bltu	a2,a4,ffffffffc0203cec <insert_vma_struct+0x66>
ffffffffc0203ca0:	86be                	mv	a3,a5
ffffffffc0203ca2:	679c                	ld	a5,8(a5)
ffffffffc0203ca4:	fef51ae3          	bne	a0,a5,ffffffffc0203c98 <insert_vma_struct+0x12>
ffffffffc0203ca8:	02a68463          	beq	a3,a0,ffffffffc0203cd0 <insert_vma_struct+0x4a>
ffffffffc0203cac:	ff06b703          	ld	a4,-16(a3)
ffffffffc0203cb0:	fe86b883          	ld	a7,-24(a3)
ffffffffc0203cb4:	08e8f163          	bgeu	a7,a4,ffffffffc0203d36 <insert_vma_struct+0xb0>
ffffffffc0203cb8:	04e66f63          	bltu	a2,a4,ffffffffc0203d16 <insert_vma_struct+0x90>
ffffffffc0203cbc:	00f50a63          	beq	a0,a5,ffffffffc0203cd0 <insert_vma_struct+0x4a>
ffffffffc0203cc0:	fe87b703          	ld	a4,-24(a5)
ffffffffc0203cc4:	05076963          	bltu	a4,a6,ffffffffc0203d16 <insert_vma_struct+0x90>
ffffffffc0203cc8:	ff07b603          	ld	a2,-16(a5)
ffffffffc0203ccc:	02c77363          	bgeu	a4,a2,ffffffffc0203cf2 <insert_vma_struct+0x6c>
ffffffffc0203cd0:	5118                	lw	a4,32(a0)
ffffffffc0203cd2:	e188                	sd	a0,0(a1)
ffffffffc0203cd4:	02058613          	addi	a2,a1,32
ffffffffc0203cd8:	e390                	sd	a2,0(a5)
ffffffffc0203cda:	e690                	sd	a2,8(a3)
ffffffffc0203cdc:	60a2                	ld	ra,8(sp)
ffffffffc0203cde:	f59c                	sd	a5,40(a1)
ffffffffc0203ce0:	f194                	sd	a3,32(a1)
ffffffffc0203ce2:	0017079b          	addiw	a5,a4,1
ffffffffc0203ce6:	d11c                	sw	a5,32(a0)
ffffffffc0203ce8:	0141                	addi	sp,sp,16
ffffffffc0203cea:	8082                	ret
ffffffffc0203cec:	fca690e3          	bne	a3,a0,ffffffffc0203cac <insert_vma_struct+0x26>
ffffffffc0203cf0:	bfd1                	j	ffffffffc0203cc4 <insert_vma_struct+0x3e>
ffffffffc0203cf2:	ef3ff0ef          	jal	ra,ffffffffc0203be4 <check_vma_overlap.part.0>
ffffffffc0203cf6:	00009697          	auipc	a3,0x9
ffffffffc0203cfa:	fd268693          	addi	a3,a3,-46 # ffffffffc020ccc8 <default_pmm_manager+0x850>
ffffffffc0203cfe:	00008617          	auipc	a2,0x8
ffffffffc0203d02:	c9260613          	addi	a2,a2,-878 # ffffffffc020b990 <commands+0x210>
ffffffffc0203d06:	07a00593          	li	a1,122
ffffffffc0203d0a:	00009517          	auipc	a0,0x9
ffffffffc0203d0e:	fae50513          	addi	a0,a0,-82 # ffffffffc020ccb8 <default_pmm_manager+0x840>
ffffffffc0203d12:	f8cfc0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0203d16:	00009697          	auipc	a3,0x9
ffffffffc0203d1a:	ff268693          	addi	a3,a3,-14 # ffffffffc020cd08 <default_pmm_manager+0x890>
ffffffffc0203d1e:	00008617          	auipc	a2,0x8
ffffffffc0203d22:	c7260613          	addi	a2,a2,-910 # ffffffffc020b990 <commands+0x210>
ffffffffc0203d26:	07300593          	li	a1,115
ffffffffc0203d2a:	00009517          	auipc	a0,0x9
ffffffffc0203d2e:	f8e50513          	addi	a0,a0,-114 # ffffffffc020ccb8 <default_pmm_manager+0x840>
ffffffffc0203d32:	f6cfc0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0203d36:	00009697          	auipc	a3,0x9
ffffffffc0203d3a:	fb268693          	addi	a3,a3,-78 # ffffffffc020cce8 <default_pmm_manager+0x870>
ffffffffc0203d3e:	00008617          	auipc	a2,0x8
ffffffffc0203d42:	c5260613          	addi	a2,a2,-942 # ffffffffc020b990 <commands+0x210>
ffffffffc0203d46:	07200593          	li	a1,114
ffffffffc0203d4a:	00009517          	auipc	a0,0x9
ffffffffc0203d4e:	f6e50513          	addi	a0,a0,-146 # ffffffffc020ccb8 <default_pmm_manager+0x840>
ffffffffc0203d52:	f4cfc0ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc0203d56 <mm_destroy>:
ffffffffc0203d56:	591c                	lw	a5,48(a0)
ffffffffc0203d58:	1141                	addi	sp,sp,-16
ffffffffc0203d5a:	e406                	sd	ra,8(sp)
ffffffffc0203d5c:	e022                	sd	s0,0(sp)
ffffffffc0203d5e:	e78d                	bnez	a5,ffffffffc0203d88 <mm_destroy+0x32>
ffffffffc0203d60:	842a                	mv	s0,a0
ffffffffc0203d62:	6508                	ld	a0,8(a0)
ffffffffc0203d64:	00a40c63          	beq	s0,a0,ffffffffc0203d7c <mm_destroy+0x26>
ffffffffc0203d68:	6118                	ld	a4,0(a0)
ffffffffc0203d6a:	651c                	ld	a5,8(a0)
ffffffffc0203d6c:	1501                	addi	a0,a0,-32
ffffffffc0203d6e:	e71c                	sd	a5,8(a4)
ffffffffc0203d70:	e398                	sd	a4,0(a5)
ffffffffc0203d72:	accfe0ef          	jal	ra,ffffffffc020203e <kfree>
ffffffffc0203d76:	6408                	ld	a0,8(s0)
ffffffffc0203d78:	fea418e3          	bne	s0,a0,ffffffffc0203d68 <mm_destroy+0x12>
ffffffffc0203d7c:	8522                	mv	a0,s0
ffffffffc0203d7e:	6402                	ld	s0,0(sp)
ffffffffc0203d80:	60a2                	ld	ra,8(sp)
ffffffffc0203d82:	0141                	addi	sp,sp,16
ffffffffc0203d84:	abafe06f          	j	ffffffffc020203e <kfree>
ffffffffc0203d88:	00009697          	auipc	a3,0x9
ffffffffc0203d8c:	fa068693          	addi	a3,a3,-96 # ffffffffc020cd28 <default_pmm_manager+0x8b0>
ffffffffc0203d90:	00008617          	auipc	a2,0x8
ffffffffc0203d94:	c0060613          	addi	a2,a2,-1024 # ffffffffc020b990 <commands+0x210>
ffffffffc0203d98:	09e00593          	li	a1,158
ffffffffc0203d9c:	00009517          	auipc	a0,0x9
ffffffffc0203da0:	f1c50513          	addi	a0,a0,-228 # ffffffffc020ccb8 <default_pmm_manager+0x840>
ffffffffc0203da4:	efafc0ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc0203da8 <mm_map>:
ffffffffc0203da8:	7139                	addi	sp,sp,-64
ffffffffc0203daa:	f822                	sd	s0,48(sp)
ffffffffc0203dac:	6405                	lui	s0,0x1
ffffffffc0203dae:	147d                	addi	s0,s0,-1
ffffffffc0203db0:	77fd                	lui	a5,0xfffff
ffffffffc0203db2:	9622                	add	a2,a2,s0
ffffffffc0203db4:	962e                	add	a2,a2,a1
ffffffffc0203db6:	f426                	sd	s1,40(sp)
ffffffffc0203db8:	fc06                	sd	ra,56(sp)
ffffffffc0203dba:	00f5f4b3          	and	s1,a1,a5
ffffffffc0203dbe:	f04a                	sd	s2,32(sp)
ffffffffc0203dc0:	ec4e                	sd	s3,24(sp)
ffffffffc0203dc2:	e852                	sd	s4,16(sp)
ffffffffc0203dc4:	e456                	sd	s5,8(sp)
ffffffffc0203dc6:	002005b7          	lui	a1,0x200
ffffffffc0203dca:	00f67433          	and	s0,a2,a5
ffffffffc0203dce:	06b4e363          	bltu	s1,a1,ffffffffc0203e34 <mm_map+0x8c>
ffffffffc0203dd2:	0684f163          	bgeu	s1,s0,ffffffffc0203e34 <mm_map+0x8c>
ffffffffc0203dd6:	4785                	li	a5,1
ffffffffc0203dd8:	07fe                	slli	a5,a5,0x1f
ffffffffc0203dda:	0487ed63          	bltu	a5,s0,ffffffffc0203e34 <mm_map+0x8c>
ffffffffc0203dde:	89aa                	mv	s3,a0
ffffffffc0203de0:	cd21                	beqz	a0,ffffffffc0203e38 <mm_map+0x90>
ffffffffc0203de2:	85a6                	mv	a1,s1
ffffffffc0203de4:	8ab6                	mv	s5,a3
ffffffffc0203de6:	8a3a                	mv	s4,a4
ffffffffc0203de8:	e5fff0ef          	jal	ra,ffffffffc0203c46 <find_vma>
ffffffffc0203dec:	c501                	beqz	a0,ffffffffc0203df4 <mm_map+0x4c>
ffffffffc0203dee:	651c                	ld	a5,8(a0)
ffffffffc0203df0:	0487e263          	bltu	a5,s0,ffffffffc0203e34 <mm_map+0x8c>
ffffffffc0203df4:	03000513          	li	a0,48
ffffffffc0203df8:	996fe0ef          	jal	ra,ffffffffc0201f8e <kmalloc>
ffffffffc0203dfc:	892a                	mv	s2,a0
ffffffffc0203dfe:	5571                	li	a0,-4
ffffffffc0203e00:	02090163          	beqz	s2,ffffffffc0203e22 <mm_map+0x7a>
ffffffffc0203e04:	854e                	mv	a0,s3
ffffffffc0203e06:	00993423          	sd	s1,8(s2)
ffffffffc0203e0a:	00893823          	sd	s0,16(s2)
ffffffffc0203e0e:	01592c23          	sw	s5,24(s2)
ffffffffc0203e12:	85ca                	mv	a1,s2
ffffffffc0203e14:	e73ff0ef          	jal	ra,ffffffffc0203c86 <insert_vma_struct>
ffffffffc0203e18:	4501                	li	a0,0
ffffffffc0203e1a:	000a0463          	beqz	s4,ffffffffc0203e22 <mm_map+0x7a>
ffffffffc0203e1e:	012a3023          	sd	s2,0(s4) # 1000 <_binary_bin_swap_img_size-0x6d00>
ffffffffc0203e22:	70e2                	ld	ra,56(sp)
ffffffffc0203e24:	7442                	ld	s0,48(sp)
ffffffffc0203e26:	74a2                	ld	s1,40(sp)
ffffffffc0203e28:	7902                	ld	s2,32(sp)
ffffffffc0203e2a:	69e2                	ld	s3,24(sp)
ffffffffc0203e2c:	6a42                	ld	s4,16(sp)
ffffffffc0203e2e:	6aa2                	ld	s5,8(sp)
ffffffffc0203e30:	6121                	addi	sp,sp,64
ffffffffc0203e32:	8082                	ret
ffffffffc0203e34:	5575                	li	a0,-3
ffffffffc0203e36:	b7f5                	j	ffffffffc0203e22 <mm_map+0x7a>
ffffffffc0203e38:	00009697          	auipc	a3,0x9
ffffffffc0203e3c:	f0868693          	addi	a3,a3,-248 # ffffffffc020cd40 <default_pmm_manager+0x8c8>
ffffffffc0203e40:	00008617          	auipc	a2,0x8
ffffffffc0203e44:	b5060613          	addi	a2,a2,-1200 # ffffffffc020b990 <commands+0x210>
ffffffffc0203e48:	0b300593          	li	a1,179
ffffffffc0203e4c:	00009517          	auipc	a0,0x9
ffffffffc0203e50:	e6c50513          	addi	a0,a0,-404 # ffffffffc020ccb8 <default_pmm_manager+0x840>
ffffffffc0203e54:	e4afc0ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc0203e58 <dup_mmap>:
ffffffffc0203e58:	7139                	addi	sp,sp,-64
ffffffffc0203e5a:	fc06                	sd	ra,56(sp)
ffffffffc0203e5c:	f822                	sd	s0,48(sp)
ffffffffc0203e5e:	f426                	sd	s1,40(sp)
ffffffffc0203e60:	f04a                	sd	s2,32(sp)
ffffffffc0203e62:	ec4e                	sd	s3,24(sp)
ffffffffc0203e64:	e852                	sd	s4,16(sp)
ffffffffc0203e66:	e456                	sd	s5,8(sp)
ffffffffc0203e68:	c52d                	beqz	a0,ffffffffc0203ed2 <dup_mmap+0x7a>
ffffffffc0203e6a:	892a                	mv	s2,a0
ffffffffc0203e6c:	84ae                	mv	s1,a1
ffffffffc0203e6e:	842e                	mv	s0,a1
ffffffffc0203e70:	e595                	bnez	a1,ffffffffc0203e9c <dup_mmap+0x44>
ffffffffc0203e72:	a085                	j	ffffffffc0203ed2 <dup_mmap+0x7a>
ffffffffc0203e74:	854a                	mv	a0,s2
ffffffffc0203e76:	0155b423          	sd	s5,8(a1) # 200008 <_binary_bin_sfs_img_size+0x18ad08>
ffffffffc0203e7a:	0145b823          	sd	s4,16(a1)
ffffffffc0203e7e:	0135ac23          	sw	s3,24(a1)
ffffffffc0203e82:	e05ff0ef          	jal	ra,ffffffffc0203c86 <insert_vma_struct>
ffffffffc0203e86:	ff043683          	ld	a3,-16(s0) # ff0 <_binary_bin_swap_img_size-0x6d10>
ffffffffc0203e8a:	fe843603          	ld	a2,-24(s0)
ffffffffc0203e8e:	6c8c                	ld	a1,24(s1)
ffffffffc0203e90:	01893503          	ld	a0,24(s2)
ffffffffc0203e94:	4701                	li	a4,0
ffffffffc0203e96:	a2dff0ef          	jal	ra,ffffffffc02038c2 <copy_range>
ffffffffc0203e9a:	e105                	bnez	a0,ffffffffc0203eba <dup_mmap+0x62>
ffffffffc0203e9c:	6000                	ld	s0,0(s0)
ffffffffc0203e9e:	02848863          	beq	s1,s0,ffffffffc0203ece <dup_mmap+0x76>
ffffffffc0203ea2:	03000513          	li	a0,48
ffffffffc0203ea6:	fe843a83          	ld	s5,-24(s0)
ffffffffc0203eaa:	ff043a03          	ld	s4,-16(s0)
ffffffffc0203eae:	ff842983          	lw	s3,-8(s0)
ffffffffc0203eb2:	8dcfe0ef          	jal	ra,ffffffffc0201f8e <kmalloc>
ffffffffc0203eb6:	85aa                	mv	a1,a0
ffffffffc0203eb8:	fd55                	bnez	a0,ffffffffc0203e74 <dup_mmap+0x1c>
ffffffffc0203eba:	5571                	li	a0,-4
ffffffffc0203ebc:	70e2                	ld	ra,56(sp)
ffffffffc0203ebe:	7442                	ld	s0,48(sp)
ffffffffc0203ec0:	74a2                	ld	s1,40(sp)
ffffffffc0203ec2:	7902                	ld	s2,32(sp)
ffffffffc0203ec4:	69e2                	ld	s3,24(sp)
ffffffffc0203ec6:	6a42                	ld	s4,16(sp)
ffffffffc0203ec8:	6aa2                	ld	s5,8(sp)
ffffffffc0203eca:	6121                	addi	sp,sp,64
ffffffffc0203ecc:	8082                	ret
ffffffffc0203ece:	4501                	li	a0,0
ffffffffc0203ed0:	b7f5                	j	ffffffffc0203ebc <dup_mmap+0x64>
ffffffffc0203ed2:	00009697          	auipc	a3,0x9
ffffffffc0203ed6:	e7e68693          	addi	a3,a3,-386 # ffffffffc020cd50 <default_pmm_manager+0x8d8>
ffffffffc0203eda:	00008617          	auipc	a2,0x8
ffffffffc0203ede:	ab660613          	addi	a2,a2,-1354 # ffffffffc020b990 <commands+0x210>
ffffffffc0203ee2:	0cf00593          	li	a1,207
ffffffffc0203ee6:	00009517          	auipc	a0,0x9
ffffffffc0203eea:	dd250513          	addi	a0,a0,-558 # ffffffffc020ccb8 <default_pmm_manager+0x840>
ffffffffc0203eee:	db0fc0ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc0203ef2 <exit_mmap>:
ffffffffc0203ef2:	1101                	addi	sp,sp,-32
ffffffffc0203ef4:	ec06                	sd	ra,24(sp)
ffffffffc0203ef6:	e822                	sd	s0,16(sp)
ffffffffc0203ef8:	e426                	sd	s1,8(sp)
ffffffffc0203efa:	e04a                	sd	s2,0(sp)
ffffffffc0203efc:	c531                	beqz	a0,ffffffffc0203f48 <exit_mmap+0x56>
ffffffffc0203efe:	591c                	lw	a5,48(a0)
ffffffffc0203f00:	84aa                	mv	s1,a0
ffffffffc0203f02:	e3b9                	bnez	a5,ffffffffc0203f48 <exit_mmap+0x56>
ffffffffc0203f04:	6500                	ld	s0,8(a0)
ffffffffc0203f06:	01853903          	ld	s2,24(a0)
ffffffffc0203f0a:	02850663          	beq	a0,s0,ffffffffc0203f36 <exit_mmap+0x44>
ffffffffc0203f0e:	ff043603          	ld	a2,-16(s0)
ffffffffc0203f12:	fe843583          	ld	a1,-24(s0)
ffffffffc0203f16:	854a                	mv	a0,s2
ffffffffc0203f18:	e4efe0ef          	jal	ra,ffffffffc0202566 <unmap_range>
ffffffffc0203f1c:	6400                	ld	s0,8(s0)
ffffffffc0203f1e:	fe8498e3          	bne	s1,s0,ffffffffc0203f0e <exit_mmap+0x1c>
ffffffffc0203f22:	6400                	ld	s0,8(s0)
ffffffffc0203f24:	00848c63          	beq	s1,s0,ffffffffc0203f3c <exit_mmap+0x4a>
ffffffffc0203f28:	ff043603          	ld	a2,-16(s0)
ffffffffc0203f2c:	fe843583          	ld	a1,-24(s0)
ffffffffc0203f30:	854a                	mv	a0,s2
ffffffffc0203f32:	f7afe0ef          	jal	ra,ffffffffc02026ac <exit_range>
ffffffffc0203f36:	6400                	ld	s0,8(s0)
ffffffffc0203f38:	fe8498e3          	bne	s1,s0,ffffffffc0203f28 <exit_mmap+0x36>
ffffffffc0203f3c:	60e2                	ld	ra,24(sp)
ffffffffc0203f3e:	6442                	ld	s0,16(sp)
ffffffffc0203f40:	64a2                	ld	s1,8(sp)
ffffffffc0203f42:	6902                	ld	s2,0(sp)
ffffffffc0203f44:	6105                	addi	sp,sp,32
ffffffffc0203f46:	8082                	ret
ffffffffc0203f48:	00009697          	auipc	a3,0x9
ffffffffc0203f4c:	e2868693          	addi	a3,a3,-472 # ffffffffc020cd70 <default_pmm_manager+0x8f8>
ffffffffc0203f50:	00008617          	auipc	a2,0x8
ffffffffc0203f54:	a4060613          	addi	a2,a2,-1472 # ffffffffc020b990 <commands+0x210>
ffffffffc0203f58:	0e800593          	li	a1,232
ffffffffc0203f5c:	00009517          	auipc	a0,0x9
ffffffffc0203f60:	d5c50513          	addi	a0,a0,-676 # ffffffffc020ccb8 <default_pmm_manager+0x840>
ffffffffc0203f64:	d3afc0ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc0203f68 <vmm_init>:
ffffffffc0203f68:	7139                	addi	sp,sp,-64
ffffffffc0203f6a:	05800513          	li	a0,88
ffffffffc0203f6e:	fc06                	sd	ra,56(sp)
ffffffffc0203f70:	f822                	sd	s0,48(sp)
ffffffffc0203f72:	f426                	sd	s1,40(sp)
ffffffffc0203f74:	f04a                	sd	s2,32(sp)
ffffffffc0203f76:	ec4e                	sd	s3,24(sp)
ffffffffc0203f78:	e852                	sd	s4,16(sp)
ffffffffc0203f7a:	e456                	sd	s5,8(sp)
ffffffffc0203f7c:	812fe0ef          	jal	ra,ffffffffc0201f8e <kmalloc>
ffffffffc0203f80:	2e050963          	beqz	a0,ffffffffc0204272 <vmm_init+0x30a>
ffffffffc0203f84:	e508                	sd	a0,8(a0)
ffffffffc0203f86:	e108                	sd	a0,0(a0)
ffffffffc0203f88:	00053823          	sd	zero,16(a0)
ffffffffc0203f8c:	00053c23          	sd	zero,24(a0)
ffffffffc0203f90:	02052023          	sw	zero,32(a0)
ffffffffc0203f94:	02053423          	sd	zero,40(a0)
ffffffffc0203f98:	02052823          	sw	zero,48(a0)
ffffffffc0203f9c:	84aa                	mv	s1,a0
ffffffffc0203f9e:	4585                	li	a1,1
ffffffffc0203fa0:	03850513          	addi	a0,a0,56
ffffffffc0203fa4:	5b6000ef          	jal	ra,ffffffffc020455a <sem_init>
ffffffffc0203fa8:	03200413          	li	s0,50
ffffffffc0203fac:	a811                	j	ffffffffc0203fc0 <vmm_init+0x58>
ffffffffc0203fae:	e500                	sd	s0,8(a0)
ffffffffc0203fb0:	e91c                	sd	a5,16(a0)
ffffffffc0203fb2:	00052c23          	sw	zero,24(a0)
ffffffffc0203fb6:	146d                	addi	s0,s0,-5
ffffffffc0203fb8:	8526                	mv	a0,s1
ffffffffc0203fba:	ccdff0ef          	jal	ra,ffffffffc0203c86 <insert_vma_struct>
ffffffffc0203fbe:	c80d                	beqz	s0,ffffffffc0203ff0 <vmm_init+0x88>
ffffffffc0203fc0:	03000513          	li	a0,48
ffffffffc0203fc4:	fcbfd0ef          	jal	ra,ffffffffc0201f8e <kmalloc>
ffffffffc0203fc8:	85aa                	mv	a1,a0
ffffffffc0203fca:	00240793          	addi	a5,s0,2
ffffffffc0203fce:	f165                	bnez	a0,ffffffffc0203fae <vmm_init+0x46>
ffffffffc0203fd0:	00009697          	auipc	a3,0x9
ffffffffc0203fd4:	f3868693          	addi	a3,a3,-200 # ffffffffc020cf08 <default_pmm_manager+0xa90>
ffffffffc0203fd8:	00008617          	auipc	a2,0x8
ffffffffc0203fdc:	9b860613          	addi	a2,a2,-1608 # ffffffffc020b990 <commands+0x210>
ffffffffc0203fe0:	12c00593          	li	a1,300
ffffffffc0203fe4:	00009517          	auipc	a0,0x9
ffffffffc0203fe8:	cd450513          	addi	a0,a0,-812 # ffffffffc020ccb8 <default_pmm_manager+0x840>
ffffffffc0203fec:	cb2fc0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0203ff0:	03700413          	li	s0,55
ffffffffc0203ff4:	1f900913          	li	s2,505
ffffffffc0203ff8:	a819                	j	ffffffffc020400e <vmm_init+0xa6>
ffffffffc0203ffa:	e500                	sd	s0,8(a0)
ffffffffc0203ffc:	e91c                	sd	a5,16(a0)
ffffffffc0203ffe:	00052c23          	sw	zero,24(a0)
ffffffffc0204002:	0415                	addi	s0,s0,5
ffffffffc0204004:	8526                	mv	a0,s1
ffffffffc0204006:	c81ff0ef          	jal	ra,ffffffffc0203c86 <insert_vma_struct>
ffffffffc020400a:	03240a63          	beq	s0,s2,ffffffffc020403e <vmm_init+0xd6>
ffffffffc020400e:	03000513          	li	a0,48
ffffffffc0204012:	f7dfd0ef          	jal	ra,ffffffffc0201f8e <kmalloc>
ffffffffc0204016:	85aa                	mv	a1,a0
ffffffffc0204018:	00240793          	addi	a5,s0,2
ffffffffc020401c:	fd79                	bnez	a0,ffffffffc0203ffa <vmm_init+0x92>
ffffffffc020401e:	00009697          	auipc	a3,0x9
ffffffffc0204022:	eea68693          	addi	a3,a3,-278 # ffffffffc020cf08 <default_pmm_manager+0xa90>
ffffffffc0204026:	00008617          	auipc	a2,0x8
ffffffffc020402a:	96a60613          	addi	a2,a2,-1686 # ffffffffc020b990 <commands+0x210>
ffffffffc020402e:	13300593          	li	a1,307
ffffffffc0204032:	00009517          	auipc	a0,0x9
ffffffffc0204036:	c8650513          	addi	a0,a0,-890 # ffffffffc020ccb8 <default_pmm_manager+0x840>
ffffffffc020403a:	c64fc0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc020403e:	649c                	ld	a5,8(s1)
ffffffffc0204040:	471d                	li	a4,7
ffffffffc0204042:	1fb00593          	li	a1,507
ffffffffc0204046:	16f48663          	beq	s1,a5,ffffffffc02041b2 <vmm_init+0x24a>
ffffffffc020404a:	fe87b603          	ld	a2,-24(a5) # ffffffffffffefe8 <end+0x3fd686d8>
ffffffffc020404e:	ffe70693          	addi	a3,a4,-2
ffffffffc0204052:	10d61063          	bne	a2,a3,ffffffffc0204152 <vmm_init+0x1ea>
ffffffffc0204056:	ff07b683          	ld	a3,-16(a5)
ffffffffc020405a:	0ed71c63          	bne	a4,a3,ffffffffc0204152 <vmm_init+0x1ea>
ffffffffc020405e:	0715                	addi	a4,a4,5
ffffffffc0204060:	679c                	ld	a5,8(a5)
ffffffffc0204062:	feb712e3          	bne	a4,a1,ffffffffc0204046 <vmm_init+0xde>
ffffffffc0204066:	4a1d                	li	s4,7
ffffffffc0204068:	4415                	li	s0,5
ffffffffc020406a:	1f900a93          	li	s5,505
ffffffffc020406e:	85a2                	mv	a1,s0
ffffffffc0204070:	8526                	mv	a0,s1
ffffffffc0204072:	bd5ff0ef          	jal	ra,ffffffffc0203c46 <find_vma>
ffffffffc0204076:	892a                	mv	s2,a0
ffffffffc0204078:	16050d63          	beqz	a0,ffffffffc02041f2 <vmm_init+0x28a>
ffffffffc020407c:	00140593          	addi	a1,s0,1
ffffffffc0204080:	8526                	mv	a0,s1
ffffffffc0204082:	bc5ff0ef          	jal	ra,ffffffffc0203c46 <find_vma>
ffffffffc0204086:	89aa                	mv	s3,a0
ffffffffc0204088:	14050563          	beqz	a0,ffffffffc02041d2 <vmm_init+0x26a>
ffffffffc020408c:	85d2                	mv	a1,s4
ffffffffc020408e:	8526                	mv	a0,s1
ffffffffc0204090:	bb7ff0ef          	jal	ra,ffffffffc0203c46 <find_vma>
ffffffffc0204094:	16051f63          	bnez	a0,ffffffffc0204212 <vmm_init+0x2aa>
ffffffffc0204098:	00340593          	addi	a1,s0,3
ffffffffc020409c:	8526                	mv	a0,s1
ffffffffc020409e:	ba9ff0ef          	jal	ra,ffffffffc0203c46 <find_vma>
ffffffffc02040a2:	1a051863          	bnez	a0,ffffffffc0204252 <vmm_init+0x2ea>
ffffffffc02040a6:	00440593          	addi	a1,s0,4
ffffffffc02040aa:	8526                	mv	a0,s1
ffffffffc02040ac:	b9bff0ef          	jal	ra,ffffffffc0203c46 <find_vma>
ffffffffc02040b0:	18051163          	bnez	a0,ffffffffc0204232 <vmm_init+0x2ca>
ffffffffc02040b4:	00893783          	ld	a5,8(s2)
ffffffffc02040b8:	0a879d63          	bne	a5,s0,ffffffffc0204172 <vmm_init+0x20a>
ffffffffc02040bc:	01093783          	ld	a5,16(s2)
ffffffffc02040c0:	0b479963          	bne	a5,s4,ffffffffc0204172 <vmm_init+0x20a>
ffffffffc02040c4:	0089b783          	ld	a5,8(s3)
ffffffffc02040c8:	0c879563          	bne	a5,s0,ffffffffc0204192 <vmm_init+0x22a>
ffffffffc02040cc:	0109b783          	ld	a5,16(s3)
ffffffffc02040d0:	0d479163          	bne	a5,s4,ffffffffc0204192 <vmm_init+0x22a>
ffffffffc02040d4:	0415                	addi	s0,s0,5
ffffffffc02040d6:	0a15                	addi	s4,s4,5
ffffffffc02040d8:	f9541be3          	bne	s0,s5,ffffffffc020406e <vmm_init+0x106>
ffffffffc02040dc:	4411                	li	s0,4
ffffffffc02040de:	597d                	li	s2,-1
ffffffffc02040e0:	85a2                	mv	a1,s0
ffffffffc02040e2:	8526                	mv	a0,s1
ffffffffc02040e4:	b63ff0ef          	jal	ra,ffffffffc0203c46 <find_vma>
ffffffffc02040e8:	0004059b          	sext.w	a1,s0
ffffffffc02040ec:	c90d                	beqz	a0,ffffffffc020411e <vmm_init+0x1b6>
ffffffffc02040ee:	6914                	ld	a3,16(a0)
ffffffffc02040f0:	6510                	ld	a2,8(a0)
ffffffffc02040f2:	00009517          	auipc	a0,0x9
ffffffffc02040f6:	d9e50513          	addi	a0,a0,-610 # ffffffffc020ce90 <default_pmm_manager+0xa18>
ffffffffc02040fa:	8acfc0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc02040fe:	00009697          	auipc	a3,0x9
ffffffffc0204102:	dba68693          	addi	a3,a3,-582 # ffffffffc020ceb8 <default_pmm_manager+0xa40>
ffffffffc0204106:	00008617          	auipc	a2,0x8
ffffffffc020410a:	88a60613          	addi	a2,a2,-1910 # ffffffffc020b990 <commands+0x210>
ffffffffc020410e:	15900593          	li	a1,345
ffffffffc0204112:	00009517          	auipc	a0,0x9
ffffffffc0204116:	ba650513          	addi	a0,a0,-1114 # ffffffffc020ccb8 <default_pmm_manager+0x840>
ffffffffc020411a:	b84fc0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc020411e:	147d                	addi	s0,s0,-1
ffffffffc0204120:	fd2410e3          	bne	s0,s2,ffffffffc02040e0 <vmm_init+0x178>
ffffffffc0204124:	8526                	mv	a0,s1
ffffffffc0204126:	c31ff0ef          	jal	ra,ffffffffc0203d56 <mm_destroy>
ffffffffc020412a:	00009517          	auipc	a0,0x9
ffffffffc020412e:	da650513          	addi	a0,a0,-602 # ffffffffc020ced0 <default_pmm_manager+0xa58>
ffffffffc0204132:	874fc0ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc0204136:	7442                	ld	s0,48(sp)
ffffffffc0204138:	70e2                	ld	ra,56(sp)
ffffffffc020413a:	74a2                	ld	s1,40(sp)
ffffffffc020413c:	7902                	ld	s2,32(sp)
ffffffffc020413e:	69e2                	ld	s3,24(sp)
ffffffffc0204140:	6a42                	ld	s4,16(sp)
ffffffffc0204142:	6aa2                	ld	s5,8(sp)
ffffffffc0204144:	00009517          	auipc	a0,0x9
ffffffffc0204148:	dac50513          	addi	a0,a0,-596 # ffffffffc020cef0 <default_pmm_manager+0xa78>
ffffffffc020414c:	6121                	addi	sp,sp,64
ffffffffc020414e:	858fc06f          	j	ffffffffc02001a6 <cprintf>
ffffffffc0204152:	00009697          	auipc	a3,0x9
ffffffffc0204156:	c5668693          	addi	a3,a3,-938 # ffffffffc020cda8 <default_pmm_manager+0x930>
ffffffffc020415a:	00008617          	auipc	a2,0x8
ffffffffc020415e:	83660613          	addi	a2,a2,-1994 # ffffffffc020b990 <commands+0x210>
ffffffffc0204162:	13d00593          	li	a1,317
ffffffffc0204166:	00009517          	auipc	a0,0x9
ffffffffc020416a:	b5250513          	addi	a0,a0,-1198 # ffffffffc020ccb8 <default_pmm_manager+0x840>
ffffffffc020416e:	b30fc0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0204172:	00009697          	auipc	a3,0x9
ffffffffc0204176:	cbe68693          	addi	a3,a3,-834 # ffffffffc020ce30 <default_pmm_manager+0x9b8>
ffffffffc020417a:	00008617          	auipc	a2,0x8
ffffffffc020417e:	81660613          	addi	a2,a2,-2026 # ffffffffc020b990 <commands+0x210>
ffffffffc0204182:	14e00593          	li	a1,334
ffffffffc0204186:	00009517          	auipc	a0,0x9
ffffffffc020418a:	b3250513          	addi	a0,a0,-1230 # ffffffffc020ccb8 <default_pmm_manager+0x840>
ffffffffc020418e:	b10fc0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0204192:	00009697          	auipc	a3,0x9
ffffffffc0204196:	cce68693          	addi	a3,a3,-818 # ffffffffc020ce60 <default_pmm_manager+0x9e8>
ffffffffc020419a:	00007617          	auipc	a2,0x7
ffffffffc020419e:	7f660613          	addi	a2,a2,2038 # ffffffffc020b990 <commands+0x210>
ffffffffc02041a2:	14f00593          	li	a1,335
ffffffffc02041a6:	00009517          	auipc	a0,0x9
ffffffffc02041aa:	b1250513          	addi	a0,a0,-1262 # ffffffffc020ccb8 <default_pmm_manager+0x840>
ffffffffc02041ae:	af0fc0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc02041b2:	00009697          	auipc	a3,0x9
ffffffffc02041b6:	bde68693          	addi	a3,a3,-1058 # ffffffffc020cd90 <default_pmm_manager+0x918>
ffffffffc02041ba:	00007617          	auipc	a2,0x7
ffffffffc02041be:	7d660613          	addi	a2,a2,2006 # ffffffffc020b990 <commands+0x210>
ffffffffc02041c2:	13b00593          	li	a1,315
ffffffffc02041c6:	00009517          	auipc	a0,0x9
ffffffffc02041ca:	af250513          	addi	a0,a0,-1294 # ffffffffc020ccb8 <default_pmm_manager+0x840>
ffffffffc02041ce:	ad0fc0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc02041d2:	00009697          	auipc	a3,0x9
ffffffffc02041d6:	c1e68693          	addi	a3,a3,-994 # ffffffffc020cdf0 <default_pmm_manager+0x978>
ffffffffc02041da:	00007617          	auipc	a2,0x7
ffffffffc02041de:	7b660613          	addi	a2,a2,1974 # ffffffffc020b990 <commands+0x210>
ffffffffc02041e2:	14600593          	li	a1,326
ffffffffc02041e6:	00009517          	auipc	a0,0x9
ffffffffc02041ea:	ad250513          	addi	a0,a0,-1326 # ffffffffc020ccb8 <default_pmm_manager+0x840>
ffffffffc02041ee:	ab0fc0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc02041f2:	00009697          	auipc	a3,0x9
ffffffffc02041f6:	bee68693          	addi	a3,a3,-1042 # ffffffffc020cde0 <default_pmm_manager+0x968>
ffffffffc02041fa:	00007617          	auipc	a2,0x7
ffffffffc02041fe:	79660613          	addi	a2,a2,1942 # ffffffffc020b990 <commands+0x210>
ffffffffc0204202:	14400593          	li	a1,324
ffffffffc0204206:	00009517          	auipc	a0,0x9
ffffffffc020420a:	ab250513          	addi	a0,a0,-1358 # ffffffffc020ccb8 <default_pmm_manager+0x840>
ffffffffc020420e:	a90fc0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0204212:	00009697          	auipc	a3,0x9
ffffffffc0204216:	bee68693          	addi	a3,a3,-1042 # ffffffffc020ce00 <default_pmm_manager+0x988>
ffffffffc020421a:	00007617          	auipc	a2,0x7
ffffffffc020421e:	77660613          	addi	a2,a2,1910 # ffffffffc020b990 <commands+0x210>
ffffffffc0204222:	14800593          	li	a1,328
ffffffffc0204226:	00009517          	auipc	a0,0x9
ffffffffc020422a:	a9250513          	addi	a0,a0,-1390 # ffffffffc020ccb8 <default_pmm_manager+0x840>
ffffffffc020422e:	a70fc0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0204232:	00009697          	auipc	a3,0x9
ffffffffc0204236:	bee68693          	addi	a3,a3,-1042 # ffffffffc020ce20 <default_pmm_manager+0x9a8>
ffffffffc020423a:	00007617          	auipc	a2,0x7
ffffffffc020423e:	75660613          	addi	a2,a2,1878 # ffffffffc020b990 <commands+0x210>
ffffffffc0204242:	14c00593          	li	a1,332
ffffffffc0204246:	00009517          	auipc	a0,0x9
ffffffffc020424a:	a7250513          	addi	a0,a0,-1422 # ffffffffc020ccb8 <default_pmm_manager+0x840>
ffffffffc020424e:	a50fc0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0204252:	00009697          	auipc	a3,0x9
ffffffffc0204256:	bbe68693          	addi	a3,a3,-1090 # ffffffffc020ce10 <default_pmm_manager+0x998>
ffffffffc020425a:	00007617          	auipc	a2,0x7
ffffffffc020425e:	73660613          	addi	a2,a2,1846 # ffffffffc020b990 <commands+0x210>
ffffffffc0204262:	14a00593          	li	a1,330
ffffffffc0204266:	00009517          	auipc	a0,0x9
ffffffffc020426a:	a5250513          	addi	a0,a0,-1454 # ffffffffc020ccb8 <default_pmm_manager+0x840>
ffffffffc020426e:	a30fc0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0204272:	00009697          	auipc	a3,0x9
ffffffffc0204276:	ace68693          	addi	a3,a3,-1330 # ffffffffc020cd40 <default_pmm_manager+0x8c8>
ffffffffc020427a:	00007617          	auipc	a2,0x7
ffffffffc020427e:	71660613          	addi	a2,a2,1814 # ffffffffc020b990 <commands+0x210>
ffffffffc0204282:	12400593          	li	a1,292
ffffffffc0204286:	00009517          	auipc	a0,0x9
ffffffffc020428a:	a3250513          	addi	a0,a0,-1486 # ffffffffc020ccb8 <default_pmm_manager+0x840>
ffffffffc020428e:	a10fc0ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc0204292 <user_mem_check>:
ffffffffc0204292:	7179                	addi	sp,sp,-48
ffffffffc0204294:	f022                	sd	s0,32(sp)
ffffffffc0204296:	f406                	sd	ra,40(sp)
ffffffffc0204298:	ec26                	sd	s1,24(sp)
ffffffffc020429a:	e84a                	sd	s2,16(sp)
ffffffffc020429c:	e44e                	sd	s3,8(sp)
ffffffffc020429e:	e052                	sd	s4,0(sp)
ffffffffc02042a0:	842e                	mv	s0,a1
ffffffffc02042a2:	c135                	beqz	a0,ffffffffc0204306 <user_mem_check+0x74>
ffffffffc02042a4:	002007b7          	lui	a5,0x200
ffffffffc02042a8:	04f5e663          	bltu	a1,a5,ffffffffc02042f4 <user_mem_check+0x62>
ffffffffc02042ac:	00c584b3          	add	s1,a1,a2
ffffffffc02042b0:	0495f263          	bgeu	a1,s1,ffffffffc02042f4 <user_mem_check+0x62>
ffffffffc02042b4:	4785                	li	a5,1
ffffffffc02042b6:	07fe                	slli	a5,a5,0x1f
ffffffffc02042b8:	0297ee63          	bltu	a5,s1,ffffffffc02042f4 <user_mem_check+0x62>
ffffffffc02042bc:	892a                	mv	s2,a0
ffffffffc02042be:	89b6                	mv	s3,a3
ffffffffc02042c0:	6a05                	lui	s4,0x1
ffffffffc02042c2:	a821                	j	ffffffffc02042da <user_mem_check+0x48>
ffffffffc02042c4:	0027f693          	andi	a3,a5,2
ffffffffc02042c8:	9752                	add	a4,a4,s4
ffffffffc02042ca:	8ba1                	andi	a5,a5,8
ffffffffc02042cc:	c685                	beqz	a3,ffffffffc02042f4 <user_mem_check+0x62>
ffffffffc02042ce:	c399                	beqz	a5,ffffffffc02042d4 <user_mem_check+0x42>
ffffffffc02042d0:	02e46263          	bltu	s0,a4,ffffffffc02042f4 <user_mem_check+0x62>
ffffffffc02042d4:	6900                	ld	s0,16(a0)
ffffffffc02042d6:	04947663          	bgeu	s0,s1,ffffffffc0204322 <user_mem_check+0x90>
ffffffffc02042da:	85a2                	mv	a1,s0
ffffffffc02042dc:	854a                	mv	a0,s2
ffffffffc02042de:	969ff0ef          	jal	ra,ffffffffc0203c46 <find_vma>
ffffffffc02042e2:	c909                	beqz	a0,ffffffffc02042f4 <user_mem_check+0x62>
ffffffffc02042e4:	6518                	ld	a4,8(a0)
ffffffffc02042e6:	00e46763          	bltu	s0,a4,ffffffffc02042f4 <user_mem_check+0x62>
ffffffffc02042ea:	4d1c                	lw	a5,24(a0)
ffffffffc02042ec:	fc099ce3          	bnez	s3,ffffffffc02042c4 <user_mem_check+0x32>
ffffffffc02042f0:	8b85                	andi	a5,a5,1
ffffffffc02042f2:	f3ed                	bnez	a5,ffffffffc02042d4 <user_mem_check+0x42>
ffffffffc02042f4:	4501                	li	a0,0
ffffffffc02042f6:	70a2                	ld	ra,40(sp)
ffffffffc02042f8:	7402                	ld	s0,32(sp)
ffffffffc02042fa:	64e2                	ld	s1,24(sp)
ffffffffc02042fc:	6942                	ld	s2,16(sp)
ffffffffc02042fe:	69a2                	ld	s3,8(sp)
ffffffffc0204300:	6a02                	ld	s4,0(sp)
ffffffffc0204302:	6145                	addi	sp,sp,48
ffffffffc0204304:	8082                	ret
ffffffffc0204306:	c02007b7          	lui	a5,0xc0200
ffffffffc020430a:	4501                	li	a0,0
ffffffffc020430c:	fef5e5e3          	bltu	a1,a5,ffffffffc02042f6 <user_mem_check+0x64>
ffffffffc0204310:	962e                	add	a2,a2,a1
ffffffffc0204312:	fec5f2e3          	bgeu	a1,a2,ffffffffc02042f6 <user_mem_check+0x64>
ffffffffc0204316:	c8000537          	lui	a0,0xc8000
ffffffffc020431a:	0505                	addi	a0,a0,1
ffffffffc020431c:	00a63533          	sltu	a0,a2,a0
ffffffffc0204320:	bfd9                	j	ffffffffc02042f6 <user_mem_check+0x64>
ffffffffc0204322:	4505                	li	a0,1
ffffffffc0204324:	bfc9                	j	ffffffffc02042f6 <user_mem_check+0x64>

ffffffffc0204326 <copy_from_user>:
ffffffffc0204326:	1101                	addi	sp,sp,-32
ffffffffc0204328:	e822                	sd	s0,16(sp)
ffffffffc020432a:	e426                	sd	s1,8(sp)
ffffffffc020432c:	8432                	mv	s0,a2
ffffffffc020432e:	84b6                	mv	s1,a3
ffffffffc0204330:	e04a                	sd	s2,0(sp)
ffffffffc0204332:	86ba                	mv	a3,a4
ffffffffc0204334:	892e                	mv	s2,a1
ffffffffc0204336:	8626                	mv	a2,s1
ffffffffc0204338:	85a2                	mv	a1,s0
ffffffffc020433a:	ec06                	sd	ra,24(sp)
ffffffffc020433c:	f57ff0ef          	jal	ra,ffffffffc0204292 <user_mem_check>
ffffffffc0204340:	c519                	beqz	a0,ffffffffc020434e <copy_from_user+0x28>
ffffffffc0204342:	8626                	mv	a2,s1
ffffffffc0204344:	85a2                	mv	a1,s0
ffffffffc0204346:	854a                	mv	a0,s2
ffffffffc0204348:	1b2070ef          	jal	ra,ffffffffc020b4fa <memcpy>
ffffffffc020434c:	4505                	li	a0,1
ffffffffc020434e:	60e2                	ld	ra,24(sp)
ffffffffc0204350:	6442                	ld	s0,16(sp)
ffffffffc0204352:	64a2                	ld	s1,8(sp)
ffffffffc0204354:	6902                	ld	s2,0(sp)
ffffffffc0204356:	6105                	addi	sp,sp,32
ffffffffc0204358:	8082                	ret

ffffffffc020435a <copy_to_user>:
ffffffffc020435a:	1101                	addi	sp,sp,-32
ffffffffc020435c:	e822                	sd	s0,16(sp)
ffffffffc020435e:	8436                	mv	s0,a3
ffffffffc0204360:	e04a                	sd	s2,0(sp)
ffffffffc0204362:	4685                	li	a3,1
ffffffffc0204364:	8932                	mv	s2,a2
ffffffffc0204366:	8622                	mv	a2,s0
ffffffffc0204368:	e426                	sd	s1,8(sp)
ffffffffc020436a:	ec06                	sd	ra,24(sp)
ffffffffc020436c:	84ae                	mv	s1,a1
ffffffffc020436e:	f25ff0ef          	jal	ra,ffffffffc0204292 <user_mem_check>
ffffffffc0204372:	c519                	beqz	a0,ffffffffc0204380 <copy_to_user+0x26>
ffffffffc0204374:	8622                	mv	a2,s0
ffffffffc0204376:	85ca                	mv	a1,s2
ffffffffc0204378:	8526                	mv	a0,s1
ffffffffc020437a:	180070ef          	jal	ra,ffffffffc020b4fa <memcpy>
ffffffffc020437e:	4505                	li	a0,1
ffffffffc0204380:	60e2                	ld	ra,24(sp)
ffffffffc0204382:	6442                	ld	s0,16(sp)
ffffffffc0204384:	64a2                	ld	s1,8(sp)
ffffffffc0204386:	6902                	ld	s2,0(sp)
ffffffffc0204388:	6105                	addi	sp,sp,32
ffffffffc020438a:	8082                	ret

ffffffffc020438c <copy_string>:
ffffffffc020438c:	7139                	addi	sp,sp,-64
ffffffffc020438e:	ec4e                	sd	s3,24(sp)
ffffffffc0204390:	6985                	lui	s3,0x1
ffffffffc0204392:	99b2                	add	s3,s3,a2
ffffffffc0204394:	77fd                	lui	a5,0xfffff
ffffffffc0204396:	00f9f9b3          	and	s3,s3,a5
ffffffffc020439a:	f426                	sd	s1,40(sp)
ffffffffc020439c:	f04a                	sd	s2,32(sp)
ffffffffc020439e:	e852                	sd	s4,16(sp)
ffffffffc02043a0:	e456                	sd	s5,8(sp)
ffffffffc02043a2:	fc06                	sd	ra,56(sp)
ffffffffc02043a4:	f822                	sd	s0,48(sp)
ffffffffc02043a6:	84b2                	mv	s1,a2
ffffffffc02043a8:	8aaa                	mv	s5,a0
ffffffffc02043aa:	8a2e                	mv	s4,a1
ffffffffc02043ac:	8936                	mv	s2,a3
ffffffffc02043ae:	40c989b3          	sub	s3,s3,a2
ffffffffc02043b2:	a015                	j	ffffffffc02043d6 <copy_string+0x4a>
ffffffffc02043b4:	06c070ef          	jal	ra,ffffffffc020b420 <strnlen>
ffffffffc02043b8:	87aa                	mv	a5,a0
ffffffffc02043ba:	85a6                	mv	a1,s1
ffffffffc02043bc:	8552                	mv	a0,s4
ffffffffc02043be:	8622                	mv	a2,s0
ffffffffc02043c0:	0487e363          	bltu	a5,s0,ffffffffc0204406 <copy_string+0x7a>
ffffffffc02043c4:	0329f763          	bgeu	s3,s2,ffffffffc02043f2 <copy_string+0x66>
ffffffffc02043c8:	132070ef          	jal	ra,ffffffffc020b4fa <memcpy>
ffffffffc02043cc:	9a22                	add	s4,s4,s0
ffffffffc02043ce:	94a2                	add	s1,s1,s0
ffffffffc02043d0:	40890933          	sub	s2,s2,s0
ffffffffc02043d4:	6985                	lui	s3,0x1
ffffffffc02043d6:	4681                	li	a3,0
ffffffffc02043d8:	85a6                	mv	a1,s1
ffffffffc02043da:	8556                	mv	a0,s5
ffffffffc02043dc:	844a                	mv	s0,s2
ffffffffc02043de:	0129f363          	bgeu	s3,s2,ffffffffc02043e4 <copy_string+0x58>
ffffffffc02043e2:	844e                	mv	s0,s3
ffffffffc02043e4:	8622                	mv	a2,s0
ffffffffc02043e6:	eadff0ef          	jal	ra,ffffffffc0204292 <user_mem_check>
ffffffffc02043ea:	87aa                	mv	a5,a0
ffffffffc02043ec:	85a2                	mv	a1,s0
ffffffffc02043ee:	8526                	mv	a0,s1
ffffffffc02043f0:	f3f1                	bnez	a5,ffffffffc02043b4 <copy_string+0x28>
ffffffffc02043f2:	4501                	li	a0,0
ffffffffc02043f4:	70e2                	ld	ra,56(sp)
ffffffffc02043f6:	7442                	ld	s0,48(sp)
ffffffffc02043f8:	74a2                	ld	s1,40(sp)
ffffffffc02043fa:	7902                	ld	s2,32(sp)
ffffffffc02043fc:	69e2                	ld	s3,24(sp)
ffffffffc02043fe:	6a42                	ld	s4,16(sp)
ffffffffc0204400:	6aa2                	ld	s5,8(sp)
ffffffffc0204402:	6121                	addi	sp,sp,64
ffffffffc0204404:	8082                	ret
ffffffffc0204406:	00178613          	addi	a2,a5,1 # fffffffffffff001 <end+0x3fd686f1>
ffffffffc020440a:	0f0070ef          	jal	ra,ffffffffc020b4fa <memcpy>
ffffffffc020440e:	4505                	li	a0,1
ffffffffc0204410:	b7d5                	j	ffffffffc02043f4 <copy_string+0x68>

ffffffffc0204412 <__down.constprop.0>:
ffffffffc0204412:	715d                	addi	sp,sp,-80
ffffffffc0204414:	e0a2                	sd	s0,64(sp)
ffffffffc0204416:	e486                	sd	ra,72(sp)
ffffffffc0204418:	fc26                	sd	s1,56(sp)
ffffffffc020441a:	842a                	mv	s0,a0
ffffffffc020441c:	100027f3          	csrr	a5,sstatus
ffffffffc0204420:	8b89                	andi	a5,a5,2
ffffffffc0204422:	ebb1                	bnez	a5,ffffffffc0204476 <__down.constprop.0+0x64>
ffffffffc0204424:	411c                	lw	a5,0(a0)
ffffffffc0204426:	00f05a63          	blez	a5,ffffffffc020443a <__down.constprop.0+0x28>
ffffffffc020442a:	37fd                	addiw	a5,a5,-1
ffffffffc020442c:	c11c                	sw	a5,0(a0)
ffffffffc020442e:	4501                	li	a0,0
ffffffffc0204430:	60a6                	ld	ra,72(sp)
ffffffffc0204432:	6406                	ld	s0,64(sp)
ffffffffc0204434:	74e2                	ld	s1,56(sp)
ffffffffc0204436:	6161                	addi	sp,sp,80
ffffffffc0204438:	8082                	ret
ffffffffc020443a:	00850413          	addi	s0,a0,8 # ffffffffc8000008 <end+0x7d696f8>
ffffffffc020443e:	0024                	addi	s1,sp,8
ffffffffc0204440:	10000613          	li	a2,256
ffffffffc0204444:	85a6                	mv	a1,s1
ffffffffc0204446:	8522                	mv	a0,s0
ffffffffc0204448:	2d8000ef          	jal	ra,ffffffffc0204720 <wait_current_set>
ffffffffc020444c:	6f1020ef          	jal	ra,ffffffffc020733c <schedule>
ffffffffc0204450:	100027f3          	csrr	a5,sstatus
ffffffffc0204454:	8b89                	andi	a5,a5,2
ffffffffc0204456:	efb9                	bnez	a5,ffffffffc02044b4 <__down.constprop.0+0xa2>
ffffffffc0204458:	8526                	mv	a0,s1
ffffffffc020445a:	19c000ef          	jal	ra,ffffffffc02045f6 <wait_in_queue>
ffffffffc020445e:	e531                	bnez	a0,ffffffffc02044aa <__down.constprop.0+0x98>
ffffffffc0204460:	4542                	lw	a0,16(sp)
ffffffffc0204462:	10000793          	li	a5,256
ffffffffc0204466:	fcf515e3          	bne	a0,a5,ffffffffc0204430 <__down.constprop.0+0x1e>
ffffffffc020446a:	60a6                	ld	ra,72(sp)
ffffffffc020446c:	6406                	ld	s0,64(sp)
ffffffffc020446e:	74e2                	ld	s1,56(sp)
ffffffffc0204470:	4501                	li	a0,0
ffffffffc0204472:	6161                	addi	sp,sp,80
ffffffffc0204474:	8082                	ret
ffffffffc0204476:	ffcfc0ef          	jal	ra,ffffffffc0200c72 <intr_disable>
ffffffffc020447a:	401c                	lw	a5,0(s0)
ffffffffc020447c:	00f05c63          	blez	a5,ffffffffc0204494 <__down.constprop.0+0x82>
ffffffffc0204480:	37fd                	addiw	a5,a5,-1
ffffffffc0204482:	c01c                	sw	a5,0(s0)
ffffffffc0204484:	fe8fc0ef          	jal	ra,ffffffffc0200c6c <intr_enable>
ffffffffc0204488:	60a6                	ld	ra,72(sp)
ffffffffc020448a:	6406                	ld	s0,64(sp)
ffffffffc020448c:	74e2                	ld	s1,56(sp)
ffffffffc020448e:	4501                	li	a0,0
ffffffffc0204490:	6161                	addi	sp,sp,80
ffffffffc0204492:	8082                	ret
ffffffffc0204494:	0421                	addi	s0,s0,8
ffffffffc0204496:	0024                	addi	s1,sp,8
ffffffffc0204498:	10000613          	li	a2,256
ffffffffc020449c:	85a6                	mv	a1,s1
ffffffffc020449e:	8522                	mv	a0,s0
ffffffffc02044a0:	280000ef          	jal	ra,ffffffffc0204720 <wait_current_set>
ffffffffc02044a4:	fc8fc0ef          	jal	ra,ffffffffc0200c6c <intr_enable>
ffffffffc02044a8:	b755                	j	ffffffffc020444c <__down.constprop.0+0x3a>
ffffffffc02044aa:	85a6                	mv	a1,s1
ffffffffc02044ac:	8522                	mv	a0,s0
ffffffffc02044ae:	0ee000ef          	jal	ra,ffffffffc020459c <wait_queue_del>
ffffffffc02044b2:	b77d                	j	ffffffffc0204460 <__down.constprop.0+0x4e>
ffffffffc02044b4:	fbefc0ef          	jal	ra,ffffffffc0200c72 <intr_disable>
ffffffffc02044b8:	8526                	mv	a0,s1
ffffffffc02044ba:	13c000ef          	jal	ra,ffffffffc02045f6 <wait_in_queue>
ffffffffc02044be:	e501                	bnez	a0,ffffffffc02044c6 <__down.constprop.0+0xb4>
ffffffffc02044c0:	facfc0ef          	jal	ra,ffffffffc0200c6c <intr_enable>
ffffffffc02044c4:	bf71                	j	ffffffffc0204460 <__down.constprop.0+0x4e>
ffffffffc02044c6:	85a6                	mv	a1,s1
ffffffffc02044c8:	8522                	mv	a0,s0
ffffffffc02044ca:	0d2000ef          	jal	ra,ffffffffc020459c <wait_queue_del>
ffffffffc02044ce:	bfcd                	j	ffffffffc02044c0 <__down.constprop.0+0xae>

ffffffffc02044d0 <__up.constprop.0>:
ffffffffc02044d0:	1101                	addi	sp,sp,-32
ffffffffc02044d2:	e822                	sd	s0,16(sp)
ffffffffc02044d4:	ec06                	sd	ra,24(sp)
ffffffffc02044d6:	e426                	sd	s1,8(sp)
ffffffffc02044d8:	e04a                	sd	s2,0(sp)
ffffffffc02044da:	842a                	mv	s0,a0
ffffffffc02044dc:	100027f3          	csrr	a5,sstatus
ffffffffc02044e0:	8b89                	andi	a5,a5,2
ffffffffc02044e2:	4901                	li	s2,0
ffffffffc02044e4:	eba1                	bnez	a5,ffffffffc0204534 <__up.constprop.0+0x64>
ffffffffc02044e6:	00840493          	addi	s1,s0,8
ffffffffc02044ea:	8526                	mv	a0,s1
ffffffffc02044ec:	0ee000ef          	jal	ra,ffffffffc02045da <wait_queue_first>
ffffffffc02044f0:	85aa                	mv	a1,a0
ffffffffc02044f2:	cd0d                	beqz	a0,ffffffffc020452c <__up.constprop.0+0x5c>
ffffffffc02044f4:	6118                	ld	a4,0(a0)
ffffffffc02044f6:	10000793          	li	a5,256
ffffffffc02044fa:	0ec72703          	lw	a4,236(a4)
ffffffffc02044fe:	02f71f63          	bne	a4,a5,ffffffffc020453c <__up.constprop.0+0x6c>
ffffffffc0204502:	4685                	li	a3,1
ffffffffc0204504:	10000613          	li	a2,256
ffffffffc0204508:	8526                	mv	a0,s1
ffffffffc020450a:	0fa000ef          	jal	ra,ffffffffc0204604 <wakeup_wait>
ffffffffc020450e:	00091863          	bnez	s2,ffffffffc020451e <__up.constprop.0+0x4e>
ffffffffc0204512:	60e2                	ld	ra,24(sp)
ffffffffc0204514:	6442                	ld	s0,16(sp)
ffffffffc0204516:	64a2                	ld	s1,8(sp)
ffffffffc0204518:	6902                	ld	s2,0(sp)
ffffffffc020451a:	6105                	addi	sp,sp,32
ffffffffc020451c:	8082                	ret
ffffffffc020451e:	6442                	ld	s0,16(sp)
ffffffffc0204520:	60e2                	ld	ra,24(sp)
ffffffffc0204522:	64a2                	ld	s1,8(sp)
ffffffffc0204524:	6902                	ld	s2,0(sp)
ffffffffc0204526:	6105                	addi	sp,sp,32
ffffffffc0204528:	f44fc06f          	j	ffffffffc0200c6c <intr_enable>
ffffffffc020452c:	401c                	lw	a5,0(s0)
ffffffffc020452e:	2785                	addiw	a5,a5,1
ffffffffc0204530:	c01c                	sw	a5,0(s0)
ffffffffc0204532:	bff1                	j	ffffffffc020450e <__up.constprop.0+0x3e>
ffffffffc0204534:	f3efc0ef          	jal	ra,ffffffffc0200c72 <intr_disable>
ffffffffc0204538:	4905                	li	s2,1
ffffffffc020453a:	b775                	j	ffffffffc02044e6 <__up.constprop.0+0x16>
ffffffffc020453c:	00009697          	auipc	a3,0x9
ffffffffc0204540:	9dc68693          	addi	a3,a3,-1572 # ffffffffc020cf18 <default_pmm_manager+0xaa0>
ffffffffc0204544:	00007617          	auipc	a2,0x7
ffffffffc0204548:	44c60613          	addi	a2,a2,1100 # ffffffffc020b990 <commands+0x210>
ffffffffc020454c:	45e5                	li	a1,25
ffffffffc020454e:	00009517          	auipc	a0,0x9
ffffffffc0204552:	9f250513          	addi	a0,a0,-1550 # ffffffffc020cf40 <default_pmm_manager+0xac8>
ffffffffc0204556:	f49fb0ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc020455a <sem_init>:
ffffffffc020455a:	c10c                	sw	a1,0(a0)
ffffffffc020455c:	0521                	addi	a0,a0,8
ffffffffc020455e:	a825                	j	ffffffffc0204596 <wait_queue_init>

ffffffffc0204560 <up>:
ffffffffc0204560:	f71ff06f          	j	ffffffffc02044d0 <__up.constprop.0>

ffffffffc0204564 <down>:
ffffffffc0204564:	1141                	addi	sp,sp,-16
ffffffffc0204566:	e406                	sd	ra,8(sp)
ffffffffc0204568:	eabff0ef          	jal	ra,ffffffffc0204412 <__down.constprop.0>
ffffffffc020456c:	2501                	sext.w	a0,a0
ffffffffc020456e:	e501                	bnez	a0,ffffffffc0204576 <down+0x12>
ffffffffc0204570:	60a2                	ld	ra,8(sp)
ffffffffc0204572:	0141                	addi	sp,sp,16
ffffffffc0204574:	8082                	ret
ffffffffc0204576:	00009697          	auipc	a3,0x9
ffffffffc020457a:	9da68693          	addi	a3,a3,-1574 # ffffffffc020cf50 <default_pmm_manager+0xad8>
ffffffffc020457e:	00007617          	auipc	a2,0x7
ffffffffc0204582:	41260613          	addi	a2,a2,1042 # ffffffffc020b990 <commands+0x210>
ffffffffc0204586:	04000593          	li	a1,64
ffffffffc020458a:	00009517          	auipc	a0,0x9
ffffffffc020458e:	9b650513          	addi	a0,a0,-1610 # ffffffffc020cf40 <default_pmm_manager+0xac8>
ffffffffc0204592:	f0dfb0ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc0204596 <wait_queue_init>:
ffffffffc0204596:	e508                	sd	a0,8(a0)
ffffffffc0204598:	e108                	sd	a0,0(a0)
ffffffffc020459a:	8082                	ret

ffffffffc020459c <wait_queue_del>:
ffffffffc020459c:	7198                	ld	a4,32(a1)
ffffffffc020459e:	01858793          	addi	a5,a1,24
ffffffffc02045a2:	00e78b63          	beq	a5,a4,ffffffffc02045b8 <wait_queue_del+0x1c>
ffffffffc02045a6:	6994                	ld	a3,16(a1)
ffffffffc02045a8:	00a69863          	bne	a3,a0,ffffffffc02045b8 <wait_queue_del+0x1c>
ffffffffc02045ac:	6d94                	ld	a3,24(a1)
ffffffffc02045ae:	e698                	sd	a4,8(a3)
ffffffffc02045b0:	e314                	sd	a3,0(a4)
ffffffffc02045b2:	f19c                	sd	a5,32(a1)
ffffffffc02045b4:	ed9c                	sd	a5,24(a1)
ffffffffc02045b6:	8082                	ret
ffffffffc02045b8:	1141                	addi	sp,sp,-16
ffffffffc02045ba:	00009697          	auipc	a3,0x9
ffffffffc02045be:	9f668693          	addi	a3,a3,-1546 # ffffffffc020cfb0 <default_pmm_manager+0xb38>
ffffffffc02045c2:	00007617          	auipc	a2,0x7
ffffffffc02045c6:	3ce60613          	addi	a2,a2,974 # ffffffffc020b990 <commands+0x210>
ffffffffc02045ca:	45f1                	li	a1,28
ffffffffc02045cc:	00009517          	auipc	a0,0x9
ffffffffc02045d0:	9cc50513          	addi	a0,a0,-1588 # ffffffffc020cf98 <default_pmm_manager+0xb20>
ffffffffc02045d4:	e406                	sd	ra,8(sp)
ffffffffc02045d6:	ec9fb0ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc02045da <wait_queue_first>:
ffffffffc02045da:	651c                	ld	a5,8(a0)
ffffffffc02045dc:	00f50563          	beq	a0,a5,ffffffffc02045e6 <wait_queue_first+0xc>
ffffffffc02045e0:	fe878513          	addi	a0,a5,-24
ffffffffc02045e4:	8082                	ret
ffffffffc02045e6:	4501                	li	a0,0
ffffffffc02045e8:	8082                	ret

ffffffffc02045ea <wait_queue_empty>:
ffffffffc02045ea:	651c                	ld	a5,8(a0)
ffffffffc02045ec:	40a78533          	sub	a0,a5,a0
ffffffffc02045f0:	00153513          	seqz	a0,a0
ffffffffc02045f4:	8082                	ret

ffffffffc02045f6 <wait_in_queue>:
ffffffffc02045f6:	711c                	ld	a5,32(a0)
ffffffffc02045f8:	0561                	addi	a0,a0,24
ffffffffc02045fa:	40a78533          	sub	a0,a5,a0
ffffffffc02045fe:	00a03533          	snez	a0,a0
ffffffffc0204602:	8082                	ret

ffffffffc0204604 <wakeup_wait>:
ffffffffc0204604:	e689                	bnez	a3,ffffffffc020460e <wakeup_wait+0xa>
ffffffffc0204606:	6188                	ld	a0,0(a1)
ffffffffc0204608:	c590                	sw	a2,8(a1)
ffffffffc020460a:	4810206f          	j	ffffffffc020728a <wakeup_proc>
ffffffffc020460e:	7198                	ld	a4,32(a1)
ffffffffc0204610:	01858793          	addi	a5,a1,24
ffffffffc0204614:	00e78e63          	beq	a5,a4,ffffffffc0204630 <wakeup_wait+0x2c>
ffffffffc0204618:	6994                	ld	a3,16(a1)
ffffffffc020461a:	00d51b63          	bne	a0,a3,ffffffffc0204630 <wakeup_wait+0x2c>
ffffffffc020461e:	6d94                	ld	a3,24(a1)
ffffffffc0204620:	6188                	ld	a0,0(a1)
ffffffffc0204622:	e698                	sd	a4,8(a3)
ffffffffc0204624:	e314                	sd	a3,0(a4)
ffffffffc0204626:	f19c                	sd	a5,32(a1)
ffffffffc0204628:	ed9c                	sd	a5,24(a1)
ffffffffc020462a:	c590                	sw	a2,8(a1)
ffffffffc020462c:	45f0206f          	j	ffffffffc020728a <wakeup_proc>
ffffffffc0204630:	1141                	addi	sp,sp,-16
ffffffffc0204632:	00009697          	auipc	a3,0x9
ffffffffc0204636:	97e68693          	addi	a3,a3,-1666 # ffffffffc020cfb0 <default_pmm_manager+0xb38>
ffffffffc020463a:	00007617          	auipc	a2,0x7
ffffffffc020463e:	35660613          	addi	a2,a2,854 # ffffffffc020b990 <commands+0x210>
ffffffffc0204642:	45f1                	li	a1,28
ffffffffc0204644:	00009517          	auipc	a0,0x9
ffffffffc0204648:	95450513          	addi	a0,a0,-1708 # ffffffffc020cf98 <default_pmm_manager+0xb20>
ffffffffc020464c:	e406                	sd	ra,8(sp)
ffffffffc020464e:	e51fb0ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc0204652 <wakeup_queue>:
ffffffffc0204652:	651c                	ld	a5,8(a0)
ffffffffc0204654:	0ca78563          	beq	a5,a0,ffffffffc020471e <wakeup_queue+0xcc>
ffffffffc0204658:	1101                	addi	sp,sp,-32
ffffffffc020465a:	e822                	sd	s0,16(sp)
ffffffffc020465c:	e426                	sd	s1,8(sp)
ffffffffc020465e:	e04a                	sd	s2,0(sp)
ffffffffc0204660:	ec06                	sd	ra,24(sp)
ffffffffc0204662:	84aa                	mv	s1,a0
ffffffffc0204664:	892e                	mv	s2,a1
ffffffffc0204666:	fe878413          	addi	s0,a5,-24
ffffffffc020466a:	e23d                	bnez	a2,ffffffffc02046d0 <wakeup_queue+0x7e>
ffffffffc020466c:	6008                	ld	a0,0(s0)
ffffffffc020466e:	01242423          	sw	s2,8(s0)
ffffffffc0204672:	419020ef          	jal	ra,ffffffffc020728a <wakeup_proc>
ffffffffc0204676:	701c                	ld	a5,32(s0)
ffffffffc0204678:	01840713          	addi	a4,s0,24
ffffffffc020467c:	02e78463          	beq	a5,a4,ffffffffc02046a4 <wakeup_queue+0x52>
ffffffffc0204680:	6818                	ld	a4,16(s0)
ffffffffc0204682:	02e49163          	bne	s1,a4,ffffffffc02046a4 <wakeup_queue+0x52>
ffffffffc0204686:	02f48f63          	beq	s1,a5,ffffffffc02046c4 <wakeup_queue+0x72>
ffffffffc020468a:	fe87b503          	ld	a0,-24(a5)
ffffffffc020468e:	ff27a823          	sw	s2,-16(a5)
ffffffffc0204692:	fe878413          	addi	s0,a5,-24
ffffffffc0204696:	3f5020ef          	jal	ra,ffffffffc020728a <wakeup_proc>
ffffffffc020469a:	701c                	ld	a5,32(s0)
ffffffffc020469c:	01840713          	addi	a4,s0,24
ffffffffc02046a0:	fee790e3          	bne	a5,a4,ffffffffc0204680 <wakeup_queue+0x2e>
ffffffffc02046a4:	00009697          	auipc	a3,0x9
ffffffffc02046a8:	90c68693          	addi	a3,a3,-1780 # ffffffffc020cfb0 <default_pmm_manager+0xb38>
ffffffffc02046ac:	00007617          	auipc	a2,0x7
ffffffffc02046b0:	2e460613          	addi	a2,a2,740 # ffffffffc020b990 <commands+0x210>
ffffffffc02046b4:	02200593          	li	a1,34
ffffffffc02046b8:	00009517          	auipc	a0,0x9
ffffffffc02046bc:	8e050513          	addi	a0,a0,-1824 # ffffffffc020cf98 <default_pmm_manager+0xb20>
ffffffffc02046c0:	ddffb0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc02046c4:	60e2                	ld	ra,24(sp)
ffffffffc02046c6:	6442                	ld	s0,16(sp)
ffffffffc02046c8:	64a2                	ld	s1,8(sp)
ffffffffc02046ca:	6902                	ld	s2,0(sp)
ffffffffc02046cc:	6105                	addi	sp,sp,32
ffffffffc02046ce:	8082                	ret
ffffffffc02046d0:	6798                	ld	a4,8(a5)
ffffffffc02046d2:	02f70763          	beq	a4,a5,ffffffffc0204700 <wakeup_queue+0xae>
ffffffffc02046d6:	6814                	ld	a3,16(s0)
ffffffffc02046d8:	02d49463          	bne	s1,a3,ffffffffc0204700 <wakeup_queue+0xae>
ffffffffc02046dc:	6c14                	ld	a3,24(s0)
ffffffffc02046de:	6008                	ld	a0,0(s0)
ffffffffc02046e0:	e698                	sd	a4,8(a3)
ffffffffc02046e2:	e314                	sd	a3,0(a4)
ffffffffc02046e4:	f01c                	sd	a5,32(s0)
ffffffffc02046e6:	ec1c                	sd	a5,24(s0)
ffffffffc02046e8:	01242423          	sw	s2,8(s0)
ffffffffc02046ec:	39f020ef          	jal	ra,ffffffffc020728a <wakeup_proc>
ffffffffc02046f0:	6480                	ld	s0,8(s1)
ffffffffc02046f2:	fc8489e3          	beq	s1,s0,ffffffffc02046c4 <wakeup_queue+0x72>
ffffffffc02046f6:	6418                	ld	a4,8(s0)
ffffffffc02046f8:	87a2                	mv	a5,s0
ffffffffc02046fa:	1421                	addi	s0,s0,-24
ffffffffc02046fc:	fce79de3          	bne	a5,a4,ffffffffc02046d6 <wakeup_queue+0x84>
ffffffffc0204700:	00009697          	auipc	a3,0x9
ffffffffc0204704:	8b068693          	addi	a3,a3,-1872 # ffffffffc020cfb0 <default_pmm_manager+0xb38>
ffffffffc0204708:	00007617          	auipc	a2,0x7
ffffffffc020470c:	28860613          	addi	a2,a2,648 # ffffffffc020b990 <commands+0x210>
ffffffffc0204710:	45f1                	li	a1,28
ffffffffc0204712:	00009517          	auipc	a0,0x9
ffffffffc0204716:	88650513          	addi	a0,a0,-1914 # ffffffffc020cf98 <default_pmm_manager+0xb20>
ffffffffc020471a:	d85fb0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc020471e:	8082                	ret

ffffffffc0204720 <wait_current_set>:
ffffffffc0204720:	00092797          	auipc	a5,0x92
ffffffffc0204724:	1a07b783          	ld	a5,416(a5) # ffffffffc02968c0 <current>
ffffffffc0204728:	c39d                	beqz	a5,ffffffffc020474e <wait_current_set+0x2e>
ffffffffc020472a:	01858713          	addi	a4,a1,24
ffffffffc020472e:	800006b7          	lui	a3,0x80000
ffffffffc0204732:	ed98                	sd	a4,24(a1)
ffffffffc0204734:	e19c                	sd	a5,0(a1)
ffffffffc0204736:	c594                	sw	a3,8(a1)
ffffffffc0204738:	4685                	li	a3,1
ffffffffc020473a:	c394                	sw	a3,0(a5)
ffffffffc020473c:	0ec7a623          	sw	a2,236(a5)
ffffffffc0204740:	611c                	ld	a5,0(a0)
ffffffffc0204742:	e988                	sd	a0,16(a1)
ffffffffc0204744:	e118                	sd	a4,0(a0)
ffffffffc0204746:	e798                	sd	a4,8(a5)
ffffffffc0204748:	f188                	sd	a0,32(a1)
ffffffffc020474a:	ed9c                	sd	a5,24(a1)
ffffffffc020474c:	8082                	ret
ffffffffc020474e:	1141                	addi	sp,sp,-16
ffffffffc0204750:	00009697          	auipc	a3,0x9
ffffffffc0204754:	8a068693          	addi	a3,a3,-1888 # ffffffffc020cff0 <default_pmm_manager+0xb78>
ffffffffc0204758:	00007617          	auipc	a2,0x7
ffffffffc020475c:	23860613          	addi	a2,a2,568 # ffffffffc020b990 <commands+0x210>
ffffffffc0204760:	07400593          	li	a1,116
ffffffffc0204764:	00009517          	auipc	a0,0x9
ffffffffc0204768:	83450513          	addi	a0,a0,-1996 # ffffffffc020cf98 <default_pmm_manager+0xb20>
ffffffffc020476c:	e406                	sd	ra,8(sp)
ffffffffc020476e:	d31fb0ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc0204772 <get_fd_array.part.0>:
ffffffffc0204772:	1141                	addi	sp,sp,-16
ffffffffc0204774:	00009697          	auipc	a3,0x9
ffffffffc0204778:	88c68693          	addi	a3,a3,-1908 # ffffffffc020d000 <default_pmm_manager+0xb88>
ffffffffc020477c:	00007617          	auipc	a2,0x7
ffffffffc0204780:	21460613          	addi	a2,a2,532 # ffffffffc020b990 <commands+0x210>
ffffffffc0204784:	45d1                	li	a1,20
ffffffffc0204786:	00009517          	auipc	a0,0x9
ffffffffc020478a:	8aa50513          	addi	a0,a0,-1878 # ffffffffc020d030 <default_pmm_manager+0xbb8>
ffffffffc020478e:	e406                	sd	ra,8(sp)
ffffffffc0204790:	d0ffb0ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc0204794 <fd_array_alloc>:
ffffffffc0204794:	00092797          	auipc	a5,0x92
ffffffffc0204798:	12c7b783          	ld	a5,300(a5) # ffffffffc02968c0 <current>
ffffffffc020479c:	1487b783          	ld	a5,328(a5)
ffffffffc02047a0:	1141                	addi	sp,sp,-16
ffffffffc02047a2:	e406                	sd	ra,8(sp)
ffffffffc02047a4:	c3a5                	beqz	a5,ffffffffc0204804 <fd_array_alloc+0x70>
ffffffffc02047a6:	4b98                	lw	a4,16(a5)
ffffffffc02047a8:	04e05e63          	blez	a4,ffffffffc0204804 <fd_array_alloc+0x70>
ffffffffc02047ac:	775d                	lui	a4,0xffff7
ffffffffc02047ae:	ad970713          	addi	a4,a4,-1319 # ffffffffffff6ad9 <end+0x3fd601c9>
ffffffffc02047b2:	679c                	ld	a5,8(a5)
ffffffffc02047b4:	02e50863          	beq	a0,a4,ffffffffc02047e4 <fd_array_alloc+0x50>
ffffffffc02047b8:	04700713          	li	a4,71
ffffffffc02047bc:	04a76263          	bltu	a4,a0,ffffffffc0204800 <fd_array_alloc+0x6c>
ffffffffc02047c0:	00351713          	slli	a4,a0,0x3
ffffffffc02047c4:	40a70533          	sub	a0,a4,a0
ffffffffc02047c8:	050e                	slli	a0,a0,0x3
ffffffffc02047ca:	97aa                	add	a5,a5,a0
ffffffffc02047cc:	4398                	lw	a4,0(a5)
ffffffffc02047ce:	e71d                	bnez	a4,ffffffffc02047fc <fd_array_alloc+0x68>
ffffffffc02047d0:	5b88                	lw	a0,48(a5)
ffffffffc02047d2:	e91d                	bnez	a0,ffffffffc0204808 <fd_array_alloc+0x74>
ffffffffc02047d4:	4705                	li	a4,1
ffffffffc02047d6:	c398                	sw	a4,0(a5)
ffffffffc02047d8:	0207b423          	sd	zero,40(a5)
ffffffffc02047dc:	e19c                	sd	a5,0(a1)
ffffffffc02047de:	60a2                	ld	ra,8(sp)
ffffffffc02047e0:	0141                	addi	sp,sp,16
ffffffffc02047e2:	8082                	ret
ffffffffc02047e4:	6685                	lui	a3,0x1
ffffffffc02047e6:	fc068693          	addi	a3,a3,-64 # fc0 <_binary_bin_swap_img_size-0x6d40>
ffffffffc02047ea:	96be                	add	a3,a3,a5
ffffffffc02047ec:	4398                	lw	a4,0(a5)
ffffffffc02047ee:	d36d                	beqz	a4,ffffffffc02047d0 <fd_array_alloc+0x3c>
ffffffffc02047f0:	03878793          	addi	a5,a5,56
ffffffffc02047f4:	fef69ce3          	bne	a3,a5,ffffffffc02047ec <fd_array_alloc+0x58>
ffffffffc02047f8:	5529                	li	a0,-22
ffffffffc02047fa:	b7d5                	j	ffffffffc02047de <fd_array_alloc+0x4a>
ffffffffc02047fc:	5545                	li	a0,-15
ffffffffc02047fe:	b7c5                	j	ffffffffc02047de <fd_array_alloc+0x4a>
ffffffffc0204800:	5575                	li	a0,-3
ffffffffc0204802:	bff1                	j	ffffffffc02047de <fd_array_alloc+0x4a>
ffffffffc0204804:	f6fff0ef          	jal	ra,ffffffffc0204772 <get_fd_array.part.0>
ffffffffc0204808:	00009697          	auipc	a3,0x9
ffffffffc020480c:	83868693          	addi	a3,a3,-1992 # ffffffffc020d040 <default_pmm_manager+0xbc8>
ffffffffc0204810:	00007617          	auipc	a2,0x7
ffffffffc0204814:	18060613          	addi	a2,a2,384 # ffffffffc020b990 <commands+0x210>
ffffffffc0204818:	03b00593          	li	a1,59
ffffffffc020481c:	00009517          	auipc	a0,0x9
ffffffffc0204820:	81450513          	addi	a0,a0,-2028 # ffffffffc020d030 <default_pmm_manager+0xbb8>
ffffffffc0204824:	c7bfb0ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc0204828 <fd_array_free>:
ffffffffc0204828:	411c                	lw	a5,0(a0)
ffffffffc020482a:	1141                	addi	sp,sp,-16
ffffffffc020482c:	e022                	sd	s0,0(sp)
ffffffffc020482e:	e406                	sd	ra,8(sp)
ffffffffc0204830:	4705                	li	a4,1
ffffffffc0204832:	842a                	mv	s0,a0
ffffffffc0204834:	04e78063          	beq	a5,a4,ffffffffc0204874 <fd_array_free+0x4c>
ffffffffc0204838:	470d                	li	a4,3
ffffffffc020483a:	04e79563          	bne	a5,a4,ffffffffc0204884 <fd_array_free+0x5c>
ffffffffc020483e:	591c                	lw	a5,48(a0)
ffffffffc0204840:	c38d                	beqz	a5,ffffffffc0204862 <fd_array_free+0x3a>
ffffffffc0204842:	00008697          	auipc	a3,0x8
ffffffffc0204846:	7fe68693          	addi	a3,a3,2046 # ffffffffc020d040 <default_pmm_manager+0xbc8>
ffffffffc020484a:	00007617          	auipc	a2,0x7
ffffffffc020484e:	14660613          	addi	a2,a2,326 # ffffffffc020b990 <commands+0x210>
ffffffffc0204852:	04500593          	li	a1,69
ffffffffc0204856:	00008517          	auipc	a0,0x8
ffffffffc020485a:	7da50513          	addi	a0,a0,2010 # ffffffffc020d030 <default_pmm_manager+0xbb8>
ffffffffc020485e:	c41fb0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0204862:	7408                	ld	a0,40(s0)
ffffffffc0204864:	09d030ef          	jal	ra,ffffffffc0208100 <vfs_close>
ffffffffc0204868:	60a2                	ld	ra,8(sp)
ffffffffc020486a:	00042023          	sw	zero,0(s0)
ffffffffc020486e:	6402                	ld	s0,0(sp)
ffffffffc0204870:	0141                	addi	sp,sp,16
ffffffffc0204872:	8082                	ret
ffffffffc0204874:	591c                	lw	a5,48(a0)
ffffffffc0204876:	f7f1                	bnez	a5,ffffffffc0204842 <fd_array_free+0x1a>
ffffffffc0204878:	60a2                	ld	ra,8(sp)
ffffffffc020487a:	00042023          	sw	zero,0(s0)
ffffffffc020487e:	6402                	ld	s0,0(sp)
ffffffffc0204880:	0141                	addi	sp,sp,16
ffffffffc0204882:	8082                	ret
ffffffffc0204884:	00008697          	auipc	a3,0x8
ffffffffc0204888:	7f468693          	addi	a3,a3,2036 # ffffffffc020d078 <default_pmm_manager+0xc00>
ffffffffc020488c:	00007617          	auipc	a2,0x7
ffffffffc0204890:	10460613          	addi	a2,a2,260 # ffffffffc020b990 <commands+0x210>
ffffffffc0204894:	04400593          	li	a1,68
ffffffffc0204898:	00008517          	auipc	a0,0x8
ffffffffc020489c:	79850513          	addi	a0,a0,1944 # ffffffffc020d030 <default_pmm_manager+0xbb8>
ffffffffc02048a0:	bfffb0ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc02048a4 <fd_array_release>:
ffffffffc02048a4:	4118                	lw	a4,0(a0)
ffffffffc02048a6:	1141                	addi	sp,sp,-16
ffffffffc02048a8:	e406                	sd	ra,8(sp)
ffffffffc02048aa:	4685                	li	a3,1
ffffffffc02048ac:	3779                	addiw	a4,a4,-2
ffffffffc02048ae:	04e6e063          	bltu	a3,a4,ffffffffc02048ee <fd_array_release+0x4a>
ffffffffc02048b2:	5918                	lw	a4,48(a0)
ffffffffc02048b4:	00e05d63          	blez	a4,ffffffffc02048ce <fd_array_release+0x2a>
ffffffffc02048b8:	fff7069b          	addiw	a3,a4,-1
ffffffffc02048bc:	d914                	sw	a3,48(a0)
ffffffffc02048be:	c681                	beqz	a3,ffffffffc02048c6 <fd_array_release+0x22>
ffffffffc02048c0:	60a2                	ld	ra,8(sp)
ffffffffc02048c2:	0141                	addi	sp,sp,16
ffffffffc02048c4:	8082                	ret
ffffffffc02048c6:	60a2                	ld	ra,8(sp)
ffffffffc02048c8:	0141                	addi	sp,sp,16
ffffffffc02048ca:	f5fff06f          	j	ffffffffc0204828 <fd_array_free>
ffffffffc02048ce:	00009697          	auipc	a3,0x9
ffffffffc02048d2:	81a68693          	addi	a3,a3,-2022 # ffffffffc020d0e8 <default_pmm_manager+0xc70>
ffffffffc02048d6:	00007617          	auipc	a2,0x7
ffffffffc02048da:	0ba60613          	addi	a2,a2,186 # ffffffffc020b990 <commands+0x210>
ffffffffc02048de:	05600593          	li	a1,86
ffffffffc02048e2:	00008517          	auipc	a0,0x8
ffffffffc02048e6:	74e50513          	addi	a0,a0,1870 # ffffffffc020d030 <default_pmm_manager+0xbb8>
ffffffffc02048ea:	bb5fb0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc02048ee:	00008697          	auipc	a3,0x8
ffffffffc02048f2:	7c268693          	addi	a3,a3,1986 # ffffffffc020d0b0 <default_pmm_manager+0xc38>
ffffffffc02048f6:	00007617          	auipc	a2,0x7
ffffffffc02048fa:	09a60613          	addi	a2,a2,154 # ffffffffc020b990 <commands+0x210>
ffffffffc02048fe:	05500593          	li	a1,85
ffffffffc0204902:	00008517          	auipc	a0,0x8
ffffffffc0204906:	72e50513          	addi	a0,a0,1838 # ffffffffc020d030 <default_pmm_manager+0xbb8>
ffffffffc020490a:	b95fb0ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc020490e <fd_array_open.part.0>:
ffffffffc020490e:	1141                	addi	sp,sp,-16
ffffffffc0204910:	00008697          	auipc	a3,0x8
ffffffffc0204914:	7f068693          	addi	a3,a3,2032 # ffffffffc020d100 <default_pmm_manager+0xc88>
ffffffffc0204918:	00007617          	auipc	a2,0x7
ffffffffc020491c:	07860613          	addi	a2,a2,120 # ffffffffc020b990 <commands+0x210>
ffffffffc0204920:	05f00593          	li	a1,95
ffffffffc0204924:	00008517          	auipc	a0,0x8
ffffffffc0204928:	70c50513          	addi	a0,a0,1804 # ffffffffc020d030 <default_pmm_manager+0xbb8>
ffffffffc020492c:	e406                	sd	ra,8(sp)
ffffffffc020492e:	b71fb0ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc0204932 <fd_array_init>:
ffffffffc0204932:	4781                	li	a5,0
ffffffffc0204934:	04800713          	li	a4,72
ffffffffc0204938:	cd1c                	sw	a5,24(a0)
ffffffffc020493a:	02052823          	sw	zero,48(a0)
ffffffffc020493e:	00052023          	sw	zero,0(a0)
ffffffffc0204942:	2785                	addiw	a5,a5,1
ffffffffc0204944:	03850513          	addi	a0,a0,56
ffffffffc0204948:	fee798e3          	bne	a5,a4,ffffffffc0204938 <fd_array_init+0x6>
ffffffffc020494c:	8082                	ret

ffffffffc020494e <fd_array_close>:
ffffffffc020494e:	4118                	lw	a4,0(a0)
ffffffffc0204950:	1141                	addi	sp,sp,-16
ffffffffc0204952:	e406                	sd	ra,8(sp)
ffffffffc0204954:	e022                	sd	s0,0(sp)
ffffffffc0204956:	4789                	li	a5,2
ffffffffc0204958:	04f71a63          	bne	a4,a5,ffffffffc02049ac <fd_array_close+0x5e>
ffffffffc020495c:	591c                	lw	a5,48(a0)
ffffffffc020495e:	842a                	mv	s0,a0
ffffffffc0204960:	02f05663          	blez	a5,ffffffffc020498c <fd_array_close+0x3e>
ffffffffc0204964:	37fd                	addiw	a5,a5,-1
ffffffffc0204966:	470d                	li	a4,3
ffffffffc0204968:	c118                	sw	a4,0(a0)
ffffffffc020496a:	d91c                	sw	a5,48(a0)
ffffffffc020496c:	0007871b          	sext.w	a4,a5
ffffffffc0204970:	c709                	beqz	a4,ffffffffc020497a <fd_array_close+0x2c>
ffffffffc0204972:	60a2                	ld	ra,8(sp)
ffffffffc0204974:	6402                	ld	s0,0(sp)
ffffffffc0204976:	0141                	addi	sp,sp,16
ffffffffc0204978:	8082                	ret
ffffffffc020497a:	7508                	ld	a0,40(a0)
ffffffffc020497c:	784030ef          	jal	ra,ffffffffc0208100 <vfs_close>
ffffffffc0204980:	60a2                	ld	ra,8(sp)
ffffffffc0204982:	00042023          	sw	zero,0(s0)
ffffffffc0204986:	6402                	ld	s0,0(sp)
ffffffffc0204988:	0141                	addi	sp,sp,16
ffffffffc020498a:	8082                	ret
ffffffffc020498c:	00008697          	auipc	a3,0x8
ffffffffc0204990:	75c68693          	addi	a3,a3,1884 # ffffffffc020d0e8 <default_pmm_manager+0xc70>
ffffffffc0204994:	00007617          	auipc	a2,0x7
ffffffffc0204998:	ffc60613          	addi	a2,a2,-4 # ffffffffc020b990 <commands+0x210>
ffffffffc020499c:	06800593          	li	a1,104
ffffffffc02049a0:	00008517          	auipc	a0,0x8
ffffffffc02049a4:	69050513          	addi	a0,a0,1680 # ffffffffc020d030 <default_pmm_manager+0xbb8>
ffffffffc02049a8:	af7fb0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc02049ac:	00008697          	auipc	a3,0x8
ffffffffc02049b0:	6ac68693          	addi	a3,a3,1708 # ffffffffc020d058 <default_pmm_manager+0xbe0>
ffffffffc02049b4:	00007617          	auipc	a2,0x7
ffffffffc02049b8:	fdc60613          	addi	a2,a2,-36 # ffffffffc020b990 <commands+0x210>
ffffffffc02049bc:	06700593          	li	a1,103
ffffffffc02049c0:	00008517          	auipc	a0,0x8
ffffffffc02049c4:	67050513          	addi	a0,a0,1648 # ffffffffc020d030 <default_pmm_manager+0xbb8>
ffffffffc02049c8:	ad7fb0ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc02049cc <fd_array_dup>:
ffffffffc02049cc:	7179                	addi	sp,sp,-48
ffffffffc02049ce:	e84a                	sd	s2,16(sp)
ffffffffc02049d0:	00052903          	lw	s2,0(a0)
ffffffffc02049d4:	f406                	sd	ra,40(sp)
ffffffffc02049d6:	f022                	sd	s0,32(sp)
ffffffffc02049d8:	ec26                	sd	s1,24(sp)
ffffffffc02049da:	e44e                	sd	s3,8(sp)
ffffffffc02049dc:	4785                	li	a5,1
ffffffffc02049de:	04f91663          	bne	s2,a5,ffffffffc0204a2a <fd_array_dup+0x5e>
ffffffffc02049e2:	0005a983          	lw	s3,0(a1)
ffffffffc02049e6:	4789                	li	a5,2
ffffffffc02049e8:	04f99163          	bne	s3,a5,ffffffffc0204a2a <fd_array_dup+0x5e>
ffffffffc02049ec:	7584                	ld	s1,40(a1)
ffffffffc02049ee:	699c                	ld	a5,16(a1)
ffffffffc02049f0:	7194                	ld	a3,32(a1)
ffffffffc02049f2:	6598                	ld	a4,8(a1)
ffffffffc02049f4:	842a                	mv	s0,a0
ffffffffc02049f6:	e91c                	sd	a5,16(a0)
ffffffffc02049f8:	f114                	sd	a3,32(a0)
ffffffffc02049fa:	e518                	sd	a4,8(a0)
ffffffffc02049fc:	8526                	mv	a0,s1
ffffffffc02049fe:	661020ef          	jal	ra,ffffffffc020785e <inode_ref_inc>
ffffffffc0204a02:	8526                	mv	a0,s1
ffffffffc0204a04:	667020ef          	jal	ra,ffffffffc020786a <inode_open_inc>
ffffffffc0204a08:	401c                	lw	a5,0(s0)
ffffffffc0204a0a:	f404                	sd	s1,40(s0)
ffffffffc0204a0c:	03279f63          	bne	a5,s2,ffffffffc0204a4a <fd_array_dup+0x7e>
ffffffffc0204a10:	cc8d                	beqz	s1,ffffffffc0204a4a <fd_array_dup+0x7e>
ffffffffc0204a12:	581c                	lw	a5,48(s0)
ffffffffc0204a14:	01342023          	sw	s3,0(s0)
ffffffffc0204a18:	70a2                	ld	ra,40(sp)
ffffffffc0204a1a:	2785                	addiw	a5,a5,1
ffffffffc0204a1c:	d81c                	sw	a5,48(s0)
ffffffffc0204a1e:	7402                	ld	s0,32(sp)
ffffffffc0204a20:	64e2                	ld	s1,24(sp)
ffffffffc0204a22:	6942                	ld	s2,16(sp)
ffffffffc0204a24:	69a2                	ld	s3,8(sp)
ffffffffc0204a26:	6145                	addi	sp,sp,48
ffffffffc0204a28:	8082                	ret
ffffffffc0204a2a:	00008697          	auipc	a3,0x8
ffffffffc0204a2e:	70668693          	addi	a3,a3,1798 # ffffffffc020d130 <default_pmm_manager+0xcb8>
ffffffffc0204a32:	00007617          	auipc	a2,0x7
ffffffffc0204a36:	f5e60613          	addi	a2,a2,-162 # ffffffffc020b990 <commands+0x210>
ffffffffc0204a3a:	07300593          	li	a1,115
ffffffffc0204a3e:	00008517          	auipc	a0,0x8
ffffffffc0204a42:	5f250513          	addi	a0,a0,1522 # ffffffffc020d030 <default_pmm_manager+0xbb8>
ffffffffc0204a46:	a59fb0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0204a4a:	ec5ff0ef          	jal	ra,ffffffffc020490e <fd_array_open.part.0>

ffffffffc0204a4e <file_testfd>:
ffffffffc0204a4e:	04700793          	li	a5,71
ffffffffc0204a52:	04a7e263          	bltu	a5,a0,ffffffffc0204a96 <file_testfd+0x48>
ffffffffc0204a56:	00092797          	auipc	a5,0x92
ffffffffc0204a5a:	e6a7b783          	ld	a5,-406(a5) # ffffffffc02968c0 <current>
ffffffffc0204a5e:	1487b783          	ld	a5,328(a5)
ffffffffc0204a62:	cf85                	beqz	a5,ffffffffc0204a9a <file_testfd+0x4c>
ffffffffc0204a64:	4b98                	lw	a4,16(a5)
ffffffffc0204a66:	02e05a63          	blez	a4,ffffffffc0204a9a <file_testfd+0x4c>
ffffffffc0204a6a:	6798                	ld	a4,8(a5)
ffffffffc0204a6c:	00351793          	slli	a5,a0,0x3
ffffffffc0204a70:	8f89                	sub	a5,a5,a0
ffffffffc0204a72:	078e                	slli	a5,a5,0x3
ffffffffc0204a74:	97ba                	add	a5,a5,a4
ffffffffc0204a76:	4394                	lw	a3,0(a5)
ffffffffc0204a78:	4709                	li	a4,2
ffffffffc0204a7a:	00e69e63          	bne	a3,a4,ffffffffc0204a96 <file_testfd+0x48>
ffffffffc0204a7e:	4f98                	lw	a4,24(a5)
ffffffffc0204a80:	00a71b63          	bne	a4,a0,ffffffffc0204a96 <file_testfd+0x48>
ffffffffc0204a84:	c199                	beqz	a1,ffffffffc0204a8a <file_testfd+0x3c>
ffffffffc0204a86:	6788                	ld	a0,8(a5)
ffffffffc0204a88:	c901                	beqz	a0,ffffffffc0204a98 <file_testfd+0x4a>
ffffffffc0204a8a:	4505                	li	a0,1
ffffffffc0204a8c:	c611                	beqz	a2,ffffffffc0204a98 <file_testfd+0x4a>
ffffffffc0204a8e:	6b88                	ld	a0,16(a5)
ffffffffc0204a90:	00a03533          	snez	a0,a0
ffffffffc0204a94:	8082                	ret
ffffffffc0204a96:	4501                	li	a0,0
ffffffffc0204a98:	8082                	ret
ffffffffc0204a9a:	1141                	addi	sp,sp,-16
ffffffffc0204a9c:	e406                	sd	ra,8(sp)
ffffffffc0204a9e:	cd5ff0ef          	jal	ra,ffffffffc0204772 <get_fd_array.part.0>

ffffffffc0204aa2 <file_open>:
ffffffffc0204aa2:	711d                	addi	sp,sp,-96
ffffffffc0204aa4:	ec86                	sd	ra,88(sp)
ffffffffc0204aa6:	e8a2                	sd	s0,80(sp)
ffffffffc0204aa8:	e4a6                	sd	s1,72(sp)
ffffffffc0204aaa:	e0ca                	sd	s2,64(sp)
ffffffffc0204aac:	fc4e                	sd	s3,56(sp)
ffffffffc0204aae:	f852                	sd	s4,48(sp)
ffffffffc0204ab0:	0035f793          	andi	a5,a1,3
ffffffffc0204ab4:	470d                	li	a4,3
ffffffffc0204ab6:	0ce78163          	beq	a5,a4,ffffffffc0204b78 <file_open+0xd6>
ffffffffc0204aba:	078e                	slli	a5,a5,0x3
ffffffffc0204abc:	00009717          	auipc	a4,0x9
ffffffffc0204ac0:	8e470713          	addi	a4,a4,-1820 # ffffffffc020d3a0 <CSWTCH.79>
ffffffffc0204ac4:	892a                	mv	s2,a0
ffffffffc0204ac6:	00009697          	auipc	a3,0x9
ffffffffc0204aca:	8c268693          	addi	a3,a3,-1854 # ffffffffc020d388 <CSWTCH.78>
ffffffffc0204ace:	755d                	lui	a0,0xffff7
ffffffffc0204ad0:	96be                	add	a3,a3,a5
ffffffffc0204ad2:	84ae                	mv	s1,a1
ffffffffc0204ad4:	97ba                	add	a5,a5,a4
ffffffffc0204ad6:	858a                	mv	a1,sp
ffffffffc0204ad8:	ad950513          	addi	a0,a0,-1319 # ffffffffffff6ad9 <end+0x3fd601c9>
ffffffffc0204adc:	0006ba03          	ld	s4,0(a3)
ffffffffc0204ae0:	0007b983          	ld	s3,0(a5)
ffffffffc0204ae4:	cb1ff0ef          	jal	ra,ffffffffc0204794 <fd_array_alloc>
ffffffffc0204ae8:	842a                	mv	s0,a0
ffffffffc0204aea:	c911                	beqz	a0,ffffffffc0204afe <file_open+0x5c>
ffffffffc0204aec:	60e6                	ld	ra,88(sp)
ffffffffc0204aee:	8522                	mv	a0,s0
ffffffffc0204af0:	6446                	ld	s0,80(sp)
ffffffffc0204af2:	64a6                	ld	s1,72(sp)
ffffffffc0204af4:	6906                	ld	s2,64(sp)
ffffffffc0204af6:	79e2                	ld	s3,56(sp)
ffffffffc0204af8:	7a42                	ld	s4,48(sp)
ffffffffc0204afa:	6125                	addi	sp,sp,96
ffffffffc0204afc:	8082                	ret
ffffffffc0204afe:	0030                	addi	a2,sp,8
ffffffffc0204b00:	85a6                	mv	a1,s1
ffffffffc0204b02:	854a                	mv	a0,s2
ffffffffc0204b04:	456030ef          	jal	ra,ffffffffc0207f5a <vfs_open>
ffffffffc0204b08:	842a                	mv	s0,a0
ffffffffc0204b0a:	e13d                	bnez	a0,ffffffffc0204b70 <file_open+0xce>
ffffffffc0204b0c:	6782                	ld	a5,0(sp)
ffffffffc0204b0e:	0204f493          	andi	s1,s1,32
ffffffffc0204b12:	6422                	ld	s0,8(sp)
ffffffffc0204b14:	0207b023          	sd	zero,32(a5)
ffffffffc0204b18:	c885                	beqz	s1,ffffffffc0204b48 <file_open+0xa6>
ffffffffc0204b1a:	c03d                	beqz	s0,ffffffffc0204b80 <file_open+0xde>
ffffffffc0204b1c:	783c                	ld	a5,112(s0)
ffffffffc0204b1e:	c3ad                	beqz	a5,ffffffffc0204b80 <file_open+0xde>
ffffffffc0204b20:	779c                	ld	a5,40(a5)
ffffffffc0204b22:	cfb9                	beqz	a5,ffffffffc0204b80 <file_open+0xde>
ffffffffc0204b24:	8522                	mv	a0,s0
ffffffffc0204b26:	00008597          	auipc	a1,0x8
ffffffffc0204b2a:	69258593          	addi	a1,a1,1682 # ffffffffc020d1b8 <default_pmm_manager+0xd40>
ffffffffc0204b2e:	549020ef          	jal	ra,ffffffffc0207876 <inode_check>
ffffffffc0204b32:	783c                	ld	a5,112(s0)
ffffffffc0204b34:	6522                	ld	a0,8(sp)
ffffffffc0204b36:	080c                	addi	a1,sp,16
ffffffffc0204b38:	779c                	ld	a5,40(a5)
ffffffffc0204b3a:	9782                	jalr	a5
ffffffffc0204b3c:	842a                	mv	s0,a0
ffffffffc0204b3e:	e515                	bnez	a0,ffffffffc0204b6a <file_open+0xc8>
ffffffffc0204b40:	6782                	ld	a5,0(sp)
ffffffffc0204b42:	7722                	ld	a4,40(sp)
ffffffffc0204b44:	6422                	ld	s0,8(sp)
ffffffffc0204b46:	f398                	sd	a4,32(a5)
ffffffffc0204b48:	4394                	lw	a3,0(a5)
ffffffffc0204b4a:	f780                	sd	s0,40(a5)
ffffffffc0204b4c:	0147b423          	sd	s4,8(a5)
ffffffffc0204b50:	0137b823          	sd	s3,16(a5)
ffffffffc0204b54:	4705                	li	a4,1
ffffffffc0204b56:	02e69363          	bne	a3,a4,ffffffffc0204b7c <file_open+0xda>
ffffffffc0204b5a:	c00d                	beqz	s0,ffffffffc0204b7c <file_open+0xda>
ffffffffc0204b5c:	5b98                	lw	a4,48(a5)
ffffffffc0204b5e:	4689                	li	a3,2
ffffffffc0204b60:	4f80                	lw	s0,24(a5)
ffffffffc0204b62:	2705                	addiw	a4,a4,1
ffffffffc0204b64:	c394                	sw	a3,0(a5)
ffffffffc0204b66:	db98                	sw	a4,48(a5)
ffffffffc0204b68:	b751                	j	ffffffffc0204aec <file_open+0x4a>
ffffffffc0204b6a:	6522                	ld	a0,8(sp)
ffffffffc0204b6c:	594030ef          	jal	ra,ffffffffc0208100 <vfs_close>
ffffffffc0204b70:	6502                	ld	a0,0(sp)
ffffffffc0204b72:	cb7ff0ef          	jal	ra,ffffffffc0204828 <fd_array_free>
ffffffffc0204b76:	bf9d                	j	ffffffffc0204aec <file_open+0x4a>
ffffffffc0204b78:	5475                	li	s0,-3
ffffffffc0204b7a:	bf8d                	j	ffffffffc0204aec <file_open+0x4a>
ffffffffc0204b7c:	d93ff0ef          	jal	ra,ffffffffc020490e <fd_array_open.part.0>
ffffffffc0204b80:	00008697          	auipc	a3,0x8
ffffffffc0204b84:	5e868693          	addi	a3,a3,1512 # ffffffffc020d168 <default_pmm_manager+0xcf0>
ffffffffc0204b88:	00007617          	auipc	a2,0x7
ffffffffc0204b8c:	e0860613          	addi	a2,a2,-504 # ffffffffc020b990 <commands+0x210>
ffffffffc0204b90:	0b500593          	li	a1,181
ffffffffc0204b94:	00008517          	auipc	a0,0x8
ffffffffc0204b98:	49c50513          	addi	a0,a0,1180 # ffffffffc020d030 <default_pmm_manager+0xbb8>
ffffffffc0204b9c:	903fb0ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc0204ba0 <file_close>:
ffffffffc0204ba0:	04700713          	li	a4,71
ffffffffc0204ba4:	04a76563          	bltu	a4,a0,ffffffffc0204bee <file_close+0x4e>
ffffffffc0204ba8:	00092717          	auipc	a4,0x92
ffffffffc0204bac:	d1873703          	ld	a4,-744(a4) # ffffffffc02968c0 <current>
ffffffffc0204bb0:	14873703          	ld	a4,328(a4)
ffffffffc0204bb4:	1141                	addi	sp,sp,-16
ffffffffc0204bb6:	e406                	sd	ra,8(sp)
ffffffffc0204bb8:	cf0d                	beqz	a4,ffffffffc0204bf2 <file_close+0x52>
ffffffffc0204bba:	4b14                	lw	a3,16(a4)
ffffffffc0204bbc:	02d05b63          	blez	a3,ffffffffc0204bf2 <file_close+0x52>
ffffffffc0204bc0:	6718                	ld	a4,8(a4)
ffffffffc0204bc2:	87aa                	mv	a5,a0
ffffffffc0204bc4:	050e                	slli	a0,a0,0x3
ffffffffc0204bc6:	8d1d                	sub	a0,a0,a5
ffffffffc0204bc8:	050e                	slli	a0,a0,0x3
ffffffffc0204bca:	953a                	add	a0,a0,a4
ffffffffc0204bcc:	4114                	lw	a3,0(a0)
ffffffffc0204bce:	4709                	li	a4,2
ffffffffc0204bd0:	00e69b63          	bne	a3,a4,ffffffffc0204be6 <file_close+0x46>
ffffffffc0204bd4:	4d18                	lw	a4,24(a0)
ffffffffc0204bd6:	00f71863          	bne	a4,a5,ffffffffc0204be6 <file_close+0x46>
ffffffffc0204bda:	d75ff0ef          	jal	ra,ffffffffc020494e <fd_array_close>
ffffffffc0204bde:	60a2                	ld	ra,8(sp)
ffffffffc0204be0:	4501                	li	a0,0
ffffffffc0204be2:	0141                	addi	sp,sp,16
ffffffffc0204be4:	8082                	ret
ffffffffc0204be6:	60a2                	ld	ra,8(sp)
ffffffffc0204be8:	5575                	li	a0,-3
ffffffffc0204bea:	0141                	addi	sp,sp,16
ffffffffc0204bec:	8082                	ret
ffffffffc0204bee:	5575                	li	a0,-3
ffffffffc0204bf0:	8082                	ret
ffffffffc0204bf2:	b81ff0ef          	jal	ra,ffffffffc0204772 <get_fd_array.part.0>

ffffffffc0204bf6 <file_read>:
ffffffffc0204bf6:	715d                	addi	sp,sp,-80
ffffffffc0204bf8:	e486                	sd	ra,72(sp)
ffffffffc0204bfa:	e0a2                	sd	s0,64(sp)
ffffffffc0204bfc:	fc26                	sd	s1,56(sp)
ffffffffc0204bfe:	f84a                	sd	s2,48(sp)
ffffffffc0204c00:	f44e                	sd	s3,40(sp)
ffffffffc0204c02:	f052                	sd	s4,32(sp)
ffffffffc0204c04:	0006b023          	sd	zero,0(a3)
ffffffffc0204c08:	04700793          	li	a5,71
ffffffffc0204c0c:	0aa7e463          	bltu	a5,a0,ffffffffc0204cb4 <file_read+0xbe>
ffffffffc0204c10:	00092797          	auipc	a5,0x92
ffffffffc0204c14:	cb07b783          	ld	a5,-848(a5) # ffffffffc02968c0 <current>
ffffffffc0204c18:	1487b783          	ld	a5,328(a5)
ffffffffc0204c1c:	cfd1                	beqz	a5,ffffffffc0204cb8 <file_read+0xc2>
ffffffffc0204c1e:	4b98                	lw	a4,16(a5)
ffffffffc0204c20:	08e05c63          	blez	a4,ffffffffc0204cb8 <file_read+0xc2>
ffffffffc0204c24:	6780                	ld	s0,8(a5)
ffffffffc0204c26:	00351793          	slli	a5,a0,0x3
ffffffffc0204c2a:	8f89                	sub	a5,a5,a0
ffffffffc0204c2c:	078e                	slli	a5,a5,0x3
ffffffffc0204c2e:	943e                	add	s0,s0,a5
ffffffffc0204c30:	00042983          	lw	s3,0(s0)
ffffffffc0204c34:	4789                	li	a5,2
ffffffffc0204c36:	06f99f63          	bne	s3,a5,ffffffffc0204cb4 <file_read+0xbe>
ffffffffc0204c3a:	4c1c                	lw	a5,24(s0)
ffffffffc0204c3c:	06a79c63          	bne	a5,a0,ffffffffc0204cb4 <file_read+0xbe>
ffffffffc0204c40:	641c                	ld	a5,8(s0)
ffffffffc0204c42:	cbad                	beqz	a5,ffffffffc0204cb4 <file_read+0xbe>
ffffffffc0204c44:	581c                	lw	a5,48(s0)
ffffffffc0204c46:	8a36                	mv	s4,a3
ffffffffc0204c48:	7014                	ld	a3,32(s0)
ffffffffc0204c4a:	2785                	addiw	a5,a5,1
ffffffffc0204c4c:	850a                	mv	a0,sp
ffffffffc0204c4e:	d81c                	sw	a5,48(s0)
ffffffffc0204c50:	792000ef          	jal	ra,ffffffffc02053e2 <iobuf_init>
ffffffffc0204c54:	02843903          	ld	s2,40(s0)
ffffffffc0204c58:	84aa                	mv	s1,a0
ffffffffc0204c5a:	06090163          	beqz	s2,ffffffffc0204cbc <file_read+0xc6>
ffffffffc0204c5e:	07093783          	ld	a5,112(s2)
ffffffffc0204c62:	cfa9                	beqz	a5,ffffffffc0204cbc <file_read+0xc6>
ffffffffc0204c64:	6f9c                	ld	a5,24(a5)
ffffffffc0204c66:	cbb9                	beqz	a5,ffffffffc0204cbc <file_read+0xc6>
ffffffffc0204c68:	00008597          	auipc	a1,0x8
ffffffffc0204c6c:	5a858593          	addi	a1,a1,1448 # ffffffffc020d210 <default_pmm_manager+0xd98>
ffffffffc0204c70:	854a                	mv	a0,s2
ffffffffc0204c72:	405020ef          	jal	ra,ffffffffc0207876 <inode_check>
ffffffffc0204c76:	07093783          	ld	a5,112(s2)
ffffffffc0204c7a:	7408                	ld	a0,40(s0)
ffffffffc0204c7c:	85a6                	mv	a1,s1
ffffffffc0204c7e:	6f9c                	ld	a5,24(a5)
ffffffffc0204c80:	9782                	jalr	a5
ffffffffc0204c82:	689c                	ld	a5,16(s1)
ffffffffc0204c84:	6c94                	ld	a3,24(s1)
ffffffffc0204c86:	4018                	lw	a4,0(s0)
ffffffffc0204c88:	84aa                	mv	s1,a0
ffffffffc0204c8a:	8f95                	sub	a5,a5,a3
ffffffffc0204c8c:	03370063          	beq	a4,s3,ffffffffc0204cac <file_read+0xb6>
ffffffffc0204c90:	00fa3023          	sd	a5,0(s4) # 1000 <_binary_bin_swap_img_size-0x6d00>
ffffffffc0204c94:	8522                	mv	a0,s0
ffffffffc0204c96:	c0fff0ef          	jal	ra,ffffffffc02048a4 <fd_array_release>
ffffffffc0204c9a:	60a6                	ld	ra,72(sp)
ffffffffc0204c9c:	6406                	ld	s0,64(sp)
ffffffffc0204c9e:	7942                	ld	s2,48(sp)
ffffffffc0204ca0:	79a2                	ld	s3,40(sp)
ffffffffc0204ca2:	7a02                	ld	s4,32(sp)
ffffffffc0204ca4:	8526                	mv	a0,s1
ffffffffc0204ca6:	74e2                	ld	s1,56(sp)
ffffffffc0204ca8:	6161                	addi	sp,sp,80
ffffffffc0204caa:	8082                	ret
ffffffffc0204cac:	7018                	ld	a4,32(s0)
ffffffffc0204cae:	973e                	add	a4,a4,a5
ffffffffc0204cb0:	f018                	sd	a4,32(s0)
ffffffffc0204cb2:	bff9                	j	ffffffffc0204c90 <file_read+0x9a>
ffffffffc0204cb4:	54f5                	li	s1,-3
ffffffffc0204cb6:	b7d5                	j	ffffffffc0204c9a <file_read+0xa4>
ffffffffc0204cb8:	abbff0ef          	jal	ra,ffffffffc0204772 <get_fd_array.part.0>
ffffffffc0204cbc:	00008697          	auipc	a3,0x8
ffffffffc0204cc0:	50468693          	addi	a3,a3,1284 # ffffffffc020d1c0 <default_pmm_manager+0xd48>
ffffffffc0204cc4:	00007617          	auipc	a2,0x7
ffffffffc0204cc8:	ccc60613          	addi	a2,a2,-820 # ffffffffc020b990 <commands+0x210>
ffffffffc0204ccc:	0de00593          	li	a1,222
ffffffffc0204cd0:	00008517          	auipc	a0,0x8
ffffffffc0204cd4:	36050513          	addi	a0,a0,864 # ffffffffc020d030 <default_pmm_manager+0xbb8>
ffffffffc0204cd8:	fc6fb0ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc0204cdc <file_write>:
ffffffffc0204cdc:	715d                	addi	sp,sp,-80
ffffffffc0204cde:	e486                	sd	ra,72(sp)
ffffffffc0204ce0:	e0a2                	sd	s0,64(sp)
ffffffffc0204ce2:	fc26                	sd	s1,56(sp)
ffffffffc0204ce4:	f84a                	sd	s2,48(sp)
ffffffffc0204ce6:	f44e                	sd	s3,40(sp)
ffffffffc0204ce8:	f052                	sd	s4,32(sp)
ffffffffc0204cea:	0006b023          	sd	zero,0(a3)
ffffffffc0204cee:	04700793          	li	a5,71
ffffffffc0204cf2:	0aa7e463          	bltu	a5,a0,ffffffffc0204d9a <file_write+0xbe>
ffffffffc0204cf6:	00092797          	auipc	a5,0x92
ffffffffc0204cfa:	bca7b783          	ld	a5,-1078(a5) # ffffffffc02968c0 <current>
ffffffffc0204cfe:	1487b783          	ld	a5,328(a5)
ffffffffc0204d02:	cfd1                	beqz	a5,ffffffffc0204d9e <file_write+0xc2>
ffffffffc0204d04:	4b98                	lw	a4,16(a5)
ffffffffc0204d06:	08e05c63          	blez	a4,ffffffffc0204d9e <file_write+0xc2>
ffffffffc0204d0a:	6780                	ld	s0,8(a5)
ffffffffc0204d0c:	00351793          	slli	a5,a0,0x3
ffffffffc0204d10:	8f89                	sub	a5,a5,a0
ffffffffc0204d12:	078e                	slli	a5,a5,0x3
ffffffffc0204d14:	943e                	add	s0,s0,a5
ffffffffc0204d16:	00042983          	lw	s3,0(s0)
ffffffffc0204d1a:	4789                	li	a5,2
ffffffffc0204d1c:	06f99f63          	bne	s3,a5,ffffffffc0204d9a <file_write+0xbe>
ffffffffc0204d20:	4c1c                	lw	a5,24(s0)
ffffffffc0204d22:	06a79c63          	bne	a5,a0,ffffffffc0204d9a <file_write+0xbe>
ffffffffc0204d26:	681c                	ld	a5,16(s0)
ffffffffc0204d28:	cbad                	beqz	a5,ffffffffc0204d9a <file_write+0xbe>
ffffffffc0204d2a:	581c                	lw	a5,48(s0)
ffffffffc0204d2c:	8a36                	mv	s4,a3
ffffffffc0204d2e:	7014                	ld	a3,32(s0)
ffffffffc0204d30:	2785                	addiw	a5,a5,1
ffffffffc0204d32:	850a                	mv	a0,sp
ffffffffc0204d34:	d81c                	sw	a5,48(s0)
ffffffffc0204d36:	6ac000ef          	jal	ra,ffffffffc02053e2 <iobuf_init>
ffffffffc0204d3a:	02843903          	ld	s2,40(s0)
ffffffffc0204d3e:	84aa                	mv	s1,a0
ffffffffc0204d40:	06090163          	beqz	s2,ffffffffc0204da2 <file_write+0xc6>
ffffffffc0204d44:	07093783          	ld	a5,112(s2)
ffffffffc0204d48:	cfa9                	beqz	a5,ffffffffc0204da2 <file_write+0xc6>
ffffffffc0204d4a:	739c                	ld	a5,32(a5)
ffffffffc0204d4c:	cbb9                	beqz	a5,ffffffffc0204da2 <file_write+0xc6>
ffffffffc0204d4e:	00008597          	auipc	a1,0x8
ffffffffc0204d52:	51a58593          	addi	a1,a1,1306 # ffffffffc020d268 <default_pmm_manager+0xdf0>
ffffffffc0204d56:	854a                	mv	a0,s2
ffffffffc0204d58:	31f020ef          	jal	ra,ffffffffc0207876 <inode_check>
ffffffffc0204d5c:	07093783          	ld	a5,112(s2)
ffffffffc0204d60:	7408                	ld	a0,40(s0)
ffffffffc0204d62:	85a6                	mv	a1,s1
ffffffffc0204d64:	739c                	ld	a5,32(a5)
ffffffffc0204d66:	9782                	jalr	a5
ffffffffc0204d68:	689c                	ld	a5,16(s1)
ffffffffc0204d6a:	6c94                	ld	a3,24(s1)
ffffffffc0204d6c:	4018                	lw	a4,0(s0)
ffffffffc0204d6e:	84aa                	mv	s1,a0
ffffffffc0204d70:	8f95                	sub	a5,a5,a3
ffffffffc0204d72:	03370063          	beq	a4,s3,ffffffffc0204d92 <file_write+0xb6>
ffffffffc0204d76:	00fa3023          	sd	a5,0(s4)
ffffffffc0204d7a:	8522                	mv	a0,s0
ffffffffc0204d7c:	b29ff0ef          	jal	ra,ffffffffc02048a4 <fd_array_release>
ffffffffc0204d80:	60a6                	ld	ra,72(sp)
ffffffffc0204d82:	6406                	ld	s0,64(sp)
ffffffffc0204d84:	7942                	ld	s2,48(sp)
ffffffffc0204d86:	79a2                	ld	s3,40(sp)
ffffffffc0204d88:	7a02                	ld	s4,32(sp)
ffffffffc0204d8a:	8526                	mv	a0,s1
ffffffffc0204d8c:	74e2                	ld	s1,56(sp)
ffffffffc0204d8e:	6161                	addi	sp,sp,80
ffffffffc0204d90:	8082                	ret
ffffffffc0204d92:	7018                	ld	a4,32(s0)
ffffffffc0204d94:	973e                	add	a4,a4,a5
ffffffffc0204d96:	f018                	sd	a4,32(s0)
ffffffffc0204d98:	bff9                	j	ffffffffc0204d76 <file_write+0x9a>
ffffffffc0204d9a:	54f5                	li	s1,-3
ffffffffc0204d9c:	b7d5                	j	ffffffffc0204d80 <file_write+0xa4>
ffffffffc0204d9e:	9d5ff0ef          	jal	ra,ffffffffc0204772 <get_fd_array.part.0>
ffffffffc0204da2:	00008697          	auipc	a3,0x8
ffffffffc0204da6:	47668693          	addi	a3,a3,1142 # ffffffffc020d218 <default_pmm_manager+0xda0>
ffffffffc0204daa:	00007617          	auipc	a2,0x7
ffffffffc0204dae:	be660613          	addi	a2,a2,-1050 # ffffffffc020b990 <commands+0x210>
ffffffffc0204db2:	0f800593          	li	a1,248
ffffffffc0204db6:	00008517          	auipc	a0,0x8
ffffffffc0204dba:	27a50513          	addi	a0,a0,634 # ffffffffc020d030 <default_pmm_manager+0xbb8>
ffffffffc0204dbe:	ee0fb0ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc0204dc2 <file_seek>:
ffffffffc0204dc2:	7139                	addi	sp,sp,-64
ffffffffc0204dc4:	fc06                	sd	ra,56(sp)
ffffffffc0204dc6:	f822                	sd	s0,48(sp)
ffffffffc0204dc8:	f426                	sd	s1,40(sp)
ffffffffc0204dca:	f04a                	sd	s2,32(sp)
ffffffffc0204dcc:	04700793          	li	a5,71
ffffffffc0204dd0:	08a7e863          	bltu	a5,a0,ffffffffc0204e60 <file_seek+0x9e>
ffffffffc0204dd4:	00092797          	auipc	a5,0x92
ffffffffc0204dd8:	aec7b783          	ld	a5,-1300(a5) # ffffffffc02968c0 <current>
ffffffffc0204ddc:	1487b783          	ld	a5,328(a5)
ffffffffc0204de0:	cfdd                	beqz	a5,ffffffffc0204e9e <file_seek+0xdc>
ffffffffc0204de2:	4b98                	lw	a4,16(a5)
ffffffffc0204de4:	0ae05d63          	blez	a4,ffffffffc0204e9e <file_seek+0xdc>
ffffffffc0204de8:	6780                	ld	s0,8(a5)
ffffffffc0204dea:	00351793          	slli	a5,a0,0x3
ffffffffc0204dee:	8f89                	sub	a5,a5,a0
ffffffffc0204df0:	078e                	slli	a5,a5,0x3
ffffffffc0204df2:	943e                	add	s0,s0,a5
ffffffffc0204df4:	4018                	lw	a4,0(s0)
ffffffffc0204df6:	4789                	li	a5,2
ffffffffc0204df8:	06f71463          	bne	a4,a5,ffffffffc0204e60 <file_seek+0x9e>
ffffffffc0204dfc:	4c1c                	lw	a5,24(s0)
ffffffffc0204dfe:	06a79163          	bne	a5,a0,ffffffffc0204e60 <file_seek+0x9e>
ffffffffc0204e02:	581c                	lw	a5,48(s0)
ffffffffc0204e04:	4685                	li	a3,1
ffffffffc0204e06:	892e                	mv	s2,a1
ffffffffc0204e08:	2785                	addiw	a5,a5,1
ffffffffc0204e0a:	d81c                	sw	a5,48(s0)
ffffffffc0204e0c:	02d60063          	beq	a2,a3,ffffffffc0204e2c <file_seek+0x6a>
ffffffffc0204e10:	06e60063          	beq	a2,a4,ffffffffc0204e70 <file_seek+0xae>
ffffffffc0204e14:	54f5                	li	s1,-3
ffffffffc0204e16:	ce11                	beqz	a2,ffffffffc0204e32 <file_seek+0x70>
ffffffffc0204e18:	8522                	mv	a0,s0
ffffffffc0204e1a:	a8bff0ef          	jal	ra,ffffffffc02048a4 <fd_array_release>
ffffffffc0204e1e:	70e2                	ld	ra,56(sp)
ffffffffc0204e20:	7442                	ld	s0,48(sp)
ffffffffc0204e22:	7902                	ld	s2,32(sp)
ffffffffc0204e24:	8526                	mv	a0,s1
ffffffffc0204e26:	74a2                	ld	s1,40(sp)
ffffffffc0204e28:	6121                	addi	sp,sp,64
ffffffffc0204e2a:	8082                	ret
ffffffffc0204e2c:	701c                	ld	a5,32(s0)
ffffffffc0204e2e:	00f58933          	add	s2,a1,a5
ffffffffc0204e32:	7404                	ld	s1,40(s0)
ffffffffc0204e34:	c4bd                	beqz	s1,ffffffffc0204ea2 <file_seek+0xe0>
ffffffffc0204e36:	78bc                	ld	a5,112(s1)
ffffffffc0204e38:	c7ad                	beqz	a5,ffffffffc0204ea2 <file_seek+0xe0>
ffffffffc0204e3a:	6fbc                	ld	a5,88(a5)
ffffffffc0204e3c:	c3bd                	beqz	a5,ffffffffc0204ea2 <file_seek+0xe0>
ffffffffc0204e3e:	8526                	mv	a0,s1
ffffffffc0204e40:	00008597          	auipc	a1,0x8
ffffffffc0204e44:	48058593          	addi	a1,a1,1152 # ffffffffc020d2c0 <default_pmm_manager+0xe48>
ffffffffc0204e48:	22f020ef          	jal	ra,ffffffffc0207876 <inode_check>
ffffffffc0204e4c:	78bc                	ld	a5,112(s1)
ffffffffc0204e4e:	7408                	ld	a0,40(s0)
ffffffffc0204e50:	85ca                	mv	a1,s2
ffffffffc0204e52:	6fbc                	ld	a5,88(a5)
ffffffffc0204e54:	9782                	jalr	a5
ffffffffc0204e56:	84aa                	mv	s1,a0
ffffffffc0204e58:	f161                	bnez	a0,ffffffffc0204e18 <file_seek+0x56>
ffffffffc0204e5a:	03243023          	sd	s2,32(s0)
ffffffffc0204e5e:	bf6d                	j	ffffffffc0204e18 <file_seek+0x56>
ffffffffc0204e60:	70e2                	ld	ra,56(sp)
ffffffffc0204e62:	7442                	ld	s0,48(sp)
ffffffffc0204e64:	54f5                	li	s1,-3
ffffffffc0204e66:	7902                	ld	s2,32(sp)
ffffffffc0204e68:	8526                	mv	a0,s1
ffffffffc0204e6a:	74a2                	ld	s1,40(sp)
ffffffffc0204e6c:	6121                	addi	sp,sp,64
ffffffffc0204e6e:	8082                	ret
ffffffffc0204e70:	7404                	ld	s1,40(s0)
ffffffffc0204e72:	c8a1                	beqz	s1,ffffffffc0204ec2 <file_seek+0x100>
ffffffffc0204e74:	78bc                	ld	a5,112(s1)
ffffffffc0204e76:	c7b1                	beqz	a5,ffffffffc0204ec2 <file_seek+0x100>
ffffffffc0204e78:	779c                	ld	a5,40(a5)
ffffffffc0204e7a:	c7a1                	beqz	a5,ffffffffc0204ec2 <file_seek+0x100>
ffffffffc0204e7c:	8526                	mv	a0,s1
ffffffffc0204e7e:	00008597          	auipc	a1,0x8
ffffffffc0204e82:	33a58593          	addi	a1,a1,826 # ffffffffc020d1b8 <default_pmm_manager+0xd40>
ffffffffc0204e86:	1f1020ef          	jal	ra,ffffffffc0207876 <inode_check>
ffffffffc0204e8a:	78bc                	ld	a5,112(s1)
ffffffffc0204e8c:	7408                	ld	a0,40(s0)
ffffffffc0204e8e:	858a                	mv	a1,sp
ffffffffc0204e90:	779c                	ld	a5,40(a5)
ffffffffc0204e92:	9782                	jalr	a5
ffffffffc0204e94:	84aa                	mv	s1,a0
ffffffffc0204e96:	f149                	bnez	a0,ffffffffc0204e18 <file_seek+0x56>
ffffffffc0204e98:	67e2                	ld	a5,24(sp)
ffffffffc0204e9a:	993e                	add	s2,s2,a5
ffffffffc0204e9c:	bf59                	j	ffffffffc0204e32 <file_seek+0x70>
ffffffffc0204e9e:	8d5ff0ef          	jal	ra,ffffffffc0204772 <get_fd_array.part.0>
ffffffffc0204ea2:	00008697          	auipc	a3,0x8
ffffffffc0204ea6:	3ce68693          	addi	a3,a3,974 # ffffffffc020d270 <default_pmm_manager+0xdf8>
ffffffffc0204eaa:	00007617          	auipc	a2,0x7
ffffffffc0204eae:	ae660613          	addi	a2,a2,-1306 # ffffffffc020b990 <commands+0x210>
ffffffffc0204eb2:	11a00593          	li	a1,282
ffffffffc0204eb6:	00008517          	auipc	a0,0x8
ffffffffc0204eba:	17a50513          	addi	a0,a0,378 # ffffffffc020d030 <default_pmm_manager+0xbb8>
ffffffffc0204ebe:	de0fb0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0204ec2:	00008697          	auipc	a3,0x8
ffffffffc0204ec6:	2a668693          	addi	a3,a3,678 # ffffffffc020d168 <default_pmm_manager+0xcf0>
ffffffffc0204eca:	00007617          	auipc	a2,0x7
ffffffffc0204ece:	ac660613          	addi	a2,a2,-1338 # ffffffffc020b990 <commands+0x210>
ffffffffc0204ed2:	11200593          	li	a1,274
ffffffffc0204ed6:	00008517          	auipc	a0,0x8
ffffffffc0204eda:	15a50513          	addi	a0,a0,346 # ffffffffc020d030 <default_pmm_manager+0xbb8>
ffffffffc0204ede:	dc0fb0ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc0204ee2 <file_fstat>:
ffffffffc0204ee2:	1101                	addi	sp,sp,-32
ffffffffc0204ee4:	ec06                	sd	ra,24(sp)
ffffffffc0204ee6:	e822                	sd	s0,16(sp)
ffffffffc0204ee8:	e426                	sd	s1,8(sp)
ffffffffc0204eea:	e04a                	sd	s2,0(sp)
ffffffffc0204eec:	04700793          	li	a5,71
ffffffffc0204ef0:	06a7ef63          	bltu	a5,a0,ffffffffc0204f6e <file_fstat+0x8c>
ffffffffc0204ef4:	00092797          	auipc	a5,0x92
ffffffffc0204ef8:	9cc7b783          	ld	a5,-1588(a5) # ffffffffc02968c0 <current>
ffffffffc0204efc:	1487b783          	ld	a5,328(a5)
ffffffffc0204f00:	cfd9                	beqz	a5,ffffffffc0204f9e <file_fstat+0xbc>
ffffffffc0204f02:	4b98                	lw	a4,16(a5)
ffffffffc0204f04:	08e05d63          	blez	a4,ffffffffc0204f9e <file_fstat+0xbc>
ffffffffc0204f08:	6780                	ld	s0,8(a5)
ffffffffc0204f0a:	00351793          	slli	a5,a0,0x3
ffffffffc0204f0e:	8f89                	sub	a5,a5,a0
ffffffffc0204f10:	078e                	slli	a5,a5,0x3
ffffffffc0204f12:	943e                	add	s0,s0,a5
ffffffffc0204f14:	4018                	lw	a4,0(s0)
ffffffffc0204f16:	4789                	li	a5,2
ffffffffc0204f18:	04f71b63          	bne	a4,a5,ffffffffc0204f6e <file_fstat+0x8c>
ffffffffc0204f1c:	4c1c                	lw	a5,24(s0)
ffffffffc0204f1e:	04a79863          	bne	a5,a0,ffffffffc0204f6e <file_fstat+0x8c>
ffffffffc0204f22:	581c                	lw	a5,48(s0)
ffffffffc0204f24:	02843903          	ld	s2,40(s0)
ffffffffc0204f28:	2785                	addiw	a5,a5,1
ffffffffc0204f2a:	d81c                	sw	a5,48(s0)
ffffffffc0204f2c:	04090963          	beqz	s2,ffffffffc0204f7e <file_fstat+0x9c>
ffffffffc0204f30:	07093783          	ld	a5,112(s2)
ffffffffc0204f34:	c7a9                	beqz	a5,ffffffffc0204f7e <file_fstat+0x9c>
ffffffffc0204f36:	779c                	ld	a5,40(a5)
ffffffffc0204f38:	c3b9                	beqz	a5,ffffffffc0204f7e <file_fstat+0x9c>
ffffffffc0204f3a:	84ae                	mv	s1,a1
ffffffffc0204f3c:	854a                	mv	a0,s2
ffffffffc0204f3e:	00008597          	auipc	a1,0x8
ffffffffc0204f42:	27a58593          	addi	a1,a1,634 # ffffffffc020d1b8 <default_pmm_manager+0xd40>
ffffffffc0204f46:	131020ef          	jal	ra,ffffffffc0207876 <inode_check>
ffffffffc0204f4a:	07093783          	ld	a5,112(s2)
ffffffffc0204f4e:	7408                	ld	a0,40(s0)
ffffffffc0204f50:	85a6                	mv	a1,s1
ffffffffc0204f52:	779c                	ld	a5,40(a5)
ffffffffc0204f54:	9782                	jalr	a5
ffffffffc0204f56:	87aa                	mv	a5,a0
ffffffffc0204f58:	8522                	mv	a0,s0
ffffffffc0204f5a:	843e                	mv	s0,a5
ffffffffc0204f5c:	949ff0ef          	jal	ra,ffffffffc02048a4 <fd_array_release>
ffffffffc0204f60:	60e2                	ld	ra,24(sp)
ffffffffc0204f62:	8522                	mv	a0,s0
ffffffffc0204f64:	6442                	ld	s0,16(sp)
ffffffffc0204f66:	64a2                	ld	s1,8(sp)
ffffffffc0204f68:	6902                	ld	s2,0(sp)
ffffffffc0204f6a:	6105                	addi	sp,sp,32
ffffffffc0204f6c:	8082                	ret
ffffffffc0204f6e:	5475                	li	s0,-3
ffffffffc0204f70:	60e2                	ld	ra,24(sp)
ffffffffc0204f72:	8522                	mv	a0,s0
ffffffffc0204f74:	6442                	ld	s0,16(sp)
ffffffffc0204f76:	64a2                	ld	s1,8(sp)
ffffffffc0204f78:	6902                	ld	s2,0(sp)
ffffffffc0204f7a:	6105                	addi	sp,sp,32
ffffffffc0204f7c:	8082                	ret
ffffffffc0204f7e:	00008697          	auipc	a3,0x8
ffffffffc0204f82:	1ea68693          	addi	a3,a3,490 # ffffffffc020d168 <default_pmm_manager+0xcf0>
ffffffffc0204f86:	00007617          	auipc	a2,0x7
ffffffffc0204f8a:	a0a60613          	addi	a2,a2,-1526 # ffffffffc020b990 <commands+0x210>
ffffffffc0204f8e:	12c00593          	li	a1,300
ffffffffc0204f92:	00008517          	auipc	a0,0x8
ffffffffc0204f96:	09e50513          	addi	a0,a0,158 # ffffffffc020d030 <default_pmm_manager+0xbb8>
ffffffffc0204f9a:	d04fb0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0204f9e:	fd4ff0ef          	jal	ra,ffffffffc0204772 <get_fd_array.part.0>

ffffffffc0204fa2 <file_fsync>:
ffffffffc0204fa2:	1101                	addi	sp,sp,-32
ffffffffc0204fa4:	ec06                	sd	ra,24(sp)
ffffffffc0204fa6:	e822                	sd	s0,16(sp)
ffffffffc0204fa8:	e426                	sd	s1,8(sp)
ffffffffc0204faa:	04700793          	li	a5,71
ffffffffc0204fae:	06a7e863          	bltu	a5,a0,ffffffffc020501e <file_fsync+0x7c>
ffffffffc0204fb2:	00092797          	auipc	a5,0x92
ffffffffc0204fb6:	90e7b783          	ld	a5,-1778(a5) # ffffffffc02968c0 <current>
ffffffffc0204fba:	1487b783          	ld	a5,328(a5)
ffffffffc0204fbe:	c7d9                	beqz	a5,ffffffffc020504c <file_fsync+0xaa>
ffffffffc0204fc0:	4b98                	lw	a4,16(a5)
ffffffffc0204fc2:	08e05563          	blez	a4,ffffffffc020504c <file_fsync+0xaa>
ffffffffc0204fc6:	6780                	ld	s0,8(a5)
ffffffffc0204fc8:	00351793          	slli	a5,a0,0x3
ffffffffc0204fcc:	8f89                	sub	a5,a5,a0
ffffffffc0204fce:	078e                	slli	a5,a5,0x3
ffffffffc0204fd0:	943e                	add	s0,s0,a5
ffffffffc0204fd2:	4018                	lw	a4,0(s0)
ffffffffc0204fd4:	4789                	li	a5,2
ffffffffc0204fd6:	04f71463          	bne	a4,a5,ffffffffc020501e <file_fsync+0x7c>
ffffffffc0204fda:	4c1c                	lw	a5,24(s0)
ffffffffc0204fdc:	04a79163          	bne	a5,a0,ffffffffc020501e <file_fsync+0x7c>
ffffffffc0204fe0:	581c                	lw	a5,48(s0)
ffffffffc0204fe2:	7404                	ld	s1,40(s0)
ffffffffc0204fe4:	2785                	addiw	a5,a5,1
ffffffffc0204fe6:	d81c                	sw	a5,48(s0)
ffffffffc0204fe8:	c0b1                	beqz	s1,ffffffffc020502c <file_fsync+0x8a>
ffffffffc0204fea:	78bc                	ld	a5,112(s1)
ffffffffc0204fec:	c3a1                	beqz	a5,ffffffffc020502c <file_fsync+0x8a>
ffffffffc0204fee:	7b9c                	ld	a5,48(a5)
ffffffffc0204ff0:	cf95                	beqz	a5,ffffffffc020502c <file_fsync+0x8a>
ffffffffc0204ff2:	00008597          	auipc	a1,0x8
ffffffffc0204ff6:	32658593          	addi	a1,a1,806 # ffffffffc020d318 <default_pmm_manager+0xea0>
ffffffffc0204ffa:	8526                	mv	a0,s1
ffffffffc0204ffc:	07b020ef          	jal	ra,ffffffffc0207876 <inode_check>
ffffffffc0205000:	78bc                	ld	a5,112(s1)
ffffffffc0205002:	7408                	ld	a0,40(s0)
ffffffffc0205004:	7b9c                	ld	a5,48(a5)
ffffffffc0205006:	9782                	jalr	a5
ffffffffc0205008:	87aa                	mv	a5,a0
ffffffffc020500a:	8522                	mv	a0,s0
ffffffffc020500c:	843e                	mv	s0,a5
ffffffffc020500e:	897ff0ef          	jal	ra,ffffffffc02048a4 <fd_array_release>
ffffffffc0205012:	60e2                	ld	ra,24(sp)
ffffffffc0205014:	8522                	mv	a0,s0
ffffffffc0205016:	6442                	ld	s0,16(sp)
ffffffffc0205018:	64a2                	ld	s1,8(sp)
ffffffffc020501a:	6105                	addi	sp,sp,32
ffffffffc020501c:	8082                	ret
ffffffffc020501e:	5475                	li	s0,-3
ffffffffc0205020:	60e2                	ld	ra,24(sp)
ffffffffc0205022:	8522                	mv	a0,s0
ffffffffc0205024:	6442                	ld	s0,16(sp)
ffffffffc0205026:	64a2                	ld	s1,8(sp)
ffffffffc0205028:	6105                	addi	sp,sp,32
ffffffffc020502a:	8082                	ret
ffffffffc020502c:	00008697          	auipc	a3,0x8
ffffffffc0205030:	29c68693          	addi	a3,a3,668 # ffffffffc020d2c8 <default_pmm_manager+0xe50>
ffffffffc0205034:	00007617          	auipc	a2,0x7
ffffffffc0205038:	95c60613          	addi	a2,a2,-1700 # ffffffffc020b990 <commands+0x210>
ffffffffc020503c:	13a00593          	li	a1,314
ffffffffc0205040:	00008517          	auipc	a0,0x8
ffffffffc0205044:	ff050513          	addi	a0,a0,-16 # ffffffffc020d030 <default_pmm_manager+0xbb8>
ffffffffc0205048:	c56fb0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc020504c:	f26ff0ef          	jal	ra,ffffffffc0204772 <get_fd_array.part.0>

ffffffffc0205050 <file_getdirentry>:
ffffffffc0205050:	715d                	addi	sp,sp,-80
ffffffffc0205052:	e486                	sd	ra,72(sp)
ffffffffc0205054:	e0a2                	sd	s0,64(sp)
ffffffffc0205056:	fc26                	sd	s1,56(sp)
ffffffffc0205058:	f84a                	sd	s2,48(sp)
ffffffffc020505a:	f44e                	sd	s3,40(sp)
ffffffffc020505c:	04700793          	li	a5,71
ffffffffc0205060:	0aa7e063          	bltu	a5,a0,ffffffffc0205100 <file_getdirentry+0xb0>
ffffffffc0205064:	00092797          	auipc	a5,0x92
ffffffffc0205068:	85c7b783          	ld	a5,-1956(a5) # ffffffffc02968c0 <current>
ffffffffc020506c:	1487b783          	ld	a5,328(a5)
ffffffffc0205070:	c3e9                	beqz	a5,ffffffffc0205132 <file_getdirentry+0xe2>
ffffffffc0205072:	4b98                	lw	a4,16(a5)
ffffffffc0205074:	0ae05f63          	blez	a4,ffffffffc0205132 <file_getdirentry+0xe2>
ffffffffc0205078:	6780                	ld	s0,8(a5)
ffffffffc020507a:	00351793          	slli	a5,a0,0x3
ffffffffc020507e:	8f89                	sub	a5,a5,a0
ffffffffc0205080:	078e                	slli	a5,a5,0x3
ffffffffc0205082:	943e                	add	s0,s0,a5
ffffffffc0205084:	4018                	lw	a4,0(s0)
ffffffffc0205086:	4789                	li	a5,2
ffffffffc0205088:	06f71c63          	bne	a4,a5,ffffffffc0205100 <file_getdirentry+0xb0>
ffffffffc020508c:	4c1c                	lw	a5,24(s0)
ffffffffc020508e:	06a79963          	bne	a5,a0,ffffffffc0205100 <file_getdirentry+0xb0>
ffffffffc0205092:	581c                	lw	a5,48(s0)
ffffffffc0205094:	6194                	ld	a3,0(a1)
ffffffffc0205096:	84ae                	mv	s1,a1
ffffffffc0205098:	2785                	addiw	a5,a5,1
ffffffffc020509a:	10000613          	li	a2,256
ffffffffc020509e:	d81c                	sw	a5,48(s0)
ffffffffc02050a0:	05a1                	addi	a1,a1,8
ffffffffc02050a2:	850a                	mv	a0,sp
ffffffffc02050a4:	33e000ef          	jal	ra,ffffffffc02053e2 <iobuf_init>
ffffffffc02050a8:	02843983          	ld	s3,40(s0)
ffffffffc02050ac:	892a                	mv	s2,a0
ffffffffc02050ae:	06098263          	beqz	s3,ffffffffc0205112 <file_getdirentry+0xc2>
ffffffffc02050b2:	0709b783          	ld	a5,112(s3) # 1070 <_binary_bin_swap_img_size-0x6c90>
ffffffffc02050b6:	cfb1                	beqz	a5,ffffffffc0205112 <file_getdirentry+0xc2>
ffffffffc02050b8:	63bc                	ld	a5,64(a5)
ffffffffc02050ba:	cfa1                	beqz	a5,ffffffffc0205112 <file_getdirentry+0xc2>
ffffffffc02050bc:	854e                	mv	a0,s3
ffffffffc02050be:	00008597          	auipc	a1,0x8
ffffffffc02050c2:	2ba58593          	addi	a1,a1,698 # ffffffffc020d378 <default_pmm_manager+0xf00>
ffffffffc02050c6:	7b0020ef          	jal	ra,ffffffffc0207876 <inode_check>
ffffffffc02050ca:	0709b783          	ld	a5,112(s3)
ffffffffc02050ce:	7408                	ld	a0,40(s0)
ffffffffc02050d0:	85ca                	mv	a1,s2
ffffffffc02050d2:	63bc                	ld	a5,64(a5)
ffffffffc02050d4:	9782                	jalr	a5
ffffffffc02050d6:	89aa                	mv	s3,a0
ffffffffc02050d8:	e909                	bnez	a0,ffffffffc02050ea <file_getdirentry+0x9a>
ffffffffc02050da:	609c                	ld	a5,0(s1)
ffffffffc02050dc:	01093683          	ld	a3,16(s2)
ffffffffc02050e0:	01893703          	ld	a4,24(s2)
ffffffffc02050e4:	97b6                	add	a5,a5,a3
ffffffffc02050e6:	8f99                	sub	a5,a5,a4
ffffffffc02050e8:	e09c                	sd	a5,0(s1)
ffffffffc02050ea:	8522                	mv	a0,s0
ffffffffc02050ec:	fb8ff0ef          	jal	ra,ffffffffc02048a4 <fd_array_release>
ffffffffc02050f0:	60a6                	ld	ra,72(sp)
ffffffffc02050f2:	6406                	ld	s0,64(sp)
ffffffffc02050f4:	74e2                	ld	s1,56(sp)
ffffffffc02050f6:	7942                	ld	s2,48(sp)
ffffffffc02050f8:	854e                	mv	a0,s3
ffffffffc02050fa:	79a2                	ld	s3,40(sp)
ffffffffc02050fc:	6161                	addi	sp,sp,80
ffffffffc02050fe:	8082                	ret
ffffffffc0205100:	60a6                	ld	ra,72(sp)
ffffffffc0205102:	6406                	ld	s0,64(sp)
ffffffffc0205104:	59f5                	li	s3,-3
ffffffffc0205106:	74e2                	ld	s1,56(sp)
ffffffffc0205108:	7942                	ld	s2,48(sp)
ffffffffc020510a:	854e                	mv	a0,s3
ffffffffc020510c:	79a2                	ld	s3,40(sp)
ffffffffc020510e:	6161                	addi	sp,sp,80
ffffffffc0205110:	8082                	ret
ffffffffc0205112:	00008697          	auipc	a3,0x8
ffffffffc0205116:	20e68693          	addi	a3,a3,526 # ffffffffc020d320 <default_pmm_manager+0xea8>
ffffffffc020511a:	00007617          	auipc	a2,0x7
ffffffffc020511e:	87660613          	addi	a2,a2,-1930 # ffffffffc020b990 <commands+0x210>
ffffffffc0205122:	14a00593          	li	a1,330
ffffffffc0205126:	00008517          	auipc	a0,0x8
ffffffffc020512a:	f0a50513          	addi	a0,a0,-246 # ffffffffc020d030 <default_pmm_manager+0xbb8>
ffffffffc020512e:	b70fb0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0205132:	e40ff0ef          	jal	ra,ffffffffc0204772 <get_fd_array.part.0>

ffffffffc0205136 <file_dup>:
ffffffffc0205136:	04700713          	li	a4,71
ffffffffc020513a:	06a76463          	bltu	a4,a0,ffffffffc02051a2 <file_dup+0x6c>
ffffffffc020513e:	00091717          	auipc	a4,0x91
ffffffffc0205142:	78273703          	ld	a4,1922(a4) # ffffffffc02968c0 <current>
ffffffffc0205146:	14873703          	ld	a4,328(a4)
ffffffffc020514a:	1101                	addi	sp,sp,-32
ffffffffc020514c:	ec06                	sd	ra,24(sp)
ffffffffc020514e:	e822                	sd	s0,16(sp)
ffffffffc0205150:	cb39                	beqz	a4,ffffffffc02051a6 <file_dup+0x70>
ffffffffc0205152:	4b14                	lw	a3,16(a4)
ffffffffc0205154:	04d05963          	blez	a3,ffffffffc02051a6 <file_dup+0x70>
ffffffffc0205158:	6700                	ld	s0,8(a4)
ffffffffc020515a:	00351713          	slli	a4,a0,0x3
ffffffffc020515e:	8f09                	sub	a4,a4,a0
ffffffffc0205160:	070e                	slli	a4,a4,0x3
ffffffffc0205162:	943a                	add	s0,s0,a4
ffffffffc0205164:	4014                	lw	a3,0(s0)
ffffffffc0205166:	4709                	li	a4,2
ffffffffc0205168:	02e69863          	bne	a3,a4,ffffffffc0205198 <file_dup+0x62>
ffffffffc020516c:	4c18                	lw	a4,24(s0)
ffffffffc020516e:	02a71563          	bne	a4,a0,ffffffffc0205198 <file_dup+0x62>
ffffffffc0205172:	852e                	mv	a0,a1
ffffffffc0205174:	002c                	addi	a1,sp,8
ffffffffc0205176:	e1eff0ef          	jal	ra,ffffffffc0204794 <fd_array_alloc>
ffffffffc020517a:	c509                	beqz	a0,ffffffffc0205184 <file_dup+0x4e>
ffffffffc020517c:	60e2                	ld	ra,24(sp)
ffffffffc020517e:	6442                	ld	s0,16(sp)
ffffffffc0205180:	6105                	addi	sp,sp,32
ffffffffc0205182:	8082                	ret
ffffffffc0205184:	6522                	ld	a0,8(sp)
ffffffffc0205186:	85a2                	mv	a1,s0
ffffffffc0205188:	845ff0ef          	jal	ra,ffffffffc02049cc <fd_array_dup>
ffffffffc020518c:	67a2                	ld	a5,8(sp)
ffffffffc020518e:	60e2                	ld	ra,24(sp)
ffffffffc0205190:	6442                	ld	s0,16(sp)
ffffffffc0205192:	4f88                	lw	a0,24(a5)
ffffffffc0205194:	6105                	addi	sp,sp,32
ffffffffc0205196:	8082                	ret
ffffffffc0205198:	60e2                	ld	ra,24(sp)
ffffffffc020519a:	6442                	ld	s0,16(sp)
ffffffffc020519c:	5575                	li	a0,-3
ffffffffc020519e:	6105                	addi	sp,sp,32
ffffffffc02051a0:	8082                	ret
ffffffffc02051a2:	5575                	li	a0,-3
ffffffffc02051a4:	8082                	ret
ffffffffc02051a6:	dccff0ef          	jal	ra,ffffffffc0204772 <get_fd_array.part.0>

ffffffffc02051aa <fs_init>:
ffffffffc02051aa:	1141                	addi	sp,sp,-16
ffffffffc02051ac:	e406                	sd	ra,8(sp)
ffffffffc02051ae:	0e7020ef          	jal	ra,ffffffffc0207a94 <vfs_init>
ffffffffc02051b2:	5be030ef          	jal	ra,ffffffffc0208770 <dev_init>
ffffffffc02051b6:	60a2                	ld	ra,8(sp)
ffffffffc02051b8:	0141                	addi	sp,sp,16
ffffffffc02051ba:	70f0306f          	j	ffffffffc02090c8 <sfs_init>

ffffffffc02051be <fs_cleanup>:
ffffffffc02051be:	3290206f          	j	ffffffffc0207ce6 <vfs_cleanup>

ffffffffc02051c2 <lock_files>:
ffffffffc02051c2:	0561                	addi	a0,a0,24
ffffffffc02051c4:	ba0ff06f          	j	ffffffffc0204564 <down>

ffffffffc02051c8 <unlock_files>:
ffffffffc02051c8:	0561                	addi	a0,a0,24
ffffffffc02051ca:	b96ff06f          	j	ffffffffc0204560 <up>

ffffffffc02051ce <files_create>:
ffffffffc02051ce:	1141                	addi	sp,sp,-16
ffffffffc02051d0:	6505                	lui	a0,0x1
ffffffffc02051d2:	e022                	sd	s0,0(sp)
ffffffffc02051d4:	e406                	sd	ra,8(sp)
ffffffffc02051d6:	db9fc0ef          	jal	ra,ffffffffc0201f8e <kmalloc>
ffffffffc02051da:	842a                	mv	s0,a0
ffffffffc02051dc:	cd19                	beqz	a0,ffffffffc02051fa <files_create+0x2c>
ffffffffc02051de:	03050793          	addi	a5,a0,48 # 1030 <_binary_bin_swap_img_size-0x6cd0>
ffffffffc02051e2:	00043023          	sd	zero,0(s0)
ffffffffc02051e6:	0561                	addi	a0,a0,24
ffffffffc02051e8:	e41c                	sd	a5,8(s0)
ffffffffc02051ea:	00042823          	sw	zero,16(s0)
ffffffffc02051ee:	4585                	li	a1,1
ffffffffc02051f0:	b6aff0ef          	jal	ra,ffffffffc020455a <sem_init>
ffffffffc02051f4:	6408                	ld	a0,8(s0)
ffffffffc02051f6:	f3cff0ef          	jal	ra,ffffffffc0204932 <fd_array_init>
ffffffffc02051fa:	60a2                	ld	ra,8(sp)
ffffffffc02051fc:	8522                	mv	a0,s0
ffffffffc02051fe:	6402                	ld	s0,0(sp)
ffffffffc0205200:	0141                	addi	sp,sp,16
ffffffffc0205202:	8082                	ret

ffffffffc0205204 <files_destroy>:
ffffffffc0205204:	7179                	addi	sp,sp,-48
ffffffffc0205206:	f406                	sd	ra,40(sp)
ffffffffc0205208:	f022                	sd	s0,32(sp)
ffffffffc020520a:	ec26                	sd	s1,24(sp)
ffffffffc020520c:	e84a                	sd	s2,16(sp)
ffffffffc020520e:	e44e                	sd	s3,8(sp)
ffffffffc0205210:	c52d                	beqz	a0,ffffffffc020527a <files_destroy+0x76>
ffffffffc0205212:	491c                	lw	a5,16(a0)
ffffffffc0205214:	89aa                	mv	s3,a0
ffffffffc0205216:	e3b5                	bnez	a5,ffffffffc020527a <files_destroy+0x76>
ffffffffc0205218:	6108                	ld	a0,0(a0)
ffffffffc020521a:	c119                	beqz	a0,ffffffffc0205220 <files_destroy+0x1c>
ffffffffc020521c:	710020ef          	jal	ra,ffffffffc020792c <inode_ref_dec>
ffffffffc0205220:	0089b403          	ld	s0,8(s3)
ffffffffc0205224:	6485                	lui	s1,0x1
ffffffffc0205226:	fc048493          	addi	s1,s1,-64 # fc0 <_binary_bin_swap_img_size-0x6d40>
ffffffffc020522a:	94a2                	add	s1,s1,s0
ffffffffc020522c:	4909                	li	s2,2
ffffffffc020522e:	401c                	lw	a5,0(s0)
ffffffffc0205230:	03278063          	beq	a5,s2,ffffffffc0205250 <files_destroy+0x4c>
ffffffffc0205234:	e39d                	bnez	a5,ffffffffc020525a <files_destroy+0x56>
ffffffffc0205236:	03840413          	addi	s0,s0,56
ffffffffc020523a:	fe849ae3          	bne	s1,s0,ffffffffc020522e <files_destroy+0x2a>
ffffffffc020523e:	7402                	ld	s0,32(sp)
ffffffffc0205240:	70a2                	ld	ra,40(sp)
ffffffffc0205242:	64e2                	ld	s1,24(sp)
ffffffffc0205244:	6942                	ld	s2,16(sp)
ffffffffc0205246:	854e                	mv	a0,s3
ffffffffc0205248:	69a2                	ld	s3,8(sp)
ffffffffc020524a:	6145                	addi	sp,sp,48
ffffffffc020524c:	df3fc06f          	j	ffffffffc020203e <kfree>
ffffffffc0205250:	8522                	mv	a0,s0
ffffffffc0205252:	efcff0ef          	jal	ra,ffffffffc020494e <fd_array_close>
ffffffffc0205256:	401c                	lw	a5,0(s0)
ffffffffc0205258:	bff1                	j	ffffffffc0205234 <files_destroy+0x30>
ffffffffc020525a:	00008697          	auipc	a3,0x8
ffffffffc020525e:	19e68693          	addi	a3,a3,414 # ffffffffc020d3f8 <CSWTCH.79+0x58>
ffffffffc0205262:	00006617          	auipc	a2,0x6
ffffffffc0205266:	72e60613          	addi	a2,a2,1838 # ffffffffc020b990 <commands+0x210>
ffffffffc020526a:	03d00593          	li	a1,61
ffffffffc020526e:	00008517          	auipc	a0,0x8
ffffffffc0205272:	17a50513          	addi	a0,a0,378 # ffffffffc020d3e8 <CSWTCH.79+0x48>
ffffffffc0205276:	a28fb0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc020527a:	00008697          	auipc	a3,0x8
ffffffffc020527e:	13e68693          	addi	a3,a3,318 # ffffffffc020d3b8 <CSWTCH.79+0x18>
ffffffffc0205282:	00006617          	auipc	a2,0x6
ffffffffc0205286:	70e60613          	addi	a2,a2,1806 # ffffffffc020b990 <commands+0x210>
ffffffffc020528a:	03300593          	li	a1,51
ffffffffc020528e:	00008517          	auipc	a0,0x8
ffffffffc0205292:	15a50513          	addi	a0,a0,346 # ffffffffc020d3e8 <CSWTCH.79+0x48>
ffffffffc0205296:	a08fb0ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc020529a <files_closeall>:
ffffffffc020529a:	1101                	addi	sp,sp,-32
ffffffffc020529c:	ec06                	sd	ra,24(sp)
ffffffffc020529e:	e822                	sd	s0,16(sp)
ffffffffc02052a0:	e426                	sd	s1,8(sp)
ffffffffc02052a2:	e04a                	sd	s2,0(sp)
ffffffffc02052a4:	c129                	beqz	a0,ffffffffc02052e6 <files_closeall+0x4c>
ffffffffc02052a6:	491c                	lw	a5,16(a0)
ffffffffc02052a8:	02f05f63          	blez	a5,ffffffffc02052e6 <files_closeall+0x4c>
ffffffffc02052ac:	6504                	ld	s1,8(a0)
ffffffffc02052ae:	6785                	lui	a5,0x1
ffffffffc02052b0:	fc078793          	addi	a5,a5,-64 # fc0 <_binary_bin_swap_img_size-0x6d40>
ffffffffc02052b4:	07048413          	addi	s0,s1,112
ffffffffc02052b8:	4909                	li	s2,2
ffffffffc02052ba:	94be                	add	s1,s1,a5
ffffffffc02052bc:	a029                	j	ffffffffc02052c6 <files_closeall+0x2c>
ffffffffc02052be:	03840413          	addi	s0,s0,56
ffffffffc02052c2:	00848c63          	beq	s1,s0,ffffffffc02052da <files_closeall+0x40>
ffffffffc02052c6:	401c                	lw	a5,0(s0)
ffffffffc02052c8:	ff279be3          	bne	a5,s2,ffffffffc02052be <files_closeall+0x24>
ffffffffc02052cc:	8522                	mv	a0,s0
ffffffffc02052ce:	03840413          	addi	s0,s0,56
ffffffffc02052d2:	e7cff0ef          	jal	ra,ffffffffc020494e <fd_array_close>
ffffffffc02052d6:	fe8498e3          	bne	s1,s0,ffffffffc02052c6 <files_closeall+0x2c>
ffffffffc02052da:	60e2                	ld	ra,24(sp)
ffffffffc02052dc:	6442                	ld	s0,16(sp)
ffffffffc02052de:	64a2                	ld	s1,8(sp)
ffffffffc02052e0:	6902                	ld	s2,0(sp)
ffffffffc02052e2:	6105                	addi	sp,sp,32
ffffffffc02052e4:	8082                	ret
ffffffffc02052e6:	00008697          	auipc	a3,0x8
ffffffffc02052ea:	d1a68693          	addi	a3,a3,-742 # ffffffffc020d000 <default_pmm_manager+0xb88>
ffffffffc02052ee:	00006617          	auipc	a2,0x6
ffffffffc02052f2:	6a260613          	addi	a2,a2,1698 # ffffffffc020b990 <commands+0x210>
ffffffffc02052f6:	04500593          	li	a1,69
ffffffffc02052fa:	00008517          	auipc	a0,0x8
ffffffffc02052fe:	0ee50513          	addi	a0,a0,238 # ffffffffc020d3e8 <CSWTCH.79+0x48>
ffffffffc0205302:	99cfb0ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc0205306 <dup_files>:
ffffffffc0205306:	7179                	addi	sp,sp,-48
ffffffffc0205308:	f406                	sd	ra,40(sp)
ffffffffc020530a:	f022                	sd	s0,32(sp)
ffffffffc020530c:	ec26                	sd	s1,24(sp)
ffffffffc020530e:	e84a                	sd	s2,16(sp)
ffffffffc0205310:	e44e                	sd	s3,8(sp)
ffffffffc0205312:	e052                	sd	s4,0(sp)
ffffffffc0205314:	c52d                	beqz	a0,ffffffffc020537e <dup_files+0x78>
ffffffffc0205316:	842e                	mv	s0,a1
ffffffffc0205318:	c1bd                	beqz	a1,ffffffffc020537e <dup_files+0x78>
ffffffffc020531a:	491c                	lw	a5,16(a0)
ffffffffc020531c:	84aa                	mv	s1,a0
ffffffffc020531e:	e3c1                	bnez	a5,ffffffffc020539e <dup_files+0x98>
ffffffffc0205320:	499c                	lw	a5,16(a1)
ffffffffc0205322:	06f05e63          	blez	a5,ffffffffc020539e <dup_files+0x98>
ffffffffc0205326:	6188                	ld	a0,0(a1)
ffffffffc0205328:	e088                	sd	a0,0(s1)
ffffffffc020532a:	c119                	beqz	a0,ffffffffc0205330 <dup_files+0x2a>
ffffffffc020532c:	532020ef          	jal	ra,ffffffffc020785e <inode_ref_inc>
ffffffffc0205330:	6400                	ld	s0,8(s0)
ffffffffc0205332:	6905                	lui	s2,0x1
ffffffffc0205334:	fc090913          	addi	s2,s2,-64 # fc0 <_binary_bin_swap_img_size-0x6d40>
ffffffffc0205338:	6484                	ld	s1,8(s1)
ffffffffc020533a:	9922                	add	s2,s2,s0
ffffffffc020533c:	4989                	li	s3,2
ffffffffc020533e:	4a05                	li	s4,1
ffffffffc0205340:	a039                	j	ffffffffc020534e <dup_files+0x48>
ffffffffc0205342:	03840413          	addi	s0,s0,56
ffffffffc0205346:	03848493          	addi	s1,s1,56
ffffffffc020534a:	02890163          	beq	s2,s0,ffffffffc020536c <dup_files+0x66>
ffffffffc020534e:	401c                	lw	a5,0(s0)
ffffffffc0205350:	ff3799e3          	bne	a5,s3,ffffffffc0205342 <dup_files+0x3c>
ffffffffc0205354:	0144a023          	sw	s4,0(s1)
ffffffffc0205358:	85a2                	mv	a1,s0
ffffffffc020535a:	8526                	mv	a0,s1
ffffffffc020535c:	03840413          	addi	s0,s0,56
ffffffffc0205360:	e6cff0ef          	jal	ra,ffffffffc02049cc <fd_array_dup>
ffffffffc0205364:	03848493          	addi	s1,s1,56
ffffffffc0205368:	fe8913e3          	bne	s2,s0,ffffffffc020534e <dup_files+0x48>
ffffffffc020536c:	70a2                	ld	ra,40(sp)
ffffffffc020536e:	7402                	ld	s0,32(sp)
ffffffffc0205370:	64e2                	ld	s1,24(sp)
ffffffffc0205372:	6942                	ld	s2,16(sp)
ffffffffc0205374:	69a2                	ld	s3,8(sp)
ffffffffc0205376:	6a02                	ld	s4,0(sp)
ffffffffc0205378:	4501                	li	a0,0
ffffffffc020537a:	6145                	addi	sp,sp,48
ffffffffc020537c:	8082                	ret
ffffffffc020537e:	00008697          	auipc	a3,0x8
ffffffffc0205382:	9d268693          	addi	a3,a3,-1582 # ffffffffc020cd50 <default_pmm_manager+0x8d8>
ffffffffc0205386:	00006617          	auipc	a2,0x6
ffffffffc020538a:	60a60613          	addi	a2,a2,1546 # ffffffffc020b990 <commands+0x210>
ffffffffc020538e:	05300593          	li	a1,83
ffffffffc0205392:	00008517          	auipc	a0,0x8
ffffffffc0205396:	05650513          	addi	a0,a0,86 # ffffffffc020d3e8 <CSWTCH.79+0x48>
ffffffffc020539a:	904fb0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc020539e:	00008697          	auipc	a3,0x8
ffffffffc02053a2:	07268693          	addi	a3,a3,114 # ffffffffc020d410 <CSWTCH.79+0x70>
ffffffffc02053a6:	00006617          	auipc	a2,0x6
ffffffffc02053aa:	5ea60613          	addi	a2,a2,1514 # ffffffffc020b990 <commands+0x210>
ffffffffc02053ae:	05400593          	li	a1,84
ffffffffc02053b2:	00008517          	auipc	a0,0x8
ffffffffc02053b6:	03650513          	addi	a0,a0,54 # ffffffffc020d3e8 <CSWTCH.79+0x48>
ffffffffc02053ba:	8e4fb0ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc02053be <iobuf_skip.part.0>:
ffffffffc02053be:	1141                	addi	sp,sp,-16
ffffffffc02053c0:	00008697          	auipc	a3,0x8
ffffffffc02053c4:	08068693          	addi	a3,a3,128 # ffffffffc020d440 <CSWTCH.79+0xa0>
ffffffffc02053c8:	00006617          	auipc	a2,0x6
ffffffffc02053cc:	5c860613          	addi	a2,a2,1480 # ffffffffc020b990 <commands+0x210>
ffffffffc02053d0:	04a00593          	li	a1,74
ffffffffc02053d4:	00008517          	auipc	a0,0x8
ffffffffc02053d8:	08450513          	addi	a0,a0,132 # ffffffffc020d458 <CSWTCH.79+0xb8>
ffffffffc02053dc:	e406                	sd	ra,8(sp)
ffffffffc02053de:	8c0fb0ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc02053e2 <iobuf_init>:
ffffffffc02053e2:	e10c                	sd	a1,0(a0)
ffffffffc02053e4:	e514                	sd	a3,8(a0)
ffffffffc02053e6:	ed10                	sd	a2,24(a0)
ffffffffc02053e8:	e910                	sd	a2,16(a0)
ffffffffc02053ea:	8082                	ret

ffffffffc02053ec <iobuf_move>:
ffffffffc02053ec:	7179                	addi	sp,sp,-48
ffffffffc02053ee:	ec26                	sd	s1,24(sp)
ffffffffc02053f0:	6d04                	ld	s1,24(a0)
ffffffffc02053f2:	f022                	sd	s0,32(sp)
ffffffffc02053f4:	e84a                	sd	s2,16(sp)
ffffffffc02053f6:	e44e                	sd	s3,8(sp)
ffffffffc02053f8:	f406                	sd	ra,40(sp)
ffffffffc02053fa:	842a                	mv	s0,a0
ffffffffc02053fc:	8932                	mv	s2,a2
ffffffffc02053fe:	852e                	mv	a0,a1
ffffffffc0205400:	89ba                	mv	s3,a4
ffffffffc0205402:	00967363          	bgeu	a2,s1,ffffffffc0205408 <iobuf_move+0x1c>
ffffffffc0205406:	84b2                	mv	s1,a2
ffffffffc0205408:	c495                	beqz	s1,ffffffffc0205434 <iobuf_move+0x48>
ffffffffc020540a:	600c                	ld	a1,0(s0)
ffffffffc020540c:	c681                	beqz	a3,ffffffffc0205414 <iobuf_move+0x28>
ffffffffc020540e:	87ae                	mv	a5,a1
ffffffffc0205410:	85aa                	mv	a1,a0
ffffffffc0205412:	853e                	mv	a0,a5
ffffffffc0205414:	8626                	mv	a2,s1
ffffffffc0205416:	0a4060ef          	jal	ra,ffffffffc020b4ba <memmove>
ffffffffc020541a:	6c1c                	ld	a5,24(s0)
ffffffffc020541c:	0297ea63          	bltu	a5,s1,ffffffffc0205450 <iobuf_move+0x64>
ffffffffc0205420:	6014                	ld	a3,0(s0)
ffffffffc0205422:	6418                	ld	a4,8(s0)
ffffffffc0205424:	8f85                	sub	a5,a5,s1
ffffffffc0205426:	96a6                	add	a3,a3,s1
ffffffffc0205428:	9726                	add	a4,a4,s1
ffffffffc020542a:	e014                	sd	a3,0(s0)
ffffffffc020542c:	e418                	sd	a4,8(s0)
ffffffffc020542e:	ec1c                	sd	a5,24(s0)
ffffffffc0205430:	40990933          	sub	s2,s2,s1
ffffffffc0205434:	00098463          	beqz	s3,ffffffffc020543c <iobuf_move+0x50>
ffffffffc0205438:	0099b023          	sd	s1,0(s3)
ffffffffc020543c:	4501                	li	a0,0
ffffffffc020543e:	00091b63          	bnez	s2,ffffffffc0205454 <iobuf_move+0x68>
ffffffffc0205442:	70a2                	ld	ra,40(sp)
ffffffffc0205444:	7402                	ld	s0,32(sp)
ffffffffc0205446:	64e2                	ld	s1,24(sp)
ffffffffc0205448:	6942                	ld	s2,16(sp)
ffffffffc020544a:	69a2                	ld	s3,8(sp)
ffffffffc020544c:	6145                	addi	sp,sp,48
ffffffffc020544e:	8082                	ret
ffffffffc0205450:	f6fff0ef          	jal	ra,ffffffffc02053be <iobuf_skip.part.0>
ffffffffc0205454:	5571                	li	a0,-4
ffffffffc0205456:	b7f5                	j	ffffffffc0205442 <iobuf_move+0x56>

ffffffffc0205458 <iobuf_skip>:
ffffffffc0205458:	6d1c                	ld	a5,24(a0)
ffffffffc020545a:	00b7eb63          	bltu	a5,a1,ffffffffc0205470 <iobuf_skip+0x18>
ffffffffc020545e:	6114                	ld	a3,0(a0)
ffffffffc0205460:	6518                	ld	a4,8(a0)
ffffffffc0205462:	8f8d                	sub	a5,a5,a1
ffffffffc0205464:	96ae                	add	a3,a3,a1
ffffffffc0205466:	95ba                	add	a1,a1,a4
ffffffffc0205468:	e114                	sd	a3,0(a0)
ffffffffc020546a:	e50c                	sd	a1,8(a0)
ffffffffc020546c:	ed1c                	sd	a5,24(a0)
ffffffffc020546e:	8082                	ret
ffffffffc0205470:	1141                	addi	sp,sp,-16
ffffffffc0205472:	e406                	sd	ra,8(sp)
ffffffffc0205474:	f4bff0ef          	jal	ra,ffffffffc02053be <iobuf_skip.part.0>

ffffffffc0205478 <copy_path>:
ffffffffc0205478:	7139                	addi	sp,sp,-64
ffffffffc020547a:	f04a                	sd	s2,32(sp)
ffffffffc020547c:	00091917          	auipc	s2,0x91
ffffffffc0205480:	44490913          	addi	s2,s2,1092 # ffffffffc02968c0 <current>
ffffffffc0205484:	00093703          	ld	a4,0(s2)
ffffffffc0205488:	ec4e                	sd	s3,24(sp)
ffffffffc020548a:	89aa                	mv	s3,a0
ffffffffc020548c:	6505                	lui	a0,0x1
ffffffffc020548e:	f426                	sd	s1,40(sp)
ffffffffc0205490:	e852                	sd	s4,16(sp)
ffffffffc0205492:	fc06                	sd	ra,56(sp)
ffffffffc0205494:	f822                	sd	s0,48(sp)
ffffffffc0205496:	e456                	sd	s5,8(sp)
ffffffffc0205498:	02873a03          	ld	s4,40(a4)
ffffffffc020549c:	84ae                	mv	s1,a1
ffffffffc020549e:	af1fc0ef          	jal	ra,ffffffffc0201f8e <kmalloc>
ffffffffc02054a2:	c141                	beqz	a0,ffffffffc0205522 <copy_path+0xaa>
ffffffffc02054a4:	842a                	mv	s0,a0
ffffffffc02054a6:	040a0563          	beqz	s4,ffffffffc02054f0 <copy_path+0x78>
ffffffffc02054aa:	038a0a93          	addi	s5,s4,56
ffffffffc02054ae:	8556                	mv	a0,s5
ffffffffc02054b0:	8b4ff0ef          	jal	ra,ffffffffc0204564 <down>
ffffffffc02054b4:	00093783          	ld	a5,0(s2)
ffffffffc02054b8:	cba1                	beqz	a5,ffffffffc0205508 <copy_path+0x90>
ffffffffc02054ba:	43dc                	lw	a5,4(a5)
ffffffffc02054bc:	6685                	lui	a3,0x1
ffffffffc02054be:	8626                	mv	a2,s1
ffffffffc02054c0:	04fa2823          	sw	a5,80(s4)
ffffffffc02054c4:	85a2                	mv	a1,s0
ffffffffc02054c6:	8552                	mv	a0,s4
ffffffffc02054c8:	ec5fe0ef          	jal	ra,ffffffffc020438c <copy_string>
ffffffffc02054cc:	c529                	beqz	a0,ffffffffc0205516 <copy_path+0x9e>
ffffffffc02054ce:	8556                	mv	a0,s5
ffffffffc02054d0:	890ff0ef          	jal	ra,ffffffffc0204560 <up>
ffffffffc02054d4:	040a2823          	sw	zero,80(s4)
ffffffffc02054d8:	0089b023          	sd	s0,0(s3)
ffffffffc02054dc:	4501                	li	a0,0
ffffffffc02054de:	70e2                	ld	ra,56(sp)
ffffffffc02054e0:	7442                	ld	s0,48(sp)
ffffffffc02054e2:	74a2                	ld	s1,40(sp)
ffffffffc02054e4:	7902                	ld	s2,32(sp)
ffffffffc02054e6:	69e2                	ld	s3,24(sp)
ffffffffc02054e8:	6a42                	ld	s4,16(sp)
ffffffffc02054ea:	6aa2                	ld	s5,8(sp)
ffffffffc02054ec:	6121                	addi	sp,sp,64
ffffffffc02054ee:	8082                	ret
ffffffffc02054f0:	85aa                	mv	a1,a0
ffffffffc02054f2:	6685                	lui	a3,0x1
ffffffffc02054f4:	8626                	mv	a2,s1
ffffffffc02054f6:	4501                	li	a0,0
ffffffffc02054f8:	e95fe0ef          	jal	ra,ffffffffc020438c <copy_string>
ffffffffc02054fc:	fd71                	bnez	a0,ffffffffc02054d8 <copy_path+0x60>
ffffffffc02054fe:	8522                	mv	a0,s0
ffffffffc0205500:	b3ffc0ef          	jal	ra,ffffffffc020203e <kfree>
ffffffffc0205504:	5575                	li	a0,-3
ffffffffc0205506:	bfe1                	j	ffffffffc02054de <copy_path+0x66>
ffffffffc0205508:	6685                	lui	a3,0x1
ffffffffc020550a:	8626                	mv	a2,s1
ffffffffc020550c:	85a2                	mv	a1,s0
ffffffffc020550e:	8552                	mv	a0,s4
ffffffffc0205510:	e7dfe0ef          	jal	ra,ffffffffc020438c <copy_string>
ffffffffc0205514:	fd4d                	bnez	a0,ffffffffc02054ce <copy_path+0x56>
ffffffffc0205516:	8556                	mv	a0,s5
ffffffffc0205518:	848ff0ef          	jal	ra,ffffffffc0204560 <up>
ffffffffc020551c:	040a2823          	sw	zero,80(s4)
ffffffffc0205520:	bff9                	j	ffffffffc02054fe <copy_path+0x86>
ffffffffc0205522:	5571                	li	a0,-4
ffffffffc0205524:	bf6d                	j	ffffffffc02054de <copy_path+0x66>

ffffffffc0205526 <sysfile_open>:
ffffffffc0205526:	7179                	addi	sp,sp,-48
ffffffffc0205528:	872a                	mv	a4,a0
ffffffffc020552a:	ec26                	sd	s1,24(sp)
ffffffffc020552c:	0028                	addi	a0,sp,8
ffffffffc020552e:	84ae                	mv	s1,a1
ffffffffc0205530:	85ba                	mv	a1,a4
ffffffffc0205532:	f022                	sd	s0,32(sp)
ffffffffc0205534:	f406                	sd	ra,40(sp)
ffffffffc0205536:	f43ff0ef          	jal	ra,ffffffffc0205478 <copy_path>
ffffffffc020553a:	842a                	mv	s0,a0
ffffffffc020553c:	e909                	bnez	a0,ffffffffc020554e <sysfile_open+0x28>
ffffffffc020553e:	6522                	ld	a0,8(sp)
ffffffffc0205540:	85a6                	mv	a1,s1
ffffffffc0205542:	d60ff0ef          	jal	ra,ffffffffc0204aa2 <file_open>
ffffffffc0205546:	842a                	mv	s0,a0
ffffffffc0205548:	6522                	ld	a0,8(sp)
ffffffffc020554a:	af5fc0ef          	jal	ra,ffffffffc020203e <kfree>
ffffffffc020554e:	70a2                	ld	ra,40(sp)
ffffffffc0205550:	8522                	mv	a0,s0
ffffffffc0205552:	7402                	ld	s0,32(sp)
ffffffffc0205554:	64e2                	ld	s1,24(sp)
ffffffffc0205556:	6145                	addi	sp,sp,48
ffffffffc0205558:	8082                	ret

ffffffffc020555a <sysfile_close>:
ffffffffc020555a:	e46ff06f          	j	ffffffffc0204ba0 <file_close>

ffffffffc020555e <sysfile_read>:
ffffffffc020555e:	7159                	addi	sp,sp,-112
ffffffffc0205560:	f0a2                	sd	s0,96(sp)
ffffffffc0205562:	f486                	sd	ra,104(sp)
ffffffffc0205564:	eca6                	sd	s1,88(sp)
ffffffffc0205566:	e8ca                	sd	s2,80(sp)
ffffffffc0205568:	e4ce                	sd	s3,72(sp)
ffffffffc020556a:	e0d2                	sd	s4,64(sp)
ffffffffc020556c:	fc56                	sd	s5,56(sp)
ffffffffc020556e:	f85a                	sd	s6,48(sp)
ffffffffc0205570:	f45e                	sd	s7,40(sp)
ffffffffc0205572:	f062                	sd	s8,32(sp)
ffffffffc0205574:	ec66                	sd	s9,24(sp)
ffffffffc0205576:	4401                	li	s0,0
ffffffffc0205578:	ee19                	bnez	a2,ffffffffc0205596 <sysfile_read+0x38>
ffffffffc020557a:	70a6                	ld	ra,104(sp)
ffffffffc020557c:	8522                	mv	a0,s0
ffffffffc020557e:	7406                	ld	s0,96(sp)
ffffffffc0205580:	64e6                	ld	s1,88(sp)
ffffffffc0205582:	6946                	ld	s2,80(sp)
ffffffffc0205584:	69a6                	ld	s3,72(sp)
ffffffffc0205586:	6a06                	ld	s4,64(sp)
ffffffffc0205588:	7ae2                	ld	s5,56(sp)
ffffffffc020558a:	7b42                	ld	s6,48(sp)
ffffffffc020558c:	7ba2                	ld	s7,40(sp)
ffffffffc020558e:	7c02                	ld	s8,32(sp)
ffffffffc0205590:	6ce2                	ld	s9,24(sp)
ffffffffc0205592:	6165                	addi	sp,sp,112
ffffffffc0205594:	8082                	ret
ffffffffc0205596:	00091c97          	auipc	s9,0x91
ffffffffc020559a:	32ac8c93          	addi	s9,s9,810 # ffffffffc02968c0 <current>
ffffffffc020559e:	000cb783          	ld	a5,0(s9)
ffffffffc02055a2:	84b2                	mv	s1,a2
ffffffffc02055a4:	8b2e                	mv	s6,a1
ffffffffc02055a6:	4601                	li	a2,0
ffffffffc02055a8:	4585                	li	a1,1
ffffffffc02055aa:	0287b903          	ld	s2,40(a5)
ffffffffc02055ae:	8aaa                	mv	s5,a0
ffffffffc02055b0:	c9eff0ef          	jal	ra,ffffffffc0204a4e <file_testfd>
ffffffffc02055b4:	c959                	beqz	a0,ffffffffc020564a <sysfile_read+0xec>
ffffffffc02055b6:	6505                	lui	a0,0x1
ffffffffc02055b8:	9d7fc0ef          	jal	ra,ffffffffc0201f8e <kmalloc>
ffffffffc02055bc:	89aa                	mv	s3,a0
ffffffffc02055be:	c941                	beqz	a0,ffffffffc020564e <sysfile_read+0xf0>
ffffffffc02055c0:	4b81                	li	s7,0
ffffffffc02055c2:	6a05                	lui	s4,0x1
ffffffffc02055c4:	03890c13          	addi	s8,s2,56
ffffffffc02055c8:	0744ec63          	bltu	s1,s4,ffffffffc0205640 <sysfile_read+0xe2>
ffffffffc02055cc:	e452                	sd	s4,8(sp)
ffffffffc02055ce:	6605                	lui	a2,0x1
ffffffffc02055d0:	0034                	addi	a3,sp,8
ffffffffc02055d2:	85ce                	mv	a1,s3
ffffffffc02055d4:	8556                	mv	a0,s5
ffffffffc02055d6:	e20ff0ef          	jal	ra,ffffffffc0204bf6 <file_read>
ffffffffc02055da:	66a2                	ld	a3,8(sp)
ffffffffc02055dc:	842a                	mv	s0,a0
ffffffffc02055de:	ca9d                	beqz	a3,ffffffffc0205614 <sysfile_read+0xb6>
ffffffffc02055e0:	00090c63          	beqz	s2,ffffffffc02055f8 <sysfile_read+0x9a>
ffffffffc02055e4:	8562                	mv	a0,s8
ffffffffc02055e6:	f7ffe0ef          	jal	ra,ffffffffc0204564 <down>
ffffffffc02055ea:	000cb783          	ld	a5,0(s9)
ffffffffc02055ee:	cfa1                	beqz	a5,ffffffffc0205646 <sysfile_read+0xe8>
ffffffffc02055f0:	43dc                	lw	a5,4(a5)
ffffffffc02055f2:	66a2                	ld	a3,8(sp)
ffffffffc02055f4:	04f92823          	sw	a5,80(s2)
ffffffffc02055f8:	864e                	mv	a2,s3
ffffffffc02055fa:	85da                	mv	a1,s6
ffffffffc02055fc:	854a                	mv	a0,s2
ffffffffc02055fe:	d5dfe0ef          	jal	ra,ffffffffc020435a <copy_to_user>
ffffffffc0205602:	c50d                	beqz	a0,ffffffffc020562c <sysfile_read+0xce>
ffffffffc0205604:	67a2                	ld	a5,8(sp)
ffffffffc0205606:	04f4e663          	bltu	s1,a5,ffffffffc0205652 <sysfile_read+0xf4>
ffffffffc020560a:	9b3e                	add	s6,s6,a5
ffffffffc020560c:	8c9d                	sub	s1,s1,a5
ffffffffc020560e:	9bbe                	add	s7,s7,a5
ffffffffc0205610:	02091263          	bnez	s2,ffffffffc0205634 <sysfile_read+0xd6>
ffffffffc0205614:	e401                	bnez	s0,ffffffffc020561c <sysfile_read+0xbe>
ffffffffc0205616:	67a2                	ld	a5,8(sp)
ffffffffc0205618:	c391                	beqz	a5,ffffffffc020561c <sysfile_read+0xbe>
ffffffffc020561a:	f4dd                	bnez	s1,ffffffffc02055c8 <sysfile_read+0x6a>
ffffffffc020561c:	854e                	mv	a0,s3
ffffffffc020561e:	a21fc0ef          	jal	ra,ffffffffc020203e <kfree>
ffffffffc0205622:	f40b8ce3          	beqz	s7,ffffffffc020557a <sysfile_read+0x1c>
ffffffffc0205626:	000b841b          	sext.w	s0,s7
ffffffffc020562a:	bf81                	j	ffffffffc020557a <sysfile_read+0x1c>
ffffffffc020562c:	e011                	bnez	s0,ffffffffc0205630 <sysfile_read+0xd2>
ffffffffc020562e:	5475                	li	s0,-3
ffffffffc0205630:	fe0906e3          	beqz	s2,ffffffffc020561c <sysfile_read+0xbe>
ffffffffc0205634:	8562                	mv	a0,s8
ffffffffc0205636:	f2bfe0ef          	jal	ra,ffffffffc0204560 <up>
ffffffffc020563a:	04092823          	sw	zero,80(s2)
ffffffffc020563e:	bfd9                	j	ffffffffc0205614 <sysfile_read+0xb6>
ffffffffc0205640:	e426                	sd	s1,8(sp)
ffffffffc0205642:	8626                	mv	a2,s1
ffffffffc0205644:	b771                	j	ffffffffc02055d0 <sysfile_read+0x72>
ffffffffc0205646:	66a2                	ld	a3,8(sp)
ffffffffc0205648:	bf45                	j	ffffffffc02055f8 <sysfile_read+0x9a>
ffffffffc020564a:	5475                	li	s0,-3
ffffffffc020564c:	b73d                	j	ffffffffc020557a <sysfile_read+0x1c>
ffffffffc020564e:	5471                	li	s0,-4
ffffffffc0205650:	b72d                	j	ffffffffc020557a <sysfile_read+0x1c>
ffffffffc0205652:	00008697          	auipc	a3,0x8
ffffffffc0205656:	e1668693          	addi	a3,a3,-490 # ffffffffc020d468 <CSWTCH.79+0xc8>
ffffffffc020565a:	00006617          	auipc	a2,0x6
ffffffffc020565e:	33660613          	addi	a2,a2,822 # ffffffffc020b990 <commands+0x210>
ffffffffc0205662:	05600593          	li	a1,86
ffffffffc0205666:	00008517          	auipc	a0,0x8
ffffffffc020566a:	e1250513          	addi	a0,a0,-494 # ffffffffc020d478 <CSWTCH.79+0xd8>
ffffffffc020566e:	e31fa0ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc0205672 <sysfile_write>:
ffffffffc0205672:	7159                	addi	sp,sp,-112
ffffffffc0205674:	e8ca                	sd	s2,80(sp)
ffffffffc0205676:	f486                	sd	ra,104(sp)
ffffffffc0205678:	f0a2                	sd	s0,96(sp)
ffffffffc020567a:	eca6                	sd	s1,88(sp)
ffffffffc020567c:	e4ce                	sd	s3,72(sp)
ffffffffc020567e:	e0d2                	sd	s4,64(sp)
ffffffffc0205680:	fc56                	sd	s5,56(sp)
ffffffffc0205682:	f85a                	sd	s6,48(sp)
ffffffffc0205684:	f45e                	sd	s7,40(sp)
ffffffffc0205686:	f062                	sd	s8,32(sp)
ffffffffc0205688:	ec66                	sd	s9,24(sp)
ffffffffc020568a:	4901                	li	s2,0
ffffffffc020568c:	ee19                	bnez	a2,ffffffffc02056aa <sysfile_write+0x38>
ffffffffc020568e:	70a6                	ld	ra,104(sp)
ffffffffc0205690:	7406                	ld	s0,96(sp)
ffffffffc0205692:	64e6                	ld	s1,88(sp)
ffffffffc0205694:	69a6                	ld	s3,72(sp)
ffffffffc0205696:	6a06                	ld	s4,64(sp)
ffffffffc0205698:	7ae2                	ld	s5,56(sp)
ffffffffc020569a:	7b42                	ld	s6,48(sp)
ffffffffc020569c:	7ba2                	ld	s7,40(sp)
ffffffffc020569e:	7c02                	ld	s8,32(sp)
ffffffffc02056a0:	6ce2                	ld	s9,24(sp)
ffffffffc02056a2:	854a                	mv	a0,s2
ffffffffc02056a4:	6946                	ld	s2,80(sp)
ffffffffc02056a6:	6165                	addi	sp,sp,112
ffffffffc02056a8:	8082                	ret
ffffffffc02056aa:	00091c17          	auipc	s8,0x91
ffffffffc02056ae:	216c0c13          	addi	s8,s8,534 # ffffffffc02968c0 <current>
ffffffffc02056b2:	000c3783          	ld	a5,0(s8)
ffffffffc02056b6:	8432                	mv	s0,a2
ffffffffc02056b8:	89ae                	mv	s3,a1
ffffffffc02056ba:	4605                	li	a2,1
ffffffffc02056bc:	4581                	li	a1,0
ffffffffc02056be:	7784                	ld	s1,40(a5)
ffffffffc02056c0:	8baa                	mv	s7,a0
ffffffffc02056c2:	b8cff0ef          	jal	ra,ffffffffc0204a4e <file_testfd>
ffffffffc02056c6:	cd59                	beqz	a0,ffffffffc0205764 <sysfile_write+0xf2>
ffffffffc02056c8:	6505                	lui	a0,0x1
ffffffffc02056ca:	8c5fc0ef          	jal	ra,ffffffffc0201f8e <kmalloc>
ffffffffc02056ce:	8a2a                	mv	s4,a0
ffffffffc02056d0:	cd41                	beqz	a0,ffffffffc0205768 <sysfile_write+0xf6>
ffffffffc02056d2:	4c81                	li	s9,0
ffffffffc02056d4:	6a85                	lui	s5,0x1
ffffffffc02056d6:	03848b13          	addi	s6,s1,56
ffffffffc02056da:	05546a63          	bltu	s0,s5,ffffffffc020572e <sysfile_write+0xbc>
ffffffffc02056de:	e456                	sd	s5,8(sp)
ffffffffc02056e0:	c8a9                	beqz	s1,ffffffffc0205732 <sysfile_write+0xc0>
ffffffffc02056e2:	855a                	mv	a0,s6
ffffffffc02056e4:	e81fe0ef          	jal	ra,ffffffffc0204564 <down>
ffffffffc02056e8:	000c3783          	ld	a5,0(s8)
ffffffffc02056ec:	c399                	beqz	a5,ffffffffc02056f2 <sysfile_write+0x80>
ffffffffc02056ee:	43dc                	lw	a5,4(a5)
ffffffffc02056f0:	c8bc                	sw	a5,80(s1)
ffffffffc02056f2:	66a2                	ld	a3,8(sp)
ffffffffc02056f4:	4701                	li	a4,0
ffffffffc02056f6:	864e                	mv	a2,s3
ffffffffc02056f8:	85d2                	mv	a1,s4
ffffffffc02056fa:	8526                	mv	a0,s1
ffffffffc02056fc:	c2bfe0ef          	jal	ra,ffffffffc0204326 <copy_from_user>
ffffffffc0205700:	c139                	beqz	a0,ffffffffc0205746 <sysfile_write+0xd4>
ffffffffc0205702:	855a                	mv	a0,s6
ffffffffc0205704:	e5dfe0ef          	jal	ra,ffffffffc0204560 <up>
ffffffffc0205708:	0404a823          	sw	zero,80(s1)
ffffffffc020570c:	6622                	ld	a2,8(sp)
ffffffffc020570e:	0034                	addi	a3,sp,8
ffffffffc0205710:	85d2                	mv	a1,s4
ffffffffc0205712:	855e                	mv	a0,s7
ffffffffc0205714:	dc8ff0ef          	jal	ra,ffffffffc0204cdc <file_write>
ffffffffc0205718:	67a2                	ld	a5,8(sp)
ffffffffc020571a:	892a                	mv	s2,a0
ffffffffc020571c:	ef85                	bnez	a5,ffffffffc0205754 <sysfile_write+0xe2>
ffffffffc020571e:	8552                	mv	a0,s4
ffffffffc0205720:	91ffc0ef          	jal	ra,ffffffffc020203e <kfree>
ffffffffc0205724:	f60c85e3          	beqz	s9,ffffffffc020568e <sysfile_write+0x1c>
ffffffffc0205728:	000c891b          	sext.w	s2,s9
ffffffffc020572c:	b78d                	j	ffffffffc020568e <sysfile_write+0x1c>
ffffffffc020572e:	e422                	sd	s0,8(sp)
ffffffffc0205730:	f8cd                	bnez	s1,ffffffffc02056e2 <sysfile_write+0x70>
ffffffffc0205732:	66a2                	ld	a3,8(sp)
ffffffffc0205734:	4701                	li	a4,0
ffffffffc0205736:	864e                	mv	a2,s3
ffffffffc0205738:	85d2                	mv	a1,s4
ffffffffc020573a:	4501                	li	a0,0
ffffffffc020573c:	bebfe0ef          	jal	ra,ffffffffc0204326 <copy_from_user>
ffffffffc0205740:	f571                	bnez	a0,ffffffffc020570c <sysfile_write+0x9a>
ffffffffc0205742:	5975                	li	s2,-3
ffffffffc0205744:	bfe9                	j	ffffffffc020571e <sysfile_write+0xac>
ffffffffc0205746:	855a                	mv	a0,s6
ffffffffc0205748:	e19fe0ef          	jal	ra,ffffffffc0204560 <up>
ffffffffc020574c:	5975                	li	s2,-3
ffffffffc020574e:	0404a823          	sw	zero,80(s1)
ffffffffc0205752:	b7f1                	j	ffffffffc020571e <sysfile_write+0xac>
ffffffffc0205754:	00f46c63          	bltu	s0,a5,ffffffffc020576c <sysfile_write+0xfa>
ffffffffc0205758:	99be                	add	s3,s3,a5
ffffffffc020575a:	8c1d                	sub	s0,s0,a5
ffffffffc020575c:	9cbe                	add	s9,s9,a5
ffffffffc020575e:	f161                	bnez	a0,ffffffffc020571e <sysfile_write+0xac>
ffffffffc0205760:	fc2d                	bnez	s0,ffffffffc02056da <sysfile_write+0x68>
ffffffffc0205762:	bf75                	j	ffffffffc020571e <sysfile_write+0xac>
ffffffffc0205764:	5975                	li	s2,-3
ffffffffc0205766:	b725                	j	ffffffffc020568e <sysfile_write+0x1c>
ffffffffc0205768:	5971                	li	s2,-4
ffffffffc020576a:	b715                	j	ffffffffc020568e <sysfile_write+0x1c>
ffffffffc020576c:	00008697          	auipc	a3,0x8
ffffffffc0205770:	cfc68693          	addi	a3,a3,-772 # ffffffffc020d468 <CSWTCH.79+0xc8>
ffffffffc0205774:	00006617          	auipc	a2,0x6
ffffffffc0205778:	21c60613          	addi	a2,a2,540 # ffffffffc020b990 <commands+0x210>
ffffffffc020577c:	08b00593          	li	a1,139
ffffffffc0205780:	00008517          	auipc	a0,0x8
ffffffffc0205784:	cf850513          	addi	a0,a0,-776 # ffffffffc020d478 <CSWTCH.79+0xd8>
ffffffffc0205788:	d17fa0ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc020578c <sysfile_seek>:
ffffffffc020578c:	e36ff06f          	j	ffffffffc0204dc2 <file_seek>

ffffffffc0205790 <sysfile_fstat>:
ffffffffc0205790:	715d                	addi	sp,sp,-80
ffffffffc0205792:	f44e                	sd	s3,40(sp)
ffffffffc0205794:	00091997          	auipc	s3,0x91
ffffffffc0205798:	12c98993          	addi	s3,s3,300 # ffffffffc02968c0 <current>
ffffffffc020579c:	0009b703          	ld	a4,0(s3)
ffffffffc02057a0:	fc26                	sd	s1,56(sp)
ffffffffc02057a2:	84ae                	mv	s1,a1
ffffffffc02057a4:	858a                	mv	a1,sp
ffffffffc02057a6:	e0a2                	sd	s0,64(sp)
ffffffffc02057a8:	f84a                	sd	s2,48(sp)
ffffffffc02057aa:	e486                	sd	ra,72(sp)
ffffffffc02057ac:	02873903          	ld	s2,40(a4)
ffffffffc02057b0:	f052                	sd	s4,32(sp)
ffffffffc02057b2:	f30ff0ef          	jal	ra,ffffffffc0204ee2 <file_fstat>
ffffffffc02057b6:	842a                	mv	s0,a0
ffffffffc02057b8:	e91d                	bnez	a0,ffffffffc02057ee <sysfile_fstat+0x5e>
ffffffffc02057ba:	04090363          	beqz	s2,ffffffffc0205800 <sysfile_fstat+0x70>
ffffffffc02057be:	03890a13          	addi	s4,s2,56
ffffffffc02057c2:	8552                	mv	a0,s4
ffffffffc02057c4:	da1fe0ef          	jal	ra,ffffffffc0204564 <down>
ffffffffc02057c8:	0009b783          	ld	a5,0(s3)
ffffffffc02057cc:	c3b9                	beqz	a5,ffffffffc0205812 <sysfile_fstat+0x82>
ffffffffc02057ce:	43dc                	lw	a5,4(a5)
ffffffffc02057d0:	02000693          	li	a3,32
ffffffffc02057d4:	860a                	mv	a2,sp
ffffffffc02057d6:	04f92823          	sw	a5,80(s2)
ffffffffc02057da:	85a6                	mv	a1,s1
ffffffffc02057dc:	854a                	mv	a0,s2
ffffffffc02057de:	b7dfe0ef          	jal	ra,ffffffffc020435a <copy_to_user>
ffffffffc02057e2:	c121                	beqz	a0,ffffffffc0205822 <sysfile_fstat+0x92>
ffffffffc02057e4:	8552                	mv	a0,s4
ffffffffc02057e6:	d7bfe0ef          	jal	ra,ffffffffc0204560 <up>
ffffffffc02057ea:	04092823          	sw	zero,80(s2)
ffffffffc02057ee:	60a6                	ld	ra,72(sp)
ffffffffc02057f0:	8522                	mv	a0,s0
ffffffffc02057f2:	6406                	ld	s0,64(sp)
ffffffffc02057f4:	74e2                	ld	s1,56(sp)
ffffffffc02057f6:	7942                	ld	s2,48(sp)
ffffffffc02057f8:	79a2                	ld	s3,40(sp)
ffffffffc02057fa:	7a02                	ld	s4,32(sp)
ffffffffc02057fc:	6161                	addi	sp,sp,80
ffffffffc02057fe:	8082                	ret
ffffffffc0205800:	02000693          	li	a3,32
ffffffffc0205804:	860a                	mv	a2,sp
ffffffffc0205806:	85a6                	mv	a1,s1
ffffffffc0205808:	b53fe0ef          	jal	ra,ffffffffc020435a <copy_to_user>
ffffffffc020580c:	f16d                	bnez	a0,ffffffffc02057ee <sysfile_fstat+0x5e>
ffffffffc020580e:	5475                	li	s0,-3
ffffffffc0205810:	bff9                	j	ffffffffc02057ee <sysfile_fstat+0x5e>
ffffffffc0205812:	02000693          	li	a3,32
ffffffffc0205816:	860a                	mv	a2,sp
ffffffffc0205818:	85a6                	mv	a1,s1
ffffffffc020581a:	854a                	mv	a0,s2
ffffffffc020581c:	b3ffe0ef          	jal	ra,ffffffffc020435a <copy_to_user>
ffffffffc0205820:	f171                	bnez	a0,ffffffffc02057e4 <sysfile_fstat+0x54>
ffffffffc0205822:	8552                	mv	a0,s4
ffffffffc0205824:	d3dfe0ef          	jal	ra,ffffffffc0204560 <up>
ffffffffc0205828:	5475                	li	s0,-3
ffffffffc020582a:	04092823          	sw	zero,80(s2)
ffffffffc020582e:	b7c1                	j	ffffffffc02057ee <sysfile_fstat+0x5e>

ffffffffc0205830 <sysfile_fsync>:
ffffffffc0205830:	f72ff06f          	j	ffffffffc0204fa2 <file_fsync>

ffffffffc0205834 <sysfile_getcwd>:
ffffffffc0205834:	715d                	addi	sp,sp,-80
ffffffffc0205836:	f44e                	sd	s3,40(sp)
ffffffffc0205838:	00091997          	auipc	s3,0x91
ffffffffc020583c:	08898993          	addi	s3,s3,136 # ffffffffc02968c0 <current>
ffffffffc0205840:	0009b783          	ld	a5,0(s3)
ffffffffc0205844:	f84a                	sd	s2,48(sp)
ffffffffc0205846:	e486                	sd	ra,72(sp)
ffffffffc0205848:	e0a2                	sd	s0,64(sp)
ffffffffc020584a:	fc26                	sd	s1,56(sp)
ffffffffc020584c:	f052                	sd	s4,32(sp)
ffffffffc020584e:	0287b903          	ld	s2,40(a5)
ffffffffc0205852:	cda9                	beqz	a1,ffffffffc02058ac <sysfile_getcwd+0x78>
ffffffffc0205854:	842e                	mv	s0,a1
ffffffffc0205856:	84aa                	mv	s1,a0
ffffffffc0205858:	04090363          	beqz	s2,ffffffffc020589e <sysfile_getcwd+0x6a>
ffffffffc020585c:	03890a13          	addi	s4,s2,56
ffffffffc0205860:	8552                	mv	a0,s4
ffffffffc0205862:	d03fe0ef          	jal	ra,ffffffffc0204564 <down>
ffffffffc0205866:	0009b783          	ld	a5,0(s3)
ffffffffc020586a:	c781                	beqz	a5,ffffffffc0205872 <sysfile_getcwd+0x3e>
ffffffffc020586c:	43dc                	lw	a5,4(a5)
ffffffffc020586e:	04f92823          	sw	a5,80(s2)
ffffffffc0205872:	4685                	li	a3,1
ffffffffc0205874:	8622                	mv	a2,s0
ffffffffc0205876:	85a6                	mv	a1,s1
ffffffffc0205878:	854a                	mv	a0,s2
ffffffffc020587a:	a19fe0ef          	jal	ra,ffffffffc0204292 <user_mem_check>
ffffffffc020587e:	e90d                	bnez	a0,ffffffffc02058b0 <sysfile_getcwd+0x7c>
ffffffffc0205880:	5475                	li	s0,-3
ffffffffc0205882:	8552                	mv	a0,s4
ffffffffc0205884:	cddfe0ef          	jal	ra,ffffffffc0204560 <up>
ffffffffc0205888:	04092823          	sw	zero,80(s2)
ffffffffc020588c:	60a6                	ld	ra,72(sp)
ffffffffc020588e:	8522                	mv	a0,s0
ffffffffc0205890:	6406                	ld	s0,64(sp)
ffffffffc0205892:	74e2                	ld	s1,56(sp)
ffffffffc0205894:	7942                	ld	s2,48(sp)
ffffffffc0205896:	79a2                	ld	s3,40(sp)
ffffffffc0205898:	7a02                	ld	s4,32(sp)
ffffffffc020589a:	6161                	addi	sp,sp,80
ffffffffc020589c:	8082                	ret
ffffffffc020589e:	862e                	mv	a2,a1
ffffffffc02058a0:	4685                	li	a3,1
ffffffffc02058a2:	85aa                	mv	a1,a0
ffffffffc02058a4:	4501                	li	a0,0
ffffffffc02058a6:	9edfe0ef          	jal	ra,ffffffffc0204292 <user_mem_check>
ffffffffc02058aa:	ed09                	bnez	a0,ffffffffc02058c4 <sysfile_getcwd+0x90>
ffffffffc02058ac:	5475                	li	s0,-3
ffffffffc02058ae:	bff9                	j	ffffffffc020588c <sysfile_getcwd+0x58>
ffffffffc02058b0:	8622                	mv	a2,s0
ffffffffc02058b2:	4681                	li	a3,0
ffffffffc02058b4:	85a6                	mv	a1,s1
ffffffffc02058b6:	850a                	mv	a0,sp
ffffffffc02058b8:	b2bff0ef          	jal	ra,ffffffffc02053e2 <iobuf_init>
ffffffffc02058bc:	361020ef          	jal	ra,ffffffffc020841c <vfs_getcwd>
ffffffffc02058c0:	842a                	mv	s0,a0
ffffffffc02058c2:	b7c1                	j	ffffffffc0205882 <sysfile_getcwd+0x4e>
ffffffffc02058c4:	8622                	mv	a2,s0
ffffffffc02058c6:	4681                	li	a3,0
ffffffffc02058c8:	85a6                	mv	a1,s1
ffffffffc02058ca:	850a                	mv	a0,sp
ffffffffc02058cc:	b17ff0ef          	jal	ra,ffffffffc02053e2 <iobuf_init>
ffffffffc02058d0:	34d020ef          	jal	ra,ffffffffc020841c <vfs_getcwd>
ffffffffc02058d4:	842a                	mv	s0,a0
ffffffffc02058d6:	bf5d                	j	ffffffffc020588c <sysfile_getcwd+0x58>

ffffffffc02058d8 <sysfile_getdirentry>:
ffffffffc02058d8:	7139                	addi	sp,sp,-64
ffffffffc02058da:	e852                	sd	s4,16(sp)
ffffffffc02058dc:	00091a17          	auipc	s4,0x91
ffffffffc02058e0:	fe4a0a13          	addi	s4,s4,-28 # ffffffffc02968c0 <current>
ffffffffc02058e4:	000a3703          	ld	a4,0(s4)
ffffffffc02058e8:	ec4e                	sd	s3,24(sp)
ffffffffc02058ea:	89aa                	mv	s3,a0
ffffffffc02058ec:	10800513          	li	a0,264
ffffffffc02058f0:	f426                	sd	s1,40(sp)
ffffffffc02058f2:	f04a                	sd	s2,32(sp)
ffffffffc02058f4:	fc06                	sd	ra,56(sp)
ffffffffc02058f6:	f822                	sd	s0,48(sp)
ffffffffc02058f8:	e456                	sd	s5,8(sp)
ffffffffc02058fa:	7704                	ld	s1,40(a4)
ffffffffc02058fc:	892e                	mv	s2,a1
ffffffffc02058fe:	e90fc0ef          	jal	ra,ffffffffc0201f8e <kmalloc>
ffffffffc0205902:	c169                	beqz	a0,ffffffffc02059c4 <sysfile_getdirentry+0xec>
ffffffffc0205904:	842a                	mv	s0,a0
ffffffffc0205906:	c8c1                	beqz	s1,ffffffffc0205996 <sysfile_getdirentry+0xbe>
ffffffffc0205908:	03848a93          	addi	s5,s1,56
ffffffffc020590c:	8556                	mv	a0,s5
ffffffffc020590e:	c57fe0ef          	jal	ra,ffffffffc0204564 <down>
ffffffffc0205912:	000a3783          	ld	a5,0(s4)
ffffffffc0205916:	c399                	beqz	a5,ffffffffc020591c <sysfile_getdirentry+0x44>
ffffffffc0205918:	43dc                	lw	a5,4(a5)
ffffffffc020591a:	c8bc                	sw	a5,80(s1)
ffffffffc020591c:	4705                	li	a4,1
ffffffffc020591e:	46a1                	li	a3,8
ffffffffc0205920:	864a                	mv	a2,s2
ffffffffc0205922:	85a2                	mv	a1,s0
ffffffffc0205924:	8526                	mv	a0,s1
ffffffffc0205926:	a01fe0ef          	jal	ra,ffffffffc0204326 <copy_from_user>
ffffffffc020592a:	e505                	bnez	a0,ffffffffc0205952 <sysfile_getdirentry+0x7a>
ffffffffc020592c:	8556                	mv	a0,s5
ffffffffc020592e:	c33fe0ef          	jal	ra,ffffffffc0204560 <up>
ffffffffc0205932:	59f5                	li	s3,-3
ffffffffc0205934:	0404a823          	sw	zero,80(s1)
ffffffffc0205938:	8522                	mv	a0,s0
ffffffffc020593a:	f04fc0ef          	jal	ra,ffffffffc020203e <kfree>
ffffffffc020593e:	70e2                	ld	ra,56(sp)
ffffffffc0205940:	7442                	ld	s0,48(sp)
ffffffffc0205942:	74a2                	ld	s1,40(sp)
ffffffffc0205944:	7902                	ld	s2,32(sp)
ffffffffc0205946:	6a42                	ld	s4,16(sp)
ffffffffc0205948:	6aa2                	ld	s5,8(sp)
ffffffffc020594a:	854e                	mv	a0,s3
ffffffffc020594c:	69e2                	ld	s3,24(sp)
ffffffffc020594e:	6121                	addi	sp,sp,64
ffffffffc0205950:	8082                	ret
ffffffffc0205952:	8556                	mv	a0,s5
ffffffffc0205954:	c0dfe0ef          	jal	ra,ffffffffc0204560 <up>
ffffffffc0205958:	854e                	mv	a0,s3
ffffffffc020595a:	85a2                	mv	a1,s0
ffffffffc020595c:	0404a823          	sw	zero,80(s1)
ffffffffc0205960:	ef0ff0ef          	jal	ra,ffffffffc0205050 <file_getdirentry>
ffffffffc0205964:	89aa                	mv	s3,a0
ffffffffc0205966:	f969                	bnez	a0,ffffffffc0205938 <sysfile_getdirentry+0x60>
ffffffffc0205968:	8556                	mv	a0,s5
ffffffffc020596a:	bfbfe0ef          	jal	ra,ffffffffc0204564 <down>
ffffffffc020596e:	000a3783          	ld	a5,0(s4)
ffffffffc0205972:	c399                	beqz	a5,ffffffffc0205978 <sysfile_getdirentry+0xa0>
ffffffffc0205974:	43dc                	lw	a5,4(a5)
ffffffffc0205976:	c8bc                	sw	a5,80(s1)
ffffffffc0205978:	10800693          	li	a3,264
ffffffffc020597c:	8622                	mv	a2,s0
ffffffffc020597e:	85ca                	mv	a1,s2
ffffffffc0205980:	8526                	mv	a0,s1
ffffffffc0205982:	9d9fe0ef          	jal	ra,ffffffffc020435a <copy_to_user>
ffffffffc0205986:	e111                	bnez	a0,ffffffffc020598a <sysfile_getdirentry+0xb2>
ffffffffc0205988:	59f5                	li	s3,-3
ffffffffc020598a:	8556                	mv	a0,s5
ffffffffc020598c:	bd5fe0ef          	jal	ra,ffffffffc0204560 <up>
ffffffffc0205990:	0404a823          	sw	zero,80(s1)
ffffffffc0205994:	b755                	j	ffffffffc0205938 <sysfile_getdirentry+0x60>
ffffffffc0205996:	85aa                	mv	a1,a0
ffffffffc0205998:	4705                	li	a4,1
ffffffffc020599a:	46a1                	li	a3,8
ffffffffc020599c:	864a                	mv	a2,s2
ffffffffc020599e:	4501                	li	a0,0
ffffffffc02059a0:	987fe0ef          	jal	ra,ffffffffc0204326 <copy_from_user>
ffffffffc02059a4:	cd11                	beqz	a0,ffffffffc02059c0 <sysfile_getdirentry+0xe8>
ffffffffc02059a6:	854e                	mv	a0,s3
ffffffffc02059a8:	85a2                	mv	a1,s0
ffffffffc02059aa:	ea6ff0ef          	jal	ra,ffffffffc0205050 <file_getdirentry>
ffffffffc02059ae:	89aa                	mv	s3,a0
ffffffffc02059b0:	f541                	bnez	a0,ffffffffc0205938 <sysfile_getdirentry+0x60>
ffffffffc02059b2:	10800693          	li	a3,264
ffffffffc02059b6:	8622                	mv	a2,s0
ffffffffc02059b8:	85ca                	mv	a1,s2
ffffffffc02059ba:	9a1fe0ef          	jal	ra,ffffffffc020435a <copy_to_user>
ffffffffc02059be:	fd2d                	bnez	a0,ffffffffc0205938 <sysfile_getdirentry+0x60>
ffffffffc02059c0:	59f5                	li	s3,-3
ffffffffc02059c2:	bf9d                	j	ffffffffc0205938 <sysfile_getdirentry+0x60>
ffffffffc02059c4:	59f1                	li	s3,-4
ffffffffc02059c6:	bfa5                	j	ffffffffc020593e <sysfile_getdirentry+0x66>

ffffffffc02059c8 <sysfile_dup>:
ffffffffc02059c8:	f6eff06f          	j	ffffffffc0205136 <file_dup>

ffffffffc02059cc <kernel_thread_entry>:
ffffffffc02059cc:	8526                	mv	a0,s1
ffffffffc02059ce:	9402                	jalr	s0
ffffffffc02059d0:	5e4000ef          	jal	ra,ffffffffc0205fb4 <do_exit>

ffffffffc02059d4 <alloc_proc>:
ffffffffc02059d4:	1141                	addi	sp,sp,-16
ffffffffc02059d6:	15000513          	li	a0,336
ffffffffc02059da:	e022                	sd	s0,0(sp)
ffffffffc02059dc:	e406                	sd	ra,8(sp)
ffffffffc02059de:	db0fc0ef          	jal	ra,ffffffffc0201f8e <kmalloc>
ffffffffc02059e2:	842a                	mv	s0,a0
ffffffffc02059e4:	c141                	beqz	a0,ffffffffc0205a64 <alloc_proc+0x90>
ffffffffc02059e6:	57fd                	li	a5,-1
ffffffffc02059e8:	1782                	slli	a5,a5,0x20
ffffffffc02059ea:	e11c                	sd	a5,0(a0)
ffffffffc02059ec:	07000613          	li	a2,112
ffffffffc02059f0:	4581                	li	a1,0
ffffffffc02059f2:	00052423          	sw	zero,8(a0)
ffffffffc02059f6:	00053823          	sd	zero,16(a0)
ffffffffc02059fa:	00053c23          	sd	zero,24(a0)
ffffffffc02059fe:	02053023          	sd	zero,32(a0)
ffffffffc0205a02:	02053423          	sd	zero,40(a0)
ffffffffc0205a06:	03050513          	addi	a0,a0,48
ffffffffc0205a0a:	29f050ef          	jal	ra,ffffffffc020b4a8 <memset>
ffffffffc0205a0e:	00091797          	auipc	a5,0x91
ffffffffc0205a12:	e827b783          	ld	a5,-382(a5) # ffffffffc0296890 <boot_pgdir_pa>
ffffffffc0205a16:	f45c                	sd	a5,168(s0)
ffffffffc0205a18:	0a043023          	sd	zero,160(s0)
ffffffffc0205a1c:	0a042823          	sw	zero,176(s0)
ffffffffc0205a20:	463d                	li	a2,15
ffffffffc0205a22:	4581                	li	a1,0
ffffffffc0205a24:	0b440513          	addi	a0,s0,180
ffffffffc0205a28:	281050ef          	jal	ra,ffffffffc020b4a8 <memset>
ffffffffc0205a2c:	11040793          	addi	a5,s0,272
ffffffffc0205a30:	0e042623          	sw	zero,236(s0)
ffffffffc0205a34:	0e043c23          	sd	zero,248(s0)
ffffffffc0205a38:	10043023          	sd	zero,256(s0)
ffffffffc0205a3c:	0e043823          	sd	zero,240(s0)
ffffffffc0205a40:	10043423          	sd	zero,264(s0)
ffffffffc0205a44:	10f43c23          	sd	a5,280(s0)
ffffffffc0205a48:	10f43823          	sd	a5,272(s0)
ffffffffc0205a4c:	12042023          	sw	zero,288(s0)
ffffffffc0205a50:	12043423          	sd	zero,296(s0)
ffffffffc0205a54:	12043823          	sd	zero,304(s0)
ffffffffc0205a58:	12043c23          	sd	zero,312(s0)
ffffffffc0205a5c:	14043023          	sd	zero,320(s0)
ffffffffc0205a60:	14043423          	sd	zero,328(s0)
ffffffffc0205a64:	60a2                	ld	ra,8(sp)
ffffffffc0205a66:	8522                	mv	a0,s0
ffffffffc0205a68:	6402                	ld	s0,0(sp)
ffffffffc0205a6a:	0141                	addi	sp,sp,16
ffffffffc0205a6c:	8082                	ret

ffffffffc0205a6e <forkret>:
ffffffffc0205a6e:	00091797          	auipc	a5,0x91
ffffffffc0205a72:	e527b783          	ld	a5,-430(a5) # ffffffffc02968c0 <current>
ffffffffc0205a76:	73c8                	ld	a0,160(a5)
ffffffffc0205a78:	833fb06f          	j	ffffffffc02012aa <forkrets>

ffffffffc0205a7c <put_pgdir.isra.0>:
ffffffffc0205a7c:	1141                	addi	sp,sp,-16
ffffffffc0205a7e:	e406                	sd	ra,8(sp)
ffffffffc0205a80:	c02007b7          	lui	a5,0xc0200
ffffffffc0205a84:	02f56e63          	bltu	a0,a5,ffffffffc0205ac0 <put_pgdir.isra.0+0x44>
ffffffffc0205a88:	00091697          	auipc	a3,0x91
ffffffffc0205a8c:	e306b683          	ld	a3,-464(a3) # ffffffffc02968b8 <va_pa_offset>
ffffffffc0205a90:	8d15                	sub	a0,a0,a3
ffffffffc0205a92:	8131                	srli	a0,a0,0xc
ffffffffc0205a94:	00091797          	auipc	a5,0x91
ffffffffc0205a98:	e0c7b783          	ld	a5,-500(a5) # ffffffffc02968a0 <npage>
ffffffffc0205a9c:	02f57f63          	bgeu	a0,a5,ffffffffc0205ada <put_pgdir.isra.0+0x5e>
ffffffffc0205aa0:	0000a697          	auipc	a3,0xa
ffffffffc0205aa4:	cf06b683          	ld	a3,-784(a3) # ffffffffc020f790 <nbase>
ffffffffc0205aa8:	60a2                	ld	ra,8(sp)
ffffffffc0205aaa:	8d15                	sub	a0,a0,a3
ffffffffc0205aac:	00091797          	auipc	a5,0x91
ffffffffc0205ab0:	dfc7b783          	ld	a5,-516(a5) # ffffffffc02968a8 <pages>
ffffffffc0205ab4:	051a                	slli	a0,a0,0x6
ffffffffc0205ab6:	4585                	li	a1,1
ffffffffc0205ab8:	953e                	add	a0,a0,a5
ffffffffc0205aba:	0141                	addi	sp,sp,16
ffffffffc0205abc:	eeefc06f          	j	ffffffffc02021aa <free_pages>
ffffffffc0205ac0:	86aa                	mv	a3,a0
ffffffffc0205ac2:	00007617          	auipc	a2,0x7
ffffffffc0205ac6:	a9660613          	addi	a2,a2,-1386 # ffffffffc020c558 <default_pmm_manager+0xe0>
ffffffffc0205aca:	07700593          	li	a1,119
ffffffffc0205ace:	00007517          	auipc	a0,0x7
ffffffffc0205ad2:	a0a50513          	addi	a0,a0,-1526 # ffffffffc020c4d8 <default_pmm_manager+0x60>
ffffffffc0205ad6:	9c9fa0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0205ada:	00007617          	auipc	a2,0x7
ffffffffc0205ade:	aa660613          	addi	a2,a2,-1370 # ffffffffc020c580 <default_pmm_manager+0x108>
ffffffffc0205ae2:	06900593          	li	a1,105
ffffffffc0205ae6:	00007517          	auipc	a0,0x7
ffffffffc0205aea:	9f250513          	addi	a0,a0,-1550 # ffffffffc020c4d8 <default_pmm_manager+0x60>
ffffffffc0205aee:	9b1fa0ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc0205af2 <proc_run>:
ffffffffc0205af2:	7179                	addi	sp,sp,-48
ffffffffc0205af4:	ec4a                	sd	s2,24(sp)
ffffffffc0205af6:	00091917          	auipc	s2,0x91
ffffffffc0205afa:	dca90913          	addi	s2,s2,-566 # ffffffffc02968c0 <current>
ffffffffc0205afe:	f026                	sd	s1,32(sp)
ffffffffc0205b00:	00093483          	ld	s1,0(s2)
ffffffffc0205b04:	f406                	sd	ra,40(sp)
ffffffffc0205b06:	e84e                	sd	s3,16(sp)
ffffffffc0205b08:	02a48a63          	beq	s1,a0,ffffffffc0205b3c <proc_run+0x4a>
ffffffffc0205b0c:	100027f3          	csrr	a5,sstatus
ffffffffc0205b10:	8b89                	andi	a5,a5,2
ffffffffc0205b12:	4981                	li	s3,0
ffffffffc0205b14:	e3a9                	bnez	a5,ffffffffc0205b56 <proc_run+0x64>
ffffffffc0205b16:	755c                	ld	a5,168(a0)
ffffffffc0205b18:	577d                	li	a4,-1
ffffffffc0205b1a:	177e                	slli	a4,a4,0x3f
ffffffffc0205b1c:	83b1                	srli	a5,a5,0xc
ffffffffc0205b1e:	00a93023          	sd	a0,0(s2)
ffffffffc0205b22:	8fd9                	or	a5,a5,a4
ffffffffc0205b24:	18079073          	csrw	satp,a5
ffffffffc0205b28:	12000073          	sfence.vma
ffffffffc0205b2c:	03050593          	addi	a1,a0,48
ffffffffc0205b30:	03048513          	addi	a0,s1,48
ffffffffc0205b34:	5b2010ef          	jal	ra,ffffffffc02070e6 <switch_to>
ffffffffc0205b38:	00099863          	bnez	s3,ffffffffc0205b48 <proc_run+0x56>
ffffffffc0205b3c:	70a2                	ld	ra,40(sp)
ffffffffc0205b3e:	7482                	ld	s1,32(sp)
ffffffffc0205b40:	6962                	ld	s2,24(sp)
ffffffffc0205b42:	69c2                	ld	s3,16(sp)
ffffffffc0205b44:	6145                	addi	sp,sp,48
ffffffffc0205b46:	8082                	ret
ffffffffc0205b48:	70a2                	ld	ra,40(sp)
ffffffffc0205b4a:	7482                	ld	s1,32(sp)
ffffffffc0205b4c:	6962                	ld	s2,24(sp)
ffffffffc0205b4e:	69c2                	ld	s3,16(sp)
ffffffffc0205b50:	6145                	addi	sp,sp,48
ffffffffc0205b52:	91afb06f          	j	ffffffffc0200c6c <intr_enable>
ffffffffc0205b56:	e42a                	sd	a0,8(sp)
ffffffffc0205b58:	91afb0ef          	jal	ra,ffffffffc0200c72 <intr_disable>
ffffffffc0205b5c:	6522                	ld	a0,8(sp)
ffffffffc0205b5e:	4985                	li	s3,1
ffffffffc0205b60:	bf5d                	j	ffffffffc0205b16 <proc_run+0x24>

ffffffffc0205b62 <do_fork>:
ffffffffc0205b62:	7119                	addi	sp,sp,-128
ffffffffc0205b64:	f0ca                	sd	s2,96(sp)
ffffffffc0205b66:	00091917          	auipc	s2,0x91
ffffffffc0205b6a:	d7290913          	addi	s2,s2,-654 # ffffffffc02968d8 <nr_process>
ffffffffc0205b6e:	00092703          	lw	a4,0(s2)
ffffffffc0205b72:	fc86                	sd	ra,120(sp)
ffffffffc0205b74:	f8a2                	sd	s0,112(sp)
ffffffffc0205b76:	f4a6                	sd	s1,104(sp)
ffffffffc0205b78:	ecce                	sd	s3,88(sp)
ffffffffc0205b7a:	e8d2                	sd	s4,80(sp)
ffffffffc0205b7c:	e4d6                	sd	s5,72(sp)
ffffffffc0205b7e:	e0da                	sd	s6,64(sp)
ffffffffc0205b80:	fc5e                	sd	s7,56(sp)
ffffffffc0205b82:	f862                	sd	s8,48(sp)
ffffffffc0205b84:	f466                	sd	s9,40(sp)
ffffffffc0205b86:	f06a                	sd	s10,32(sp)
ffffffffc0205b88:	ec6e                	sd	s11,24(sp)
ffffffffc0205b8a:	6785                	lui	a5,0x1
ffffffffc0205b8c:	e032                	sd	a2,0(sp)
ffffffffc0205b8e:	32f75663          	bge	a4,a5,ffffffffc0205eba <do_fork+0x358>
ffffffffc0205b92:	89aa                	mv	s3,a0
ffffffffc0205b94:	8a2e                	mv	s4,a1
ffffffffc0205b96:	e3fff0ef          	jal	ra,ffffffffc02059d4 <alloc_proc>
ffffffffc0205b9a:	842a                	mv	s0,a0
ffffffffc0205b9c:	26050a63          	beqz	a0,ffffffffc0205e10 <do_fork+0x2ae>
ffffffffc0205ba0:	00091d97          	auipc	s11,0x91
ffffffffc0205ba4:	d20d8d93          	addi	s11,s11,-736 # ffffffffc02968c0 <current>
ffffffffc0205ba8:	000db783          	ld	a5,0(s11)
ffffffffc0205bac:	0ec7a703          	lw	a4,236(a5) # 10ec <_binary_bin_swap_img_size-0x6c14>
ffffffffc0205bb0:	f11c                	sd	a5,32(a0)
ffffffffc0205bb2:	30071963          	bnez	a4,ffffffffc0205ec4 <do_fork+0x362>
ffffffffc0205bb6:	4509                	li	a0,2
ffffffffc0205bb8:	db4fc0ef          	jal	ra,ffffffffc020216c <alloc_pages>
ffffffffc0205bbc:	24050763          	beqz	a0,ffffffffc0205e0a <do_fork+0x2a8>
ffffffffc0205bc0:	00091b97          	auipc	s7,0x91
ffffffffc0205bc4:	ce8b8b93          	addi	s7,s7,-792 # ffffffffc02968a8 <pages>
ffffffffc0205bc8:	000bb683          	ld	a3,0(s7)
ffffffffc0205bcc:	00091b17          	auipc	s6,0x91
ffffffffc0205bd0:	cd4b0b13          	addi	s6,s6,-812 # ffffffffc02968a0 <npage>
ffffffffc0205bd4:	0000aa97          	auipc	s5,0xa
ffffffffc0205bd8:	bbcaba83          	ld	s5,-1092(s5) # ffffffffc020f790 <nbase>
ffffffffc0205bdc:	40d506b3          	sub	a3,a0,a3
ffffffffc0205be0:	8699                	srai	a3,a3,0x6
ffffffffc0205be2:	5c7d                	li	s8,-1
ffffffffc0205be4:	000b3783          	ld	a5,0(s6)
ffffffffc0205be8:	96d6                	add	a3,a3,s5
ffffffffc0205bea:	00cc5c13          	srli	s8,s8,0xc
ffffffffc0205bee:	0186f733          	and	a4,a3,s8
ffffffffc0205bf2:	06b2                	slli	a3,a3,0xc
ffffffffc0205bf4:	32f77c63          	bgeu	a4,a5,ffffffffc0205f2c <do_fork+0x3ca>
ffffffffc0205bf8:	000db603          	ld	a2,0(s11)
ffffffffc0205bfc:	00091c97          	auipc	s9,0x91
ffffffffc0205c00:	cbcc8c93          	addi	s9,s9,-836 # ffffffffc02968b8 <va_pa_offset>
ffffffffc0205c04:	000cb703          	ld	a4,0(s9)
ffffffffc0205c08:	7604                	ld	s1,40(a2)
ffffffffc0205c0a:	96ba                	add	a3,a3,a4
ffffffffc0205c0c:	e814                	sd	a3,16(s0)
ffffffffc0205c0e:	c485                	beqz	s1,ffffffffc0205c36 <do_fork+0xd4>
ffffffffc0205c10:	1009f713          	andi	a4,s3,256
ffffffffc0205c14:	20070063          	beqz	a4,ffffffffc0205e14 <do_fork+0x2b2>
ffffffffc0205c18:	5898                	lw	a4,48(s1)
ffffffffc0205c1a:	6c94                	ld	a3,24(s1)
ffffffffc0205c1c:	c0200637          	lui	a2,0xc0200
ffffffffc0205c20:	2705                	addiw	a4,a4,1
ffffffffc0205c22:	d898                	sw	a4,48(s1)
ffffffffc0205c24:	f404                	sd	s1,40(s0)
ffffffffc0205c26:	2ac6ef63          	bltu	a3,a2,ffffffffc0205ee4 <do_fork+0x382>
ffffffffc0205c2a:	000cb783          	ld	a5,0(s9)
ffffffffc0205c2e:	000db603          	ld	a2,0(s11)
ffffffffc0205c32:	8e9d                	sub	a3,a3,a5
ffffffffc0205c34:	f454                	sd	a3,168(s0)
ffffffffc0205c36:	14863c03          	ld	s8,328(a2) # ffffffffc0200148 <readline+0x96>
ffffffffc0205c3a:	300c0563          	beqz	s8,ffffffffc0205f44 <do_fork+0x3e2>
ffffffffc0205c3e:	00b9d993          	srli	s3,s3,0xb
ffffffffc0205c42:	0019f993          	andi	s3,s3,1
ffffffffc0205c46:	16098e63          	beqz	s3,ffffffffc0205dc2 <do_fork+0x260>
ffffffffc0205c4a:	010c2783          	lw	a5,16(s8)
ffffffffc0205c4e:	6818                	ld	a4,16(s0)
ffffffffc0205c50:	6602                	ld	a2,0(sp)
ffffffffc0205c52:	2785                	addiw	a5,a5,1
ffffffffc0205c54:	00fc2823          	sw	a5,16(s8)
ffffffffc0205c58:	6789                	lui	a5,0x2
ffffffffc0205c5a:	ee078793          	addi	a5,a5,-288 # 1ee0 <_binary_bin_swap_img_size-0x5e20>
ffffffffc0205c5e:	973e                	add	a4,a4,a5
ffffffffc0205c60:	15843423          	sd	s8,328(s0)
ffffffffc0205c64:	f058                	sd	a4,160(s0)
ffffffffc0205c66:	87ba                	mv	a5,a4
ffffffffc0205c68:	12060893          	addi	a7,a2,288
ffffffffc0205c6c:	00063803          	ld	a6,0(a2)
ffffffffc0205c70:	6608                	ld	a0,8(a2)
ffffffffc0205c72:	6a0c                	ld	a1,16(a2)
ffffffffc0205c74:	6e14                	ld	a3,24(a2)
ffffffffc0205c76:	0107b023          	sd	a6,0(a5)
ffffffffc0205c7a:	e788                	sd	a0,8(a5)
ffffffffc0205c7c:	eb8c                	sd	a1,16(a5)
ffffffffc0205c7e:	ef94                	sd	a3,24(a5)
ffffffffc0205c80:	02060613          	addi	a2,a2,32
ffffffffc0205c84:	02078793          	addi	a5,a5,32
ffffffffc0205c88:	ff1612e3          	bne	a2,a7,ffffffffc0205c6c <do_fork+0x10a>
ffffffffc0205c8c:	04073823          	sd	zero,80(a4)
ffffffffc0205c90:	120a0763          	beqz	s4,ffffffffc0205dbe <do_fork+0x25c>
ffffffffc0205c94:	0008b817          	auipc	a6,0x8b
ffffffffc0205c98:	3c480813          	addi	a6,a6,964 # ffffffffc0291058 <last_pid.1>
ffffffffc0205c9c:	00082783          	lw	a5,0(a6)
ffffffffc0205ca0:	01473823          	sd	s4,16(a4)
ffffffffc0205ca4:	00000697          	auipc	a3,0x0
ffffffffc0205ca8:	dca68693          	addi	a3,a3,-566 # ffffffffc0205a6e <forkret>
ffffffffc0205cac:	0017851b          	addiw	a0,a5,1
ffffffffc0205cb0:	f814                	sd	a3,48(s0)
ffffffffc0205cb2:	fc18                	sd	a4,56(s0)
ffffffffc0205cb4:	00a82023          	sw	a0,0(a6)
ffffffffc0205cb8:	6789                	lui	a5,0x2
ffffffffc0205cba:	08f55b63          	bge	a0,a5,ffffffffc0205d50 <do_fork+0x1ee>
ffffffffc0205cbe:	0008b317          	auipc	t1,0x8b
ffffffffc0205cc2:	39e30313          	addi	t1,t1,926 # ffffffffc029105c <next_safe.0>
ffffffffc0205cc6:	00032783          	lw	a5,0(t1)
ffffffffc0205cca:	00090497          	auipc	s1,0x90
ffffffffc0205cce:	af648493          	addi	s1,s1,-1290 # ffffffffc02957c0 <proc_list>
ffffffffc0205cd2:	08f55763          	bge	a0,a5,ffffffffc0205d60 <do_fork+0x1fe>
ffffffffc0205cd6:	c048                	sw	a0,4(s0)
ffffffffc0205cd8:	45a9                	li	a1,10
ffffffffc0205cda:	2501                	sext.w	a0,a0
ffffffffc0205cdc:	298050ef          	jal	ra,ffffffffc020af74 <hash32>
ffffffffc0205ce0:	02051793          	slli	a5,a0,0x20
ffffffffc0205ce4:	01c7d513          	srli	a0,a5,0x1c
ffffffffc0205ce8:	0008c797          	auipc	a5,0x8c
ffffffffc0205cec:	ad878793          	addi	a5,a5,-1320 # ffffffffc02917c0 <hash_list>
ffffffffc0205cf0:	953e                	add	a0,a0,a5
ffffffffc0205cf2:	650c                	ld	a1,8(a0)
ffffffffc0205cf4:	7014                	ld	a3,32(s0)
ffffffffc0205cf6:	0d840793          	addi	a5,s0,216
ffffffffc0205cfa:	e19c                	sd	a5,0(a1)
ffffffffc0205cfc:	6490                	ld	a2,8(s1)
ffffffffc0205cfe:	e51c                	sd	a5,8(a0)
ffffffffc0205d00:	7af8                	ld	a4,240(a3)
ffffffffc0205d02:	0c840793          	addi	a5,s0,200
ffffffffc0205d06:	f06c                	sd	a1,224(s0)
ffffffffc0205d08:	ec68                	sd	a0,216(s0)
ffffffffc0205d0a:	e21c                	sd	a5,0(a2)
ffffffffc0205d0c:	e49c                	sd	a5,8(s1)
ffffffffc0205d0e:	e870                	sd	a2,208(s0)
ffffffffc0205d10:	e464                	sd	s1,200(s0)
ffffffffc0205d12:	0e043c23          	sd	zero,248(s0)
ffffffffc0205d16:	10e43023          	sd	a4,256(s0)
ffffffffc0205d1a:	c311                	beqz	a4,ffffffffc0205d1e <do_fork+0x1bc>
ffffffffc0205d1c:	ff60                	sd	s0,248(a4)
ffffffffc0205d1e:	00092783          	lw	a5,0(s2)
ffffffffc0205d22:	8522                	mv	a0,s0
ffffffffc0205d24:	fae0                	sd	s0,240(a3)
ffffffffc0205d26:	2785                	addiw	a5,a5,1
ffffffffc0205d28:	00f92023          	sw	a5,0(s2)
ffffffffc0205d2c:	55e010ef          	jal	ra,ffffffffc020728a <wakeup_proc>
ffffffffc0205d30:	4048                	lw	a0,4(s0)
ffffffffc0205d32:	70e6                	ld	ra,120(sp)
ffffffffc0205d34:	7446                	ld	s0,112(sp)
ffffffffc0205d36:	74a6                	ld	s1,104(sp)
ffffffffc0205d38:	7906                	ld	s2,96(sp)
ffffffffc0205d3a:	69e6                	ld	s3,88(sp)
ffffffffc0205d3c:	6a46                	ld	s4,80(sp)
ffffffffc0205d3e:	6aa6                	ld	s5,72(sp)
ffffffffc0205d40:	6b06                	ld	s6,64(sp)
ffffffffc0205d42:	7be2                	ld	s7,56(sp)
ffffffffc0205d44:	7c42                	ld	s8,48(sp)
ffffffffc0205d46:	7ca2                	ld	s9,40(sp)
ffffffffc0205d48:	7d02                	ld	s10,32(sp)
ffffffffc0205d4a:	6de2                	ld	s11,24(sp)
ffffffffc0205d4c:	6109                	addi	sp,sp,128
ffffffffc0205d4e:	8082                	ret
ffffffffc0205d50:	4785                	li	a5,1
ffffffffc0205d52:	00f82023          	sw	a5,0(a6)
ffffffffc0205d56:	4505                	li	a0,1
ffffffffc0205d58:	0008b317          	auipc	t1,0x8b
ffffffffc0205d5c:	30430313          	addi	t1,t1,772 # ffffffffc029105c <next_safe.0>
ffffffffc0205d60:	00090497          	auipc	s1,0x90
ffffffffc0205d64:	a6048493          	addi	s1,s1,-1440 # ffffffffc02957c0 <proc_list>
ffffffffc0205d68:	0084be03          	ld	t3,8(s1)
ffffffffc0205d6c:	6789                	lui	a5,0x2
ffffffffc0205d6e:	00f32023          	sw	a5,0(t1)
ffffffffc0205d72:	86aa                	mv	a3,a0
ffffffffc0205d74:	4581                	li	a1,0
ffffffffc0205d76:	6e89                	lui	t4,0x2
ffffffffc0205d78:	129e0c63          	beq	t3,s1,ffffffffc0205eb0 <do_fork+0x34e>
ffffffffc0205d7c:	88ae                	mv	a7,a1
ffffffffc0205d7e:	87f2                	mv	a5,t3
ffffffffc0205d80:	6609                	lui	a2,0x2
ffffffffc0205d82:	a811                	j	ffffffffc0205d96 <do_fork+0x234>
ffffffffc0205d84:	00e6d663          	bge	a3,a4,ffffffffc0205d90 <do_fork+0x22e>
ffffffffc0205d88:	00c75463          	bge	a4,a2,ffffffffc0205d90 <do_fork+0x22e>
ffffffffc0205d8c:	863a                	mv	a2,a4
ffffffffc0205d8e:	4885                	li	a7,1
ffffffffc0205d90:	679c                	ld	a5,8(a5)
ffffffffc0205d92:	00978d63          	beq	a5,s1,ffffffffc0205dac <do_fork+0x24a>
ffffffffc0205d96:	f3c7a703          	lw	a4,-196(a5) # 1f3c <_binary_bin_swap_img_size-0x5dc4>
ffffffffc0205d9a:	fed715e3          	bne	a4,a3,ffffffffc0205d84 <do_fork+0x222>
ffffffffc0205d9e:	2685                	addiw	a3,a3,1
ffffffffc0205da0:	0ec6d863          	bge	a3,a2,ffffffffc0205e90 <do_fork+0x32e>
ffffffffc0205da4:	679c                	ld	a5,8(a5)
ffffffffc0205da6:	4585                	li	a1,1
ffffffffc0205da8:	fe9797e3          	bne	a5,s1,ffffffffc0205d96 <do_fork+0x234>
ffffffffc0205dac:	c581                	beqz	a1,ffffffffc0205db4 <do_fork+0x252>
ffffffffc0205dae:	00d82023          	sw	a3,0(a6)
ffffffffc0205db2:	8536                	mv	a0,a3
ffffffffc0205db4:	f20881e3          	beqz	a7,ffffffffc0205cd6 <do_fork+0x174>
ffffffffc0205db8:	00c32023          	sw	a2,0(t1)
ffffffffc0205dbc:	bf29                	j	ffffffffc0205cd6 <do_fork+0x174>
ffffffffc0205dbe:	8a3a                	mv	s4,a4
ffffffffc0205dc0:	bdd1                	j	ffffffffc0205c94 <do_fork+0x132>
ffffffffc0205dc2:	c0cff0ef          	jal	ra,ffffffffc02051ce <files_create>
ffffffffc0205dc6:	89aa                	mv	s3,a0
ffffffffc0205dc8:	c911                	beqz	a0,ffffffffc0205ddc <do_fork+0x27a>
ffffffffc0205dca:	85e2                	mv	a1,s8
ffffffffc0205dcc:	d3aff0ef          	jal	ra,ffffffffc0205306 <dup_files>
ffffffffc0205dd0:	8c4e                	mv	s8,s3
ffffffffc0205dd2:	e6050ce3          	beqz	a0,ffffffffc0205c4a <do_fork+0xe8>
ffffffffc0205dd6:	854e                	mv	a0,s3
ffffffffc0205dd8:	c2cff0ef          	jal	ra,ffffffffc0205204 <files_destroy>
ffffffffc0205ddc:	6814                	ld	a3,16(s0)
ffffffffc0205dde:	c02007b7          	lui	a5,0xc0200
ffffffffc0205de2:	12f6e963          	bltu	a3,a5,ffffffffc0205f14 <do_fork+0x3b2>
ffffffffc0205de6:	000cb783          	ld	a5,0(s9)
ffffffffc0205dea:	000b3703          	ld	a4,0(s6)
ffffffffc0205dee:	40f687b3          	sub	a5,a3,a5
ffffffffc0205df2:	83b1                	srli	a5,a5,0xc
ffffffffc0205df4:	10e7f463          	bgeu	a5,a4,ffffffffc0205efc <do_fork+0x39a>
ffffffffc0205df8:	000bb503          	ld	a0,0(s7)
ffffffffc0205dfc:	415787b3          	sub	a5,a5,s5
ffffffffc0205e00:	079a                	slli	a5,a5,0x6
ffffffffc0205e02:	4589                	li	a1,2
ffffffffc0205e04:	953e                	add	a0,a0,a5
ffffffffc0205e06:	ba4fc0ef          	jal	ra,ffffffffc02021aa <free_pages>
ffffffffc0205e0a:	8522                	mv	a0,s0
ffffffffc0205e0c:	a32fc0ef          	jal	ra,ffffffffc020203e <kfree>
ffffffffc0205e10:	5571                	li	a0,-4
ffffffffc0205e12:	b705                	j	ffffffffc0205d32 <do_fork+0x1d0>
ffffffffc0205e14:	df5fd0ef          	jal	ra,ffffffffc0203c08 <mm_create>
ffffffffc0205e18:	8d2a                	mv	s10,a0
ffffffffc0205e1a:	d169                	beqz	a0,ffffffffc0205ddc <do_fork+0x27a>
ffffffffc0205e1c:	4505                	li	a0,1
ffffffffc0205e1e:	b4efc0ef          	jal	ra,ffffffffc020216c <alloc_pages>
ffffffffc0205e22:	c159                	beqz	a0,ffffffffc0205ea8 <do_fork+0x346>
ffffffffc0205e24:	000bb683          	ld	a3,0(s7)
ffffffffc0205e28:	000b3703          	ld	a4,0(s6)
ffffffffc0205e2c:	40d506b3          	sub	a3,a0,a3
ffffffffc0205e30:	8699                	srai	a3,a3,0x6
ffffffffc0205e32:	96d6                	add	a3,a3,s5
ffffffffc0205e34:	0186fc33          	and	s8,a3,s8
ffffffffc0205e38:	06b2                	slli	a3,a3,0xc
ffffffffc0205e3a:	0eec7963          	bgeu	s8,a4,ffffffffc0205f2c <do_fork+0x3ca>
ffffffffc0205e3e:	000cbc03          	ld	s8,0(s9)
ffffffffc0205e42:	6605                	lui	a2,0x1
ffffffffc0205e44:	00091597          	auipc	a1,0x91
ffffffffc0205e48:	a545b583          	ld	a1,-1452(a1) # ffffffffc0296898 <boot_pgdir_va>
ffffffffc0205e4c:	9c36                	add	s8,s8,a3
ffffffffc0205e4e:	8562                	mv	a0,s8
ffffffffc0205e50:	6aa050ef          	jal	ra,ffffffffc020b4fa <memcpy>
ffffffffc0205e54:	03848713          	addi	a4,s1,56
ffffffffc0205e58:	853a                	mv	a0,a4
ffffffffc0205e5a:	018d3c23          	sd	s8,24(s10)
ffffffffc0205e5e:	e43a                	sd	a4,8(sp)
ffffffffc0205e60:	f04fe0ef          	jal	ra,ffffffffc0204564 <down>
ffffffffc0205e64:	000db683          	ld	a3,0(s11)
ffffffffc0205e68:	6722                	ld	a4,8(sp)
ffffffffc0205e6a:	c299                	beqz	a3,ffffffffc0205e70 <do_fork+0x30e>
ffffffffc0205e6c:	42d4                	lw	a3,4(a3)
ffffffffc0205e6e:	c8b4                	sw	a3,80(s1)
ffffffffc0205e70:	85a6                	mv	a1,s1
ffffffffc0205e72:	856a                	mv	a0,s10
ffffffffc0205e74:	e43a                	sd	a4,8(sp)
ffffffffc0205e76:	fe3fd0ef          	jal	ra,ffffffffc0203e58 <dup_mmap>
ffffffffc0205e7a:	6722                	ld	a4,8(sp)
ffffffffc0205e7c:	8c2a                	mv	s8,a0
ffffffffc0205e7e:	853a                	mv	a0,a4
ffffffffc0205e80:	ee0fe0ef          	jal	ra,ffffffffc0204560 <up>
ffffffffc0205e84:	0404a823          	sw	zero,80(s1)
ffffffffc0205e88:	000c1963          	bnez	s8,ffffffffc0205e9a <do_fork+0x338>
ffffffffc0205e8c:	84ea                	mv	s1,s10
ffffffffc0205e8e:	b369                	j	ffffffffc0205c18 <do_fork+0xb6>
ffffffffc0205e90:	01d6c363          	blt	a3,t4,ffffffffc0205e96 <do_fork+0x334>
ffffffffc0205e94:	4685                	li	a3,1
ffffffffc0205e96:	4585                	li	a1,1
ffffffffc0205e98:	b5c5                	j	ffffffffc0205d78 <do_fork+0x216>
ffffffffc0205e9a:	856a                	mv	a0,s10
ffffffffc0205e9c:	856fe0ef          	jal	ra,ffffffffc0203ef2 <exit_mmap>
ffffffffc0205ea0:	018d3503          	ld	a0,24(s10)
ffffffffc0205ea4:	bd9ff0ef          	jal	ra,ffffffffc0205a7c <put_pgdir.isra.0>
ffffffffc0205ea8:	856a                	mv	a0,s10
ffffffffc0205eaa:	eadfd0ef          	jal	ra,ffffffffc0203d56 <mm_destroy>
ffffffffc0205eae:	b73d                	j	ffffffffc0205ddc <do_fork+0x27a>
ffffffffc0205eb0:	c599                	beqz	a1,ffffffffc0205ebe <do_fork+0x35c>
ffffffffc0205eb2:	00d82023          	sw	a3,0(a6)
ffffffffc0205eb6:	8536                	mv	a0,a3
ffffffffc0205eb8:	bd39                	j	ffffffffc0205cd6 <do_fork+0x174>
ffffffffc0205eba:	556d                	li	a0,-5
ffffffffc0205ebc:	bd9d                	j	ffffffffc0205d32 <do_fork+0x1d0>
ffffffffc0205ebe:	00082503          	lw	a0,0(a6)
ffffffffc0205ec2:	bd11                	j	ffffffffc0205cd6 <do_fork+0x174>
ffffffffc0205ec4:	00007697          	auipc	a3,0x7
ffffffffc0205ec8:	5cc68693          	addi	a3,a3,1484 # ffffffffc020d490 <CSWTCH.79+0xf0>
ffffffffc0205ecc:	00006617          	auipc	a2,0x6
ffffffffc0205ed0:	ac460613          	addi	a2,a2,-1340 # ffffffffc020b990 <commands+0x210>
ffffffffc0205ed4:	24600593          	li	a1,582
ffffffffc0205ed8:	00007517          	auipc	a0,0x7
ffffffffc0205edc:	5d050513          	addi	a0,a0,1488 # ffffffffc020d4a8 <CSWTCH.79+0x108>
ffffffffc0205ee0:	dbefa0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0205ee4:	00006617          	auipc	a2,0x6
ffffffffc0205ee8:	67460613          	addi	a2,a2,1652 # ffffffffc020c558 <default_pmm_manager+0xe0>
ffffffffc0205eec:	1c100593          	li	a1,449
ffffffffc0205ef0:	00007517          	auipc	a0,0x7
ffffffffc0205ef4:	5b850513          	addi	a0,a0,1464 # ffffffffc020d4a8 <CSWTCH.79+0x108>
ffffffffc0205ef8:	da6fa0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0205efc:	00006617          	auipc	a2,0x6
ffffffffc0205f00:	68460613          	addi	a2,a2,1668 # ffffffffc020c580 <default_pmm_manager+0x108>
ffffffffc0205f04:	06900593          	li	a1,105
ffffffffc0205f08:	00006517          	auipc	a0,0x6
ffffffffc0205f0c:	5d050513          	addi	a0,a0,1488 # ffffffffc020c4d8 <default_pmm_manager+0x60>
ffffffffc0205f10:	d8efa0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0205f14:	00006617          	auipc	a2,0x6
ffffffffc0205f18:	64460613          	addi	a2,a2,1604 # ffffffffc020c558 <default_pmm_manager+0xe0>
ffffffffc0205f1c:	07700593          	li	a1,119
ffffffffc0205f20:	00006517          	auipc	a0,0x6
ffffffffc0205f24:	5b850513          	addi	a0,a0,1464 # ffffffffc020c4d8 <default_pmm_manager+0x60>
ffffffffc0205f28:	d76fa0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0205f2c:	00006617          	auipc	a2,0x6
ffffffffc0205f30:	58460613          	addi	a2,a2,1412 # ffffffffc020c4b0 <default_pmm_manager+0x38>
ffffffffc0205f34:	07100593          	li	a1,113
ffffffffc0205f38:	00006517          	auipc	a0,0x6
ffffffffc0205f3c:	5a050513          	addi	a0,a0,1440 # ffffffffc020c4d8 <default_pmm_manager+0x60>
ffffffffc0205f40:	d5efa0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0205f44:	00007697          	auipc	a3,0x7
ffffffffc0205f48:	57c68693          	addi	a3,a3,1404 # ffffffffc020d4c0 <CSWTCH.79+0x120>
ffffffffc0205f4c:	00006617          	auipc	a2,0x6
ffffffffc0205f50:	a4460613          	addi	a2,a2,-1468 # ffffffffc020b990 <commands+0x210>
ffffffffc0205f54:	1e100593          	li	a1,481
ffffffffc0205f58:	00007517          	auipc	a0,0x7
ffffffffc0205f5c:	55050513          	addi	a0,a0,1360 # ffffffffc020d4a8 <CSWTCH.79+0x108>
ffffffffc0205f60:	d3efa0ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc0205f64 <kernel_thread>:
ffffffffc0205f64:	7129                	addi	sp,sp,-320
ffffffffc0205f66:	fa22                	sd	s0,304(sp)
ffffffffc0205f68:	f626                	sd	s1,296(sp)
ffffffffc0205f6a:	f24a                	sd	s2,288(sp)
ffffffffc0205f6c:	84ae                	mv	s1,a1
ffffffffc0205f6e:	892a                	mv	s2,a0
ffffffffc0205f70:	8432                	mv	s0,a2
ffffffffc0205f72:	4581                	li	a1,0
ffffffffc0205f74:	12000613          	li	a2,288
ffffffffc0205f78:	850a                	mv	a0,sp
ffffffffc0205f7a:	fe06                	sd	ra,312(sp)
ffffffffc0205f7c:	52c050ef          	jal	ra,ffffffffc020b4a8 <memset>
ffffffffc0205f80:	e0ca                	sd	s2,64(sp)
ffffffffc0205f82:	e4a6                	sd	s1,72(sp)
ffffffffc0205f84:	100027f3          	csrr	a5,sstatus
ffffffffc0205f88:	edd7f793          	andi	a5,a5,-291
ffffffffc0205f8c:	1207e793          	ori	a5,a5,288
ffffffffc0205f90:	e23e                	sd	a5,256(sp)
ffffffffc0205f92:	860a                	mv	a2,sp
ffffffffc0205f94:	10046513          	ori	a0,s0,256
ffffffffc0205f98:	00000797          	auipc	a5,0x0
ffffffffc0205f9c:	a3478793          	addi	a5,a5,-1484 # ffffffffc02059cc <kernel_thread_entry>
ffffffffc0205fa0:	4581                	li	a1,0
ffffffffc0205fa2:	e63e                	sd	a5,264(sp)
ffffffffc0205fa4:	bbfff0ef          	jal	ra,ffffffffc0205b62 <do_fork>
ffffffffc0205fa8:	70f2                	ld	ra,312(sp)
ffffffffc0205faa:	7452                	ld	s0,304(sp)
ffffffffc0205fac:	74b2                	ld	s1,296(sp)
ffffffffc0205fae:	7912                	ld	s2,288(sp)
ffffffffc0205fb0:	6131                	addi	sp,sp,320
ffffffffc0205fb2:	8082                	ret

ffffffffc0205fb4 <do_exit>:
ffffffffc0205fb4:	7179                	addi	sp,sp,-48
ffffffffc0205fb6:	f022                	sd	s0,32(sp)
ffffffffc0205fb8:	00091417          	auipc	s0,0x91
ffffffffc0205fbc:	90840413          	addi	s0,s0,-1784 # ffffffffc02968c0 <current>
ffffffffc0205fc0:	601c                	ld	a5,0(s0)
ffffffffc0205fc2:	f406                	sd	ra,40(sp)
ffffffffc0205fc4:	ec26                	sd	s1,24(sp)
ffffffffc0205fc6:	e84a                	sd	s2,16(sp)
ffffffffc0205fc8:	e44e                	sd	s3,8(sp)
ffffffffc0205fca:	e052                	sd	s4,0(sp)
ffffffffc0205fcc:	00091717          	auipc	a4,0x91
ffffffffc0205fd0:	8fc73703          	ld	a4,-1796(a4) # ffffffffc02968c8 <idleproc>
ffffffffc0205fd4:	0ee78763          	beq	a5,a4,ffffffffc02060c2 <do_exit+0x10e>
ffffffffc0205fd8:	00091497          	auipc	s1,0x91
ffffffffc0205fdc:	8f848493          	addi	s1,s1,-1800 # ffffffffc02968d0 <initproc>
ffffffffc0205fe0:	6098                	ld	a4,0(s1)
ffffffffc0205fe2:	10e78763          	beq	a5,a4,ffffffffc02060f0 <do_exit+0x13c>
ffffffffc0205fe6:	0287b983          	ld	s3,40(a5)
ffffffffc0205fea:	892a                	mv	s2,a0
ffffffffc0205fec:	02098e63          	beqz	s3,ffffffffc0206028 <do_exit+0x74>
ffffffffc0205ff0:	00091797          	auipc	a5,0x91
ffffffffc0205ff4:	8a07b783          	ld	a5,-1888(a5) # ffffffffc0296890 <boot_pgdir_pa>
ffffffffc0205ff8:	577d                	li	a4,-1
ffffffffc0205ffa:	177e                	slli	a4,a4,0x3f
ffffffffc0205ffc:	83b1                	srli	a5,a5,0xc
ffffffffc0205ffe:	8fd9                	or	a5,a5,a4
ffffffffc0206000:	18079073          	csrw	satp,a5
ffffffffc0206004:	0309a783          	lw	a5,48(s3)
ffffffffc0206008:	fff7871b          	addiw	a4,a5,-1
ffffffffc020600c:	02e9a823          	sw	a4,48(s3)
ffffffffc0206010:	c769                	beqz	a4,ffffffffc02060da <do_exit+0x126>
ffffffffc0206012:	601c                	ld	a5,0(s0)
ffffffffc0206014:	1487b503          	ld	a0,328(a5)
ffffffffc0206018:	0207b423          	sd	zero,40(a5)
ffffffffc020601c:	c511                	beqz	a0,ffffffffc0206028 <do_exit+0x74>
ffffffffc020601e:	491c                	lw	a5,16(a0)
ffffffffc0206020:	fff7871b          	addiw	a4,a5,-1
ffffffffc0206024:	c918                	sw	a4,16(a0)
ffffffffc0206026:	cb59                	beqz	a4,ffffffffc02060bc <do_exit+0x108>
ffffffffc0206028:	601c                	ld	a5,0(s0)
ffffffffc020602a:	470d                	li	a4,3
ffffffffc020602c:	c398                	sw	a4,0(a5)
ffffffffc020602e:	0f27a423          	sw	s2,232(a5)
ffffffffc0206032:	100027f3          	csrr	a5,sstatus
ffffffffc0206036:	8b89                	andi	a5,a5,2
ffffffffc0206038:	4a01                	li	s4,0
ffffffffc020603a:	e7f9                	bnez	a5,ffffffffc0206108 <do_exit+0x154>
ffffffffc020603c:	6018                	ld	a4,0(s0)
ffffffffc020603e:	800007b7          	lui	a5,0x80000
ffffffffc0206042:	0785                	addi	a5,a5,1
ffffffffc0206044:	7308                	ld	a0,32(a4)
ffffffffc0206046:	0ec52703          	lw	a4,236(a0)
ffffffffc020604a:	0cf70363          	beq	a4,a5,ffffffffc0206110 <do_exit+0x15c>
ffffffffc020604e:	6018                	ld	a4,0(s0)
ffffffffc0206050:	7b7c                	ld	a5,240(a4)
ffffffffc0206052:	c3a1                	beqz	a5,ffffffffc0206092 <do_exit+0xde>
ffffffffc0206054:	800009b7          	lui	s3,0x80000
ffffffffc0206058:	490d                	li	s2,3
ffffffffc020605a:	0985                	addi	s3,s3,1
ffffffffc020605c:	a021                	j	ffffffffc0206064 <do_exit+0xb0>
ffffffffc020605e:	6018                	ld	a4,0(s0)
ffffffffc0206060:	7b7c                	ld	a5,240(a4)
ffffffffc0206062:	cb85                	beqz	a5,ffffffffc0206092 <do_exit+0xde>
ffffffffc0206064:	1007b683          	ld	a3,256(a5) # ffffffff80000100 <_binary_bin_sfs_img_size+0xffffffff7ff8ae00>
ffffffffc0206068:	6088                	ld	a0,0(s1)
ffffffffc020606a:	fb74                	sd	a3,240(a4)
ffffffffc020606c:	7978                	ld	a4,240(a0)
ffffffffc020606e:	0e07bc23          	sd	zero,248(a5)
ffffffffc0206072:	10e7b023          	sd	a4,256(a5)
ffffffffc0206076:	c311                	beqz	a4,ffffffffc020607a <do_exit+0xc6>
ffffffffc0206078:	ff7c                	sd	a5,248(a4)
ffffffffc020607a:	4398                	lw	a4,0(a5)
ffffffffc020607c:	f388                	sd	a0,32(a5)
ffffffffc020607e:	f97c                	sd	a5,240(a0)
ffffffffc0206080:	fd271fe3          	bne	a4,s2,ffffffffc020605e <do_exit+0xaa>
ffffffffc0206084:	0ec52783          	lw	a5,236(a0)
ffffffffc0206088:	fd379be3          	bne	a5,s3,ffffffffc020605e <do_exit+0xaa>
ffffffffc020608c:	1fe010ef          	jal	ra,ffffffffc020728a <wakeup_proc>
ffffffffc0206090:	b7f9                	j	ffffffffc020605e <do_exit+0xaa>
ffffffffc0206092:	020a1263          	bnez	s4,ffffffffc02060b6 <do_exit+0x102>
ffffffffc0206096:	2a6010ef          	jal	ra,ffffffffc020733c <schedule>
ffffffffc020609a:	601c                	ld	a5,0(s0)
ffffffffc020609c:	00007617          	auipc	a2,0x7
ffffffffc02060a0:	45c60613          	addi	a2,a2,1116 # ffffffffc020d4f8 <CSWTCH.79+0x158>
ffffffffc02060a4:	2b200593          	li	a1,690
ffffffffc02060a8:	43d4                	lw	a3,4(a5)
ffffffffc02060aa:	00007517          	auipc	a0,0x7
ffffffffc02060ae:	3fe50513          	addi	a0,a0,1022 # ffffffffc020d4a8 <CSWTCH.79+0x108>
ffffffffc02060b2:	becfa0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc02060b6:	bb7fa0ef          	jal	ra,ffffffffc0200c6c <intr_enable>
ffffffffc02060ba:	bff1                	j	ffffffffc0206096 <do_exit+0xe2>
ffffffffc02060bc:	948ff0ef          	jal	ra,ffffffffc0205204 <files_destroy>
ffffffffc02060c0:	b7a5                	j	ffffffffc0206028 <do_exit+0x74>
ffffffffc02060c2:	00007617          	auipc	a2,0x7
ffffffffc02060c6:	41660613          	addi	a2,a2,1046 # ffffffffc020d4d8 <CSWTCH.79+0x138>
ffffffffc02060ca:	27d00593          	li	a1,637
ffffffffc02060ce:	00007517          	auipc	a0,0x7
ffffffffc02060d2:	3da50513          	addi	a0,a0,986 # ffffffffc020d4a8 <CSWTCH.79+0x108>
ffffffffc02060d6:	bc8fa0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc02060da:	854e                	mv	a0,s3
ffffffffc02060dc:	e17fd0ef          	jal	ra,ffffffffc0203ef2 <exit_mmap>
ffffffffc02060e0:	0189b503          	ld	a0,24(s3) # ffffffff80000018 <_binary_bin_sfs_img_size+0xffffffff7ff8ad18>
ffffffffc02060e4:	999ff0ef          	jal	ra,ffffffffc0205a7c <put_pgdir.isra.0>
ffffffffc02060e8:	854e                	mv	a0,s3
ffffffffc02060ea:	c6dfd0ef          	jal	ra,ffffffffc0203d56 <mm_destroy>
ffffffffc02060ee:	b715                	j	ffffffffc0206012 <do_exit+0x5e>
ffffffffc02060f0:	00007617          	auipc	a2,0x7
ffffffffc02060f4:	3f860613          	addi	a2,a2,1016 # ffffffffc020d4e8 <CSWTCH.79+0x148>
ffffffffc02060f8:	28100593          	li	a1,641
ffffffffc02060fc:	00007517          	auipc	a0,0x7
ffffffffc0206100:	3ac50513          	addi	a0,a0,940 # ffffffffc020d4a8 <CSWTCH.79+0x108>
ffffffffc0206104:	b9afa0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0206108:	b6bfa0ef          	jal	ra,ffffffffc0200c72 <intr_disable>
ffffffffc020610c:	4a05                	li	s4,1
ffffffffc020610e:	b73d                	j	ffffffffc020603c <do_exit+0x88>
ffffffffc0206110:	17a010ef          	jal	ra,ffffffffc020728a <wakeup_proc>
ffffffffc0206114:	bf2d                	j	ffffffffc020604e <do_exit+0x9a>

ffffffffc0206116 <do_wait.part.0>:
ffffffffc0206116:	715d                	addi	sp,sp,-80
ffffffffc0206118:	f84a                	sd	s2,48(sp)
ffffffffc020611a:	f44e                	sd	s3,40(sp)
ffffffffc020611c:	80000937          	lui	s2,0x80000
ffffffffc0206120:	6989                	lui	s3,0x2
ffffffffc0206122:	fc26                	sd	s1,56(sp)
ffffffffc0206124:	f052                	sd	s4,32(sp)
ffffffffc0206126:	ec56                	sd	s5,24(sp)
ffffffffc0206128:	e85a                	sd	s6,16(sp)
ffffffffc020612a:	e45e                	sd	s7,8(sp)
ffffffffc020612c:	e486                	sd	ra,72(sp)
ffffffffc020612e:	e0a2                	sd	s0,64(sp)
ffffffffc0206130:	84aa                	mv	s1,a0
ffffffffc0206132:	8a2e                	mv	s4,a1
ffffffffc0206134:	00090b97          	auipc	s7,0x90
ffffffffc0206138:	78cb8b93          	addi	s7,s7,1932 # ffffffffc02968c0 <current>
ffffffffc020613c:	00050b1b          	sext.w	s6,a0
ffffffffc0206140:	fff50a9b          	addiw	s5,a0,-1
ffffffffc0206144:	19f9                	addi	s3,s3,-2
ffffffffc0206146:	0905                	addi	s2,s2,1
ffffffffc0206148:	ccbd                	beqz	s1,ffffffffc02061c6 <do_wait.part.0+0xb0>
ffffffffc020614a:	0359e863          	bltu	s3,s5,ffffffffc020617a <do_wait.part.0+0x64>
ffffffffc020614e:	45a9                	li	a1,10
ffffffffc0206150:	855a                	mv	a0,s6
ffffffffc0206152:	623040ef          	jal	ra,ffffffffc020af74 <hash32>
ffffffffc0206156:	02051793          	slli	a5,a0,0x20
ffffffffc020615a:	01c7d513          	srli	a0,a5,0x1c
ffffffffc020615e:	0008b797          	auipc	a5,0x8b
ffffffffc0206162:	66278793          	addi	a5,a5,1634 # ffffffffc02917c0 <hash_list>
ffffffffc0206166:	953e                	add	a0,a0,a5
ffffffffc0206168:	842a                	mv	s0,a0
ffffffffc020616a:	a029                	j	ffffffffc0206174 <do_wait.part.0+0x5e>
ffffffffc020616c:	f2c42783          	lw	a5,-212(s0)
ffffffffc0206170:	02978163          	beq	a5,s1,ffffffffc0206192 <do_wait.part.0+0x7c>
ffffffffc0206174:	6400                	ld	s0,8(s0)
ffffffffc0206176:	fe851be3          	bne	a0,s0,ffffffffc020616c <do_wait.part.0+0x56>
ffffffffc020617a:	5579                	li	a0,-2
ffffffffc020617c:	60a6                	ld	ra,72(sp)
ffffffffc020617e:	6406                	ld	s0,64(sp)
ffffffffc0206180:	74e2                	ld	s1,56(sp)
ffffffffc0206182:	7942                	ld	s2,48(sp)
ffffffffc0206184:	79a2                	ld	s3,40(sp)
ffffffffc0206186:	7a02                	ld	s4,32(sp)
ffffffffc0206188:	6ae2                	ld	s5,24(sp)
ffffffffc020618a:	6b42                	ld	s6,16(sp)
ffffffffc020618c:	6ba2                	ld	s7,8(sp)
ffffffffc020618e:	6161                	addi	sp,sp,80
ffffffffc0206190:	8082                	ret
ffffffffc0206192:	000bb683          	ld	a3,0(s7)
ffffffffc0206196:	f4843783          	ld	a5,-184(s0)
ffffffffc020619a:	fed790e3          	bne	a5,a3,ffffffffc020617a <do_wait.part.0+0x64>
ffffffffc020619e:	f2842703          	lw	a4,-216(s0)
ffffffffc02061a2:	478d                	li	a5,3
ffffffffc02061a4:	0ef70b63          	beq	a4,a5,ffffffffc020629a <do_wait.part.0+0x184>
ffffffffc02061a8:	4785                	li	a5,1
ffffffffc02061aa:	c29c                	sw	a5,0(a3)
ffffffffc02061ac:	0f26a623          	sw	s2,236(a3)
ffffffffc02061b0:	18c010ef          	jal	ra,ffffffffc020733c <schedule>
ffffffffc02061b4:	000bb783          	ld	a5,0(s7)
ffffffffc02061b8:	0b07a783          	lw	a5,176(a5)
ffffffffc02061bc:	8b85                	andi	a5,a5,1
ffffffffc02061be:	d7c9                	beqz	a5,ffffffffc0206148 <do_wait.part.0+0x32>
ffffffffc02061c0:	555d                	li	a0,-9
ffffffffc02061c2:	df3ff0ef          	jal	ra,ffffffffc0205fb4 <do_exit>
ffffffffc02061c6:	000bb683          	ld	a3,0(s7)
ffffffffc02061ca:	7ae0                	ld	s0,240(a3)
ffffffffc02061cc:	d45d                	beqz	s0,ffffffffc020617a <do_wait.part.0+0x64>
ffffffffc02061ce:	470d                	li	a4,3
ffffffffc02061d0:	a021                	j	ffffffffc02061d8 <do_wait.part.0+0xc2>
ffffffffc02061d2:	10043403          	ld	s0,256(s0)
ffffffffc02061d6:	d869                	beqz	s0,ffffffffc02061a8 <do_wait.part.0+0x92>
ffffffffc02061d8:	401c                	lw	a5,0(s0)
ffffffffc02061da:	fee79ce3          	bne	a5,a4,ffffffffc02061d2 <do_wait.part.0+0xbc>
ffffffffc02061de:	00090797          	auipc	a5,0x90
ffffffffc02061e2:	6ea7b783          	ld	a5,1770(a5) # ffffffffc02968c8 <idleproc>
ffffffffc02061e6:	0c878963          	beq	a5,s0,ffffffffc02062b8 <do_wait.part.0+0x1a2>
ffffffffc02061ea:	00090797          	auipc	a5,0x90
ffffffffc02061ee:	6e67b783          	ld	a5,1766(a5) # ffffffffc02968d0 <initproc>
ffffffffc02061f2:	0cf40363          	beq	s0,a5,ffffffffc02062b8 <do_wait.part.0+0x1a2>
ffffffffc02061f6:	000a0663          	beqz	s4,ffffffffc0206202 <do_wait.part.0+0xec>
ffffffffc02061fa:	0e842783          	lw	a5,232(s0)
ffffffffc02061fe:	00fa2023          	sw	a5,0(s4)
ffffffffc0206202:	100027f3          	csrr	a5,sstatus
ffffffffc0206206:	8b89                	andi	a5,a5,2
ffffffffc0206208:	4581                	li	a1,0
ffffffffc020620a:	e7c1                	bnez	a5,ffffffffc0206292 <do_wait.part.0+0x17c>
ffffffffc020620c:	6c70                	ld	a2,216(s0)
ffffffffc020620e:	7074                	ld	a3,224(s0)
ffffffffc0206210:	10043703          	ld	a4,256(s0)
ffffffffc0206214:	7c7c                	ld	a5,248(s0)
ffffffffc0206216:	e614                	sd	a3,8(a2)
ffffffffc0206218:	e290                	sd	a2,0(a3)
ffffffffc020621a:	6470                	ld	a2,200(s0)
ffffffffc020621c:	6874                	ld	a3,208(s0)
ffffffffc020621e:	e614                	sd	a3,8(a2)
ffffffffc0206220:	e290                	sd	a2,0(a3)
ffffffffc0206222:	c319                	beqz	a4,ffffffffc0206228 <do_wait.part.0+0x112>
ffffffffc0206224:	ff7c                	sd	a5,248(a4)
ffffffffc0206226:	7c7c                	ld	a5,248(s0)
ffffffffc0206228:	c3b5                	beqz	a5,ffffffffc020628c <do_wait.part.0+0x176>
ffffffffc020622a:	10e7b023          	sd	a4,256(a5)
ffffffffc020622e:	00090717          	auipc	a4,0x90
ffffffffc0206232:	6aa70713          	addi	a4,a4,1706 # ffffffffc02968d8 <nr_process>
ffffffffc0206236:	431c                	lw	a5,0(a4)
ffffffffc0206238:	37fd                	addiw	a5,a5,-1
ffffffffc020623a:	c31c                	sw	a5,0(a4)
ffffffffc020623c:	e5a9                	bnez	a1,ffffffffc0206286 <do_wait.part.0+0x170>
ffffffffc020623e:	6814                	ld	a3,16(s0)
ffffffffc0206240:	c02007b7          	lui	a5,0xc0200
ffffffffc0206244:	04f6ee63          	bltu	a3,a5,ffffffffc02062a0 <do_wait.part.0+0x18a>
ffffffffc0206248:	00090797          	auipc	a5,0x90
ffffffffc020624c:	6707b783          	ld	a5,1648(a5) # ffffffffc02968b8 <va_pa_offset>
ffffffffc0206250:	8e9d                	sub	a3,a3,a5
ffffffffc0206252:	82b1                	srli	a3,a3,0xc
ffffffffc0206254:	00090797          	auipc	a5,0x90
ffffffffc0206258:	64c7b783          	ld	a5,1612(a5) # ffffffffc02968a0 <npage>
ffffffffc020625c:	06f6fa63          	bgeu	a3,a5,ffffffffc02062d0 <do_wait.part.0+0x1ba>
ffffffffc0206260:	00009517          	auipc	a0,0x9
ffffffffc0206264:	53053503          	ld	a0,1328(a0) # ffffffffc020f790 <nbase>
ffffffffc0206268:	8e89                	sub	a3,a3,a0
ffffffffc020626a:	069a                	slli	a3,a3,0x6
ffffffffc020626c:	00090517          	auipc	a0,0x90
ffffffffc0206270:	63c53503          	ld	a0,1596(a0) # ffffffffc02968a8 <pages>
ffffffffc0206274:	9536                	add	a0,a0,a3
ffffffffc0206276:	4589                	li	a1,2
ffffffffc0206278:	f33fb0ef          	jal	ra,ffffffffc02021aa <free_pages>
ffffffffc020627c:	8522                	mv	a0,s0
ffffffffc020627e:	dc1fb0ef          	jal	ra,ffffffffc020203e <kfree>
ffffffffc0206282:	4501                	li	a0,0
ffffffffc0206284:	bde5                	j	ffffffffc020617c <do_wait.part.0+0x66>
ffffffffc0206286:	9e7fa0ef          	jal	ra,ffffffffc0200c6c <intr_enable>
ffffffffc020628a:	bf55                	j	ffffffffc020623e <do_wait.part.0+0x128>
ffffffffc020628c:	701c                	ld	a5,32(s0)
ffffffffc020628e:	fbf8                	sd	a4,240(a5)
ffffffffc0206290:	bf79                	j	ffffffffc020622e <do_wait.part.0+0x118>
ffffffffc0206292:	9e1fa0ef          	jal	ra,ffffffffc0200c72 <intr_disable>
ffffffffc0206296:	4585                	li	a1,1
ffffffffc0206298:	bf95                	j	ffffffffc020620c <do_wait.part.0+0xf6>
ffffffffc020629a:	f2840413          	addi	s0,s0,-216
ffffffffc020629e:	b781                	j	ffffffffc02061de <do_wait.part.0+0xc8>
ffffffffc02062a0:	00006617          	auipc	a2,0x6
ffffffffc02062a4:	2b860613          	addi	a2,a2,696 # ffffffffc020c558 <default_pmm_manager+0xe0>
ffffffffc02062a8:	07700593          	li	a1,119
ffffffffc02062ac:	00006517          	auipc	a0,0x6
ffffffffc02062b0:	22c50513          	addi	a0,a0,556 # ffffffffc020c4d8 <default_pmm_manager+0x60>
ffffffffc02062b4:	9eafa0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc02062b8:	00007617          	auipc	a2,0x7
ffffffffc02062bc:	26060613          	addi	a2,a2,608 # ffffffffc020d518 <CSWTCH.79+0x178>
ffffffffc02062c0:	4bc00593          	li	a1,1212
ffffffffc02062c4:	00007517          	auipc	a0,0x7
ffffffffc02062c8:	1e450513          	addi	a0,a0,484 # ffffffffc020d4a8 <CSWTCH.79+0x108>
ffffffffc02062cc:	9d2fa0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc02062d0:	00006617          	auipc	a2,0x6
ffffffffc02062d4:	2b060613          	addi	a2,a2,688 # ffffffffc020c580 <default_pmm_manager+0x108>
ffffffffc02062d8:	06900593          	li	a1,105
ffffffffc02062dc:	00006517          	auipc	a0,0x6
ffffffffc02062e0:	1fc50513          	addi	a0,a0,508 # ffffffffc020c4d8 <default_pmm_manager+0x60>
ffffffffc02062e4:	9bafa0ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc02062e8 <init_main>:
ffffffffc02062e8:	1141                	addi	sp,sp,-16
ffffffffc02062ea:	00007517          	auipc	a0,0x7
ffffffffc02062ee:	24e50513          	addi	a0,a0,590 # ffffffffc020d538 <CSWTCH.79+0x198>
ffffffffc02062f2:	e406                	sd	ra,8(sp)
ffffffffc02062f4:	7b8010ef          	jal	ra,ffffffffc0207aac <vfs_set_bootfs>
ffffffffc02062f8:	e179                	bnez	a0,ffffffffc02063be <init_main+0xd6>
ffffffffc02062fa:	ef1fb0ef          	jal	ra,ffffffffc02021ea <nr_free_pages>
ffffffffc02062fe:	c8dfb0ef          	jal	ra,ffffffffc0201f8a <kallocated>
ffffffffc0206302:	4601                	li	a2,0
ffffffffc0206304:	4581                	li	a1,0
ffffffffc0206306:	00001517          	auipc	a0,0x1
ffffffffc020630a:	9de50513          	addi	a0,a0,-1570 # ffffffffc0206ce4 <user_main>
ffffffffc020630e:	c57ff0ef          	jal	ra,ffffffffc0205f64 <kernel_thread>
ffffffffc0206312:	00a04563          	bgtz	a0,ffffffffc020631c <init_main+0x34>
ffffffffc0206316:	a841                	j	ffffffffc02063a6 <init_main+0xbe>
ffffffffc0206318:	024010ef          	jal	ra,ffffffffc020733c <schedule>
ffffffffc020631c:	4581                	li	a1,0
ffffffffc020631e:	4501                	li	a0,0
ffffffffc0206320:	df7ff0ef          	jal	ra,ffffffffc0206116 <do_wait.part.0>
ffffffffc0206324:	d975                	beqz	a0,ffffffffc0206318 <init_main+0x30>
ffffffffc0206326:	e99fe0ef          	jal	ra,ffffffffc02051be <fs_cleanup>
ffffffffc020632a:	00007517          	auipc	a0,0x7
ffffffffc020632e:	25650513          	addi	a0,a0,598 # ffffffffc020d580 <CSWTCH.79+0x1e0>
ffffffffc0206332:	e75f90ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc0206336:	00090797          	auipc	a5,0x90
ffffffffc020633a:	59a7b783          	ld	a5,1434(a5) # ffffffffc02968d0 <initproc>
ffffffffc020633e:	7bf8                	ld	a4,240(a5)
ffffffffc0206340:	e339                	bnez	a4,ffffffffc0206386 <init_main+0x9e>
ffffffffc0206342:	7ff8                	ld	a4,248(a5)
ffffffffc0206344:	e329                	bnez	a4,ffffffffc0206386 <init_main+0x9e>
ffffffffc0206346:	1007b703          	ld	a4,256(a5)
ffffffffc020634a:	ef15                	bnez	a4,ffffffffc0206386 <init_main+0x9e>
ffffffffc020634c:	00090697          	auipc	a3,0x90
ffffffffc0206350:	58c6a683          	lw	a3,1420(a3) # ffffffffc02968d8 <nr_process>
ffffffffc0206354:	4709                	li	a4,2
ffffffffc0206356:	0ce69163          	bne	a3,a4,ffffffffc0206418 <init_main+0x130>
ffffffffc020635a:	0008f717          	auipc	a4,0x8f
ffffffffc020635e:	46670713          	addi	a4,a4,1126 # ffffffffc02957c0 <proc_list>
ffffffffc0206362:	6714                	ld	a3,8(a4)
ffffffffc0206364:	0c878793          	addi	a5,a5,200
ffffffffc0206368:	08d79863          	bne	a5,a3,ffffffffc02063f8 <init_main+0x110>
ffffffffc020636c:	6318                	ld	a4,0(a4)
ffffffffc020636e:	06e79563          	bne	a5,a4,ffffffffc02063d8 <init_main+0xf0>
ffffffffc0206372:	00007517          	auipc	a0,0x7
ffffffffc0206376:	2f650513          	addi	a0,a0,758 # ffffffffc020d668 <CSWTCH.79+0x2c8>
ffffffffc020637a:	e2df90ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc020637e:	60a2                	ld	ra,8(sp)
ffffffffc0206380:	4501                	li	a0,0
ffffffffc0206382:	0141                	addi	sp,sp,16
ffffffffc0206384:	8082                	ret
ffffffffc0206386:	00007697          	auipc	a3,0x7
ffffffffc020638a:	22268693          	addi	a3,a3,546 # ffffffffc020d5a8 <CSWTCH.79+0x208>
ffffffffc020638e:	00005617          	auipc	a2,0x5
ffffffffc0206392:	60260613          	addi	a2,a2,1538 # ffffffffc020b990 <commands+0x210>
ffffffffc0206396:	53200593          	li	a1,1330
ffffffffc020639a:	00007517          	auipc	a0,0x7
ffffffffc020639e:	10e50513          	addi	a0,a0,270 # ffffffffc020d4a8 <CSWTCH.79+0x108>
ffffffffc02063a2:	8fcfa0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc02063a6:	00007617          	auipc	a2,0x7
ffffffffc02063aa:	1ba60613          	addi	a2,a2,442 # ffffffffc020d560 <CSWTCH.79+0x1c0>
ffffffffc02063ae:	52500593          	li	a1,1317
ffffffffc02063b2:	00007517          	auipc	a0,0x7
ffffffffc02063b6:	0f650513          	addi	a0,a0,246 # ffffffffc020d4a8 <CSWTCH.79+0x108>
ffffffffc02063ba:	8e4fa0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc02063be:	86aa                	mv	a3,a0
ffffffffc02063c0:	00007617          	auipc	a2,0x7
ffffffffc02063c4:	18060613          	addi	a2,a2,384 # ffffffffc020d540 <CSWTCH.79+0x1a0>
ffffffffc02063c8:	51d00593          	li	a1,1309
ffffffffc02063cc:	00007517          	auipc	a0,0x7
ffffffffc02063d0:	0dc50513          	addi	a0,a0,220 # ffffffffc020d4a8 <CSWTCH.79+0x108>
ffffffffc02063d4:	8cafa0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc02063d8:	00007697          	auipc	a3,0x7
ffffffffc02063dc:	26068693          	addi	a3,a3,608 # ffffffffc020d638 <CSWTCH.79+0x298>
ffffffffc02063e0:	00005617          	auipc	a2,0x5
ffffffffc02063e4:	5b060613          	addi	a2,a2,1456 # ffffffffc020b990 <commands+0x210>
ffffffffc02063e8:	53500593          	li	a1,1333
ffffffffc02063ec:	00007517          	auipc	a0,0x7
ffffffffc02063f0:	0bc50513          	addi	a0,a0,188 # ffffffffc020d4a8 <CSWTCH.79+0x108>
ffffffffc02063f4:	8aafa0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc02063f8:	00007697          	auipc	a3,0x7
ffffffffc02063fc:	21068693          	addi	a3,a3,528 # ffffffffc020d608 <CSWTCH.79+0x268>
ffffffffc0206400:	00005617          	auipc	a2,0x5
ffffffffc0206404:	59060613          	addi	a2,a2,1424 # ffffffffc020b990 <commands+0x210>
ffffffffc0206408:	53400593          	li	a1,1332
ffffffffc020640c:	00007517          	auipc	a0,0x7
ffffffffc0206410:	09c50513          	addi	a0,a0,156 # ffffffffc020d4a8 <CSWTCH.79+0x108>
ffffffffc0206414:	88afa0ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0206418:	00007697          	auipc	a3,0x7
ffffffffc020641c:	1e068693          	addi	a3,a3,480 # ffffffffc020d5f8 <CSWTCH.79+0x258>
ffffffffc0206420:	00005617          	auipc	a2,0x5
ffffffffc0206424:	57060613          	addi	a2,a2,1392 # ffffffffc020b990 <commands+0x210>
ffffffffc0206428:	53300593          	li	a1,1331
ffffffffc020642c:	00007517          	auipc	a0,0x7
ffffffffc0206430:	07c50513          	addi	a0,a0,124 # ffffffffc020d4a8 <CSWTCH.79+0x108>
ffffffffc0206434:	86afa0ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc0206438 <do_execve>:
ffffffffc0206438:	d9010113          	addi	sp,sp,-624
ffffffffc020643c:	23513c23          	sd	s5,568(sp)
ffffffffc0206440:	00090a97          	auipc	s5,0x90
ffffffffc0206444:	480a8a93          	addi	s5,s5,1152 # ffffffffc02968c0 <current>
ffffffffc0206448:	000ab683          	ld	a3,0(s5)
ffffffffc020644c:	fff5871b          	addiw	a4,a1,-1
ffffffffc0206450:	25413023          	sd	s4,576(sp)
ffffffffc0206454:	26113423          	sd	ra,616(sp)
ffffffffc0206458:	26813023          	sd	s0,608(sp)
ffffffffc020645c:	24913c23          	sd	s1,600(sp)
ffffffffc0206460:	25213823          	sd	s2,592(sp)
ffffffffc0206464:	25313423          	sd	s3,584(sp)
ffffffffc0206468:	23613823          	sd	s6,560(sp)
ffffffffc020646c:	23713423          	sd	s7,552(sp)
ffffffffc0206470:	23813023          	sd	s8,544(sp)
ffffffffc0206474:	21913c23          	sd	s9,536(sp)
ffffffffc0206478:	21a13823          	sd	s10,528(sp)
ffffffffc020647c:	21b13423          	sd	s11,520(sp)
ffffffffc0206480:	d03a                	sw	a4,32(sp)
ffffffffc0206482:	47fd                	li	a5,31
ffffffffc0206484:	0286ba03          	ld	s4,40(a3)
ffffffffc0206488:	68e7ea63          	bltu	a5,a4,ffffffffc0206b1c <do_execve+0x6e4>
ffffffffc020648c:	842e                	mv	s0,a1
ffffffffc020648e:	84aa                	mv	s1,a0
ffffffffc0206490:	8bb2                	mv	s7,a2
ffffffffc0206492:	4581                	li	a1,0
ffffffffc0206494:	4641                	li	a2,16
ffffffffc0206496:	18a8                	addi	a0,sp,120
ffffffffc0206498:	010050ef          	jal	ra,ffffffffc020b4a8 <memset>
ffffffffc020649c:	000a0c63          	beqz	s4,ffffffffc02064b4 <do_execve+0x7c>
ffffffffc02064a0:	038a0513          	addi	a0,s4,56
ffffffffc02064a4:	8c0fe0ef          	jal	ra,ffffffffc0204564 <down>
ffffffffc02064a8:	000ab783          	ld	a5,0(s5)
ffffffffc02064ac:	c781                	beqz	a5,ffffffffc02064b4 <do_execve+0x7c>
ffffffffc02064ae:	43dc                	lw	a5,4(a5)
ffffffffc02064b0:	04fa2823          	sw	a5,80(s4)
ffffffffc02064b4:	22048f63          	beqz	s1,ffffffffc02066f2 <do_execve+0x2ba>
ffffffffc02064b8:	46c1                	li	a3,16
ffffffffc02064ba:	8626                	mv	a2,s1
ffffffffc02064bc:	18ac                	addi	a1,sp,120
ffffffffc02064be:	8552                	mv	a0,s4
ffffffffc02064c0:	ecdfd0ef          	jal	ra,ffffffffc020438c <copy_string>
ffffffffc02064c4:	72050b63          	beqz	a0,ffffffffc0206bfa <do_execve+0x7c2>
ffffffffc02064c8:	00341d93          	slli	s11,s0,0x3
ffffffffc02064cc:	4681                	li	a3,0
ffffffffc02064ce:	866e                	mv	a2,s11
ffffffffc02064d0:	85de                	mv	a1,s7
ffffffffc02064d2:	8552                	mv	a0,s4
ffffffffc02064d4:	dbffd0ef          	jal	ra,ffffffffc0204292 <user_mem_check>
ffffffffc02064d8:	89de                	mv	s3,s7
ffffffffc02064da:	70050a63          	beqz	a0,ffffffffc0206bee <do_execve+0x7b6>
ffffffffc02064de:	10010b13          	addi	s6,sp,256
ffffffffc02064e2:	4481                	li	s1,0
ffffffffc02064e4:	a011                	j	ffffffffc02064e8 <do_execve+0xb0>
ffffffffc02064e6:	84be                	mv	s1,a5
ffffffffc02064e8:	6505                	lui	a0,0x1
ffffffffc02064ea:	aa5fb0ef          	jal	ra,ffffffffc0201f8e <kmalloc>
ffffffffc02064ee:	892a                	mv	s2,a0
ffffffffc02064f0:	16050e63          	beqz	a0,ffffffffc020666c <do_execve+0x234>
ffffffffc02064f4:	0009b603          	ld	a2,0(s3) # 2000 <_binary_bin_swap_img_size-0x5d00>
ffffffffc02064f8:	85aa                	mv	a1,a0
ffffffffc02064fa:	6685                	lui	a3,0x1
ffffffffc02064fc:	8552                	mv	a0,s4
ffffffffc02064fe:	e8ffd0ef          	jal	ra,ffffffffc020438c <copy_string>
ffffffffc0206502:	1e050363          	beqz	a0,ffffffffc02066e8 <do_execve+0x2b0>
ffffffffc0206506:	012b3023          	sd	s2,0(s6)
ffffffffc020650a:	0014879b          	addiw	a5,s1,1
ffffffffc020650e:	0b21                	addi	s6,s6,8
ffffffffc0206510:	09a1                	addi	s3,s3,8
ffffffffc0206512:	fcf41ae3          	bne	s0,a5,ffffffffc02064e6 <do_execve+0xae>
ffffffffc0206516:	000bb903          	ld	s2,0(s7)
ffffffffc020651a:	100a0763          	beqz	s4,ffffffffc0206628 <do_execve+0x1f0>
ffffffffc020651e:	038a0513          	addi	a0,s4,56
ffffffffc0206522:	83efe0ef          	jal	ra,ffffffffc0204560 <up>
ffffffffc0206526:	000ab783          	ld	a5,0(s5)
ffffffffc020652a:	040a2823          	sw	zero,80(s4)
ffffffffc020652e:	1487b503          	ld	a0,328(a5)
ffffffffc0206532:	d69fe0ef          	jal	ra,ffffffffc020529a <files_closeall>
ffffffffc0206536:	4581                	li	a1,0
ffffffffc0206538:	854a                	mv	a0,s2
ffffffffc020653a:	fedfe0ef          	jal	ra,ffffffffc0205526 <sysfile_open>
ffffffffc020653e:	89aa                	mv	s3,a0
ffffffffc0206540:	0a054f63          	bltz	a0,ffffffffc02065fe <do_execve+0x1c6>
ffffffffc0206544:	00090797          	auipc	a5,0x90
ffffffffc0206548:	34c7b783          	ld	a5,844(a5) # ffffffffc0296890 <boot_pgdir_pa>
ffffffffc020654c:	577d                	li	a4,-1
ffffffffc020654e:	177e                	slli	a4,a4,0x3f
ffffffffc0206550:	83b1                	srli	a5,a5,0xc
ffffffffc0206552:	8fd9                	or	a5,a5,a4
ffffffffc0206554:	18079073          	csrw	satp,a5
ffffffffc0206558:	030a2783          	lw	a5,48(s4)
ffffffffc020655c:	fff7871b          	addiw	a4,a5,-1
ffffffffc0206560:	02ea2823          	sw	a4,48(s4)
ffffffffc0206564:	1a070363          	beqz	a4,ffffffffc020670a <do_execve+0x2d2>
ffffffffc0206568:	000ab783          	ld	a5,0(s5)
ffffffffc020656c:	0207b423          	sd	zero,40(a5)
ffffffffc0206570:	e98fd0ef          	jal	ra,ffffffffc0203c08 <mm_create>
ffffffffc0206574:	8a2a                	mv	s4,a0
ffffffffc0206576:	0e050963          	beqz	a0,ffffffffc0206668 <do_execve+0x230>
ffffffffc020657a:	4505                	li	a0,1
ffffffffc020657c:	bf1fb0ef          	jal	ra,ffffffffc020216c <alloc_pages>
ffffffffc0206580:	0e050163          	beqz	a0,ffffffffc0206662 <do_execve+0x22a>
ffffffffc0206584:	00090c97          	auipc	s9,0x90
ffffffffc0206588:	324c8c93          	addi	s9,s9,804 # ffffffffc02968a8 <pages>
ffffffffc020658c:	000cb683          	ld	a3,0(s9)
ffffffffc0206590:	00009717          	auipc	a4,0x9
ffffffffc0206594:	20073703          	ld	a4,512(a4) # ffffffffc020f790 <nbase>
ffffffffc0206598:	00090d17          	auipc	s10,0x90
ffffffffc020659c:	308d0d13          	addi	s10,s10,776 # ffffffffc02968a0 <npage>
ffffffffc02065a0:	40d506b3          	sub	a3,a0,a3
ffffffffc02065a4:	8699                	srai	a3,a3,0x6
ffffffffc02065a6:	96ba                	add	a3,a3,a4
ffffffffc02065a8:	f43a                	sd	a4,40(sp)
ffffffffc02065aa:	000d3783          	ld	a5,0(s10)
ffffffffc02065ae:	577d                	li	a4,-1
ffffffffc02065b0:	8331                	srli	a4,a4,0xc
ffffffffc02065b2:	ec3a                	sd	a4,24(sp)
ffffffffc02065b4:	8f75                	and	a4,a4,a3
ffffffffc02065b6:	06b2                	slli	a3,a3,0xc
ffffffffc02065b8:	70f77a63          	bgeu	a4,a5,ffffffffc0206ccc <do_execve+0x894>
ffffffffc02065bc:	00090797          	auipc	a5,0x90
ffffffffc02065c0:	2fc78793          	addi	a5,a5,764 # ffffffffc02968b8 <va_pa_offset>
ffffffffc02065c4:	0007b903          	ld	s2,0(a5)
ffffffffc02065c8:	6605                	lui	a2,0x1
ffffffffc02065ca:	00090597          	auipc	a1,0x90
ffffffffc02065ce:	2ce5b583          	ld	a1,718(a1) # ffffffffc0296898 <boot_pgdir_va>
ffffffffc02065d2:	9936                	add	s2,s2,a3
ffffffffc02065d4:	854a                	mv	a0,s2
ffffffffc02065d6:	725040ef          	jal	ra,ffffffffc020b4fa <memcpy>
ffffffffc02065da:	4601                	li	a2,0
ffffffffc02065dc:	012a3c23          	sd	s2,24(s4)
ffffffffc02065e0:	4581                	li	a1,0
ffffffffc02065e2:	854e                	mv	a0,s3
ffffffffc02065e4:	9a8ff0ef          	jal	ra,ffffffffc020578c <sysfile_seek>
ffffffffc02065e8:	8b2a                	mv	s6,a0
ffffffffc02065ea:	12050b63          	beqz	a0,ffffffffc0206720 <do_execve+0x2e8>
ffffffffc02065ee:	018a3503          	ld	a0,24(s4)
ffffffffc02065f2:	89da                	mv	s3,s6
ffffffffc02065f4:	c88ff0ef          	jal	ra,ffffffffc0205a7c <put_pgdir.isra.0>
ffffffffc02065f8:	8552                	mv	a0,s4
ffffffffc02065fa:	f5cfd0ef          	jal	ra,ffffffffc0203d56 <mm_destroy>
ffffffffc02065fe:	7782                	ld	a5,32(sp)
ffffffffc0206600:	147d                	addi	s0,s0,-1
ffffffffc0206602:	1984                	addi	s1,sp,240
ffffffffc0206604:	02079713          	slli	a4,a5,0x20
ffffffffc0206608:	01d75793          	srli	a5,a4,0x1d
ffffffffc020660c:	040e                	slli	s0,s0,0x3
ffffffffc020660e:	94ee                	add	s1,s1,s11
ffffffffc0206610:	0218                	addi	a4,sp,256
ffffffffc0206612:	943a                	add	s0,s0,a4
ffffffffc0206614:	8c9d                	sub	s1,s1,a5
ffffffffc0206616:	6008                	ld	a0,0(s0)
ffffffffc0206618:	1461                	addi	s0,s0,-8
ffffffffc020661a:	a25fb0ef          	jal	ra,ffffffffc020203e <kfree>
ffffffffc020661e:	fe941ce3          	bne	s0,s1,ffffffffc0206616 <do_execve+0x1de>
ffffffffc0206622:	854e                	mv	a0,s3
ffffffffc0206624:	991ff0ef          	jal	ra,ffffffffc0205fb4 <do_exit>
ffffffffc0206628:	000ab783          	ld	a5,0(s5)
ffffffffc020662c:	1487b503          	ld	a0,328(a5)
ffffffffc0206630:	c6bfe0ef          	jal	ra,ffffffffc020529a <files_closeall>
ffffffffc0206634:	4581                	li	a1,0
ffffffffc0206636:	854a                	mv	a0,s2
ffffffffc0206638:	eeffe0ef          	jal	ra,ffffffffc0205526 <sysfile_open>
ffffffffc020663c:	89aa                	mv	s3,a0
ffffffffc020663e:	fc0540e3          	bltz	a0,ffffffffc02065fe <do_execve+0x1c6>
ffffffffc0206642:	000ab783          	ld	a5,0(s5)
ffffffffc0206646:	779c                	ld	a5,40(a5)
ffffffffc0206648:	d785                	beqz	a5,ffffffffc0206570 <do_execve+0x138>
ffffffffc020664a:	00007617          	auipc	a2,0x7
ffffffffc020664e:	04e60613          	addi	a2,a2,78 # ffffffffc020d698 <CSWTCH.79+0x2f8>
ffffffffc0206652:	2d400593          	li	a1,724
ffffffffc0206656:	00007517          	auipc	a0,0x7
ffffffffc020665a:	e5250513          	addi	a0,a0,-430 # ffffffffc020d4a8 <CSWTCH.79+0x108>
ffffffffc020665e:	e41f90ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0206662:	8552                	mv	a0,s4
ffffffffc0206664:	ef2fd0ef          	jal	ra,ffffffffc0203d56 <mm_destroy>
ffffffffc0206668:	59f1                	li	s3,-4
ffffffffc020666a:	bf51                	j	ffffffffc02065fe <do_execve+0x1c6>
ffffffffc020666c:	5b71                	li	s6,-4
ffffffffc020666e:	c49d                	beqz	s1,ffffffffc020669c <do_execve+0x264>
ffffffffc0206670:	00349713          	slli	a4,s1,0x3
ffffffffc0206674:	fff48413          	addi	s0,s1,-1
ffffffffc0206678:	199c                	addi	a5,sp,240
ffffffffc020667a:	34fd                	addiw	s1,s1,-1
ffffffffc020667c:	97ba                	add	a5,a5,a4
ffffffffc020667e:	02049713          	slli	a4,s1,0x20
ffffffffc0206682:	01d75493          	srli	s1,a4,0x1d
ffffffffc0206686:	040e                	slli	s0,s0,0x3
ffffffffc0206688:	0218                	addi	a4,sp,256
ffffffffc020668a:	943a                	add	s0,s0,a4
ffffffffc020668c:	409784b3          	sub	s1,a5,s1
ffffffffc0206690:	6008                	ld	a0,0(s0)
ffffffffc0206692:	1461                	addi	s0,s0,-8
ffffffffc0206694:	9abfb0ef          	jal	ra,ffffffffc020203e <kfree>
ffffffffc0206698:	fe849ce3          	bne	s1,s0,ffffffffc0206690 <do_execve+0x258>
ffffffffc020669c:	000a0863          	beqz	s4,ffffffffc02066ac <do_execve+0x274>
ffffffffc02066a0:	038a0513          	addi	a0,s4,56
ffffffffc02066a4:	ebdfd0ef          	jal	ra,ffffffffc0204560 <up>
ffffffffc02066a8:	040a2823          	sw	zero,80(s4)
ffffffffc02066ac:	26813083          	ld	ra,616(sp)
ffffffffc02066b0:	26013403          	ld	s0,608(sp)
ffffffffc02066b4:	25813483          	ld	s1,600(sp)
ffffffffc02066b8:	25013903          	ld	s2,592(sp)
ffffffffc02066bc:	24813983          	ld	s3,584(sp)
ffffffffc02066c0:	24013a03          	ld	s4,576(sp)
ffffffffc02066c4:	23813a83          	ld	s5,568(sp)
ffffffffc02066c8:	22813b83          	ld	s7,552(sp)
ffffffffc02066cc:	22013c03          	ld	s8,544(sp)
ffffffffc02066d0:	21813c83          	ld	s9,536(sp)
ffffffffc02066d4:	21013d03          	ld	s10,528(sp)
ffffffffc02066d8:	20813d83          	ld	s11,520(sp)
ffffffffc02066dc:	855a                	mv	a0,s6
ffffffffc02066de:	23013b03          	ld	s6,560(sp)
ffffffffc02066e2:	27010113          	addi	sp,sp,624
ffffffffc02066e6:	8082                	ret
ffffffffc02066e8:	854a                	mv	a0,s2
ffffffffc02066ea:	955fb0ef          	jal	ra,ffffffffc020203e <kfree>
ffffffffc02066ee:	5b75                	li	s6,-3
ffffffffc02066f0:	bfbd                	j	ffffffffc020666e <do_execve+0x236>
ffffffffc02066f2:	000ab783          	ld	a5,0(s5)
ffffffffc02066f6:	00007617          	auipc	a2,0x7
ffffffffc02066fa:	f9260613          	addi	a2,a2,-110 # ffffffffc020d688 <CSWTCH.79+0x2e8>
ffffffffc02066fe:	45c1                	li	a1,16
ffffffffc0206700:	43d4                	lw	a3,4(a5)
ffffffffc0206702:	18a8                	addi	a0,sp,120
ffffffffc0206704:	4b5040ef          	jal	ra,ffffffffc020b3b8 <snprintf>
ffffffffc0206708:	b3c1                	j	ffffffffc02064c8 <do_execve+0x90>
ffffffffc020670a:	8552                	mv	a0,s4
ffffffffc020670c:	fe6fd0ef          	jal	ra,ffffffffc0203ef2 <exit_mmap>
ffffffffc0206710:	018a3503          	ld	a0,24(s4)
ffffffffc0206714:	b68ff0ef          	jal	ra,ffffffffc0205a7c <put_pgdir.isra.0>
ffffffffc0206718:	8552                	mv	a0,s4
ffffffffc020671a:	e3cfd0ef          	jal	ra,ffffffffc0203d56 <mm_destroy>
ffffffffc020671e:	b5a9                	j	ffffffffc0206568 <do_execve+0x130>
ffffffffc0206720:	04000613          	li	a2,64
ffffffffc0206724:	018c                	addi	a1,sp,192
ffffffffc0206726:	854e                	mv	a0,s3
ffffffffc0206728:	e37fe0ef          	jal	ra,ffffffffc020555e <sysfile_read>
ffffffffc020672c:	04000793          	li	a5,64
ffffffffc0206730:	00f50863          	beq	a0,a5,ffffffffc0206740 <do_execve+0x308>
ffffffffc0206734:	00050b1b          	sext.w	s6,a0
ffffffffc0206738:	ea054be3          	bltz	a0,ffffffffc02065ee <do_execve+0x1b6>
ffffffffc020673c:	5b7d                	li	s6,-1
ffffffffc020673e:	bd45                	j	ffffffffc02065ee <do_execve+0x1b6>
ffffffffc0206740:	470e                	lw	a4,192(sp)
ffffffffc0206742:	464c47b7          	lui	a5,0x464c4
ffffffffc0206746:	57f78793          	addi	a5,a5,1407 # 464c457f <_binary_bin_sfs_img_size+0x4644f27f>
ffffffffc020674a:	00f70b63          	beq	a4,a5,ffffffffc0206760 <do_execve+0x328>
ffffffffc020674e:	018a3503          	ld	a0,24(s4)
ffffffffc0206752:	59e1                	li	s3,-8
ffffffffc0206754:	b28ff0ef          	jal	ra,ffffffffc0205a7c <put_pgdir.isra.0>
ffffffffc0206758:	8552                	mv	a0,s4
ffffffffc020675a:	dfcfd0ef          	jal	ra,ffffffffc0203d56 <mm_destroy>
ffffffffc020675e:	b545                	j	ffffffffc02065fe <do_execve+0x1c6>
ffffffffc0206760:	770e                	ld	a4,224(sp)
ffffffffc0206762:	0f815783          	lhu	a5,248(sp)
ffffffffc0206766:	ec82                	sd	zero,88(sp)
ffffffffc0206768:	e8ba                	sd	a4,80(sp)
ffffffffc020676a:	cfbd                	beqz	a5,ffffffffc02067e8 <do_execve+0x3b0>
ffffffffc020676c:	e0ee                	sd	s11,64(sp)
ffffffffc020676e:	f4a6                	sd	s1,104(sp)
ffffffffc0206770:	f0da                	sd	s6,96(sp)
ffffffffc0206772:	e4a2                	sd	s0,72(sp)
ffffffffc0206774:	65c6                	ld	a1,80(sp)
ffffffffc0206776:	4601                	li	a2,0
ffffffffc0206778:	854e                	mv	a0,s3
ffffffffc020677a:	812ff0ef          	jal	ra,ffffffffc020578c <sysfile_seek>
ffffffffc020677e:	e42a                	sd	a0,8(sp)
ffffffffc0206780:	26051663          	bnez	a0,ffffffffc02069ec <do_execve+0x5b4>
ffffffffc0206784:	03800613          	li	a2,56
ffffffffc0206788:	012c                	addi	a1,sp,136
ffffffffc020678a:	854e                	mv	a0,s3
ffffffffc020678c:	dd3fe0ef          	jal	ra,ffffffffc020555e <sysfile_read>
ffffffffc0206790:	03800793          	li	a5,56
ffffffffc0206794:	02f50763          	beq	a0,a5,ffffffffc02067c2 <do_execve+0x38a>
ffffffffc0206798:	6d86                	ld	s11,64(sp)
ffffffffc020679a:	6426                	ld	s0,72(sp)
ffffffffc020679c:	892a                	mv	s2,a0
ffffffffc020679e:	00054363          	bltz	a0,ffffffffc02067a4 <do_execve+0x36c>
ffffffffc02067a2:	597d                	li	s2,-1
ffffffffc02067a4:	0009079b          	sext.w	a5,s2
ffffffffc02067a8:	e43e                	sd	a5,8(sp)
ffffffffc02067aa:	8552                	mv	a0,s4
ffffffffc02067ac:	f46fd0ef          	jal	ra,ffffffffc0203ef2 <exit_mmap>
ffffffffc02067b0:	018a3503          	ld	a0,24(s4)
ffffffffc02067b4:	69a2                	ld	s3,8(sp)
ffffffffc02067b6:	ac6ff0ef          	jal	ra,ffffffffc0205a7c <put_pgdir.isra.0>
ffffffffc02067ba:	8552                	mv	a0,s4
ffffffffc02067bc:	d9afd0ef          	jal	ra,ffffffffc0203d56 <mm_destroy>
ffffffffc02067c0:	bd3d                	j	ffffffffc02065fe <do_execve+0x1c6>
ffffffffc02067c2:	47aa                	lw	a5,136(sp)
ffffffffc02067c4:	4705                	li	a4,1
ffffffffc02067c6:	22e78663          	beq	a5,a4,ffffffffc02069f2 <do_execve+0x5ba>
ffffffffc02067ca:	6766                	ld	a4,88(sp)
ffffffffc02067cc:	66c6                	ld	a3,80(sp)
ffffffffc02067ce:	0f815783          	lhu	a5,248(sp)
ffffffffc02067d2:	2705                	addiw	a4,a4,1
ffffffffc02067d4:	03868693          	addi	a3,a3,56 # 1038 <_binary_bin_swap_img_size-0x6cc8>
ffffffffc02067d8:	ecba                	sd	a4,88(sp)
ffffffffc02067da:	e8b6                	sd	a3,80(sp)
ffffffffc02067dc:	f8f74ce3          	blt	a4,a5,ffffffffc0206774 <do_execve+0x33c>
ffffffffc02067e0:	6d86                	ld	s11,64(sp)
ffffffffc02067e2:	74a6                	ld	s1,104(sp)
ffffffffc02067e4:	7b06                	ld	s6,96(sp)
ffffffffc02067e6:	6426                	ld	s0,72(sp)
ffffffffc02067e8:	4701                	li	a4,0
ffffffffc02067ea:	46ad                	li	a3,11
ffffffffc02067ec:	00100637          	lui	a2,0x100
ffffffffc02067f0:	7ff005b7          	lui	a1,0x7ff00
ffffffffc02067f4:	8552                	mv	a0,s4
ffffffffc02067f6:	db2fd0ef          	jal	ra,ffffffffc0203da8 <mm_map>
ffffffffc02067fa:	e42a                	sd	a0,8(sp)
ffffffffc02067fc:	f55d                	bnez	a0,ffffffffc02067aa <do_execve+0x372>
ffffffffc02067fe:	018a3503          	ld	a0,24(s4)
ffffffffc0206802:	467d                	li	a2,31
ffffffffc0206804:	7ffff5b7          	lui	a1,0x7ffff
ffffffffc0206808:	b1afd0ef          	jal	ra,ffffffffc0203b22 <pgdir_alloc_page>
ffffffffc020680c:	89aa                	mv	s3,a0
ffffffffc020680e:	40050a63          	beqz	a0,ffffffffc0206c22 <do_execve+0x7ea>
ffffffffc0206812:	018a3503          	ld	a0,24(s4)
ffffffffc0206816:	467d                	li	a2,31
ffffffffc0206818:	7fffe5b7          	lui	a1,0x7fffe
ffffffffc020681c:	b06fd0ef          	jal	ra,ffffffffc0203b22 <pgdir_alloc_page>
ffffffffc0206820:	40050c63          	beqz	a0,ffffffffc0206c38 <do_execve+0x800>
ffffffffc0206824:	018a3503          	ld	a0,24(s4)
ffffffffc0206828:	467d                	li	a2,31
ffffffffc020682a:	7fffd5b7          	lui	a1,0x7fffd
ffffffffc020682e:	af4fd0ef          	jal	ra,ffffffffc0203b22 <pgdir_alloc_page>
ffffffffc0206832:	44050f63          	beqz	a0,ffffffffc0206c90 <do_execve+0x858>
ffffffffc0206836:	018a3503          	ld	a0,24(s4)
ffffffffc020683a:	467d                	li	a2,31
ffffffffc020683c:	7fffc5b7          	lui	a1,0x7fffc
ffffffffc0206840:	ae2fd0ef          	jal	ra,ffffffffc0203b22 <pgdir_alloc_page>
ffffffffc0206844:	42050663          	beqz	a0,ffffffffc0206c70 <do_execve+0x838>
ffffffffc0206848:	10010913          	addi	s2,sp,256
ffffffffc020684c:	4c01                	li	s8,0
ffffffffc020684e:	4b81                	li	s7,0
ffffffffc0206850:	00093503          	ld	a0,0(s2) # ffffffff80000000 <_binary_bin_sfs_img_size+0xffffffff7ff8ad00>
ffffffffc0206854:	6585                	lui	a1,0x1
ffffffffc0206856:	0921                	addi	s2,s2,8
ffffffffc0206858:	3c9040ef          	jal	ra,ffffffffc020b420 <strnlen>
ffffffffc020685c:	00150793          	addi	a5,a0,1
ffffffffc0206860:	8762                	mv	a4,s8
ffffffffc0206862:	01778bbb          	addw	s7,a5,s7
ffffffffc0206866:	2c05                	addiw	s8,s8,1
ffffffffc0206868:	fe9744e3          	blt	a4,s1,ffffffffc0206850 <do_execve+0x418>
ffffffffc020686c:	000cb783          	ld	a5,0(s9)
ffffffffc0206870:	7722                	ld	a4,40(sp)
ffffffffc0206872:	800005b7          	lui	a1,0x80000
ffffffffc0206876:	40f987b3          	sub	a5,s3,a5
ffffffffc020687a:	417585bb          	subw	a1,a1,s7
ffffffffc020687e:	8799                	srai	a5,a5,0x6
ffffffffc0206880:	97ba                	add	a5,a5,a4
ffffffffc0206882:	02059c13          	slli	s8,a1,0x20
ffffffffc0206886:	000d3603          	ld	a2,0(s10)
ffffffffc020688a:	020c5c13          	srli	s8,s8,0x20
ffffffffc020688e:	00c79713          	slli	a4,a5,0xc
ffffffffc0206892:	008d8693          	addi	a3,s11,8
ffffffffc0206896:	ff8c7c13          	andi	s8,s8,-8
ffffffffc020689a:	8331                	srli	a4,a4,0xc
ffffffffc020689c:	40dc0c33          	sub	s8,s8,a3
ffffffffc02068a0:	00c79693          	slli	a3,a5,0xc
ffffffffc02068a4:	42c77463          	bgeu	a4,a2,ffffffffc0206ccc <do_execve+0x894>
ffffffffc02068a8:	00090797          	auipc	a5,0x90
ffffffffc02068ac:	01078793          	addi	a5,a5,16 # ffffffffc02968b8 <va_pa_offset>
ffffffffc02068b0:	6388                	ld	a0,0(a5)
ffffffffc02068b2:	6785                	lui	a5,0x1
ffffffffc02068b4:	ff878713          	addi	a4,a5,-8 # ff8 <_binary_bin_swap_img_size-0x6d08>
ffffffffc02068b8:	00b779b3          	and	s3,a4,a1
ffffffffc02068bc:	fff78613          	addi	a2,a5,-1
ffffffffc02068c0:	1982                	slli	s3,s3,0x20
ffffffffc02068c2:	00a687b3          	add	a5,a3,a0
ffffffffc02068c6:	00cc7633          	and	a2,s8,a2
ffffffffc02068ca:	0209d993          	srli	s3,s3,0x20
ffffffffc02068ce:	7ffff737          	lui	a4,0x7ffff
ffffffffc02068d2:	00c78bb3          	add	s7,a5,a2
ffffffffc02068d6:	99be                	add	s3,s3,a5
ffffffffc02068d8:	40f707b3          	sub	a5,a4,a5
ffffffffc02068dc:	8d5e                	mv	s10,s7
ffffffffc02068de:	e85a                	sd	s6,16(sp)
ffffffffc02068e0:	ec22                	sd	s0,24(sp)
ffffffffc02068e2:	10010913          	addi	s2,sp,256
ffffffffc02068e6:	845e                	mv	s0,s7
ffffffffc02068e8:	8b26                	mv	s6,s1
ffffffffc02068ea:	8bd2                	mv	s7,s4
ffffffffc02068ec:	8a3e                	mv	s4,a5
ffffffffc02068ee:	00093483          	ld	s1,0(s2)
ffffffffc02068f2:	01498733          	add	a4,s3,s4
ffffffffc02068f6:	00ed3023          	sd	a4,0(s10)
ffffffffc02068fa:	6585                	lui	a1,0x1
ffffffffc02068fc:	8526                	mv	a0,s1
ffffffffc02068fe:	323040ef          	jal	ra,ffffffffc020b420 <strnlen>
ffffffffc0206902:	00050c9b          	sext.w	s9,a0
ffffffffc0206906:	8666                	mv	a2,s9
ffffffffc0206908:	854e                	mv	a0,s3
ffffffffc020690a:	85a6                	mv	a1,s1
ffffffffc020690c:	3ef040ef          	jal	ra,ffffffffc020b4fa <memcpy>
ffffffffc0206910:	67a2                	ld	a5,8(sp)
ffffffffc0206912:	019986b3          	add	a3,s3,s9
ffffffffc0206916:	00068023          	sb	zero,0(a3)
ffffffffc020691a:	873e                	mv	a4,a5
ffffffffc020691c:	2785                	addiw	a5,a5,1
ffffffffc020691e:	0c85                	addi	s9,s9,1
ffffffffc0206920:	e43e                	sd	a5,8(sp)
ffffffffc0206922:	99e6                	add	s3,s3,s9
ffffffffc0206924:	0d21                	addi	s10,s10,8
ffffffffc0206926:	0921                	addi	s2,s2,8
ffffffffc0206928:	fd6743e3          	blt	a4,s6,ffffffffc02068ee <do_execve+0x4b6>
ffffffffc020692c:	8a5e                	mv	s4,s7
ffffffffc020692e:	030a2783          	lw	a5,48(s4)
ffffffffc0206932:	8ba2                	mv	s7,s0
ffffffffc0206934:	000ab703          	ld	a4,0(s5)
ffffffffc0206938:	9bee                	add	s7,s7,s11
ffffffffc020693a:	000bb023          	sd	zero,0(s7)
ffffffffc020693e:	2785                	addiw	a5,a5,1
ffffffffc0206940:	018a3683          	ld	a3,24(s4)
ffffffffc0206944:	02fa2823          	sw	a5,48(s4)
ffffffffc0206948:	03473423          	sd	s4,40(a4) # 7ffff028 <_binary_bin_sfs_img_size+0x7ff89d28>
ffffffffc020694c:	c02007b7          	lui	a5,0xc0200
ffffffffc0206950:	6b42                	ld	s6,16(sp)
ffffffffc0206952:	6462                	ld	s0,24(sp)
ffffffffc0206954:	30f6e263          	bltu	a3,a5,ffffffffc0206c58 <do_execve+0x820>
ffffffffc0206958:	00090797          	auipc	a5,0x90
ffffffffc020695c:	f6078793          	addi	a5,a5,-160 # ffffffffc02968b8 <va_pa_offset>
ffffffffc0206960:	639c                	ld	a5,0(a5)
ffffffffc0206962:	8e9d                	sub	a3,a3,a5
ffffffffc0206964:	f754                	sd	a3,168(a4)
ffffffffc0206966:	577d                	li	a4,-1
ffffffffc0206968:	00c6d793          	srli	a5,a3,0xc
ffffffffc020696c:	177e                	slli	a4,a4,0x3f
ffffffffc020696e:	8fd9                	or	a5,a5,a4
ffffffffc0206970:	18079073          	csrw	satp,a5
ffffffffc0206974:	12000073          	sfence.vma
ffffffffc0206978:	000ab783          	ld	a5,0(s5)
ffffffffc020697c:	12000613          	li	a2,288
ffffffffc0206980:	4581                	li	a1,0
ffffffffc0206982:	73c4                	ld	s1,160(a5)
ffffffffc0206984:	8526                	mv	a0,s1
ffffffffc0206986:	323040ef          	jal	ra,ffffffffc020b4a8 <memset>
ffffffffc020698a:	67ee                	ld	a5,216(sp)
ffffffffc020698c:	e8a0                	sd	s0,80(s1)
ffffffffc020698e:	0584bc23          	sd	s8,88(s1)
ffffffffc0206992:	0184b823          	sd	s8,16(s1)
ffffffffc0206996:	10f4b423          	sd	a5,264(s1)
ffffffffc020699a:	100027f3          	csrr	a5,sstatus
ffffffffc020699e:	edf7f793          	andi	a5,a5,-289
ffffffffc02069a2:	0207e793          	ori	a5,a5,32
ffffffffc02069a6:	10f4b023          	sd	a5,256(s1)
ffffffffc02069aa:	7782                	ld	a5,32(sp)
ffffffffc02069ac:	147d                	addi	s0,s0,-1
ffffffffc02069ae:	1984                	addi	s1,sp,240
ffffffffc02069b0:	02079713          	slli	a4,a5,0x20
ffffffffc02069b4:	01d75793          	srli	a5,a4,0x1d
ffffffffc02069b8:	040e                	slli	s0,s0,0x3
ffffffffc02069ba:	94ee                	add	s1,s1,s11
ffffffffc02069bc:	0218                	addi	a4,sp,256
ffffffffc02069be:	943a                	add	s0,s0,a4
ffffffffc02069c0:	8c9d                	sub	s1,s1,a5
ffffffffc02069c2:	6008                	ld	a0,0(s0)
ffffffffc02069c4:	1461                	addi	s0,s0,-8
ffffffffc02069c6:	e78fb0ef          	jal	ra,ffffffffc020203e <kfree>
ffffffffc02069ca:	fe849ce3          	bne	s1,s0,ffffffffc02069c2 <do_execve+0x58a>
ffffffffc02069ce:	000ab403          	ld	s0,0(s5)
ffffffffc02069d2:	4641                	li	a2,16
ffffffffc02069d4:	4581                	li	a1,0
ffffffffc02069d6:	0b440413          	addi	s0,s0,180
ffffffffc02069da:	8522                	mv	a0,s0
ffffffffc02069dc:	2cd040ef          	jal	ra,ffffffffc020b4a8 <memset>
ffffffffc02069e0:	463d                	li	a2,15
ffffffffc02069e2:	18ac                	addi	a1,sp,120
ffffffffc02069e4:	8522                	mv	a0,s0
ffffffffc02069e6:	315040ef          	jal	ra,ffffffffc020b4fa <memcpy>
ffffffffc02069ea:	b1c9                	j	ffffffffc02066ac <do_execve+0x274>
ffffffffc02069ec:	6d86                	ld	s11,64(sp)
ffffffffc02069ee:	6426                	ld	s0,72(sp)
ffffffffc02069f0:	bb6d                	j	ffffffffc02067aa <do_execve+0x372>
ffffffffc02069f2:	764a                	ld	a2,176(sp)
ffffffffc02069f4:	77aa                	ld	a5,168(sp)
ffffffffc02069f6:	22f66163          	bltu	a2,a5,ffffffffc0206c18 <do_execve+0x7e0>
ffffffffc02069fa:	47ba                	lw	a5,140(sp)
ffffffffc02069fc:	0017f693          	andi	a3,a5,1
ffffffffc0206a00:	c291                	beqz	a3,ffffffffc0206a04 <do_execve+0x5cc>
ffffffffc0206a02:	4691                	li	a3,4
ffffffffc0206a04:	0027f713          	andi	a4,a5,2
ffffffffc0206a08:	8b91                	andi	a5,a5,4
ffffffffc0206a0a:	e771                	bnez	a4,ffffffffc0206ad6 <do_execve+0x69e>
ffffffffc0206a0c:	4745                	li	a4,17
ffffffffc0206a0e:	fc3a                	sd	a4,56(sp)
ffffffffc0206a10:	c789                	beqz	a5,ffffffffc0206a1a <do_execve+0x5e2>
ffffffffc0206a12:	47cd                	li	a5,19
ffffffffc0206a14:	0016e693          	ori	a3,a3,1
ffffffffc0206a18:	fc3e                	sd	a5,56(sp)
ffffffffc0206a1a:	0026f793          	andi	a5,a3,2
ffffffffc0206a1e:	efdd                	bnez	a5,ffffffffc0206adc <do_execve+0x6a4>
ffffffffc0206a20:	0046f793          	andi	a5,a3,4
ffffffffc0206a24:	c789                	beqz	a5,ffffffffc0206a2e <do_execve+0x5f6>
ffffffffc0206a26:	77e2                	ld	a5,56(sp)
ffffffffc0206a28:	0087e793          	ori	a5,a5,8
ffffffffc0206a2c:	fc3e                	sd	a5,56(sp)
ffffffffc0206a2e:	65ea                	ld	a1,152(sp)
ffffffffc0206a30:	4701                	li	a4,0
ffffffffc0206a32:	8552                	mv	a0,s4
ffffffffc0206a34:	b74fd0ef          	jal	ra,ffffffffc0203da8 <mm_map>
ffffffffc0206a38:	e42a                	sd	a0,8(sp)
ffffffffc0206a3a:	f94d                	bnez	a0,ffffffffc02069ec <do_execve+0x5b4>
ffffffffc0206a3c:	6dea                	ld	s11,152(sp)
ffffffffc0206a3e:	7c2a                	ld	s8,168(sp)
ffffffffc0206a40:	77fd                	lui	a5,0xfffff
ffffffffc0206a42:	6bca                	ld	s7,144(sp)
ffffffffc0206a44:	018d8933          	add	s2,s11,s8
ffffffffc0206a48:	00fdf433          	and	s0,s11,a5
ffffffffc0206a4c:	1d2df163          	bgeu	s11,s2,ffffffffc0206c0e <do_execve+0x7d6>
ffffffffc0206a50:	57f1                	li	a5,-4
ffffffffc0206a52:	e43e                	sd	a5,8(sp)
ffffffffc0206a54:	e852                	sd	s4,16(sp)
ffffffffc0206a56:	8c22                	mv	s8,s0
ffffffffc0206a58:	67c2                	ld	a5,16(sp)
ffffffffc0206a5a:	7662                	ld	a2,56(sp)
ffffffffc0206a5c:	85e2                	mv	a1,s8
ffffffffc0206a5e:	6f88                	ld	a0,24(a5)
ffffffffc0206a60:	8c2fd0ef          	jal	ra,ffffffffc0203b22 <pgdir_alloc_page>
ffffffffc0206a64:	8b2a                	mv	s6,a0
ffffffffc0206a66:	c941                	beqz	a0,ffffffffc0206af6 <do_execve+0x6be>
ffffffffc0206a68:	6785                	lui	a5,0x1
ffffffffc0206a6a:	00fc0433          	add	s0,s8,a5
ffffffffc0206a6e:	41b40a33          	sub	s4,s0,s11
ffffffffc0206a72:	00897463          	bgeu	s2,s0,ffffffffc0206a7a <do_execve+0x642>
ffffffffc0206a76:	41b90a33          	sub	s4,s2,s11
ffffffffc0206a7a:	000cb483          	ld	s1,0(s9)
ffffffffc0206a7e:	77a2                	ld	a5,40(sp)
ffffffffc0206a80:	000d3603          	ld	a2,0(s10)
ffffffffc0206a84:	409b04b3          	sub	s1,s6,s1
ffffffffc0206a88:	8499                	srai	s1,s1,0x6
ffffffffc0206a8a:	94be                	add	s1,s1,a5
ffffffffc0206a8c:	67e2                	ld	a5,24(sp)
ffffffffc0206a8e:	00f4f5b3          	and	a1,s1,a5
ffffffffc0206a92:	04b2                	slli	s1,s1,0xc
ffffffffc0206a94:	22c5fb63          	bgeu	a1,a2,ffffffffc0206cca <do_execve+0x892>
ffffffffc0206a98:	00090797          	auipc	a5,0x90
ffffffffc0206a9c:	e2078793          	addi	a5,a5,-480 # ffffffffc02968b8 <va_pa_offset>
ffffffffc0206aa0:	639c                	ld	a5,0(a5)
ffffffffc0206aa2:	4601                	li	a2,0
ffffffffc0206aa4:	85de                	mv	a1,s7
ffffffffc0206aa6:	854e                	mv	a0,s3
ffffffffc0206aa8:	f83e                	sd	a5,48(sp)
ffffffffc0206aaa:	ce3fe0ef          	jal	ra,ffffffffc020578c <sysfile_seek>
ffffffffc0206aae:	e42a                	sd	a0,8(sp)
ffffffffc0206ab0:	ed1d                	bnez	a0,ffffffffc0206aee <do_execve+0x6b6>
ffffffffc0206ab2:	77c2                	ld	a5,48(sp)
ffffffffc0206ab4:	418d85b3          	sub	a1,s11,s8
ffffffffc0206ab8:	8652                	mv	a2,s4
ffffffffc0206aba:	94be                	add	s1,s1,a5
ffffffffc0206abc:	95a6                	add	a1,a1,s1
ffffffffc0206abe:	854e                	mv	a0,s3
ffffffffc0206ac0:	a9ffe0ef          	jal	ra,ffffffffc020555e <sysfile_read>
ffffffffc0206ac4:	00aa0f63          	beq	s4,a0,ffffffffc0206ae2 <do_execve+0x6aa>
ffffffffc0206ac8:	6d86                	ld	s11,64(sp)
ffffffffc0206aca:	6a42                	ld	s4,16(sp)
ffffffffc0206acc:	6426                	ld	s0,72(sp)
ffffffffc0206ace:	892a                	mv	s2,a0
ffffffffc0206ad0:	cc0559e3          	bgez	a0,ffffffffc02067a2 <do_execve+0x36a>
ffffffffc0206ad4:	b9c1                	j	ffffffffc02067a4 <do_execve+0x36c>
ffffffffc0206ad6:	0026e693          	ori	a3,a3,2
ffffffffc0206ada:	ff85                	bnez	a5,ffffffffc0206a12 <do_execve+0x5da>
ffffffffc0206adc:	47dd                	li	a5,23
ffffffffc0206ade:	fc3e                	sd	a5,56(sp)
ffffffffc0206ae0:	b781                	j	ffffffffc0206a20 <do_execve+0x5e8>
ffffffffc0206ae2:	9dd2                	add	s11,s11,s4
ffffffffc0206ae4:	9bd2                	add	s7,s7,s4
ffffffffc0206ae6:	032dfd63          	bgeu	s11,s2,ffffffffc0206b20 <do_execve+0x6e8>
ffffffffc0206aea:	8c22                	mv	s8,s0
ffffffffc0206aec:	b7b5                	j	ffffffffc0206a58 <do_execve+0x620>
ffffffffc0206aee:	6d86                	ld	s11,64(sp)
ffffffffc0206af0:	6a42                	ld	s4,16(sp)
ffffffffc0206af2:	6426                	ld	s0,72(sp)
ffffffffc0206af4:	b95d                	j	ffffffffc02067aa <do_execve+0x372>
ffffffffc0206af6:	6d86                	ld	s11,64(sp)
ffffffffc0206af8:	6a42                	ld	s4,16(sp)
ffffffffc0206afa:	7b06                	ld	s6,96(sp)
ffffffffc0206afc:	6426                	ld	s0,72(sp)
ffffffffc0206afe:	8552                	mv	a0,s4
ffffffffc0206b00:	bf2fd0ef          	jal	ra,ffffffffc0203ef2 <exit_mmap>
ffffffffc0206b04:	018a3503          	ld	a0,24(s4)
ffffffffc0206b08:	f75fe0ef          	jal	ra,ffffffffc0205a7c <put_pgdir.isra.0>
ffffffffc0206b0c:	8552                	mv	a0,s4
ffffffffc0206b0e:	a48fd0ef          	jal	ra,ffffffffc0203d56 <mm_destroy>
ffffffffc0206b12:	67a2                	ld	a5,8(sp)
ffffffffc0206b14:	e8078be3          	beqz	a5,ffffffffc02069aa <do_execve+0x572>
ffffffffc0206b18:	69a2                	ld	s3,8(sp)
ffffffffc0206b1a:	b4d5                	j	ffffffffc02065fe <do_execve+0x1c6>
ffffffffc0206b1c:	5b75                	li	s6,-3
ffffffffc0206b1e:	b679                	j	ffffffffc02066ac <do_execve+0x274>
ffffffffc0206b20:	64ea                	ld	s1,152(sp)
ffffffffc0206b22:	6a42                	ld	s4,16(sp)
ffffffffc0206b24:	8922                	mv	s2,s0
ffffffffc0206b26:	e85a                	sd	s6,16(sp)
ffffffffc0206b28:	76ca                	ld	a3,176(sp)
ffffffffc0206b2a:	94b6                	add	s1,s1,a3
ffffffffc0206b2c:	052dfc63          	bgeu	s11,s2,ffffffffc0206b84 <do_execve+0x74c>
ffffffffc0206b30:	c9b48de3          	beq	s1,s11,ffffffffc02067ca <do_execve+0x392>
ffffffffc0206b34:	6785                	lui	a5,0x1
ffffffffc0206b36:	00fd8533          	add	a0,s11,a5
ffffffffc0206b3a:	41250533          	sub	a0,a0,s2
ffffffffc0206b3e:	41b48433          	sub	s0,s1,s11
ffffffffc0206b42:	0124e463          	bltu	s1,s2,ffffffffc0206b4a <do_execve+0x712>
ffffffffc0206b46:	41b90433          	sub	s0,s2,s11
ffffffffc0206b4a:	67c2                	ld	a5,16(sp)
ffffffffc0206b4c:	000cb683          	ld	a3,0(s9)
ffffffffc0206b50:	000d3603          	ld	a2,0(s10)
ffffffffc0206b54:	40d786b3          	sub	a3,a5,a3
ffffffffc0206b58:	77a2                	ld	a5,40(sp)
ffffffffc0206b5a:	8699                	srai	a3,a3,0x6
ffffffffc0206b5c:	96be                	add	a3,a3,a5
ffffffffc0206b5e:	67e2                	ld	a5,24(sp)
ffffffffc0206b60:	00f6f5b3          	and	a1,a3,a5
ffffffffc0206b64:	06b2                	slli	a3,a3,0xc
ffffffffc0206b66:	16c5f363          	bgeu	a1,a2,ffffffffc0206ccc <do_execve+0x894>
ffffffffc0206b6a:	00090797          	auipc	a5,0x90
ffffffffc0206b6e:	d4e78793          	addi	a5,a5,-690 # ffffffffc02968b8 <va_pa_offset>
ffffffffc0206b72:	0007b803          	ld	a6,0(a5)
ffffffffc0206b76:	8622                	mv	a2,s0
ffffffffc0206b78:	4581                	li	a1,0
ffffffffc0206b7a:	96c2                	add	a3,a3,a6
ffffffffc0206b7c:	9536                	add	a0,a0,a3
ffffffffc0206b7e:	12b040ef          	jal	ra,ffffffffc020b4a8 <memset>
ffffffffc0206b82:	9da2                	add	s11,s11,s0
ffffffffc0206b84:	c49df3e3          	bgeu	s11,s1,ffffffffc02067ca <do_execve+0x392>
ffffffffc0206b88:	7462                	ld	s0,56(sp)
ffffffffc0206b8a:	7ba2                	ld	s7,40(sp)
ffffffffc0206b8c:	a0a9                	j	ffffffffc0206bd6 <do_execve+0x79e>
ffffffffc0206b8e:	6785                	lui	a5,0x1
ffffffffc0206b90:	412d8533          	sub	a0,s11,s2
ffffffffc0206b94:	993e                	add	s2,s2,a5
ffffffffc0206b96:	41b90633          	sub	a2,s2,s11
ffffffffc0206b9a:	0124f463          	bgeu	s1,s2,ffffffffc0206ba2 <do_execve+0x76a>
ffffffffc0206b9e:	41b48633          	sub	a2,s1,s11
ffffffffc0206ba2:	000cb783          	ld	a5,0(s9)
ffffffffc0206ba6:	66e2                	ld	a3,24(sp)
ffffffffc0206ba8:	000d3703          	ld	a4,0(s10)
ffffffffc0206bac:	40fb07b3          	sub	a5,s6,a5
ffffffffc0206bb0:	8799                	srai	a5,a5,0x6
ffffffffc0206bb2:	97de                	add	a5,a5,s7
ffffffffc0206bb4:	8efd                	and	a3,a3,a5
ffffffffc0206bb6:	07b2                	slli	a5,a5,0xc
ffffffffc0206bb8:	0ee6fc63          	bgeu	a3,a4,ffffffffc0206cb0 <do_execve+0x878>
ffffffffc0206bbc:	00090717          	auipc	a4,0x90
ffffffffc0206bc0:	cfc70713          	addi	a4,a4,-772 # ffffffffc02968b8 <va_pa_offset>
ffffffffc0206bc4:	6318                	ld	a4,0(a4)
ffffffffc0206bc6:	9db2                	add	s11,s11,a2
ffffffffc0206bc8:	4581                	li	a1,0
ffffffffc0206bca:	97ba                	add	a5,a5,a4
ffffffffc0206bcc:	953e                	add	a0,a0,a5
ffffffffc0206bce:	0db040ef          	jal	ra,ffffffffc020b4a8 <memset>
ffffffffc0206bd2:	029df263          	bgeu	s11,s1,ffffffffc0206bf6 <do_execve+0x7be>
ffffffffc0206bd6:	018a3503          	ld	a0,24(s4)
ffffffffc0206bda:	8622                	mv	a2,s0
ffffffffc0206bdc:	85ca                	mv	a1,s2
ffffffffc0206bde:	f45fc0ef          	jal	ra,ffffffffc0203b22 <pgdir_alloc_page>
ffffffffc0206be2:	8b2a                	mv	s6,a0
ffffffffc0206be4:	f54d                	bnez	a0,ffffffffc0206b8e <do_execve+0x756>
ffffffffc0206be6:	6d86                	ld	s11,64(sp)
ffffffffc0206be8:	7b06                	ld	s6,96(sp)
ffffffffc0206bea:	6426                	ld	s0,72(sp)
ffffffffc0206bec:	bf09                	j	ffffffffc0206afe <do_execve+0x6c6>
ffffffffc0206bee:	5b75                	li	s6,-3
ffffffffc0206bf0:	aa0a18e3          	bnez	s4,ffffffffc02066a0 <do_execve+0x268>
ffffffffc0206bf4:	bc65                	j	ffffffffc02066ac <do_execve+0x274>
ffffffffc0206bf6:	e85a                	sd	s6,16(sp)
ffffffffc0206bf8:	bec9                	j	ffffffffc02067ca <do_execve+0x392>
ffffffffc0206bfa:	f20a01e3          	beqz	s4,ffffffffc0206b1c <do_execve+0x6e4>
ffffffffc0206bfe:	038a0513          	addi	a0,s4,56
ffffffffc0206c02:	95ffd0ef          	jal	ra,ffffffffc0204560 <up>
ffffffffc0206c06:	5b75                	li	s6,-3
ffffffffc0206c08:	040a2823          	sw	zero,80(s4)
ffffffffc0206c0c:	b445                	j	ffffffffc02066ac <do_execve+0x274>
ffffffffc0206c0e:	57f1                	li	a5,-4
ffffffffc0206c10:	84ee                	mv	s1,s11
ffffffffc0206c12:	8922                	mv	s2,s0
ffffffffc0206c14:	e43e                	sd	a5,8(sp)
ffffffffc0206c16:	bf09                	j	ffffffffc0206b28 <do_execve+0x6f0>
ffffffffc0206c18:	57e1                	li	a5,-8
ffffffffc0206c1a:	6d86                	ld	s11,64(sp)
ffffffffc0206c1c:	6426                	ld	s0,72(sp)
ffffffffc0206c1e:	e43e                	sd	a5,8(sp)
ffffffffc0206c20:	b669                	j	ffffffffc02067aa <do_execve+0x372>
ffffffffc0206c22:	8552                	mv	a0,s4
ffffffffc0206c24:	acefd0ef          	jal	ra,ffffffffc0203ef2 <exit_mmap>
ffffffffc0206c28:	018a3503          	ld	a0,24(s4)
ffffffffc0206c2c:	e51fe0ef          	jal	ra,ffffffffc0205a7c <put_pgdir.isra.0>
ffffffffc0206c30:	8552                	mv	a0,s4
ffffffffc0206c32:	924fd0ef          	jal	ra,ffffffffc0203d56 <mm_destroy>
ffffffffc0206c36:	bb95                	j	ffffffffc02069aa <do_execve+0x572>
ffffffffc0206c38:	00007697          	auipc	a3,0x7
ffffffffc0206c3c:	a8868693          	addi	a3,a3,-1400 # ffffffffc020d6c0 <CSWTCH.79+0x320>
ffffffffc0206c40:	00005617          	auipc	a2,0x5
ffffffffc0206c44:	d5060613          	addi	a2,a2,-688 # ffffffffc020b990 <commands+0x210>
ffffffffc0206c48:	36b00593          	li	a1,875
ffffffffc0206c4c:	00007517          	auipc	a0,0x7
ffffffffc0206c50:	85c50513          	addi	a0,a0,-1956 # ffffffffc020d4a8 <CSWTCH.79+0x108>
ffffffffc0206c54:	84bf90ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0206c58:	00006617          	auipc	a2,0x6
ffffffffc0206c5c:	90060613          	addi	a2,a2,-1792 # ffffffffc020c558 <default_pmm_manager+0xe0>
ffffffffc0206c60:	3a300593          	li	a1,931
ffffffffc0206c64:	00007517          	auipc	a0,0x7
ffffffffc0206c68:	84450513          	addi	a0,a0,-1980 # ffffffffc020d4a8 <CSWTCH.79+0x108>
ffffffffc0206c6c:	833f90ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0206c70:	00007697          	auipc	a3,0x7
ffffffffc0206c74:	ae068693          	addi	a3,a3,-1312 # ffffffffc020d750 <CSWTCH.79+0x3b0>
ffffffffc0206c78:	00005617          	auipc	a2,0x5
ffffffffc0206c7c:	d1860613          	addi	a2,a2,-744 # ffffffffc020b990 <commands+0x210>
ffffffffc0206c80:	36d00593          	li	a1,877
ffffffffc0206c84:	00007517          	auipc	a0,0x7
ffffffffc0206c88:	82450513          	addi	a0,a0,-2012 # ffffffffc020d4a8 <CSWTCH.79+0x108>
ffffffffc0206c8c:	813f90ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0206c90:	00007697          	auipc	a3,0x7
ffffffffc0206c94:	a7868693          	addi	a3,a3,-1416 # ffffffffc020d708 <CSWTCH.79+0x368>
ffffffffc0206c98:	00005617          	auipc	a2,0x5
ffffffffc0206c9c:	cf860613          	addi	a2,a2,-776 # ffffffffc020b990 <commands+0x210>
ffffffffc0206ca0:	36c00593          	li	a1,876
ffffffffc0206ca4:	00007517          	auipc	a0,0x7
ffffffffc0206ca8:	80450513          	addi	a0,a0,-2044 # ffffffffc020d4a8 <CSWTCH.79+0x108>
ffffffffc0206cac:	ff2f90ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0206cb0:	86be                	mv	a3,a5
ffffffffc0206cb2:	00005617          	auipc	a2,0x5
ffffffffc0206cb6:	7fe60613          	addi	a2,a2,2046 # ffffffffc020c4b0 <default_pmm_manager+0x38>
ffffffffc0206cba:	07100593          	li	a1,113
ffffffffc0206cbe:	00006517          	auipc	a0,0x6
ffffffffc0206cc2:	81a50513          	addi	a0,a0,-2022 # ffffffffc020c4d8 <default_pmm_manager+0x60>
ffffffffc0206cc6:	fd8f90ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0206cca:	86a6                	mv	a3,s1
ffffffffc0206ccc:	00005617          	auipc	a2,0x5
ffffffffc0206cd0:	7e460613          	addi	a2,a2,2020 # ffffffffc020c4b0 <default_pmm_manager+0x38>
ffffffffc0206cd4:	07100593          	li	a1,113
ffffffffc0206cd8:	00006517          	auipc	a0,0x6
ffffffffc0206cdc:	80050513          	addi	a0,a0,-2048 # ffffffffc020c4d8 <default_pmm_manager+0x60>
ffffffffc0206ce0:	fbef90ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc0206ce4 <user_main>:
ffffffffc0206ce4:	7179                	addi	sp,sp,-48
ffffffffc0206ce6:	e84a                	sd	s2,16(sp)
ffffffffc0206ce8:	00090917          	auipc	s2,0x90
ffffffffc0206cec:	bd890913          	addi	s2,s2,-1064 # ffffffffc02968c0 <current>
ffffffffc0206cf0:	00093783          	ld	a5,0(s2)
ffffffffc0206cf4:	00007617          	auipc	a2,0x7
ffffffffc0206cf8:	aa460613          	addi	a2,a2,-1372 # ffffffffc020d798 <CSWTCH.79+0x3f8>
ffffffffc0206cfc:	00007517          	auipc	a0,0x7
ffffffffc0206d00:	aa450513          	addi	a0,a0,-1372 # ffffffffc020d7a0 <CSWTCH.79+0x400>
ffffffffc0206d04:	43cc                	lw	a1,4(a5)
ffffffffc0206d06:	f406                	sd	ra,40(sp)
ffffffffc0206d08:	f022                	sd	s0,32(sp)
ffffffffc0206d0a:	ec26                	sd	s1,24(sp)
ffffffffc0206d0c:	e032                	sd	a2,0(sp)
ffffffffc0206d0e:	e402                	sd	zero,8(sp)
ffffffffc0206d10:	c96f90ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc0206d14:	6782                	ld	a5,0(sp)
ffffffffc0206d16:	cfb9                	beqz	a5,ffffffffc0206d74 <user_main+0x90>
ffffffffc0206d18:	003c                	addi	a5,sp,8
ffffffffc0206d1a:	4401                	li	s0,0
ffffffffc0206d1c:	6398                	ld	a4,0(a5)
ffffffffc0206d1e:	0405                	addi	s0,s0,1
ffffffffc0206d20:	07a1                	addi	a5,a5,8
ffffffffc0206d22:	ff6d                	bnez	a4,ffffffffc0206d1c <user_main+0x38>
ffffffffc0206d24:	00093783          	ld	a5,0(s2)
ffffffffc0206d28:	12000613          	li	a2,288
ffffffffc0206d2c:	6b84                	ld	s1,16(a5)
ffffffffc0206d2e:	73cc                	ld	a1,160(a5)
ffffffffc0206d30:	6789                	lui	a5,0x2
ffffffffc0206d32:	ee078793          	addi	a5,a5,-288 # 1ee0 <_binary_bin_swap_img_size-0x5e20>
ffffffffc0206d36:	94be                	add	s1,s1,a5
ffffffffc0206d38:	8526                	mv	a0,s1
ffffffffc0206d3a:	7c0040ef          	jal	ra,ffffffffc020b4fa <memcpy>
ffffffffc0206d3e:	00093783          	ld	a5,0(s2)
ffffffffc0206d42:	860a                	mv	a2,sp
ffffffffc0206d44:	0004059b          	sext.w	a1,s0
ffffffffc0206d48:	f3c4                	sd	s1,160(a5)
ffffffffc0206d4a:	00007517          	auipc	a0,0x7
ffffffffc0206d4e:	a4e50513          	addi	a0,a0,-1458 # ffffffffc020d798 <CSWTCH.79+0x3f8>
ffffffffc0206d52:	ee6ff0ef          	jal	ra,ffffffffc0206438 <do_execve>
ffffffffc0206d56:	8126                	mv	sp,s1
ffffffffc0206d58:	cf8fa06f          	j	ffffffffc0201250 <__trapret>
ffffffffc0206d5c:	00007617          	auipc	a2,0x7
ffffffffc0206d60:	a6c60613          	addi	a2,a2,-1428 # ffffffffc020d7c8 <CSWTCH.79+0x428>
ffffffffc0206d64:	51300593          	li	a1,1299
ffffffffc0206d68:	00006517          	auipc	a0,0x6
ffffffffc0206d6c:	74050513          	addi	a0,a0,1856 # ffffffffc020d4a8 <CSWTCH.79+0x108>
ffffffffc0206d70:	f2ef90ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0206d74:	4401                	li	s0,0
ffffffffc0206d76:	b77d                	j	ffffffffc0206d24 <user_main+0x40>

ffffffffc0206d78 <do_yield>:
ffffffffc0206d78:	00090797          	auipc	a5,0x90
ffffffffc0206d7c:	b487b783          	ld	a5,-1208(a5) # ffffffffc02968c0 <current>
ffffffffc0206d80:	4705                	li	a4,1
ffffffffc0206d82:	ef98                	sd	a4,24(a5)
ffffffffc0206d84:	4501                	li	a0,0
ffffffffc0206d86:	8082                	ret

ffffffffc0206d88 <do_wait>:
ffffffffc0206d88:	1101                	addi	sp,sp,-32
ffffffffc0206d8a:	e822                	sd	s0,16(sp)
ffffffffc0206d8c:	e426                	sd	s1,8(sp)
ffffffffc0206d8e:	ec06                	sd	ra,24(sp)
ffffffffc0206d90:	842e                	mv	s0,a1
ffffffffc0206d92:	84aa                	mv	s1,a0
ffffffffc0206d94:	c999                	beqz	a1,ffffffffc0206daa <do_wait+0x22>
ffffffffc0206d96:	00090797          	auipc	a5,0x90
ffffffffc0206d9a:	b2a7b783          	ld	a5,-1238(a5) # ffffffffc02968c0 <current>
ffffffffc0206d9e:	7788                	ld	a0,40(a5)
ffffffffc0206da0:	4685                	li	a3,1
ffffffffc0206da2:	4611                	li	a2,4
ffffffffc0206da4:	ceefd0ef          	jal	ra,ffffffffc0204292 <user_mem_check>
ffffffffc0206da8:	c909                	beqz	a0,ffffffffc0206dba <do_wait+0x32>
ffffffffc0206daa:	85a2                	mv	a1,s0
ffffffffc0206dac:	6442                	ld	s0,16(sp)
ffffffffc0206dae:	60e2                	ld	ra,24(sp)
ffffffffc0206db0:	8526                	mv	a0,s1
ffffffffc0206db2:	64a2                	ld	s1,8(sp)
ffffffffc0206db4:	6105                	addi	sp,sp,32
ffffffffc0206db6:	b60ff06f          	j	ffffffffc0206116 <do_wait.part.0>
ffffffffc0206dba:	60e2                	ld	ra,24(sp)
ffffffffc0206dbc:	6442                	ld	s0,16(sp)
ffffffffc0206dbe:	64a2                	ld	s1,8(sp)
ffffffffc0206dc0:	5575                	li	a0,-3
ffffffffc0206dc2:	6105                	addi	sp,sp,32
ffffffffc0206dc4:	8082                	ret

ffffffffc0206dc6 <do_kill>:
ffffffffc0206dc6:	1141                	addi	sp,sp,-16
ffffffffc0206dc8:	6789                	lui	a5,0x2
ffffffffc0206dca:	e406                	sd	ra,8(sp)
ffffffffc0206dcc:	e022                	sd	s0,0(sp)
ffffffffc0206dce:	fff5071b          	addiw	a4,a0,-1
ffffffffc0206dd2:	17f9                	addi	a5,a5,-2
ffffffffc0206dd4:	02e7e963          	bltu	a5,a4,ffffffffc0206e06 <do_kill+0x40>
ffffffffc0206dd8:	842a                	mv	s0,a0
ffffffffc0206dda:	45a9                	li	a1,10
ffffffffc0206ddc:	2501                	sext.w	a0,a0
ffffffffc0206dde:	196040ef          	jal	ra,ffffffffc020af74 <hash32>
ffffffffc0206de2:	02051793          	slli	a5,a0,0x20
ffffffffc0206de6:	01c7d513          	srli	a0,a5,0x1c
ffffffffc0206dea:	0008b797          	auipc	a5,0x8b
ffffffffc0206dee:	9d678793          	addi	a5,a5,-1578 # ffffffffc02917c0 <hash_list>
ffffffffc0206df2:	953e                	add	a0,a0,a5
ffffffffc0206df4:	87aa                	mv	a5,a0
ffffffffc0206df6:	a029                	j	ffffffffc0206e00 <do_kill+0x3a>
ffffffffc0206df8:	f2c7a703          	lw	a4,-212(a5)
ffffffffc0206dfc:	00870b63          	beq	a4,s0,ffffffffc0206e12 <do_kill+0x4c>
ffffffffc0206e00:	679c                	ld	a5,8(a5)
ffffffffc0206e02:	fef51be3          	bne	a0,a5,ffffffffc0206df8 <do_kill+0x32>
ffffffffc0206e06:	5475                	li	s0,-3
ffffffffc0206e08:	60a2                	ld	ra,8(sp)
ffffffffc0206e0a:	8522                	mv	a0,s0
ffffffffc0206e0c:	6402                	ld	s0,0(sp)
ffffffffc0206e0e:	0141                	addi	sp,sp,16
ffffffffc0206e10:	8082                	ret
ffffffffc0206e12:	fd87a703          	lw	a4,-40(a5)
ffffffffc0206e16:	00177693          	andi	a3,a4,1
ffffffffc0206e1a:	e295                	bnez	a3,ffffffffc0206e3e <do_kill+0x78>
ffffffffc0206e1c:	4bd4                	lw	a3,20(a5)
ffffffffc0206e1e:	00176713          	ori	a4,a4,1
ffffffffc0206e22:	fce7ac23          	sw	a4,-40(a5)
ffffffffc0206e26:	4401                	li	s0,0
ffffffffc0206e28:	fe06d0e3          	bgez	a3,ffffffffc0206e08 <do_kill+0x42>
ffffffffc0206e2c:	f2878513          	addi	a0,a5,-216
ffffffffc0206e30:	45a000ef          	jal	ra,ffffffffc020728a <wakeup_proc>
ffffffffc0206e34:	60a2                	ld	ra,8(sp)
ffffffffc0206e36:	8522                	mv	a0,s0
ffffffffc0206e38:	6402                	ld	s0,0(sp)
ffffffffc0206e3a:	0141                	addi	sp,sp,16
ffffffffc0206e3c:	8082                	ret
ffffffffc0206e3e:	545d                	li	s0,-9
ffffffffc0206e40:	b7e1                	j	ffffffffc0206e08 <do_kill+0x42>

ffffffffc0206e42 <proc_init>:
ffffffffc0206e42:	1101                	addi	sp,sp,-32
ffffffffc0206e44:	e426                	sd	s1,8(sp)
ffffffffc0206e46:	0008f797          	auipc	a5,0x8f
ffffffffc0206e4a:	97a78793          	addi	a5,a5,-1670 # ffffffffc02957c0 <proc_list>
ffffffffc0206e4e:	ec06                	sd	ra,24(sp)
ffffffffc0206e50:	e822                	sd	s0,16(sp)
ffffffffc0206e52:	e04a                	sd	s2,0(sp)
ffffffffc0206e54:	0008b497          	auipc	s1,0x8b
ffffffffc0206e58:	96c48493          	addi	s1,s1,-1684 # ffffffffc02917c0 <hash_list>
ffffffffc0206e5c:	e79c                	sd	a5,8(a5)
ffffffffc0206e5e:	e39c                	sd	a5,0(a5)
ffffffffc0206e60:	0008f717          	auipc	a4,0x8f
ffffffffc0206e64:	96070713          	addi	a4,a4,-1696 # ffffffffc02957c0 <proc_list>
ffffffffc0206e68:	87a6                	mv	a5,s1
ffffffffc0206e6a:	e79c                	sd	a5,8(a5)
ffffffffc0206e6c:	e39c                	sd	a5,0(a5)
ffffffffc0206e6e:	07c1                	addi	a5,a5,16
ffffffffc0206e70:	fef71de3          	bne	a4,a5,ffffffffc0206e6a <proc_init+0x28>
ffffffffc0206e74:	b61fe0ef          	jal	ra,ffffffffc02059d4 <alloc_proc>
ffffffffc0206e78:	00090917          	auipc	s2,0x90
ffffffffc0206e7c:	a5090913          	addi	s2,s2,-1456 # ffffffffc02968c8 <idleproc>
ffffffffc0206e80:	00a93023          	sd	a0,0(s2)
ffffffffc0206e84:	842a                	mv	s0,a0
ffffffffc0206e86:	12050863          	beqz	a0,ffffffffc0206fb6 <proc_init+0x174>
ffffffffc0206e8a:	4789                	li	a5,2
ffffffffc0206e8c:	e11c                	sd	a5,0(a0)
ffffffffc0206e8e:	0000a797          	auipc	a5,0xa
ffffffffc0206e92:	17278793          	addi	a5,a5,370 # ffffffffc0211000 <bootstack>
ffffffffc0206e96:	e91c                	sd	a5,16(a0)
ffffffffc0206e98:	4785                	li	a5,1
ffffffffc0206e9a:	ed1c                	sd	a5,24(a0)
ffffffffc0206e9c:	b32fe0ef          	jal	ra,ffffffffc02051ce <files_create>
ffffffffc0206ea0:	14a43423          	sd	a0,328(s0)
ffffffffc0206ea4:	0e050d63          	beqz	a0,ffffffffc0206f9e <proc_init+0x15c>
ffffffffc0206ea8:	00093403          	ld	s0,0(s2)
ffffffffc0206eac:	4641                	li	a2,16
ffffffffc0206eae:	4581                	li	a1,0
ffffffffc0206eb0:	14843703          	ld	a4,328(s0)
ffffffffc0206eb4:	0b440413          	addi	s0,s0,180
ffffffffc0206eb8:	8522                	mv	a0,s0
ffffffffc0206eba:	4b1c                	lw	a5,16(a4)
ffffffffc0206ebc:	2785                	addiw	a5,a5,1
ffffffffc0206ebe:	cb1c                	sw	a5,16(a4)
ffffffffc0206ec0:	5e8040ef          	jal	ra,ffffffffc020b4a8 <memset>
ffffffffc0206ec4:	463d                	li	a2,15
ffffffffc0206ec6:	00007597          	auipc	a1,0x7
ffffffffc0206eca:	96258593          	addi	a1,a1,-1694 # ffffffffc020d828 <CSWTCH.79+0x488>
ffffffffc0206ece:	8522                	mv	a0,s0
ffffffffc0206ed0:	62a040ef          	jal	ra,ffffffffc020b4fa <memcpy>
ffffffffc0206ed4:	00090717          	auipc	a4,0x90
ffffffffc0206ed8:	a0470713          	addi	a4,a4,-1532 # ffffffffc02968d8 <nr_process>
ffffffffc0206edc:	431c                	lw	a5,0(a4)
ffffffffc0206ede:	00093683          	ld	a3,0(s2)
ffffffffc0206ee2:	4601                	li	a2,0
ffffffffc0206ee4:	2785                	addiw	a5,a5,1
ffffffffc0206ee6:	4581                	li	a1,0
ffffffffc0206ee8:	fffff517          	auipc	a0,0xfffff
ffffffffc0206eec:	40050513          	addi	a0,a0,1024 # ffffffffc02062e8 <init_main>
ffffffffc0206ef0:	c31c                	sw	a5,0(a4)
ffffffffc0206ef2:	00090797          	auipc	a5,0x90
ffffffffc0206ef6:	9cd7b723          	sd	a3,-1586(a5) # ffffffffc02968c0 <current>
ffffffffc0206efa:	86aff0ef          	jal	ra,ffffffffc0205f64 <kernel_thread>
ffffffffc0206efe:	842a                	mv	s0,a0
ffffffffc0206f00:	08a05363          	blez	a0,ffffffffc0206f86 <proc_init+0x144>
ffffffffc0206f04:	6789                	lui	a5,0x2
ffffffffc0206f06:	fff5071b          	addiw	a4,a0,-1
ffffffffc0206f0a:	17f9                	addi	a5,a5,-2
ffffffffc0206f0c:	2501                	sext.w	a0,a0
ffffffffc0206f0e:	02e7e363          	bltu	a5,a4,ffffffffc0206f34 <proc_init+0xf2>
ffffffffc0206f12:	45a9                	li	a1,10
ffffffffc0206f14:	060040ef          	jal	ra,ffffffffc020af74 <hash32>
ffffffffc0206f18:	02051793          	slli	a5,a0,0x20
ffffffffc0206f1c:	01c7d693          	srli	a3,a5,0x1c
ffffffffc0206f20:	96a6                	add	a3,a3,s1
ffffffffc0206f22:	87b6                	mv	a5,a3
ffffffffc0206f24:	a029                	j	ffffffffc0206f2e <proc_init+0xec>
ffffffffc0206f26:	f2c7a703          	lw	a4,-212(a5) # 1f2c <_binary_bin_swap_img_size-0x5dd4>
ffffffffc0206f2a:	04870b63          	beq	a4,s0,ffffffffc0206f80 <proc_init+0x13e>
ffffffffc0206f2e:	679c                	ld	a5,8(a5)
ffffffffc0206f30:	fef69be3          	bne	a3,a5,ffffffffc0206f26 <proc_init+0xe4>
ffffffffc0206f34:	4781                	li	a5,0
ffffffffc0206f36:	0b478493          	addi	s1,a5,180
ffffffffc0206f3a:	4641                	li	a2,16
ffffffffc0206f3c:	4581                	li	a1,0
ffffffffc0206f3e:	00090417          	auipc	s0,0x90
ffffffffc0206f42:	99240413          	addi	s0,s0,-1646 # ffffffffc02968d0 <initproc>
ffffffffc0206f46:	8526                	mv	a0,s1
ffffffffc0206f48:	e01c                	sd	a5,0(s0)
ffffffffc0206f4a:	55e040ef          	jal	ra,ffffffffc020b4a8 <memset>
ffffffffc0206f4e:	463d                	li	a2,15
ffffffffc0206f50:	00007597          	auipc	a1,0x7
ffffffffc0206f54:	90058593          	addi	a1,a1,-1792 # ffffffffc020d850 <CSWTCH.79+0x4b0>
ffffffffc0206f58:	8526                	mv	a0,s1
ffffffffc0206f5a:	5a0040ef          	jal	ra,ffffffffc020b4fa <memcpy>
ffffffffc0206f5e:	00093783          	ld	a5,0(s2)
ffffffffc0206f62:	c7d1                	beqz	a5,ffffffffc0206fee <proc_init+0x1ac>
ffffffffc0206f64:	43dc                	lw	a5,4(a5)
ffffffffc0206f66:	e7c1                	bnez	a5,ffffffffc0206fee <proc_init+0x1ac>
ffffffffc0206f68:	601c                	ld	a5,0(s0)
ffffffffc0206f6a:	c3b5                	beqz	a5,ffffffffc0206fce <proc_init+0x18c>
ffffffffc0206f6c:	43d8                	lw	a4,4(a5)
ffffffffc0206f6e:	4785                	li	a5,1
ffffffffc0206f70:	04f71f63          	bne	a4,a5,ffffffffc0206fce <proc_init+0x18c>
ffffffffc0206f74:	60e2                	ld	ra,24(sp)
ffffffffc0206f76:	6442                	ld	s0,16(sp)
ffffffffc0206f78:	64a2                	ld	s1,8(sp)
ffffffffc0206f7a:	6902                	ld	s2,0(sp)
ffffffffc0206f7c:	6105                	addi	sp,sp,32
ffffffffc0206f7e:	8082                	ret
ffffffffc0206f80:	f2878793          	addi	a5,a5,-216
ffffffffc0206f84:	bf4d                	j	ffffffffc0206f36 <proc_init+0xf4>
ffffffffc0206f86:	00007617          	auipc	a2,0x7
ffffffffc0206f8a:	8aa60613          	addi	a2,a2,-1878 # ffffffffc020d830 <CSWTCH.79+0x490>
ffffffffc0206f8e:	55f00593          	li	a1,1375
ffffffffc0206f92:	00006517          	auipc	a0,0x6
ffffffffc0206f96:	51650513          	addi	a0,a0,1302 # ffffffffc020d4a8 <CSWTCH.79+0x108>
ffffffffc0206f9a:	d04f90ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0206f9e:	00007617          	auipc	a2,0x7
ffffffffc0206fa2:	86260613          	addi	a2,a2,-1950 # ffffffffc020d800 <CSWTCH.79+0x460>
ffffffffc0206fa6:	55300593          	li	a1,1363
ffffffffc0206faa:	00006517          	auipc	a0,0x6
ffffffffc0206fae:	4fe50513          	addi	a0,a0,1278 # ffffffffc020d4a8 <CSWTCH.79+0x108>
ffffffffc0206fb2:	cecf90ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0206fb6:	00007617          	auipc	a2,0x7
ffffffffc0206fba:	83260613          	addi	a2,a2,-1998 # ffffffffc020d7e8 <CSWTCH.79+0x448>
ffffffffc0206fbe:	54900593          	li	a1,1353
ffffffffc0206fc2:	00006517          	auipc	a0,0x6
ffffffffc0206fc6:	4e650513          	addi	a0,a0,1254 # ffffffffc020d4a8 <CSWTCH.79+0x108>
ffffffffc0206fca:	cd4f90ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0206fce:	00007697          	auipc	a3,0x7
ffffffffc0206fd2:	8b268693          	addi	a3,a3,-1870 # ffffffffc020d880 <CSWTCH.79+0x4e0>
ffffffffc0206fd6:	00005617          	auipc	a2,0x5
ffffffffc0206fda:	9ba60613          	addi	a2,a2,-1606 # ffffffffc020b990 <commands+0x210>
ffffffffc0206fde:	56600593          	li	a1,1382
ffffffffc0206fe2:	00006517          	auipc	a0,0x6
ffffffffc0206fe6:	4c650513          	addi	a0,a0,1222 # ffffffffc020d4a8 <CSWTCH.79+0x108>
ffffffffc0206fea:	cb4f90ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0206fee:	00007697          	auipc	a3,0x7
ffffffffc0206ff2:	86a68693          	addi	a3,a3,-1942 # ffffffffc020d858 <CSWTCH.79+0x4b8>
ffffffffc0206ff6:	00005617          	auipc	a2,0x5
ffffffffc0206ffa:	99a60613          	addi	a2,a2,-1638 # ffffffffc020b990 <commands+0x210>
ffffffffc0206ffe:	56500593          	li	a1,1381
ffffffffc0207002:	00006517          	auipc	a0,0x6
ffffffffc0207006:	4a650513          	addi	a0,a0,1190 # ffffffffc020d4a8 <CSWTCH.79+0x108>
ffffffffc020700a:	c94f90ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc020700e <cpu_idle>:
ffffffffc020700e:	1141                	addi	sp,sp,-16
ffffffffc0207010:	e022                	sd	s0,0(sp)
ffffffffc0207012:	e406                	sd	ra,8(sp)
ffffffffc0207014:	00090417          	auipc	s0,0x90
ffffffffc0207018:	8ac40413          	addi	s0,s0,-1876 # ffffffffc02968c0 <current>
ffffffffc020701c:	6018                	ld	a4,0(s0)
ffffffffc020701e:	6f1c                	ld	a5,24(a4)
ffffffffc0207020:	dffd                	beqz	a5,ffffffffc020701e <cpu_idle+0x10>
ffffffffc0207022:	31a000ef          	jal	ra,ffffffffc020733c <schedule>
ffffffffc0207026:	bfdd                	j	ffffffffc020701c <cpu_idle+0xe>

ffffffffc0207028 <lab6_set_priority>:
ffffffffc0207028:	1141                	addi	sp,sp,-16
ffffffffc020702a:	e022                	sd	s0,0(sp)
ffffffffc020702c:	85aa                	mv	a1,a0
ffffffffc020702e:	842a                	mv	s0,a0
ffffffffc0207030:	00007517          	auipc	a0,0x7
ffffffffc0207034:	87850513          	addi	a0,a0,-1928 # ffffffffc020d8a8 <CSWTCH.79+0x508>
ffffffffc0207038:	e406                	sd	ra,8(sp)
ffffffffc020703a:	96cf90ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc020703e:	00090797          	auipc	a5,0x90
ffffffffc0207042:	8827b783          	ld	a5,-1918(a5) # ffffffffc02968c0 <current>
ffffffffc0207046:	e801                	bnez	s0,ffffffffc0207056 <lab6_set_priority+0x2e>
ffffffffc0207048:	60a2                	ld	ra,8(sp)
ffffffffc020704a:	6402                	ld	s0,0(sp)
ffffffffc020704c:	4705                	li	a4,1
ffffffffc020704e:	14e7a223          	sw	a4,324(a5)
ffffffffc0207052:	0141                	addi	sp,sp,16
ffffffffc0207054:	8082                	ret
ffffffffc0207056:	60a2                	ld	ra,8(sp)
ffffffffc0207058:	1487a223          	sw	s0,324(a5)
ffffffffc020705c:	6402                	ld	s0,0(sp)
ffffffffc020705e:	0141                	addi	sp,sp,16
ffffffffc0207060:	8082                	ret

ffffffffc0207062 <do_sleep>:
ffffffffc0207062:	c539                	beqz	a0,ffffffffc02070b0 <do_sleep+0x4e>
ffffffffc0207064:	7179                	addi	sp,sp,-48
ffffffffc0207066:	f022                	sd	s0,32(sp)
ffffffffc0207068:	f406                	sd	ra,40(sp)
ffffffffc020706a:	842a                	mv	s0,a0
ffffffffc020706c:	100027f3          	csrr	a5,sstatus
ffffffffc0207070:	8b89                	andi	a5,a5,2
ffffffffc0207072:	e3a9                	bnez	a5,ffffffffc02070b4 <do_sleep+0x52>
ffffffffc0207074:	00090797          	auipc	a5,0x90
ffffffffc0207078:	84c7b783          	ld	a5,-1972(a5) # ffffffffc02968c0 <current>
ffffffffc020707c:	0818                	addi	a4,sp,16
ffffffffc020707e:	c02a                	sw	a0,0(sp)
ffffffffc0207080:	ec3a                	sd	a4,24(sp)
ffffffffc0207082:	e83a                	sd	a4,16(sp)
ffffffffc0207084:	e43e                	sd	a5,8(sp)
ffffffffc0207086:	4705                	li	a4,1
ffffffffc0207088:	c398                	sw	a4,0(a5)
ffffffffc020708a:	80000737          	lui	a4,0x80000
ffffffffc020708e:	840a                	mv	s0,sp
ffffffffc0207090:	0709                	addi	a4,a4,2
ffffffffc0207092:	0ee7a623          	sw	a4,236(a5)
ffffffffc0207096:	8522                	mv	a0,s0
ffffffffc0207098:	364000ef          	jal	ra,ffffffffc02073fc <add_timer>
ffffffffc020709c:	2a0000ef          	jal	ra,ffffffffc020733c <schedule>
ffffffffc02070a0:	8522                	mv	a0,s0
ffffffffc02070a2:	422000ef          	jal	ra,ffffffffc02074c4 <del_timer>
ffffffffc02070a6:	70a2                	ld	ra,40(sp)
ffffffffc02070a8:	7402                	ld	s0,32(sp)
ffffffffc02070aa:	4501                	li	a0,0
ffffffffc02070ac:	6145                	addi	sp,sp,48
ffffffffc02070ae:	8082                	ret
ffffffffc02070b0:	4501                	li	a0,0
ffffffffc02070b2:	8082                	ret
ffffffffc02070b4:	bbff90ef          	jal	ra,ffffffffc0200c72 <intr_disable>
ffffffffc02070b8:	00090797          	auipc	a5,0x90
ffffffffc02070bc:	8087b783          	ld	a5,-2040(a5) # ffffffffc02968c0 <current>
ffffffffc02070c0:	0818                	addi	a4,sp,16
ffffffffc02070c2:	c022                	sw	s0,0(sp)
ffffffffc02070c4:	e43e                	sd	a5,8(sp)
ffffffffc02070c6:	ec3a                	sd	a4,24(sp)
ffffffffc02070c8:	e83a                	sd	a4,16(sp)
ffffffffc02070ca:	4705                	li	a4,1
ffffffffc02070cc:	c398                	sw	a4,0(a5)
ffffffffc02070ce:	80000737          	lui	a4,0x80000
ffffffffc02070d2:	0709                	addi	a4,a4,2
ffffffffc02070d4:	840a                	mv	s0,sp
ffffffffc02070d6:	8522                	mv	a0,s0
ffffffffc02070d8:	0ee7a623          	sw	a4,236(a5)
ffffffffc02070dc:	320000ef          	jal	ra,ffffffffc02073fc <add_timer>
ffffffffc02070e0:	b8df90ef          	jal	ra,ffffffffc0200c6c <intr_enable>
ffffffffc02070e4:	bf65                	j	ffffffffc020709c <do_sleep+0x3a>

ffffffffc02070e6 <switch_to>:
ffffffffc02070e6:	00153023          	sd	ra,0(a0)
ffffffffc02070ea:	00253423          	sd	sp,8(a0)
ffffffffc02070ee:	e900                	sd	s0,16(a0)
ffffffffc02070f0:	ed04                	sd	s1,24(a0)
ffffffffc02070f2:	03253023          	sd	s2,32(a0)
ffffffffc02070f6:	03353423          	sd	s3,40(a0)
ffffffffc02070fa:	03453823          	sd	s4,48(a0)
ffffffffc02070fe:	03553c23          	sd	s5,56(a0)
ffffffffc0207102:	05653023          	sd	s6,64(a0)
ffffffffc0207106:	05753423          	sd	s7,72(a0)
ffffffffc020710a:	05853823          	sd	s8,80(a0)
ffffffffc020710e:	05953c23          	sd	s9,88(a0)
ffffffffc0207112:	07a53023          	sd	s10,96(a0)
ffffffffc0207116:	07b53423          	sd	s11,104(a0)
ffffffffc020711a:	0005b083          	ld	ra,0(a1)
ffffffffc020711e:	0085b103          	ld	sp,8(a1)
ffffffffc0207122:	6980                	ld	s0,16(a1)
ffffffffc0207124:	6d84                	ld	s1,24(a1)
ffffffffc0207126:	0205b903          	ld	s2,32(a1)
ffffffffc020712a:	0285b983          	ld	s3,40(a1)
ffffffffc020712e:	0305ba03          	ld	s4,48(a1)
ffffffffc0207132:	0385ba83          	ld	s5,56(a1)
ffffffffc0207136:	0405bb03          	ld	s6,64(a1)
ffffffffc020713a:	0485bb83          	ld	s7,72(a1)
ffffffffc020713e:	0505bc03          	ld	s8,80(a1)
ffffffffc0207142:	0585bc83          	ld	s9,88(a1)
ffffffffc0207146:	0605bd03          	ld	s10,96(a1)
ffffffffc020714a:	0685bd83          	ld	s11,104(a1)
ffffffffc020714e:	8082                	ret

ffffffffc0207150 <RR_init>:
ffffffffc0207150:	e508                	sd	a0,8(a0)
ffffffffc0207152:	e108                	sd	a0,0(a0)
ffffffffc0207154:	00052823          	sw	zero,16(a0)
ffffffffc0207158:	8082                	ret

ffffffffc020715a <RR_pick_next>:
ffffffffc020715a:	651c                	ld	a5,8(a0)
ffffffffc020715c:	00f50563          	beq	a0,a5,ffffffffc0207166 <RR_pick_next+0xc>
ffffffffc0207160:	ef078513          	addi	a0,a5,-272
ffffffffc0207164:	8082                	ret
ffffffffc0207166:	4501                	li	a0,0
ffffffffc0207168:	8082                	ret

ffffffffc020716a <RR_proc_tick>:
ffffffffc020716a:	1205a783          	lw	a5,288(a1)
ffffffffc020716e:	00f05563          	blez	a5,ffffffffc0207178 <RR_proc_tick+0xe>
ffffffffc0207172:	37fd                	addiw	a5,a5,-1
ffffffffc0207174:	12f5a023          	sw	a5,288(a1)
ffffffffc0207178:	e399                	bnez	a5,ffffffffc020717e <RR_proc_tick+0x14>
ffffffffc020717a:	4785                	li	a5,1
ffffffffc020717c:	ed9c                	sd	a5,24(a1)
ffffffffc020717e:	8082                	ret

ffffffffc0207180 <RR_dequeue>:
ffffffffc0207180:	1185b703          	ld	a4,280(a1)
ffffffffc0207184:	11058793          	addi	a5,a1,272
ffffffffc0207188:	02e78363          	beq	a5,a4,ffffffffc02071ae <RR_dequeue+0x2e>
ffffffffc020718c:	1085b683          	ld	a3,264(a1)
ffffffffc0207190:	00a69f63          	bne	a3,a0,ffffffffc02071ae <RR_dequeue+0x2e>
ffffffffc0207194:	1105b503          	ld	a0,272(a1)
ffffffffc0207198:	4a90                	lw	a2,16(a3)
ffffffffc020719a:	e518                	sd	a4,8(a0)
ffffffffc020719c:	e308                	sd	a0,0(a4)
ffffffffc020719e:	10f5bc23          	sd	a5,280(a1)
ffffffffc02071a2:	10f5b823          	sd	a5,272(a1)
ffffffffc02071a6:	fff6079b          	addiw	a5,a2,-1
ffffffffc02071aa:	ca9c                	sw	a5,16(a3)
ffffffffc02071ac:	8082                	ret
ffffffffc02071ae:	1141                	addi	sp,sp,-16
ffffffffc02071b0:	00006697          	auipc	a3,0x6
ffffffffc02071b4:	71068693          	addi	a3,a3,1808 # ffffffffc020d8c0 <CSWTCH.79+0x520>
ffffffffc02071b8:	00004617          	auipc	a2,0x4
ffffffffc02071bc:	7d860613          	addi	a2,a2,2008 # ffffffffc020b990 <commands+0x210>
ffffffffc02071c0:	03c00593          	li	a1,60
ffffffffc02071c4:	00006517          	auipc	a0,0x6
ffffffffc02071c8:	73450513          	addi	a0,a0,1844 # ffffffffc020d8f8 <CSWTCH.79+0x558>
ffffffffc02071cc:	e406                	sd	ra,8(sp)
ffffffffc02071ce:	ad0f90ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc02071d2 <RR_enqueue>:
ffffffffc02071d2:	1185b703          	ld	a4,280(a1)
ffffffffc02071d6:	11058793          	addi	a5,a1,272
ffffffffc02071da:	02e79d63          	bne	a5,a4,ffffffffc0207214 <RR_enqueue+0x42>
ffffffffc02071de:	6118                	ld	a4,0(a0)
ffffffffc02071e0:	1205a683          	lw	a3,288(a1)
ffffffffc02071e4:	e11c                	sd	a5,0(a0)
ffffffffc02071e6:	e71c                	sd	a5,8(a4)
ffffffffc02071e8:	10a5bc23          	sd	a0,280(a1)
ffffffffc02071ec:	10e5b823          	sd	a4,272(a1)
ffffffffc02071f0:	495c                	lw	a5,20(a0)
ffffffffc02071f2:	ea89                	bnez	a3,ffffffffc0207204 <RR_enqueue+0x32>
ffffffffc02071f4:	12f5a023          	sw	a5,288(a1)
ffffffffc02071f8:	491c                	lw	a5,16(a0)
ffffffffc02071fa:	10a5b423          	sd	a0,264(a1)
ffffffffc02071fe:	2785                	addiw	a5,a5,1
ffffffffc0207200:	c91c                	sw	a5,16(a0)
ffffffffc0207202:	8082                	ret
ffffffffc0207204:	fed7c8e3          	blt	a5,a3,ffffffffc02071f4 <RR_enqueue+0x22>
ffffffffc0207208:	491c                	lw	a5,16(a0)
ffffffffc020720a:	10a5b423          	sd	a0,264(a1)
ffffffffc020720e:	2785                	addiw	a5,a5,1
ffffffffc0207210:	c91c                	sw	a5,16(a0)
ffffffffc0207212:	8082                	ret
ffffffffc0207214:	1141                	addi	sp,sp,-16
ffffffffc0207216:	00006697          	auipc	a3,0x6
ffffffffc020721a:	70268693          	addi	a3,a3,1794 # ffffffffc020d918 <CSWTCH.79+0x578>
ffffffffc020721e:	00004617          	auipc	a2,0x4
ffffffffc0207222:	77260613          	addi	a2,a2,1906 # ffffffffc020b990 <commands+0x210>
ffffffffc0207226:	02800593          	li	a1,40
ffffffffc020722a:	00006517          	auipc	a0,0x6
ffffffffc020722e:	6ce50513          	addi	a0,a0,1742 # ffffffffc020d8f8 <CSWTCH.79+0x558>
ffffffffc0207232:	e406                	sd	ra,8(sp)
ffffffffc0207234:	a6af90ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc0207238 <sched_init>:
ffffffffc0207238:	1141                	addi	sp,sp,-16
ffffffffc020723a:	0008a717          	auipc	a4,0x8a
ffffffffc020723e:	de670713          	addi	a4,a4,-538 # ffffffffc0291020 <default_sched_class>
ffffffffc0207242:	e022                	sd	s0,0(sp)
ffffffffc0207244:	e406                	sd	ra,8(sp)
ffffffffc0207246:	0008e797          	auipc	a5,0x8e
ffffffffc020724a:	5aa78793          	addi	a5,a5,1450 # ffffffffc02957f0 <timer_list>
ffffffffc020724e:	6714                	ld	a3,8(a4)
ffffffffc0207250:	0008e517          	auipc	a0,0x8e
ffffffffc0207254:	58050513          	addi	a0,a0,1408 # ffffffffc02957d0 <__rq>
ffffffffc0207258:	e79c                	sd	a5,8(a5)
ffffffffc020725a:	e39c                	sd	a5,0(a5)
ffffffffc020725c:	4795                	li	a5,5
ffffffffc020725e:	c95c                	sw	a5,20(a0)
ffffffffc0207260:	0008f417          	auipc	s0,0x8f
ffffffffc0207264:	68840413          	addi	s0,s0,1672 # ffffffffc02968e8 <sched_class>
ffffffffc0207268:	0008f797          	auipc	a5,0x8f
ffffffffc020726c:	66a7bc23          	sd	a0,1656(a5) # ffffffffc02968e0 <rq>
ffffffffc0207270:	e018                	sd	a4,0(s0)
ffffffffc0207272:	9682                	jalr	a3
ffffffffc0207274:	601c                	ld	a5,0(s0)
ffffffffc0207276:	6402                	ld	s0,0(sp)
ffffffffc0207278:	60a2                	ld	ra,8(sp)
ffffffffc020727a:	638c                	ld	a1,0(a5)
ffffffffc020727c:	00006517          	auipc	a0,0x6
ffffffffc0207280:	6cc50513          	addi	a0,a0,1740 # ffffffffc020d948 <CSWTCH.79+0x5a8>
ffffffffc0207284:	0141                	addi	sp,sp,16
ffffffffc0207286:	f21f806f          	j	ffffffffc02001a6 <cprintf>

ffffffffc020728a <wakeup_proc>:
ffffffffc020728a:	4118                	lw	a4,0(a0)
ffffffffc020728c:	1101                	addi	sp,sp,-32
ffffffffc020728e:	ec06                	sd	ra,24(sp)
ffffffffc0207290:	e822                	sd	s0,16(sp)
ffffffffc0207292:	e426                	sd	s1,8(sp)
ffffffffc0207294:	478d                	li	a5,3
ffffffffc0207296:	08f70363          	beq	a4,a5,ffffffffc020731c <wakeup_proc+0x92>
ffffffffc020729a:	842a                	mv	s0,a0
ffffffffc020729c:	100027f3          	csrr	a5,sstatus
ffffffffc02072a0:	8b89                	andi	a5,a5,2
ffffffffc02072a2:	4481                	li	s1,0
ffffffffc02072a4:	e7bd                	bnez	a5,ffffffffc0207312 <wakeup_proc+0x88>
ffffffffc02072a6:	4789                	li	a5,2
ffffffffc02072a8:	04f70863          	beq	a4,a5,ffffffffc02072f8 <wakeup_proc+0x6e>
ffffffffc02072ac:	c01c                	sw	a5,0(s0)
ffffffffc02072ae:	0e042623          	sw	zero,236(s0)
ffffffffc02072b2:	0008f797          	auipc	a5,0x8f
ffffffffc02072b6:	60e7b783          	ld	a5,1550(a5) # ffffffffc02968c0 <current>
ffffffffc02072ba:	02878363          	beq	a5,s0,ffffffffc02072e0 <wakeup_proc+0x56>
ffffffffc02072be:	0008f797          	auipc	a5,0x8f
ffffffffc02072c2:	60a7b783          	ld	a5,1546(a5) # ffffffffc02968c8 <idleproc>
ffffffffc02072c6:	00f40d63          	beq	s0,a5,ffffffffc02072e0 <wakeup_proc+0x56>
ffffffffc02072ca:	0008f797          	auipc	a5,0x8f
ffffffffc02072ce:	61e7b783          	ld	a5,1566(a5) # ffffffffc02968e8 <sched_class>
ffffffffc02072d2:	6b9c                	ld	a5,16(a5)
ffffffffc02072d4:	85a2                	mv	a1,s0
ffffffffc02072d6:	0008f517          	auipc	a0,0x8f
ffffffffc02072da:	60a53503          	ld	a0,1546(a0) # ffffffffc02968e0 <rq>
ffffffffc02072de:	9782                	jalr	a5
ffffffffc02072e0:	e491                	bnez	s1,ffffffffc02072ec <wakeup_proc+0x62>
ffffffffc02072e2:	60e2                	ld	ra,24(sp)
ffffffffc02072e4:	6442                	ld	s0,16(sp)
ffffffffc02072e6:	64a2                	ld	s1,8(sp)
ffffffffc02072e8:	6105                	addi	sp,sp,32
ffffffffc02072ea:	8082                	ret
ffffffffc02072ec:	6442                	ld	s0,16(sp)
ffffffffc02072ee:	60e2                	ld	ra,24(sp)
ffffffffc02072f0:	64a2                	ld	s1,8(sp)
ffffffffc02072f2:	6105                	addi	sp,sp,32
ffffffffc02072f4:	979f906f          	j	ffffffffc0200c6c <intr_enable>
ffffffffc02072f8:	00006617          	auipc	a2,0x6
ffffffffc02072fc:	6a060613          	addi	a2,a2,1696 # ffffffffc020d998 <CSWTCH.79+0x5f8>
ffffffffc0207300:	05200593          	li	a1,82
ffffffffc0207304:	00006517          	auipc	a0,0x6
ffffffffc0207308:	67c50513          	addi	a0,a0,1660 # ffffffffc020d980 <CSWTCH.79+0x5e0>
ffffffffc020730c:	9faf90ef          	jal	ra,ffffffffc0200506 <__warn>
ffffffffc0207310:	bfc1                	j	ffffffffc02072e0 <wakeup_proc+0x56>
ffffffffc0207312:	961f90ef          	jal	ra,ffffffffc0200c72 <intr_disable>
ffffffffc0207316:	4018                	lw	a4,0(s0)
ffffffffc0207318:	4485                	li	s1,1
ffffffffc020731a:	b771                	j	ffffffffc02072a6 <wakeup_proc+0x1c>
ffffffffc020731c:	00006697          	auipc	a3,0x6
ffffffffc0207320:	64468693          	addi	a3,a3,1604 # ffffffffc020d960 <CSWTCH.79+0x5c0>
ffffffffc0207324:	00004617          	auipc	a2,0x4
ffffffffc0207328:	66c60613          	addi	a2,a2,1644 # ffffffffc020b990 <commands+0x210>
ffffffffc020732c:	04300593          	li	a1,67
ffffffffc0207330:	00006517          	auipc	a0,0x6
ffffffffc0207334:	65050513          	addi	a0,a0,1616 # ffffffffc020d980 <CSWTCH.79+0x5e0>
ffffffffc0207338:	966f90ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc020733c <schedule>:
ffffffffc020733c:	7179                	addi	sp,sp,-48
ffffffffc020733e:	f406                	sd	ra,40(sp)
ffffffffc0207340:	f022                	sd	s0,32(sp)
ffffffffc0207342:	ec26                	sd	s1,24(sp)
ffffffffc0207344:	e84a                	sd	s2,16(sp)
ffffffffc0207346:	e44e                	sd	s3,8(sp)
ffffffffc0207348:	e052                	sd	s4,0(sp)
ffffffffc020734a:	100027f3          	csrr	a5,sstatus
ffffffffc020734e:	8b89                	andi	a5,a5,2
ffffffffc0207350:	4a01                	li	s4,0
ffffffffc0207352:	e3cd                	bnez	a5,ffffffffc02073f4 <schedule+0xb8>
ffffffffc0207354:	0008f497          	auipc	s1,0x8f
ffffffffc0207358:	56c48493          	addi	s1,s1,1388 # ffffffffc02968c0 <current>
ffffffffc020735c:	608c                	ld	a1,0(s1)
ffffffffc020735e:	0008f997          	auipc	s3,0x8f
ffffffffc0207362:	58a98993          	addi	s3,s3,1418 # ffffffffc02968e8 <sched_class>
ffffffffc0207366:	0008f917          	auipc	s2,0x8f
ffffffffc020736a:	57a90913          	addi	s2,s2,1402 # ffffffffc02968e0 <rq>
ffffffffc020736e:	4194                	lw	a3,0(a1)
ffffffffc0207370:	0005bc23          	sd	zero,24(a1)
ffffffffc0207374:	4709                	li	a4,2
ffffffffc0207376:	0009b783          	ld	a5,0(s3)
ffffffffc020737a:	00093503          	ld	a0,0(s2)
ffffffffc020737e:	04e68e63          	beq	a3,a4,ffffffffc02073da <schedule+0x9e>
ffffffffc0207382:	739c                	ld	a5,32(a5)
ffffffffc0207384:	9782                	jalr	a5
ffffffffc0207386:	842a                	mv	s0,a0
ffffffffc0207388:	c521                	beqz	a0,ffffffffc02073d0 <schedule+0x94>
ffffffffc020738a:	0009b783          	ld	a5,0(s3)
ffffffffc020738e:	00093503          	ld	a0,0(s2)
ffffffffc0207392:	85a2                	mv	a1,s0
ffffffffc0207394:	6f9c                	ld	a5,24(a5)
ffffffffc0207396:	9782                	jalr	a5
ffffffffc0207398:	441c                	lw	a5,8(s0)
ffffffffc020739a:	6098                	ld	a4,0(s1)
ffffffffc020739c:	2785                	addiw	a5,a5,1
ffffffffc020739e:	c41c                	sw	a5,8(s0)
ffffffffc02073a0:	00870563          	beq	a4,s0,ffffffffc02073aa <schedule+0x6e>
ffffffffc02073a4:	8522                	mv	a0,s0
ffffffffc02073a6:	f4cfe0ef          	jal	ra,ffffffffc0205af2 <proc_run>
ffffffffc02073aa:	000a1a63          	bnez	s4,ffffffffc02073be <schedule+0x82>
ffffffffc02073ae:	70a2                	ld	ra,40(sp)
ffffffffc02073b0:	7402                	ld	s0,32(sp)
ffffffffc02073b2:	64e2                	ld	s1,24(sp)
ffffffffc02073b4:	6942                	ld	s2,16(sp)
ffffffffc02073b6:	69a2                	ld	s3,8(sp)
ffffffffc02073b8:	6a02                	ld	s4,0(sp)
ffffffffc02073ba:	6145                	addi	sp,sp,48
ffffffffc02073bc:	8082                	ret
ffffffffc02073be:	7402                	ld	s0,32(sp)
ffffffffc02073c0:	70a2                	ld	ra,40(sp)
ffffffffc02073c2:	64e2                	ld	s1,24(sp)
ffffffffc02073c4:	6942                	ld	s2,16(sp)
ffffffffc02073c6:	69a2                	ld	s3,8(sp)
ffffffffc02073c8:	6a02                	ld	s4,0(sp)
ffffffffc02073ca:	6145                	addi	sp,sp,48
ffffffffc02073cc:	8a1f906f          	j	ffffffffc0200c6c <intr_enable>
ffffffffc02073d0:	0008f417          	auipc	s0,0x8f
ffffffffc02073d4:	4f843403          	ld	s0,1272(s0) # ffffffffc02968c8 <idleproc>
ffffffffc02073d8:	b7c1                	j	ffffffffc0207398 <schedule+0x5c>
ffffffffc02073da:	0008f717          	auipc	a4,0x8f
ffffffffc02073de:	4ee73703          	ld	a4,1262(a4) # ffffffffc02968c8 <idleproc>
ffffffffc02073e2:	fae580e3          	beq	a1,a4,ffffffffc0207382 <schedule+0x46>
ffffffffc02073e6:	6b9c                	ld	a5,16(a5)
ffffffffc02073e8:	9782                	jalr	a5
ffffffffc02073ea:	0009b783          	ld	a5,0(s3)
ffffffffc02073ee:	00093503          	ld	a0,0(s2)
ffffffffc02073f2:	bf41                	j	ffffffffc0207382 <schedule+0x46>
ffffffffc02073f4:	87ff90ef          	jal	ra,ffffffffc0200c72 <intr_disable>
ffffffffc02073f8:	4a05                	li	s4,1
ffffffffc02073fa:	bfa9                	j	ffffffffc0207354 <schedule+0x18>

ffffffffc02073fc <add_timer>:
ffffffffc02073fc:	1141                	addi	sp,sp,-16
ffffffffc02073fe:	e022                	sd	s0,0(sp)
ffffffffc0207400:	e406                	sd	ra,8(sp)
ffffffffc0207402:	842a                	mv	s0,a0
ffffffffc0207404:	100027f3          	csrr	a5,sstatus
ffffffffc0207408:	8b89                	andi	a5,a5,2
ffffffffc020740a:	4501                	li	a0,0
ffffffffc020740c:	eba5                	bnez	a5,ffffffffc020747c <add_timer+0x80>
ffffffffc020740e:	401c                	lw	a5,0(s0)
ffffffffc0207410:	cbb5                	beqz	a5,ffffffffc0207484 <add_timer+0x88>
ffffffffc0207412:	6418                	ld	a4,8(s0)
ffffffffc0207414:	cb25                	beqz	a4,ffffffffc0207484 <add_timer+0x88>
ffffffffc0207416:	6c18                	ld	a4,24(s0)
ffffffffc0207418:	01040593          	addi	a1,s0,16
ffffffffc020741c:	08e59463          	bne	a1,a4,ffffffffc02074a4 <add_timer+0xa8>
ffffffffc0207420:	0008e617          	auipc	a2,0x8e
ffffffffc0207424:	3d060613          	addi	a2,a2,976 # ffffffffc02957f0 <timer_list>
ffffffffc0207428:	6618                	ld	a4,8(a2)
ffffffffc020742a:	00c71863          	bne	a4,a2,ffffffffc020743a <add_timer+0x3e>
ffffffffc020742e:	a80d                	j	ffffffffc0207460 <add_timer+0x64>
ffffffffc0207430:	6718                	ld	a4,8(a4)
ffffffffc0207432:	9f95                	subw	a5,a5,a3
ffffffffc0207434:	c01c                	sw	a5,0(s0)
ffffffffc0207436:	02c70563          	beq	a4,a2,ffffffffc0207460 <add_timer+0x64>
ffffffffc020743a:	ff072683          	lw	a3,-16(a4)
ffffffffc020743e:	fed7f9e3          	bgeu	a5,a3,ffffffffc0207430 <add_timer+0x34>
ffffffffc0207442:	40f687bb          	subw	a5,a3,a5
ffffffffc0207446:	fef72823          	sw	a5,-16(a4)
ffffffffc020744a:	631c                	ld	a5,0(a4)
ffffffffc020744c:	e30c                	sd	a1,0(a4)
ffffffffc020744e:	e78c                	sd	a1,8(a5)
ffffffffc0207450:	ec18                	sd	a4,24(s0)
ffffffffc0207452:	e81c                	sd	a5,16(s0)
ffffffffc0207454:	c105                	beqz	a0,ffffffffc0207474 <add_timer+0x78>
ffffffffc0207456:	6402                	ld	s0,0(sp)
ffffffffc0207458:	60a2                	ld	ra,8(sp)
ffffffffc020745a:	0141                	addi	sp,sp,16
ffffffffc020745c:	811f906f          	j	ffffffffc0200c6c <intr_enable>
ffffffffc0207460:	0008e717          	auipc	a4,0x8e
ffffffffc0207464:	39070713          	addi	a4,a4,912 # ffffffffc02957f0 <timer_list>
ffffffffc0207468:	631c                	ld	a5,0(a4)
ffffffffc020746a:	e30c                	sd	a1,0(a4)
ffffffffc020746c:	e78c                	sd	a1,8(a5)
ffffffffc020746e:	ec18                	sd	a4,24(s0)
ffffffffc0207470:	e81c                	sd	a5,16(s0)
ffffffffc0207472:	f175                	bnez	a0,ffffffffc0207456 <add_timer+0x5a>
ffffffffc0207474:	60a2                	ld	ra,8(sp)
ffffffffc0207476:	6402                	ld	s0,0(sp)
ffffffffc0207478:	0141                	addi	sp,sp,16
ffffffffc020747a:	8082                	ret
ffffffffc020747c:	ff6f90ef          	jal	ra,ffffffffc0200c72 <intr_disable>
ffffffffc0207480:	4505                	li	a0,1
ffffffffc0207482:	b771                	j	ffffffffc020740e <add_timer+0x12>
ffffffffc0207484:	00006697          	auipc	a3,0x6
ffffffffc0207488:	53468693          	addi	a3,a3,1332 # ffffffffc020d9b8 <CSWTCH.79+0x618>
ffffffffc020748c:	00004617          	auipc	a2,0x4
ffffffffc0207490:	50460613          	addi	a2,a2,1284 # ffffffffc020b990 <commands+0x210>
ffffffffc0207494:	07a00593          	li	a1,122
ffffffffc0207498:	00006517          	auipc	a0,0x6
ffffffffc020749c:	4e850513          	addi	a0,a0,1256 # ffffffffc020d980 <CSWTCH.79+0x5e0>
ffffffffc02074a0:	ffff80ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc02074a4:	00006697          	auipc	a3,0x6
ffffffffc02074a8:	54468693          	addi	a3,a3,1348 # ffffffffc020d9e8 <CSWTCH.79+0x648>
ffffffffc02074ac:	00004617          	auipc	a2,0x4
ffffffffc02074b0:	4e460613          	addi	a2,a2,1252 # ffffffffc020b990 <commands+0x210>
ffffffffc02074b4:	07b00593          	li	a1,123
ffffffffc02074b8:	00006517          	auipc	a0,0x6
ffffffffc02074bc:	4c850513          	addi	a0,a0,1224 # ffffffffc020d980 <CSWTCH.79+0x5e0>
ffffffffc02074c0:	fdff80ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc02074c4 <del_timer>:
ffffffffc02074c4:	1101                	addi	sp,sp,-32
ffffffffc02074c6:	e822                	sd	s0,16(sp)
ffffffffc02074c8:	ec06                	sd	ra,24(sp)
ffffffffc02074ca:	e426                	sd	s1,8(sp)
ffffffffc02074cc:	842a                	mv	s0,a0
ffffffffc02074ce:	100027f3          	csrr	a5,sstatus
ffffffffc02074d2:	8b89                	andi	a5,a5,2
ffffffffc02074d4:	01050493          	addi	s1,a0,16
ffffffffc02074d8:	eb9d                	bnez	a5,ffffffffc020750e <del_timer+0x4a>
ffffffffc02074da:	6d1c                	ld	a5,24(a0)
ffffffffc02074dc:	02978463          	beq	a5,s1,ffffffffc0207504 <del_timer+0x40>
ffffffffc02074e0:	4114                	lw	a3,0(a0)
ffffffffc02074e2:	6918                	ld	a4,16(a0)
ffffffffc02074e4:	ce81                	beqz	a3,ffffffffc02074fc <del_timer+0x38>
ffffffffc02074e6:	0008e617          	auipc	a2,0x8e
ffffffffc02074ea:	30a60613          	addi	a2,a2,778 # ffffffffc02957f0 <timer_list>
ffffffffc02074ee:	00c78763          	beq	a5,a2,ffffffffc02074fc <del_timer+0x38>
ffffffffc02074f2:	ff07a603          	lw	a2,-16(a5)
ffffffffc02074f6:	9eb1                	addw	a3,a3,a2
ffffffffc02074f8:	fed7a823          	sw	a3,-16(a5)
ffffffffc02074fc:	e71c                	sd	a5,8(a4)
ffffffffc02074fe:	e398                	sd	a4,0(a5)
ffffffffc0207500:	ec04                	sd	s1,24(s0)
ffffffffc0207502:	e804                	sd	s1,16(s0)
ffffffffc0207504:	60e2                	ld	ra,24(sp)
ffffffffc0207506:	6442                	ld	s0,16(sp)
ffffffffc0207508:	64a2                	ld	s1,8(sp)
ffffffffc020750a:	6105                	addi	sp,sp,32
ffffffffc020750c:	8082                	ret
ffffffffc020750e:	f64f90ef          	jal	ra,ffffffffc0200c72 <intr_disable>
ffffffffc0207512:	6c1c                	ld	a5,24(s0)
ffffffffc0207514:	02978463          	beq	a5,s1,ffffffffc020753c <del_timer+0x78>
ffffffffc0207518:	4014                	lw	a3,0(s0)
ffffffffc020751a:	6818                	ld	a4,16(s0)
ffffffffc020751c:	ce81                	beqz	a3,ffffffffc0207534 <del_timer+0x70>
ffffffffc020751e:	0008e617          	auipc	a2,0x8e
ffffffffc0207522:	2d260613          	addi	a2,a2,722 # ffffffffc02957f0 <timer_list>
ffffffffc0207526:	00c78763          	beq	a5,a2,ffffffffc0207534 <del_timer+0x70>
ffffffffc020752a:	ff07a603          	lw	a2,-16(a5)
ffffffffc020752e:	9eb1                	addw	a3,a3,a2
ffffffffc0207530:	fed7a823          	sw	a3,-16(a5)
ffffffffc0207534:	e71c                	sd	a5,8(a4)
ffffffffc0207536:	e398                	sd	a4,0(a5)
ffffffffc0207538:	ec04                	sd	s1,24(s0)
ffffffffc020753a:	e804                	sd	s1,16(s0)
ffffffffc020753c:	6442                	ld	s0,16(sp)
ffffffffc020753e:	60e2                	ld	ra,24(sp)
ffffffffc0207540:	64a2                	ld	s1,8(sp)
ffffffffc0207542:	6105                	addi	sp,sp,32
ffffffffc0207544:	f28f906f          	j	ffffffffc0200c6c <intr_enable>

ffffffffc0207548 <run_timer_list>:
ffffffffc0207548:	7139                	addi	sp,sp,-64
ffffffffc020754a:	fc06                	sd	ra,56(sp)
ffffffffc020754c:	f822                	sd	s0,48(sp)
ffffffffc020754e:	f426                	sd	s1,40(sp)
ffffffffc0207550:	f04a                	sd	s2,32(sp)
ffffffffc0207552:	ec4e                	sd	s3,24(sp)
ffffffffc0207554:	e852                	sd	s4,16(sp)
ffffffffc0207556:	e456                	sd	s5,8(sp)
ffffffffc0207558:	e05a                	sd	s6,0(sp)
ffffffffc020755a:	100027f3          	csrr	a5,sstatus
ffffffffc020755e:	8b89                	andi	a5,a5,2
ffffffffc0207560:	4b01                	li	s6,0
ffffffffc0207562:	efe9                	bnez	a5,ffffffffc020763c <run_timer_list+0xf4>
ffffffffc0207564:	0008e997          	auipc	s3,0x8e
ffffffffc0207568:	28c98993          	addi	s3,s3,652 # ffffffffc02957f0 <timer_list>
ffffffffc020756c:	0089b403          	ld	s0,8(s3)
ffffffffc0207570:	07340a63          	beq	s0,s3,ffffffffc02075e4 <run_timer_list+0x9c>
ffffffffc0207574:	ff042783          	lw	a5,-16(s0)
ffffffffc0207578:	ff040913          	addi	s2,s0,-16
ffffffffc020757c:	0e078763          	beqz	a5,ffffffffc020766a <run_timer_list+0x122>
ffffffffc0207580:	fff7871b          	addiw	a4,a5,-1
ffffffffc0207584:	fee42823          	sw	a4,-16(s0)
ffffffffc0207588:	ef31                	bnez	a4,ffffffffc02075e4 <run_timer_list+0x9c>
ffffffffc020758a:	00006a97          	auipc	s5,0x6
ffffffffc020758e:	4c6a8a93          	addi	s5,s5,1222 # ffffffffc020da50 <CSWTCH.79+0x6b0>
ffffffffc0207592:	00006a17          	auipc	s4,0x6
ffffffffc0207596:	3eea0a13          	addi	s4,s4,1006 # ffffffffc020d980 <CSWTCH.79+0x5e0>
ffffffffc020759a:	a005                	j	ffffffffc02075ba <run_timer_list+0x72>
ffffffffc020759c:	0a07d763          	bgez	a5,ffffffffc020764a <run_timer_list+0x102>
ffffffffc02075a0:	8526                	mv	a0,s1
ffffffffc02075a2:	ce9ff0ef          	jal	ra,ffffffffc020728a <wakeup_proc>
ffffffffc02075a6:	854a                	mv	a0,s2
ffffffffc02075a8:	f1dff0ef          	jal	ra,ffffffffc02074c4 <del_timer>
ffffffffc02075ac:	03340c63          	beq	s0,s3,ffffffffc02075e4 <run_timer_list+0x9c>
ffffffffc02075b0:	ff042783          	lw	a5,-16(s0)
ffffffffc02075b4:	ff040913          	addi	s2,s0,-16
ffffffffc02075b8:	e795                	bnez	a5,ffffffffc02075e4 <run_timer_list+0x9c>
ffffffffc02075ba:	00893483          	ld	s1,8(s2)
ffffffffc02075be:	6400                	ld	s0,8(s0)
ffffffffc02075c0:	0ec4a783          	lw	a5,236(s1)
ffffffffc02075c4:	ffe1                	bnez	a5,ffffffffc020759c <run_timer_list+0x54>
ffffffffc02075c6:	40d4                	lw	a3,4(s1)
ffffffffc02075c8:	8656                	mv	a2,s5
ffffffffc02075ca:	0ba00593          	li	a1,186
ffffffffc02075ce:	8552                	mv	a0,s4
ffffffffc02075d0:	f37f80ef          	jal	ra,ffffffffc0200506 <__warn>
ffffffffc02075d4:	8526                	mv	a0,s1
ffffffffc02075d6:	cb5ff0ef          	jal	ra,ffffffffc020728a <wakeup_proc>
ffffffffc02075da:	854a                	mv	a0,s2
ffffffffc02075dc:	ee9ff0ef          	jal	ra,ffffffffc02074c4 <del_timer>
ffffffffc02075e0:	fd3418e3          	bne	s0,s3,ffffffffc02075b0 <run_timer_list+0x68>
ffffffffc02075e4:	0008f597          	auipc	a1,0x8f
ffffffffc02075e8:	2dc5b583          	ld	a1,732(a1) # ffffffffc02968c0 <current>
ffffffffc02075ec:	c18d                	beqz	a1,ffffffffc020760e <run_timer_list+0xc6>
ffffffffc02075ee:	0008f797          	auipc	a5,0x8f
ffffffffc02075f2:	2da7b783          	ld	a5,730(a5) # ffffffffc02968c8 <idleproc>
ffffffffc02075f6:	04f58763          	beq	a1,a5,ffffffffc0207644 <run_timer_list+0xfc>
ffffffffc02075fa:	0008f797          	auipc	a5,0x8f
ffffffffc02075fe:	2ee7b783          	ld	a5,750(a5) # ffffffffc02968e8 <sched_class>
ffffffffc0207602:	779c                	ld	a5,40(a5)
ffffffffc0207604:	0008f517          	auipc	a0,0x8f
ffffffffc0207608:	2dc53503          	ld	a0,732(a0) # ffffffffc02968e0 <rq>
ffffffffc020760c:	9782                	jalr	a5
ffffffffc020760e:	000b1c63          	bnez	s6,ffffffffc0207626 <run_timer_list+0xde>
ffffffffc0207612:	70e2                	ld	ra,56(sp)
ffffffffc0207614:	7442                	ld	s0,48(sp)
ffffffffc0207616:	74a2                	ld	s1,40(sp)
ffffffffc0207618:	7902                	ld	s2,32(sp)
ffffffffc020761a:	69e2                	ld	s3,24(sp)
ffffffffc020761c:	6a42                	ld	s4,16(sp)
ffffffffc020761e:	6aa2                	ld	s5,8(sp)
ffffffffc0207620:	6b02                	ld	s6,0(sp)
ffffffffc0207622:	6121                	addi	sp,sp,64
ffffffffc0207624:	8082                	ret
ffffffffc0207626:	7442                	ld	s0,48(sp)
ffffffffc0207628:	70e2                	ld	ra,56(sp)
ffffffffc020762a:	74a2                	ld	s1,40(sp)
ffffffffc020762c:	7902                	ld	s2,32(sp)
ffffffffc020762e:	69e2                	ld	s3,24(sp)
ffffffffc0207630:	6a42                	ld	s4,16(sp)
ffffffffc0207632:	6aa2                	ld	s5,8(sp)
ffffffffc0207634:	6b02                	ld	s6,0(sp)
ffffffffc0207636:	6121                	addi	sp,sp,64
ffffffffc0207638:	e34f906f          	j	ffffffffc0200c6c <intr_enable>
ffffffffc020763c:	e36f90ef          	jal	ra,ffffffffc0200c72 <intr_disable>
ffffffffc0207640:	4b05                	li	s6,1
ffffffffc0207642:	b70d                	j	ffffffffc0207564 <run_timer_list+0x1c>
ffffffffc0207644:	4785                	li	a5,1
ffffffffc0207646:	ed9c                	sd	a5,24(a1)
ffffffffc0207648:	b7d9                	j	ffffffffc020760e <run_timer_list+0xc6>
ffffffffc020764a:	00006697          	auipc	a3,0x6
ffffffffc020764e:	3de68693          	addi	a3,a3,990 # ffffffffc020da28 <CSWTCH.79+0x688>
ffffffffc0207652:	00004617          	auipc	a2,0x4
ffffffffc0207656:	33e60613          	addi	a2,a2,830 # ffffffffc020b990 <commands+0x210>
ffffffffc020765a:	0b600593          	li	a1,182
ffffffffc020765e:	00006517          	auipc	a0,0x6
ffffffffc0207662:	32250513          	addi	a0,a0,802 # ffffffffc020d980 <CSWTCH.79+0x5e0>
ffffffffc0207666:	e39f80ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc020766a:	00006697          	auipc	a3,0x6
ffffffffc020766e:	3a668693          	addi	a3,a3,934 # ffffffffc020da10 <CSWTCH.79+0x670>
ffffffffc0207672:	00004617          	auipc	a2,0x4
ffffffffc0207676:	31e60613          	addi	a2,a2,798 # ffffffffc020b990 <commands+0x210>
ffffffffc020767a:	0ae00593          	li	a1,174
ffffffffc020767e:	00006517          	auipc	a0,0x6
ffffffffc0207682:	30250513          	addi	a0,a0,770 # ffffffffc020d980 <CSWTCH.79+0x5e0>
ffffffffc0207686:	e19f80ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc020768a <sys_getpid>:
ffffffffc020768a:	0008f797          	auipc	a5,0x8f
ffffffffc020768e:	2367b783          	ld	a5,566(a5) # ffffffffc02968c0 <current>
ffffffffc0207692:	43c8                	lw	a0,4(a5)
ffffffffc0207694:	8082                	ret

ffffffffc0207696 <sys_pgdir>:
ffffffffc0207696:	4501                	li	a0,0
ffffffffc0207698:	8082                	ret

ffffffffc020769a <sys_gettime>:
ffffffffc020769a:	0008f797          	auipc	a5,0x8f
ffffffffc020769e:	1d67b783          	ld	a5,470(a5) # ffffffffc0296870 <ticks>
ffffffffc02076a2:	0027951b          	slliw	a0,a5,0x2
ffffffffc02076a6:	9d3d                	addw	a0,a0,a5
ffffffffc02076a8:	0015151b          	slliw	a0,a0,0x1
ffffffffc02076ac:	8082                	ret

ffffffffc02076ae <sys_lab6_set_priority>:
ffffffffc02076ae:	4108                	lw	a0,0(a0)
ffffffffc02076b0:	1141                	addi	sp,sp,-16
ffffffffc02076b2:	e406                	sd	ra,8(sp)
ffffffffc02076b4:	975ff0ef          	jal	ra,ffffffffc0207028 <lab6_set_priority>
ffffffffc02076b8:	60a2                	ld	ra,8(sp)
ffffffffc02076ba:	4501                	li	a0,0
ffffffffc02076bc:	0141                	addi	sp,sp,16
ffffffffc02076be:	8082                	ret

ffffffffc02076c0 <sys_dup>:
ffffffffc02076c0:	450c                	lw	a1,8(a0)
ffffffffc02076c2:	4108                	lw	a0,0(a0)
ffffffffc02076c4:	b04fe06f          	j	ffffffffc02059c8 <sysfile_dup>

ffffffffc02076c8 <sys_getdirentry>:
ffffffffc02076c8:	650c                	ld	a1,8(a0)
ffffffffc02076ca:	4108                	lw	a0,0(a0)
ffffffffc02076cc:	a0cfe06f          	j	ffffffffc02058d8 <sysfile_getdirentry>

ffffffffc02076d0 <sys_getcwd>:
ffffffffc02076d0:	650c                	ld	a1,8(a0)
ffffffffc02076d2:	6108                	ld	a0,0(a0)
ffffffffc02076d4:	960fe06f          	j	ffffffffc0205834 <sysfile_getcwd>

ffffffffc02076d8 <sys_fsync>:
ffffffffc02076d8:	4108                	lw	a0,0(a0)
ffffffffc02076da:	956fe06f          	j	ffffffffc0205830 <sysfile_fsync>

ffffffffc02076de <sys_fstat>:
ffffffffc02076de:	650c                	ld	a1,8(a0)
ffffffffc02076e0:	4108                	lw	a0,0(a0)
ffffffffc02076e2:	8aefe06f          	j	ffffffffc0205790 <sysfile_fstat>

ffffffffc02076e6 <sys_seek>:
ffffffffc02076e6:	4910                	lw	a2,16(a0)
ffffffffc02076e8:	650c                	ld	a1,8(a0)
ffffffffc02076ea:	4108                	lw	a0,0(a0)
ffffffffc02076ec:	8a0fe06f          	j	ffffffffc020578c <sysfile_seek>

ffffffffc02076f0 <sys_write>:
ffffffffc02076f0:	6910                	ld	a2,16(a0)
ffffffffc02076f2:	650c                	ld	a1,8(a0)
ffffffffc02076f4:	4108                	lw	a0,0(a0)
ffffffffc02076f6:	f7dfd06f          	j	ffffffffc0205672 <sysfile_write>

ffffffffc02076fa <sys_read>:
ffffffffc02076fa:	6910                	ld	a2,16(a0)
ffffffffc02076fc:	650c                	ld	a1,8(a0)
ffffffffc02076fe:	4108                	lw	a0,0(a0)
ffffffffc0207700:	e5ffd06f          	j	ffffffffc020555e <sysfile_read>

ffffffffc0207704 <sys_close>:
ffffffffc0207704:	4108                	lw	a0,0(a0)
ffffffffc0207706:	e55fd06f          	j	ffffffffc020555a <sysfile_close>

ffffffffc020770a <sys_open>:
ffffffffc020770a:	450c                	lw	a1,8(a0)
ffffffffc020770c:	6108                	ld	a0,0(a0)
ffffffffc020770e:	e19fd06f          	j	ffffffffc0205526 <sysfile_open>

ffffffffc0207712 <sys_putc>:
ffffffffc0207712:	4108                	lw	a0,0(a0)
ffffffffc0207714:	1141                	addi	sp,sp,-16
ffffffffc0207716:	e406                	sd	ra,8(sp)
ffffffffc0207718:	acbf80ef          	jal	ra,ffffffffc02001e2 <cputchar>
ffffffffc020771c:	60a2                	ld	ra,8(sp)
ffffffffc020771e:	4501                	li	a0,0
ffffffffc0207720:	0141                	addi	sp,sp,16
ffffffffc0207722:	8082                	ret

ffffffffc0207724 <sys_kill>:
ffffffffc0207724:	4108                	lw	a0,0(a0)
ffffffffc0207726:	ea0ff06f          	j	ffffffffc0206dc6 <do_kill>

ffffffffc020772a <sys_sleep>:
ffffffffc020772a:	4108                	lw	a0,0(a0)
ffffffffc020772c:	937ff06f          	j	ffffffffc0207062 <do_sleep>

ffffffffc0207730 <sys_yield>:
ffffffffc0207730:	e48ff06f          	j	ffffffffc0206d78 <do_yield>

ffffffffc0207734 <sys_exec>:
ffffffffc0207734:	6910                	ld	a2,16(a0)
ffffffffc0207736:	450c                	lw	a1,8(a0)
ffffffffc0207738:	6108                	ld	a0,0(a0)
ffffffffc020773a:	cfffe06f          	j	ffffffffc0206438 <do_execve>

ffffffffc020773e <sys_wait>:
ffffffffc020773e:	650c                	ld	a1,8(a0)
ffffffffc0207740:	4108                	lw	a0,0(a0)
ffffffffc0207742:	e46ff06f          	j	ffffffffc0206d88 <do_wait>

ffffffffc0207746 <sys_fork>:
ffffffffc0207746:	0008f797          	auipc	a5,0x8f
ffffffffc020774a:	17a7b783          	ld	a5,378(a5) # ffffffffc02968c0 <current>
ffffffffc020774e:	73d0                	ld	a2,160(a5)
ffffffffc0207750:	4501                	li	a0,0
ffffffffc0207752:	6a0c                	ld	a1,16(a2)
ffffffffc0207754:	c0efe06f          	j	ffffffffc0205b62 <do_fork>

ffffffffc0207758 <sys_exit>:
ffffffffc0207758:	4108                	lw	a0,0(a0)
ffffffffc020775a:	85bfe06f          	j	ffffffffc0205fb4 <do_exit>

ffffffffc020775e <syscall>:
ffffffffc020775e:	715d                	addi	sp,sp,-80
ffffffffc0207760:	fc26                	sd	s1,56(sp)
ffffffffc0207762:	0008f497          	auipc	s1,0x8f
ffffffffc0207766:	15e48493          	addi	s1,s1,350 # ffffffffc02968c0 <current>
ffffffffc020776a:	6098                	ld	a4,0(s1)
ffffffffc020776c:	e0a2                	sd	s0,64(sp)
ffffffffc020776e:	f84a                	sd	s2,48(sp)
ffffffffc0207770:	7340                	ld	s0,160(a4)
ffffffffc0207772:	e486                	sd	ra,72(sp)
ffffffffc0207774:	0ff00793          	li	a5,255
ffffffffc0207778:	05042903          	lw	s2,80(s0)
ffffffffc020777c:	0327ee63          	bltu	a5,s2,ffffffffc02077b8 <syscall+0x5a>
ffffffffc0207780:	00391713          	slli	a4,s2,0x3
ffffffffc0207784:	00006797          	auipc	a5,0x6
ffffffffc0207788:	33478793          	addi	a5,a5,820 # ffffffffc020dab8 <syscalls>
ffffffffc020778c:	97ba                	add	a5,a5,a4
ffffffffc020778e:	639c                	ld	a5,0(a5)
ffffffffc0207790:	c785                	beqz	a5,ffffffffc02077b8 <syscall+0x5a>
ffffffffc0207792:	6c28                	ld	a0,88(s0)
ffffffffc0207794:	702c                	ld	a1,96(s0)
ffffffffc0207796:	7430                	ld	a2,104(s0)
ffffffffc0207798:	7834                	ld	a3,112(s0)
ffffffffc020779a:	7c38                	ld	a4,120(s0)
ffffffffc020779c:	e42a                	sd	a0,8(sp)
ffffffffc020779e:	e82e                	sd	a1,16(sp)
ffffffffc02077a0:	ec32                	sd	a2,24(sp)
ffffffffc02077a2:	f036                	sd	a3,32(sp)
ffffffffc02077a4:	f43a                	sd	a4,40(sp)
ffffffffc02077a6:	0028                	addi	a0,sp,8
ffffffffc02077a8:	9782                	jalr	a5
ffffffffc02077aa:	60a6                	ld	ra,72(sp)
ffffffffc02077ac:	e828                	sd	a0,80(s0)
ffffffffc02077ae:	6406                	ld	s0,64(sp)
ffffffffc02077b0:	74e2                	ld	s1,56(sp)
ffffffffc02077b2:	7942                	ld	s2,48(sp)
ffffffffc02077b4:	6161                	addi	sp,sp,80
ffffffffc02077b6:	8082                	ret
ffffffffc02077b8:	8522                	mv	a0,s0
ffffffffc02077ba:	fd0f90ef          	jal	ra,ffffffffc0200f8a <print_trapframe>
ffffffffc02077be:	609c                	ld	a5,0(s1)
ffffffffc02077c0:	86ca                	mv	a3,s2
ffffffffc02077c2:	00006617          	auipc	a2,0x6
ffffffffc02077c6:	2ae60613          	addi	a2,a2,686 # ffffffffc020da70 <CSWTCH.79+0x6d0>
ffffffffc02077ca:	43d8                	lw	a4,4(a5)
ffffffffc02077cc:	0d800593          	li	a1,216
ffffffffc02077d0:	0b478793          	addi	a5,a5,180
ffffffffc02077d4:	00006517          	auipc	a0,0x6
ffffffffc02077d8:	2cc50513          	addi	a0,a0,716 # ffffffffc020daa0 <CSWTCH.79+0x700>
ffffffffc02077dc:	cc3f80ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc02077e0 <__alloc_inode>:
ffffffffc02077e0:	1141                	addi	sp,sp,-16
ffffffffc02077e2:	e022                	sd	s0,0(sp)
ffffffffc02077e4:	842a                	mv	s0,a0
ffffffffc02077e6:	07800513          	li	a0,120
ffffffffc02077ea:	e406                	sd	ra,8(sp)
ffffffffc02077ec:	fa2fa0ef          	jal	ra,ffffffffc0201f8e <kmalloc>
ffffffffc02077f0:	c111                	beqz	a0,ffffffffc02077f4 <__alloc_inode+0x14>
ffffffffc02077f2:	cd20                	sw	s0,88(a0)
ffffffffc02077f4:	60a2                	ld	ra,8(sp)
ffffffffc02077f6:	6402                	ld	s0,0(sp)
ffffffffc02077f8:	0141                	addi	sp,sp,16
ffffffffc02077fa:	8082                	ret

ffffffffc02077fc <inode_init>:
ffffffffc02077fc:	4785                	li	a5,1
ffffffffc02077fe:	06052023          	sw	zero,96(a0)
ffffffffc0207802:	f92c                	sd	a1,112(a0)
ffffffffc0207804:	f530                	sd	a2,104(a0)
ffffffffc0207806:	cd7c                	sw	a5,92(a0)
ffffffffc0207808:	8082                	ret

ffffffffc020780a <inode_kill>:
ffffffffc020780a:	4d78                	lw	a4,92(a0)
ffffffffc020780c:	1141                	addi	sp,sp,-16
ffffffffc020780e:	e406                	sd	ra,8(sp)
ffffffffc0207810:	e719                	bnez	a4,ffffffffc020781e <inode_kill+0x14>
ffffffffc0207812:	513c                	lw	a5,96(a0)
ffffffffc0207814:	e78d                	bnez	a5,ffffffffc020783e <inode_kill+0x34>
ffffffffc0207816:	60a2                	ld	ra,8(sp)
ffffffffc0207818:	0141                	addi	sp,sp,16
ffffffffc020781a:	825fa06f          	j	ffffffffc020203e <kfree>
ffffffffc020781e:	00007697          	auipc	a3,0x7
ffffffffc0207822:	a9a68693          	addi	a3,a3,-1382 # ffffffffc020e2b8 <syscalls+0x800>
ffffffffc0207826:	00004617          	auipc	a2,0x4
ffffffffc020782a:	16a60613          	addi	a2,a2,362 # ffffffffc020b990 <commands+0x210>
ffffffffc020782e:	02900593          	li	a1,41
ffffffffc0207832:	00007517          	auipc	a0,0x7
ffffffffc0207836:	aa650513          	addi	a0,a0,-1370 # ffffffffc020e2d8 <syscalls+0x820>
ffffffffc020783a:	c65f80ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc020783e:	00007697          	auipc	a3,0x7
ffffffffc0207842:	ab268693          	addi	a3,a3,-1358 # ffffffffc020e2f0 <syscalls+0x838>
ffffffffc0207846:	00004617          	auipc	a2,0x4
ffffffffc020784a:	14a60613          	addi	a2,a2,330 # ffffffffc020b990 <commands+0x210>
ffffffffc020784e:	02a00593          	li	a1,42
ffffffffc0207852:	00007517          	auipc	a0,0x7
ffffffffc0207856:	a8650513          	addi	a0,a0,-1402 # ffffffffc020e2d8 <syscalls+0x820>
ffffffffc020785a:	c45f80ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc020785e <inode_ref_inc>:
ffffffffc020785e:	4d7c                	lw	a5,92(a0)
ffffffffc0207860:	2785                	addiw	a5,a5,1
ffffffffc0207862:	cd7c                	sw	a5,92(a0)
ffffffffc0207864:	0007851b          	sext.w	a0,a5
ffffffffc0207868:	8082                	ret

ffffffffc020786a <inode_open_inc>:
ffffffffc020786a:	513c                	lw	a5,96(a0)
ffffffffc020786c:	2785                	addiw	a5,a5,1
ffffffffc020786e:	d13c                	sw	a5,96(a0)
ffffffffc0207870:	0007851b          	sext.w	a0,a5
ffffffffc0207874:	8082                	ret

ffffffffc0207876 <inode_check>:
ffffffffc0207876:	1141                	addi	sp,sp,-16
ffffffffc0207878:	e406                	sd	ra,8(sp)
ffffffffc020787a:	c90d                	beqz	a0,ffffffffc02078ac <inode_check+0x36>
ffffffffc020787c:	793c                	ld	a5,112(a0)
ffffffffc020787e:	c79d                	beqz	a5,ffffffffc02078ac <inode_check+0x36>
ffffffffc0207880:	6398                	ld	a4,0(a5)
ffffffffc0207882:	4625d7b7          	lui	a5,0x4625d
ffffffffc0207886:	0786                	slli	a5,a5,0x1
ffffffffc0207888:	47678793          	addi	a5,a5,1142 # 4625d476 <_binary_bin_sfs_img_size+0x461e8176>
ffffffffc020788c:	08f71063          	bne	a4,a5,ffffffffc020790c <inode_check+0x96>
ffffffffc0207890:	4d78                	lw	a4,92(a0)
ffffffffc0207892:	513c                	lw	a5,96(a0)
ffffffffc0207894:	04f74c63          	blt	a4,a5,ffffffffc02078ec <inode_check+0x76>
ffffffffc0207898:	0407ca63          	bltz	a5,ffffffffc02078ec <inode_check+0x76>
ffffffffc020789c:	66c1                	lui	a3,0x10
ffffffffc020789e:	02d75763          	bge	a4,a3,ffffffffc02078cc <inode_check+0x56>
ffffffffc02078a2:	02d7d563          	bge	a5,a3,ffffffffc02078cc <inode_check+0x56>
ffffffffc02078a6:	60a2                	ld	ra,8(sp)
ffffffffc02078a8:	0141                	addi	sp,sp,16
ffffffffc02078aa:	8082                	ret
ffffffffc02078ac:	00007697          	auipc	a3,0x7
ffffffffc02078b0:	a6468693          	addi	a3,a3,-1436 # ffffffffc020e310 <syscalls+0x858>
ffffffffc02078b4:	00004617          	auipc	a2,0x4
ffffffffc02078b8:	0dc60613          	addi	a2,a2,220 # ffffffffc020b990 <commands+0x210>
ffffffffc02078bc:	06e00593          	li	a1,110
ffffffffc02078c0:	00007517          	auipc	a0,0x7
ffffffffc02078c4:	a1850513          	addi	a0,a0,-1512 # ffffffffc020e2d8 <syscalls+0x820>
ffffffffc02078c8:	bd7f80ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc02078cc:	00007697          	auipc	a3,0x7
ffffffffc02078d0:	ac468693          	addi	a3,a3,-1340 # ffffffffc020e390 <syscalls+0x8d8>
ffffffffc02078d4:	00004617          	auipc	a2,0x4
ffffffffc02078d8:	0bc60613          	addi	a2,a2,188 # ffffffffc020b990 <commands+0x210>
ffffffffc02078dc:	07200593          	li	a1,114
ffffffffc02078e0:	00007517          	auipc	a0,0x7
ffffffffc02078e4:	9f850513          	addi	a0,a0,-1544 # ffffffffc020e2d8 <syscalls+0x820>
ffffffffc02078e8:	bb7f80ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc02078ec:	00007697          	auipc	a3,0x7
ffffffffc02078f0:	a7468693          	addi	a3,a3,-1420 # ffffffffc020e360 <syscalls+0x8a8>
ffffffffc02078f4:	00004617          	auipc	a2,0x4
ffffffffc02078f8:	09c60613          	addi	a2,a2,156 # ffffffffc020b990 <commands+0x210>
ffffffffc02078fc:	07100593          	li	a1,113
ffffffffc0207900:	00007517          	auipc	a0,0x7
ffffffffc0207904:	9d850513          	addi	a0,a0,-1576 # ffffffffc020e2d8 <syscalls+0x820>
ffffffffc0207908:	b97f80ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc020790c:	00007697          	auipc	a3,0x7
ffffffffc0207910:	a2c68693          	addi	a3,a3,-1492 # ffffffffc020e338 <syscalls+0x880>
ffffffffc0207914:	00004617          	auipc	a2,0x4
ffffffffc0207918:	07c60613          	addi	a2,a2,124 # ffffffffc020b990 <commands+0x210>
ffffffffc020791c:	06f00593          	li	a1,111
ffffffffc0207920:	00007517          	auipc	a0,0x7
ffffffffc0207924:	9b850513          	addi	a0,a0,-1608 # ffffffffc020e2d8 <syscalls+0x820>
ffffffffc0207928:	b77f80ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc020792c <inode_ref_dec>:
ffffffffc020792c:	4d7c                	lw	a5,92(a0)
ffffffffc020792e:	1101                	addi	sp,sp,-32
ffffffffc0207930:	ec06                	sd	ra,24(sp)
ffffffffc0207932:	e822                	sd	s0,16(sp)
ffffffffc0207934:	e426                	sd	s1,8(sp)
ffffffffc0207936:	e04a                	sd	s2,0(sp)
ffffffffc0207938:	06f05e63          	blez	a5,ffffffffc02079b4 <inode_ref_dec+0x88>
ffffffffc020793c:	fff7849b          	addiw	s1,a5,-1
ffffffffc0207940:	cd64                	sw	s1,92(a0)
ffffffffc0207942:	842a                	mv	s0,a0
ffffffffc0207944:	e09d                	bnez	s1,ffffffffc020796a <inode_ref_dec+0x3e>
ffffffffc0207946:	793c                	ld	a5,112(a0)
ffffffffc0207948:	c7b1                	beqz	a5,ffffffffc0207994 <inode_ref_dec+0x68>
ffffffffc020794a:	0487b903          	ld	s2,72(a5)
ffffffffc020794e:	04090363          	beqz	s2,ffffffffc0207994 <inode_ref_dec+0x68>
ffffffffc0207952:	00007597          	auipc	a1,0x7
ffffffffc0207956:	aee58593          	addi	a1,a1,-1298 # ffffffffc020e440 <syscalls+0x988>
ffffffffc020795a:	f1dff0ef          	jal	ra,ffffffffc0207876 <inode_check>
ffffffffc020795e:	8522                	mv	a0,s0
ffffffffc0207960:	9902                	jalr	s2
ffffffffc0207962:	c501                	beqz	a0,ffffffffc020796a <inode_ref_dec+0x3e>
ffffffffc0207964:	57c5                	li	a5,-15
ffffffffc0207966:	00f51963          	bne	a0,a5,ffffffffc0207978 <inode_ref_dec+0x4c>
ffffffffc020796a:	60e2                	ld	ra,24(sp)
ffffffffc020796c:	6442                	ld	s0,16(sp)
ffffffffc020796e:	6902                	ld	s2,0(sp)
ffffffffc0207970:	8526                	mv	a0,s1
ffffffffc0207972:	64a2                	ld	s1,8(sp)
ffffffffc0207974:	6105                	addi	sp,sp,32
ffffffffc0207976:	8082                	ret
ffffffffc0207978:	85aa                	mv	a1,a0
ffffffffc020797a:	00007517          	auipc	a0,0x7
ffffffffc020797e:	ace50513          	addi	a0,a0,-1330 # ffffffffc020e448 <syscalls+0x990>
ffffffffc0207982:	825f80ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc0207986:	60e2                	ld	ra,24(sp)
ffffffffc0207988:	6442                	ld	s0,16(sp)
ffffffffc020798a:	6902                	ld	s2,0(sp)
ffffffffc020798c:	8526                	mv	a0,s1
ffffffffc020798e:	64a2                	ld	s1,8(sp)
ffffffffc0207990:	6105                	addi	sp,sp,32
ffffffffc0207992:	8082                	ret
ffffffffc0207994:	00007697          	auipc	a3,0x7
ffffffffc0207998:	a5c68693          	addi	a3,a3,-1444 # ffffffffc020e3f0 <syscalls+0x938>
ffffffffc020799c:	00004617          	auipc	a2,0x4
ffffffffc02079a0:	ff460613          	addi	a2,a2,-12 # ffffffffc020b990 <commands+0x210>
ffffffffc02079a4:	04400593          	li	a1,68
ffffffffc02079a8:	00007517          	auipc	a0,0x7
ffffffffc02079ac:	93050513          	addi	a0,a0,-1744 # ffffffffc020e2d8 <syscalls+0x820>
ffffffffc02079b0:	aeff80ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc02079b4:	00007697          	auipc	a3,0x7
ffffffffc02079b8:	a1c68693          	addi	a3,a3,-1508 # ffffffffc020e3d0 <syscalls+0x918>
ffffffffc02079bc:	00004617          	auipc	a2,0x4
ffffffffc02079c0:	fd460613          	addi	a2,a2,-44 # ffffffffc020b990 <commands+0x210>
ffffffffc02079c4:	03f00593          	li	a1,63
ffffffffc02079c8:	00007517          	auipc	a0,0x7
ffffffffc02079cc:	91050513          	addi	a0,a0,-1776 # ffffffffc020e2d8 <syscalls+0x820>
ffffffffc02079d0:	acff80ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc02079d4 <inode_open_dec>:
ffffffffc02079d4:	513c                	lw	a5,96(a0)
ffffffffc02079d6:	1101                	addi	sp,sp,-32
ffffffffc02079d8:	ec06                	sd	ra,24(sp)
ffffffffc02079da:	e822                	sd	s0,16(sp)
ffffffffc02079dc:	e426                	sd	s1,8(sp)
ffffffffc02079de:	e04a                	sd	s2,0(sp)
ffffffffc02079e0:	06f05b63          	blez	a5,ffffffffc0207a56 <inode_open_dec+0x82>
ffffffffc02079e4:	fff7849b          	addiw	s1,a5,-1
ffffffffc02079e8:	d124                	sw	s1,96(a0)
ffffffffc02079ea:	842a                	mv	s0,a0
ffffffffc02079ec:	e085                	bnez	s1,ffffffffc0207a0c <inode_open_dec+0x38>
ffffffffc02079ee:	793c                	ld	a5,112(a0)
ffffffffc02079f0:	c3b9                	beqz	a5,ffffffffc0207a36 <inode_open_dec+0x62>
ffffffffc02079f2:	0107b903          	ld	s2,16(a5)
ffffffffc02079f6:	04090063          	beqz	s2,ffffffffc0207a36 <inode_open_dec+0x62>
ffffffffc02079fa:	00007597          	auipc	a1,0x7
ffffffffc02079fe:	ade58593          	addi	a1,a1,-1314 # ffffffffc020e4d8 <syscalls+0xa20>
ffffffffc0207a02:	e75ff0ef          	jal	ra,ffffffffc0207876 <inode_check>
ffffffffc0207a06:	8522                	mv	a0,s0
ffffffffc0207a08:	9902                	jalr	s2
ffffffffc0207a0a:	e901                	bnez	a0,ffffffffc0207a1a <inode_open_dec+0x46>
ffffffffc0207a0c:	60e2                	ld	ra,24(sp)
ffffffffc0207a0e:	6442                	ld	s0,16(sp)
ffffffffc0207a10:	6902                	ld	s2,0(sp)
ffffffffc0207a12:	8526                	mv	a0,s1
ffffffffc0207a14:	64a2                	ld	s1,8(sp)
ffffffffc0207a16:	6105                	addi	sp,sp,32
ffffffffc0207a18:	8082                	ret
ffffffffc0207a1a:	85aa                	mv	a1,a0
ffffffffc0207a1c:	00007517          	auipc	a0,0x7
ffffffffc0207a20:	ac450513          	addi	a0,a0,-1340 # ffffffffc020e4e0 <syscalls+0xa28>
ffffffffc0207a24:	f82f80ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc0207a28:	60e2                	ld	ra,24(sp)
ffffffffc0207a2a:	6442                	ld	s0,16(sp)
ffffffffc0207a2c:	6902                	ld	s2,0(sp)
ffffffffc0207a2e:	8526                	mv	a0,s1
ffffffffc0207a30:	64a2                	ld	s1,8(sp)
ffffffffc0207a32:	6105                	addi	sp,sp,32
ffffffffc0207a34:	8082                	ret
ffffffffc0207a36:	00007697          	auipc	a3,0x7
ffffffffc0207a3a:	a5268693          	addi	a3,a3,-1454 # ffffffffc020e488 <syscalls+0x9d0>
ffffffffc0207a3e:	00004617          	auipc	a2,0x4
ffffffffc0207a42:	f5260613          	addi	a2,a2,-174 # ffffffffc020b990 <commands+0x210>
ffffffffc0207a46:	06100593          	li	a1,97
ffffffffc0207a4a:	00007517          	auipc	a0,0x7
ffffffffc0207a4e:	88e50513          	addi	a0,a0,-1906 # ffffffffc020e2d8 <syscalls+0x820>
ffffffffc0207a52:	a4df80ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0207a56:	00007697          	auipc	a3,0x7
ffffffffc0207a5a:	a1268693          	addi	a3,a3,-1518 # ffffffffc020e468 <syscalls+0x9b0>
ffffffffc0207a5e:	00004617          	auipc	a2,0x4
ffffffffc0207a62:	f3260613          	addi	a2,a2,-206 # ffffffffc020b990 <commands+0x210>
ffffffffc0207a66:	05c00593          	li	a1,92
ffffffffc0207a6a:	00007517          	auipc	a0,0x7
ffffffffc0207a6e:	86e50513          	addi	a0,a0,-1938 # ffffffffc020e2d8 <syscalls+0x820>
ffffffffc0207a72:	a2df80ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc0207a76 <__alloc_fs>:
ffffffffc0207a76:	1141                	addi	sp,sp,-16
ffffffffc0207a78:	e022                	sd	s0,0(sp)
ffffffffc0207a7a:	842a                	mv	s0,a0
ffffffffc0207a7c:	0d800513          	li	a0,216
ffffffffc0207a80:	e406                	sd	ra,8(sp)
ffffffffc0207a82:	d0cfa0ef          	jal	ra,ffffffffc0201f8e <kmalloc>
ffffffffc0207a86:	c119                	beqz	a0,ffffffffc0207a8c <__alloc_fs+0x16>
ffffffffc0207a88:	0a852823          	sw	s0,176(a0)
ffffffffc0207a8c:	60a2                	ld	ra,8(sp)
ffffffffc0207a8e:	6402                	ld	s0,0(sp)
ffffffffc0207a90:	0141                	addi	sp,sp,16
ffffffffc0207a92:	8082                	ret

ffffffffc0207a94 <vfs_init>:
ffffffffc0207a94:	1141                	addi	sp,sp,-16
ffffffffc0207a96:	4585                	li	a1,1
ffffffffc0207a98:	0008e517          	auipc	a0,0x8e
ffffffffc0207a9c:	d6850513          	addi	a0,a0,-664 # ffffffffc0295800 <bootfs_sem>
ffffffffc0207aa0:	e406                	sd	ra,8(sp)
ffffffffc0207aa2:	ab9fc0ef          	jal	ra,ffffffffc020455a <sem_init>
ffffffffc0207aa6:	60a2                	ld	ra,8(sp)
ffffffffc0207aa8:	0141                	addi	sp,sp,16
ffffffffc0207aaa:	a40d                	j	ffffffffc0207ccc <vfs_devlist_init>

ffffffffc0207aac <vfs_set_bootfs>:
ffffffffc0207aac:	7179                	addi	sp,sp,-48
ffffffffc0207aae:	f022                	sd	s0,32(sp)
ffffffffc0207ab0:	f406                	sd	ra,40(sp)
ffffffffc0207ab2:	ec26                	sd	s1,24(sp)
ffffffffc0207ab4:	e402                	sd	zero,8(sp)
ffffffffc0207ab6:	842a                	mv	s0,a0
ffffffffc0207ab8:	c915                	beqz	a0,ffffffffc0207aec <vfs_set_bootfs+0x40>
ffffffffc0207aba:	03a00593          	li	a1,58
ffffffffc0207abe:	1d5030ef          	jal	ra,ffffffffc020b492 <strchr>
ffffffffc0207ac2:	c135                	beqz	a0,ffffffffc0207b26 <vfs_set_bootfs+0x7a>
ffffffffc0207ac4:	00154783          	lbu	a5,1(a0)
ffffffffc0207ac8:	efb9                	bnez	a5,ffffffffc0207b26 <vfs_set_bootfs+0x7a>
ffffffffc0207aca:	8522                	mv	a0,s0
ffffffffc0207acc:	11f000ef          	jal	ra,ffffffffc02083ea <vfs_chdir>
ffffffffc0207ad0:	842a                	mv	s0,a0
ffffffffc0207ad2:	c519                	beqz	a0,ffffffffc0207ae0 <vfs_set_bootfs+0x34>
ffffffffc0207ad4:	70a2                	ld	ra,40(sp)
ffffffffc0207ad6:	8522                	mv	a0,s0
ffffffffc0207ad8:	7402                	ld	s0,32(sp)
ffffffffc0207ada:	64e2                	ld	s1,24(sp)
ffffffffc0207adc:	6145                	addi	sp,sp,48
ffffffffc0207ade:	8082                	ret
ffffffffc0207ae0:	0028                	addi	a0,sp,8
ffffffffc0207ae2:	013000ef          	jal	ra,ffffffffc02082f4 <vfs_get_curdir>
ffffffffc0207ae6:	842a                	mv	s0,a0
ffffffffc0207ae8:	f575                	bnez	a0,ffffffffc0207ad4 <vfs_set_bootfs+0x28>
ffffffffc0207aea:	6422                	ld	s0,8(sp)
ffffffffc0207aec:	0008e517          	auipc	a0,0x8e
ffffffffc0207af0:	d1450513          	addi	a0,a0,-748 # ffffffffc0295800 <bootfs_sem>
ffffffffc0207af4:	a71fc0ef          	jal	ra,ffffffffc0204564 <down>
ffffffffc0207af8:	0008f797          	auipc	a5,0x8f
ffffffffc0207afc:	df878793          	addi	a5,a5,-520 # ffffffffc02968f0 <bootfs_node>
ffffffffc0207b00:	6384                	ld	s1,0(a5)
ffffffffc0207b02:	0008e517          	auipc	a0,0x8e
ffffffffc0207b06:	cfe50513          	addi	a0,a0,-770 # ffffffffc0295800 <bootfs_sem>
ffffffffc0207b0a:	e380                	sd	s0,0(a5)
ffffffffc0207b0c:	4401                	li	s0,0
ffffffffc0207b0e:	a53fc0ef          	jal	ra,ffffffffc0204560 <up>
ffffffffc0207b12:	d0e9                	beqz	s1,ffffffffc0207ad4 <vfs_set_bootfs+0x28>
ffffffffc0207b14:	8526                	mv	a0,s1
ffffffffc0207b16:	e17ff0ef          	jal	ra,ffffffffc020792c <inode_ref_dec>
ffffffffc0207b1a:	70a2                	ld	ra,40(sp)
ffffffffc0207b1c:	8522                	mv	a0,s0
ffffffffc0207b1e:	7402                	ld	s0,32(sp)
ffffffffc0207b20:	64e2                	ld	s1,24(sp)
ffffffffc0207b22:	6145                	addi	sp,sp,48
ffffffffc0207b24:	8082                	ret
ffffffffc0207b26:	5475                	li	s0,-3
ffffffffc0207b28:	b775                	j	ffffffffc0207ad4 <vfs_set_bootfs+0x28>

ffffffffc0207b2a <vfs_get_bootfs>:
ffffffffc0207b2a:	1101                	addi	sp,sp,-32
ffffffffc0207b2c:	e426                	sd	s1,8(sp)
ffffffffc0207b2e:	0008f497          	auipc	s1,0x8f
ffffffffc0207b32:	dc248493          	addi	s1,s1,-574 # ffffffffc02968f0 <bootfs_node>
ffffffffc0207b36:	609c                	ld	a5,0(s1)
ffffffffc0207b38:	ec06                	sd	ra,24(sp)
ffffffffc0207b3a:	e822                	sd	s0,16(sp)
ffffffffc0207b3c:	c3a1                	beqz	a5,ffffffffc0207b7c <vfs_get_bootfs+0x52>
ffffffffc0207b3e:	842a                	mv	s0,a0
ffffffffc0207b40:	0008e517          	auipc	a0,0x8e
ffffffffc0207b44:	cc050513          	addi	a0,a0,-832 # ffffffffc0295800 <bootfs_sem>
ffffffffc0207b48:	a1dfc0ef          	jal	ra,ffffffffc0204564 <down>
ffffffffc0207b4c:	6084                	ld	s1,0(s1)
ffffffffc0207b4e:	c08d                	beqz	s1,ffffffffc0207b70 <vfs_get_bootfs+0x46>
ffffffffc0207b50:	8526                	mv	a0,s1
ffffffffc0207b52:	d0dff0ef          	jal	ra,ffffffffc020785e <inode_ref_inc>
ffffffffc0207b56:	0008e517          	auipc	a0,0x8e
ffffffffc0207b5a:	caa50513          	addi	a0,a0,-854 # ffffffffc0295800 <bootfs_sem>
ffffffffc0207b5e:	a03fc0ef          	jal	ra,ffffffffc0204560 <up>
ffffffffc0207b62:	4501                	li	a0,0
ffffffffc0207b64:	e004                	sd	s1,0(s0)
ffffffffc0207b66:	60e2                	ld	ra,24(sp)
ffffffffc0207b68:	6442                	ld	s0,16(sp)
ffffffffc0207b6a:	64a2                	ld	s1,8(sp)
ffffffffc0207b6c:	6105                	addi	sp,sp,32
ffffffffc0207b6e:	8082                	ret
ffffffffc0207b70:	0008e517          	auipc	a0,0x8e
ffffffffc0207b74:	c9050513          	addi	a0,a0,-880 # ffffffffc0295800 <bootfs_sem>
ffffffffc0207b78:	9e9fc0ef          	jal	ra,ffffffffc0204560 <up>
ffffffffc0207b7c:	5541                	li	a0,-16
ffffffffc0207b7e:	b7e5                	j	ffffffffc0207b66 <vfs_get_bootfs+0x3c>

ffffffffc0207b80 <vfs_do_add>:
ffffffffc0207b80:	7139                	addi	sp,sp,-64
ffffffffc0207b82:	fc06                	sd	ra,56(sp)
ffffffffc0207b84:	f822                	sd	s0,48(sp)
ffffffffc0207b86:	f426                	sd	s1,40(sp)
ffffffffc0207b88:	f04a                	sd	s2,32(sp)
ffffffffc0207b8a:	ec4e                	sd	s3,24(sp)
ffffffffc0207b8c:	e852                	sd	s4,16(sp)
ffffffffc0207b8e:	e456                	sd	s5,8(sp)
ffffffffc0207b90:	e05a                	sd	s6,0(sp)
ffffffffc0207b92:	0e050b63          	beqz	a0,ffffffffc0207c88 <vfs_do_add+0x108>
ffffffffc0207b96:	842a                	mv	s0,a0
ffffffffc0207b98:	8a2e                	mv	s4,a1
ffffffffc0207b9a:	8b32                	mv	s6,a2
ffffffffc0207b9c:	8ab6                	mv	s5,a3
ffffffffc0207b9e:	c5cd                	beqz	a1,ffffffffc0207c48 <vfs_do_add+0xc8>
ffffffffc0207ba0:	4db8                	lw	a4,88(a1)
ffffffffc0207ba2:	6785                	lui	a5,0x1
ffffffffc0207ba4:	23478793          	addi	a5,a5,564 # 1234 <_binary_bin_swap_img_size-0x6acc>
ffffffffc0207ba8:	0af71163          	bne	a4,a5,ffffffffc0207c4a <vfs_do_add+0xca>
ffffffffc0207bac:	8522                	mv	a0,s0
ffffffffc0207bae:	059030ef          	jal	ra,ffffffffc020b406 <strlen>
ffffffffc0207bb2:	47fd                	li	a5,31
ffffffffc0207bb4:	0ca7e663          	bltu	a5,a0,ffffffffc0207c80 <vfs_do_add+0x100>
ffffffffc0207bb8:	8522                	mv	a0,s0
ffffffffc0207bba:	e3af80ef          	jal	ra,ffffffffc02001f4 <strdup>
ffffffffc0207bbe:	84aa                	mv	s1,a0
ffffffffc0207bc0:	c171                	beqz	a0,ffffffffc0207c84 <vfs_do_add+0x104>
ffffffffc0207bc2:	03000513          	li	a0,48
ffffffffc0207bc6:	bc8fa0ef          	jal	ra,ffffffffc0201f8e <kmalloc>
ffffffffc0207bca:	89aa                	mv	s3,a0
ffffffffc0207bcc:	c92d                	beqz	a0,ffffffffc0207c3e <vfs_do_add+0xbe>
ffffffffc0207bce:	0008e517          	auipc	a0,0x8e
ffffffffc0207bd2:	c5a50513          	addi	a0,a0,-934 # ffffffffc0295828 <vdev_list_sem>
ffffffffc0207bd6:	0008e917          	auipc	s2,0x8e
ffffffffc0207bda:	c4290913          	addi	s2,s2,-958 # ffffffffc0295818 <vdev_list>
ffffffffc0207bde:	987fc0ef          	jal	ra,ffffffffc0204564 <down>
ffffffffc0207be2:	844a                	mv	s0,s2
ffffffffc0207be4:	a039                	j	ffffffffc0207bf2 <vfs_do_add+0x72>
ffffffffc0207be6:	fe043503          	ld	a0,-32(s0)
ffffffffc0207bea:	85a6                	mv	a1,s1
ffffffffc0207bec:	063030ef          	jal	ra,ffffffffc020b44e <strcmp>
ffffffffc0207bf0:	cd2d                	beqz	a0,ffffffffc0207c6a <vfs_do_add+0xea>
ffffffffc0207bf2:	6400                	ld	s0,8(s0)
ffffffffc0207bf4:	ff2419e3          	bne	s0,s2,ffffffffc0207be6 <vfs_do_add+0x66>
ffffffffc0207bf8:	6418                	ld	a4,8(s0)
ffffffffc0207bfa:	02098793          	addi	a5,s3,32
ffffffffc0207bfe:	0099b023          	sd	s1,0(s3)
ffffffffc0207c02:	0149b423          	sd	s4,8(s3)
ffffffffc0207c06:	0159bc23          	sd	s5,24(s3)
ffffffffc0207c0a:	0169b823          	sd	s6,16(s3)
ffffffffc0207c0e:	e31c                	sd	a5,0(a4)
ffffffffc0207c10:	0289b023          	sd	s0,32(s3)
ffffffffc0207c14:	02e9b423          	sd	a4,40(s3)
ffffffffc0207c18:	0008e517          	auipc	a0,0x8e
ffffffffc0207c1c:	c1050513          	addi	a0,a0,-1008 # ffffffffc0295828 <vdev_list_sem>
ffffffffc0207c20:	e41c                	sd	a5,8(s0)
ffffffffc0207c22:	4401                	li	s0,0
ffffffffc0207c24:	93dfc0ef          	jal	ra,ffffffffc0204560 <up>
ffffffffc0207c28:	70e2                	ld	ra,56(sp)
ffffffffc0207c2a:	8522                	mv	a0,s0
ffffffffc0207c2c:	7442                	ld	s0,48(sp)
ffffffffc0207c2e:	74a2                	ld	s1,40(sp)
ffffffffc0207c30:	7902                	ld	s2,32(sp)
ffffffffc0207c32:	69e2                	ld	s3,24(sp)
ffffffffc0207c34:	6a42                	ld	s4,16(sp)
ffffffffc0207c36:	6aa2                	ld	s5,8(sp)
ffffffffc0207c38:	6b02                	ld	s6,0(sp)
ffffffffc0207c3a:	6121                	addi	sp,sp,64
ffffffffc0207c3c:	8082                	ret
ffffffffc0207c3e:	5471                	li	s0,-4
ffffffffc0207c40:	8526                	mv	a0,s1
ffffffffc0207c42:	bfcfa0ef          	jal	ra,ffffffffc020203e <kfree>
ffffffffc0207c46:	b7cd                	j	ffffffffc0207c28 <vfs_do_add+0xa8>
ffffffffc0207c48:	d2b5                	beqz	a3,ffffffffc0207bac <vfs_do_add+0x2c>
ffffffffc0207c4a:	00007697          	auipc	a3,0x7
ffffffffc0207c4e:	8de68693          	addi	a3,a3,-1826 # ffffffffc020e528 <syscalls+0xa70>
ffffffffc0207c52:	00004617          	auipc	a2,0x4
ffffffffc0207c56:	d3e60613          	addi	a2,a2,-706 # ffffffffc020b990 <commands+0x210>
ffffffffc0207c5a:	08e00593          	li	a1,142
ffffffffc0207c5e:	00007517          	auipc	a0,0x7
ffffffffc0207c62:	8b250513          	addi	a0,a0,-1870 # ffffffffc020e510 <syscalls+0xa58>
ffffffffc0207c66:	839f80ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0207c6a:	0008e517          	auipc	a0,0x8e
ffffffffc0207c6e:	bbe50513          	addi	a0,a0,-1090 # ffffffffc0295828 <vdev_list_sem>
ffffffffc0207c72:	8effc0ef          	jal	ra,ffffffffc0204560 <up>
ffffffffc0207c76:	854e                	mv	a0,s3
ffffffffc0207c78:	bc6fa0ef          	jal	ra,ffffffffc020203e <kfree>
ffffffffc0207c7c:	5425                	li	s0,-23
ffffffffc0207c7e:	b7c9                	j	ffffffffc0207c40 <vfs_do_add+0xc0>
ffffffffc0207c80:	5451                	li	s0,-12
ffffffffc0207c82:	b75d                	j	ffffffffc0207c28 <vfs_do_add+0xa8>
ffffffffc0207c84:	5471                	li	s0,-4
ffffffffc0207c86:	b74d                	j	ffffffffc0207c28 <vfs_do_add+0xa8>
ffffffffc0207c88:	00007697          	auipc	a3,0x7
ffffffffc0207c8c:	87868693          	addi	a3,a3,-1928 # ffffffffc020e500 <syscalls+0xa48>
ffffffffc0207c90:	00004617          	auipc	a2,0x4
ffffffffc0207c94:	d0060613          	addi	a2,a2,-768 # ffffffffc020b990 <commands+0x210>
ffffffffc0207c98:	08d00593          	li	a1,141
ffffffffc0207c9c:	00007517          	auipc	a0,0x7
ffffffffc0207ca0:	87450513          	addi	a0,a0,-1932 # ffffffffc020e510 <syscalls+0xa58>
ffffffffc0207ca4:	ffaf80ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc0207ca8 <find_mount.part.0>:
ffffffffc0207ca8:	1141                	addi	sp,sp,-16
ffffffffc0207caa:	00007697          	auipc	a3,0x7
ffffffffc0207cae:	85668693          	addi	a3,a3,-1962 # ffffffffc020e500 <syscalls+0xa48>
ffffffffc0207cb2:	00004617          	auipc	a2,0x4
ffffffffc0207cb6:	cde60613          	addi	a2,a2,-802 # ffffffffc020b990 <commands+0x210>
ffffffffc0207cba:	0cc00593          	li	a1,204
ffffffffc0207cbe:	00007517          	auipc	a0,0x7
ffffffffc0207cc2:	85250513          	addi	a0,a0,-1966 # ffffffffc020e510 <syscalls+0xa58>
ffffffffc0207cc6:	e406                	sd	ra,8(sp)
ffffffffc0207cc8:	fd6f80ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc0207ccc <vfs_devlist_init>:
ffffffffc0207ccc:	0008e797          	auipc	a5,0x8e
ffffffffc0207cd0:	b4c78793          	addi	a5,a5,-1204 # ffffffffc0295818 <vdev_list>
ffffffffc0207cd4:	4585                	li	a1,1
ffffffffc0207cd6:	0008e517          	auipc	a0,0x8e
ffffffffc0207cda:	b5250513          	addi	a0,a0,-1198 # ffffffffc0295828 <vdev_list_sem>
ffffffffc0207cde:	e79c                	sd	a5,8(a5)
ffffffffc0207ce0:	e39c                	sd	a5,0(a5)
ffffffffc0207ce2:	879fc06f          	j	ffffffffc020455a <sem_init>

ffffffffc0207ce6 <vfs_cleanup>:
ffffffffc0207ce6:	1101                	addi	sp,sp,-32
ffffffffc0207ce8:	e426                	sd	s1,8(sp)
ffffffffc0207cea:	0008e497          	auipc	s1,0x8e
ffffffffc0207cee:	b2e48493          	addi	s1,s1,-1234 # ffffffffc0295818 <vdev_list>
ffffffffc0207cf2:	649c                	ld	a5,8(s1)
ffffffffc0207cf4:	ec06                	sd	ra,24(sp)
ffffffffc0207cf6:	e822                	sd	s0,16(sp)
ffffffffc0207cf8:	02978e63          	beq	a5,s1,ffffffffc0207d34 <vfs_cleanup+0x4e>
ffffffffc0207cfc:	0008e517          	auipc	a0,0x8e
ffffffffc0207d00:	b2c50513          	addi	a0,a0,-1236 # ffffffffc0295828 <vdev_list_sem>
ffffffffc0207d04:	861fc0ef          	jal	ra,ffffffffc0204564 <down>
ffffffffc0207d08:	6480                	ld	s0,8(s1)
ffffffffc0207d0a:	00940b63          	beq	s0,s1,ffffffffc0207d20 <vfs_cleanup+0x3a>
ffffffffc0207d0e:	ff043783          	ld	a5,-16(s0)
ffffffffc0207d12:	853e                	mv	a0,a5
ffffffffc0207d14:	c399                	beqz	a5,ffffffffc0207d1a <vfs_cleanup+0x34>
ffffffffc0207d16:	6bfc                	ld	a5,208(a5)
ffffffffc0207d18:	9782                	jalr	a5
ffffffffc0207d1a:	6400                	ld	s0,8(s0)
ffffffffc0207d1c:	fe9419e3          	bne	s0,s1,ffffffffc0207d0e <vfs_cleanup+0x28>
ffffffffc0207d20:	6442                	ld	s0,16(sp)
ffffffffc0207d22:	60e2                	ld	ra,24(sp)
ffffffffc0207d24:	64a2                	ld	s1,8(sp)
ffffffffc0207d26:	0008e517          	auipc	a0,0x8e
ffffffffc0207d2a:	b0250513          	addi	a0,a0,-1278 # ffffffffc0295828 <vdev_list_sem>
ffffffffc0207d2e:	6105                	addi	sp,sp,32
ffffffffc0207d30:	831fc06f          	j	ffffffffc0204560 <up>
ffffffffc0207d34:	60e2                	ld	ra,24(sp)
ffffffffc0207d36:	6442                	ld	s0,16(sp)
ffffffffc0207d38:	64a2                	ld	s1,8(sp)
ffffffffc0207d3a:	6105                	addi	sp,sp,32
ffffffffc0207d3c:	8082                	ret

ffffffffc0207d3e <vfs_get_root>:
ffffffffc0207d3e:	7179                	addi	sp,sp,-48
ffffffffc0207d40:	f406                	sd	ra,40(sp)
ffffffffc0207d42:	f022                	sd	s0,32(sp)
ffffffffc0207d44:	ec26                	sd	s1,24(sp)
ffffffffc0207d46:	e84a                	sd	s2,16(sp)
ffffffffc0207d48:	e44e                	sd	s3,8(sp)
ffffffffc0207d4a:	e052                	sd	s4,0(sp)
ffffffffc0207d4c:	c541                	beqz	a0,ffffffffc0207dd4 <vfs_get_root+0x96>
ffffffffc0207d4e:	0008e917          	auipc	s2,0x8e
ffffffffc0207d52:	aca90913          	addi	s2,s2,-1334 # ffffffffc0295818 <vdev_list>
ffffffffc0207d56:	00893783          	ld	a5,8(s2)
ffffffffc0207d5a:	07278b63          	beq	a5,s2,ffffffffc0207dd0 <vfs_get_root+0x92>
ffffffffc0207d5e:	89aa                	mv	s3,a0
ffffffffc0207d60:	0008e517          	auipc	a0,0x8e
ffffffffc0207d64:	ac850513          	addi	a0,a0,-1336 # ffffffffc0295828 <vdev_list_sem>
ffffffffc0207d68:	8a2e                	mv	s4,a1
ffffffffc0207d6a:	844a                	mv	s0,s2
ffffffffc0207d6c:	ff8fc0ef          	jal	ra,ffffffffc0204564 <down>
ffffffffc0207d70:	a801                	j	ffffffffc0207d80 <vfs_get_root+0x42>
ffffffffc0207d72:	fe043583          	ld	a1,-32(s0)
ffffffffc0207d76:	854e                	mv	a0,s3
ffffffffc0207d78:	6d6030ef          	jal	ra,ffffffffc020b44e <strcmp>
ffffffffc0207d7c:	84aa                	mv	s1,a0
ffffffffc0207d7e:	c505                	beqz	a0,ffffffffc0207da6 <vfs_get_root+0x68>
ffffffffc0207d80:	6400                	ld	s0,8(s0)
ffffffffc0207d82:	ff2418e3          	bne	s0,s2,ffffffffc0207d72 <vfs_get_root+0x34>
ffffffffc0207d86:	54cd                	li	s1,-13
ffffffffc0207d88:	0008e517          	auipc	a0,0x8e
ffffffffc0207d8c:	aa050513          	addi	a0,a0,-1376 # ffffffffc0295828 <vdev_list_sem>
ffffffffc0207d90:	fd0fc0ef          	jal	ra,ffffffffc0204560 <up>
ffffffffc0207d94:	70a2                	ld	ra,40(sp)
ffffffffc0207d96:	7402                	ld	s0,32(sp)
ffffffffc0207d98:	6942                	ld	s2,16(sp)
ffffffffc0207d9a:	69a2                	ld	s3,8(sp)
ffffffffc0207d9c:	6a02                	ld	s4,0(sp)
ffffffffc0207d9e:	8526                	mv	a0,s1
ffffffffc0207da0:	64e2                	ld	s1,24(sp)
ffffffffc0207da2:	6145                	addi	sp,sp,48
ffffffffc0207da4:	8082                	ret
ffffffffc0207da6:	ff043503          	ld	a0,-16(s0)
ffffffffc0207daa:	c519                	beqz	a0,ffffffffc0207db8 <vfs_get_root+0x7a>
ffffffffc0207dac:	617c                	ld	a5,192(a0)
ffffffffc0207dae:	9782                	jalr	a5
ffffffffc0207db0:	c519                	beqz	a0,ffffffffc0207dbe <vfs_get_root+0x80>
ffffffffc0207db2:	00aa3023          	sd	a0,0(s4)
ffffffffc0207db6:	bfc9                	j	ffffffffc0207d88 <vfs_get_root+0x4a>
ffffffffc0207db8:	ff843783          	ld	a5,-8(s0)
ffffffffc0207dbc:	c399                	beqz	a5,ffffffffc0207dc2 <vfs_get_root+0x84>
ffffffffc0207dbe:	54c9                	li	s1,-14
ffffffffc0207dc0:	b7e1                	j	ffffffffc0207d88 <vfs_get_root+0x4a>
ffffffffc0207dc2:	fe843503          	ld	a0,-24(s0)
ffffffffc0207dc6:	a99ff0ef          	jal	ra,ffffffffc020785e <inode_ref_inc>
ffffffffc0207dca:	fe843503          	ld	a0,-24(s0)
ffffffffc0207dce:	b7cd                	j	ffffffffc0207db0 <vfs_get_root+0x72>
ffffffffc0207dd0:	54cd                	li	s1,-13
ffffffffc0207dd2:	b7c9                	j	ffffffffc0207d94 <vfs_get_root+0x56>
ffffffffc0207dd4:	00006697          	auipc	a3,0x6
ffffffffc0207dd8:	72c68693          	addi	a3,a3,1836 # ffffffffc020e500 <syscalls+0xa48>
ffffffffc0207ddc:	00004617          	auipc	a2,0x4
ffffffffc0207de0:	bb460613          	addi	a2,a2,-1100 # ffffffffc020b990 <commands+0x210>
ffffffffc0207de4:	04500593          	li	a1,69
ffffffffc0207de8:	00006517          	auipc	a0,0x6
ffffffffc0207dec:	72850513          	addi	a0,a0,1832 # ffffffffc020e510 <syscalls+0xa58>
ffffffffc0207df0:	eaef80ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc0207df4 <vfs_get_devname>:
ffffffffc0207df4:	0008e697          	auipc	a3,0x8e
ffffffffc0207df8:	a2468693          	addi	a3,a3,-1500 # ffffffffc0295818 <vdev_list>
ffffffffc0207dfc:	87b6                	mv	a5,a3
ffffffffc0207dfe:	e511                	bnez	a0,ffffffffc0207e0a <vfs_get_devname+0x16>
ffffffffc0207e00:	a829                	j	ffffffffc0207e1a <vfs_get_devname+0x26>
ffffffffc0207e02:	ff07b703          	ld	a4,-16(a5)
ffffffffc0207e06:	00a70763          	beq	a4,a0,ffffffffc0207e14 <vfs_get_devname+0x20>
ffffffffc0207e0a:	679c                	ld	a5,8(a5)
ffffffffc0207e0c:	fed79be3          	bne	a5,a3,ffffffffc0207e02 <vfs_get_devname+0xe>
ffffffffc0207e10:	4501                	li	a0,0
ffffffffc0207e12:	8082                	ret
ffffffffc0207e14:	fe07b503          	ld	a0,-32(a5)
ffffffffc0207e18:	8082                	ret
ffffffffc0207e1a:	1141                	addi	sp,sp,-16
ffffffffc0207e1c:	00006697          	auipc	a3,0x6
ffffffffc0207e20:	76c68693          	addi	a3,a3,1900 # ffffffffc020e588 <syscalls+0xad0>
ffffffffc0207e24:	00004617          	auipc	a2,0x4
ffffffffc0207e28:	b6c60613          	addi	a2,a2,-1172 # ffffffffc020b990 <commands+0x210>
ffffffffc0207e2c:	06a00593          	li	a1,106
ffffffffc0207e30:	00006517          	auipc	a0,0x6
ffffffffc0207e34:	6e050513          	addi	a0,a0,1760 # ffffffffc020e510 <syscalls+0xa58>
ffffffffc0207e38:	e406                	sd	ra,8(sp)
ffffffffc0207e3a:	e64f80ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc0207e3e <vfs_add_dev>:
ffffffffc0207e3e:	86b2                	mv	a3,a2
ffffffffc0207e40:	4601                	li	a2,0
ffffffffc0207e42:	d3fff06f          	j	ffffffffc0207b80 <vfs_do_add>

ffffffffc0207e46 <vfs_mount>:
ffffffffc0207e46:	7179                	addi	sp,sp,-48
ffffffffc0207e48:	e84a                	sd	s2,16(sp)
ffffffffc0207e4a:	892a                	mv	s2,a0
ffffffffc0207e4c:	0008e517          	auipc	a0,0x8e
ffffffffc0207e50:	9dc50513          	addi	a0,a0,-1572 # ffffffffc0295828 <vdev_list_sem>
ffffffffc0207e54:	e44e                	sd	s3,8(sp)
ffffffffc0207e56:	f406                	sd	ra,40(sp)
ffffffffc0207e58:	f022                	sd	s0,32(sp)
ffffffffc0207e5a:	ec26                	sd	s1,24(sp)
ffffffffc0207e5c:	89ae                	mv	s3,a1
ffffffffc0207e5e:	f06fc0ef          	jal	ra,ffffffffc0204564 <down>
ffffffffc0207e62:	08090a63          	beqz	s2,ffffffffc0207ef6 <vfs_mount+0xb0>
ffffffffc0207e66:	0008e497          	auipc	s1,0x8e
ffffffffc0207e6a:	9b248493          	addi	s1,s1,-1614 # ffffffffc0295818 <vdev_list>
ffffffffc0207e6e:	6480                	ld	s0,8(s1)
ffffffffc0207e70:	00941663          	bne	s0,s1,ffffffffc0207e7c <vfs_mount+0x36>
ffffffffc0207e74:	a8ad                	j	ffffffffc0207eee <vfs_mount+0xa8>
ffffffffc0207e76:	6400                	ld	s0,8(s0)
ffffffffc0207e78:	06940b63          	beq	s0,s1,ffffffffc0207eee <vfs_mount+0xa8>
ffffffffc0207e7c:	ff843783          	ld	a5,-8(s0)
ffffffffc0207e80:	dbfd                	beqz	a5,ffffffffc0207e76 <vfs_mount+0x30>
ffffffffc0207e82:	fe043503          	ld	a0,-32(s0)
ffffffffc0207e86:	85ca                	mv	a1,s2
ffffffffc0207e88:	5c6030ef          	jal	ra,ffffffffc020b44e <strcmp>
ffffffffc0207e8c:	f56d                	bnez	a0,ffffffffc0207e76 <vfs_mount+0x30>
ffffffffc0207e8e:	ff043783          	ld	a5,-16(s0)
ffffffffc0207e92:	e3a5                	bnez	a5,ffffffffc0207ef2 <vfs_mount+0xac>
ffffffffc0207e94:	fe043783          	ld	a5,-32(s0)
ffffffffc0207e98:	c3c9                	beqz	a5,ffffffffc0207f1a <vfs_mount+0xd4>
ffffffffc0207e9a:	ff843783          	ld	a5,-8(s0)
ffffffffc0207e9e:	cfb5                	beqz	a5,ffffffffc0207f1a <vfs_mount+0xd4>
ffffffffc0207ea0:	fe843503          	ld	a0,-24(s0)
ffffffffc0207ea4:	c939                	beqz	a0,ffffffffc0207efa <vfs_mount+0xb4>
ffffffffc0207ea6:	4d38                	lw	a4,88(a0)
ffffffffc0207ea8:	6785                	lui	a5,0x1
ffffffffc0207eaa:	23478793          	addi	a5,a5,564 # 1234 <_binary_bin_swap_img_size-0x6acc>
ffffffffc0207eae:	04f71663          	bne	a4,a5,ffffffffc0207efa <vfs_mount+0xb4>
ffffffffc0207eb2:	ff040593          	addi	a1,s0,-16
ffffffffc0207eb6:	9982                	jalr	s3
ffffffffc0207eb8:	84aa                	mv	s1,a0
ffffffffc0207eba:	ed01                	bnez	a0,ffffffffc0207ed2 <vfs_mount+0x8c>
ffffffffc0207ebc:	ff043783          	ld	a5,-16(s0)
ffffffffc0207ec0:	cfad                	beqz	a5,ffffffffc0207f3a <vfs_mount+0xf4>
ffffffffc0207ec2:	fe043583          	ld	a1,-32(s0)
ffffffffc0207ec6:	00006517          	auipc	a0,0x6
ffffffffc0207eca:	75250513          	addi	a0,a0,1874 # ffffffffc020e618 <syscalls+0xb60>
ffffffffc0207ece:	ad8f80ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc0207ed2:	0008e517          	auipc	a0,0x8e
ffffffffc0207ed6:	95650513          	addi	a0,a0,-1706 # ffffffffc0295828 <vdev_list_sem>
ffffffffc0207eda:	e86fc0ef          	jal	ra,ffffffffc0204560 <up>
ffffffffc0207ede:	70a2                	ld	ra,40(sp)
ffffffffc0207ee0:	7402                	ld	s0,32(sp)
ffffffffc0207ee2:	6942                	ld	s2,16(sp)
ffffffffc0207ee4:	69a2                	ld	s3,8(sp)
ffffffffc0207ee6:	8526                	mv	a0,s1
ffffffffc0207ee8:	64e2                	ld	s1,24(sp)
ffffffffc0207eea:	6145                	addi	sp,sp,48
ffffffffc0207eec:	8082                	ret
ffffffffc0207eee:	54cd                	li	s1,-13
ffffffffc0207ef0:	b7cd                	j	ffffffffc0207ed2 <vfs_mount+0x8c>
ffffffffc0207ef2:	54c5                	li	s1,-15
ffffffffc0207ef4:	bff9                	j	ffffffffc0207ed2 <vfs_mount+0x8c>
ffffffffc0207ef6:	db3ff0ef          	jal	ra,ffffffffc0207ca8 <find_mount.part.0>
ffffffffc0207efa:	00006697          	auipc	a3,0x6
ffffffffc0207efe:	6ce68693          	addi	a3,a3,1742 # ffffffffc020e5c8 <syscalls+0xb10>
ffffffffc0207f02:	00004617          	auipc	a2,0x4
ffffffffc0207f06:	a8e60613          	addi	a2,a2,-1394 # ffffffffc020b990 <commands+0x210>
ffffffffc0207f0a:	0ec00593          	li	a1,236
ffffffffc0207f0e:	00006517          	auipc	a0,0x6
ffffffffc0207f12:	60250513          	addi	a0,a0,1538 # ffffffffc020e510 <syscalls+0xa58>
ffffffffc0207f16:	d88f80ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0207f1a:	00006697          	auipc	a3,0x6
ffffffffc0207f1e:	67e68693          	addi	a3,a3,1662 # ffffffffc020e598 <syscalls+0xae0>
ffffffffc0207f22:	00004617          	auipc	a2,0x4
ffffffffc0207f26:	a6e60613          	addi	a2,a2,-1426 # ffffffffc020b990 <commands+0x210>
ffffffffc0207f2a:	0ea00593          	li	a1,234
ffffffffc0207f2e:	00006517          	auipc	a0,0x6
ffffffffc0207f32:	5e250513          	addi	a0,a0,1506 # ffffffffc020e510 <syscalls+0xa58>
ffffffffc0207f36:	d68f80ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0207f3a:	00006697          	auipc	a3,0x6
ffffffffc0207f3e:	6c668693          	addi	a3,a3,1734 # ffffffffc020e600 <syscalls+0xb48>
ffffffffc0207f42:	00004617          	auipc	a2,0x4
ffffffffc0207f46:	a4e60613          	addi	a2,a2,-1458 # ffffffffc020b990 <commands+0x210>
ffffffffc0207f4a:	0ee00593          	li	a1,238
ffffffffc0207f4e:	00006517          	auipc	a0,0x6
ffffffffc0207f52:	5c250513          	addi	a0,a0,1474 # ffffffffc020e510 <syscalls+0xa58>
ffffffffc0207f56:	d48f80ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc0207f5a <vfs_open>:
ffffffffc0207f5a:	711d                	addi	sp,sp,-96
ffffffffc0207f5c:	e4a6                	sd	s1,72(sp)
ffffffffc0207f5e:	e0ca                	sd	s2,64(sp)
ffffffffc0207f60:	fc4e                	sd	s3,56(sp)
ffffffffc0207f62:	ec86                	sd	ra,88(sp)
ffffffffc0207f64:	e8a2                	sd	s0,80(sp)
ffffffffc0207f66:	f852                	sd	s4,48(sp)
ffffffffc0207f68:	f456                	sd	s5,40(sp)
ffffffffc0207f6a:	0035f793          	andi	a5,a1,3
ffffffffc0207f6e:	84ae                	mv	s1,a1
ffffffffc0207f70:	892a                	mv	s2,a0
ffffffffc0207f72:	89b2                	mv	s3,a2
ffffffffc0207f74:	0e078663          	beqz	a5,ffffffffc0208060 <vfs_open+0x106>
ffffffffc0207f78:	470d                	li	a4,3
ffffffffc0207f7a:	0105fa93          	andi	s5,a1,16
ffffffffc0207f7e:	0ce78f63          	beq	a5,a4,ffffffffc020805c <vfs_open+0x102>
ffffffffc0207f82:	002c                	addi	a1,sp,8
ffffffffc0207f84:	854a                	mv	a0,s2
ffffffffc0207f86:	2ae000ef          	jal	ra,ffffffffc0208234 <vfs_lookup>
ffffffffc0207f8a:	842a                	mv	s0,a0
ffffffffc0207f8c:	0044fa13          	andi	s4,s1,4
ffffffffc0207f90:	e159                	bnez	a0,ffffffffc0208016 <vfs_open+0xbc>
ffffffffc0207f92:	00c4f793          	andi	a5,s1,12
ffffffffc0207f96:	4731                	li	a4,12
ffffffffc0207f98:	0ee78263          	beq	a5,a4,ffffffffc020807c <vfs_open+0x122>
ffffffffc0207f9c:	6422                	ld	s0,8(sp)
ffffffffc0207f9e:	12040163          	beqz	s0,ffffffffc02080c0 <vfs_open+0x166>
ffffffffc0207fa2:	783c                	ld	a5,112(s0)
ffffffffc0207fa4:	cff1                	beqz	a5,ffffffffc0208080 <vfs_open+0x126>
ffffffffc0207fa6:	679c                	ld	a5,8(a5)
ffffffffc0207fa8:	cfe1                	beqz	a5,ffffffffc0208080 <vfs_open+0x126>
ffffffffc0207faa:	8522                	mv	a0,s0
ffffffffc0207fac:	00006597          	auipc	a1,0x6
ffffffffc0207fb0:	74c58593          	addi	a1,a1,1868 # ffffffffc020e6f8 <syscalls+0xc40>
ffffffffc0207fb4:	8c3ff0ef          	jal	ra,ffffffffc0207876 <inode_check>
ffffffffc0207fb8:	783c                	ld	a5,112(s0)
ffffffffc0207fba:	6522                	ld	a0,8(sp)
ffffffffc0207fbc:	85a6                	mv	a1,s1
ffffffffc0207fbe:	679c                	ld	a5,8(a5)
ffffffffc0207fc0:	9782                	jalr	a5
ffffffffc0207fc2:	842a                	mv	s0,a0
ffffffffc0207fc4:	6522                	ld	a0,8(sp)
ffffffffc0207fc6:	e845                	bnez	s0,ffffffffc0208076 <vfs_open+0x11c>
ffffffffc0207fc8:	015a6a33          	or	s4,s4,s5
ffffffffc0207fcc:	89fff0ef          	jal	ra,ffffffffc020786a <inode_open_inc>
ffffffffc0207fd0:	020a0663          	beqz	s4,ffffffffc0207ffc <vfs_open+0xa2>
ffffffffc0207fd4:	64a2                	ld	s1,8(sp)
ffffffffc0207fd6:	c4e9                	beqz	s1,ffffffffc02080a0 <vfs_open+0x146>
ffffffffc0207fd8:	78bc                	ld	a5,112(s1)
ffffffffc0207fda:	c3f9                	beqz	a5,ffffffffc02080a0 <vfs_open+0x146>
ffffffffc0207fdc:	73bc                	ld	a5,96(a5)
ffffffffc0207fde:	c3e9                	beqz	a5,ffffffffc02080a0 <vfs_open+0x146>
ffffffffc0207fe0:	00006597          	auipc	a1,0x6
ffffffffc0207fe4:	77858593          	addi	a1,a1,1912 # ffffffffc020e758 <syscalls+0xca0>
ffffffffc0207fe8:	8526                	mv	a0,s1
ffffffffc0207fea:	88dff0ef          	jal	ra,ffffffffc0207876 <inode_check>
ffffffffc0207fee:	78bc                	ld	a5,112(s1)
ffffffffc0207ff0:	6522                	ld	a0,8(sp)
ffffffffc0207ff2:	4581                	li	a1,0
ffffffffc0207ff4:	73bc                	ld	a5,96(a5)
ffffffffc0207ff6:	9782                	jalr	a5
ffffffffc0207ff8:	87aa                	mv	a5,a0
ffffffffc0207ffa:	e92d                	bnez	a0,ffffffffc020806c <vfs_open+0x112>
ffffffffc0207ffc:	67a2                	ld	a5,8(sp)
ffffffffc0207ffe:	00f9b023          	sd	a5,0(s3)
ffffffffc0208002:	60e6                	ld	ra,88(sp)
ffffffffc0208004:	8522                	mv	a0,s0
ffffffffc0208006:	6446                	ld	s0,80(sp)
ffffffffc0208008:	64a6                	ld	s1,72(sp)
ffffffffc020800a:	6906                	ld	s2,64(sp)
ffffffffc020800c:	79e2                	ld	s3,56(sp)
ffffffffc020800e:	7a42                	ld	s4,48(sp)
ffffffffc0208010:	7aa2                	ld	s5,40(sp)
ffffffffc0208012:	6125                	addi	sp,sp,96
ffffffffc0208014:	8082                	ret
ffffffffc0208016:	57c1                	li	a5,-16
ffffffffc0208018:	fef515e3          	bne	a0,a5,ffffffffc0208002 <vfs_open+0xa8>
ffffffffc020801c:	fe0a03e3          	beqz	s4,ffffffffc0208002 <vfs_open+0xa8>
ffffffffc0208020:	0810                	addi	a2,sp,16
ffffffffc0208022:	082c                	addi	a1,sp,24
ffffffffc0208024:	854a                	mv	a0,s2
ffffffffc0208026:	2a4000ef          	jal	ra,ffffffffc02082ca <vfs_lookup_parent>
ffffffffc020802a:	842a                	mv	s0,a0
ffffffffc020802c:	f979                	bnez	a0,ffffffffc0208002 <vfs_open+0xa8>
ffffffffc020802e:	6462                	ld	s0,24(sp)
ffffffffc0208030:	c845                	beqz	s0,ffffffffc02080e0 <vfs_open+0x186>
ffffffffc0208032:	783c                	ld	a5,112(s0)
ffffffffc0208034:	c7d5                	beqz	a5,ffffffffc02080e0 <vfs_open+0x186>
ffffffffc0208036:	77bc                	ld	a5,104(a5)
ffffffffc0208038:	c7c5                	beqz	a5,ffffffffc02080e0 <vfs_open+0x186>
ffffffffc020803a:	8522                	mv	a0,s0
ffffffffc020803c:	00006597          	auipc	a1,0x6
ffffffffc0208040:	65458593          	addi	a1,a1,1620 # ffffffffc020e690 <syscalls+0xbd8>
ffffffffc0208044:	833ff0ef          	jal	ra,ffffffffc0207876 <inode_check>
ffffffffc0208048:	783c                	ld	a5,112(s0)
ffffffffc020804a:	65c2                	ld	a1,16(sp)
ffffffffc020804c:	6562                	ld	a0,24(sp)
ffffffffc020804e:	77bc                	ld	a5,104(a5)
ffffffffc0208050:	4034d613          	srai	a2,s1,0x3
ffffffffc0208054:	0034                	addi	a3,sp,8
ffffffffc0208056:	8a05                	andi	a2,a2,1
ffffffffc0208058:	9782                	jalr	a5
ffffffffc020805a:	b789                	j	ffffffffc0207f9c <vfs_open+0x42>
ffffffffc020805c:	5475                	li	s0,-3
ffffffffc020805e:	b755                	j	ffffffffc0208002 <vfs_open+0xa8>
ffffffffc0208060:	0105fa93          	andi	s5,a1,16
ffffffffc0208064:	5475                	li	s0,-3
ffffffffc0208066:	f80a9ee3          	bnez	s5,ffffffffc0208002 <vfs_open+0xa8>
ffffffffc020806a:	bf21                	j	ffffffffc0207f82 <vfs_open+0x28>
ffffffffc020806c:	6522                	ld	a0,8(sp)
ffffffffc020806e:	843e                	mv	s0,a5
ffffffffc0208070:	965ff0ef          	jal	ra,ffffffffc02079d4 <inode_open_dec>
ffffffffc0208074:	6522                	ld	a0,8(sp)
ffffffffc0208076:	8b7ff0ef          	jal	ra,ffffffffc020792c <inode_ref_dec>
ffffffffc020807a:	b761                	j	ffffffffc0208002 <vfs_open+0xa8>
ffffffffc020807c:	5425                	li	s0,-23
ffffffffc020807e:	b751                	j	ffffffffc0208002 <vfs_open+0xa8>
ffffffffc0208080:	00006697          	auipc	a3,0x6
ffffffffc0208084:	62868693          	addi	a3,a3,1576 # ffffffffc020e6a8 <syscalls+0xbf0>
ffffffffc0208088:	00004617          	auipc	a2,0x4
ffffffffc020808c:	90860613          	addi	a2,a2,-1784 # ffffffffc020b990 <commands+0x210>
ffffffffc0208090:	03300593          	li	a1,51
ffffffffc0208094:	00006517          	auipc	a0,0x6
ffffffffc0208098:	5e450513          	addi	a0,a0,1508 # ffffffffc020e678 <syscalls+0xbc0>
ffffffffc020809c:	c02f80ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc02080a0:	00006697          	auipc	a3,0x6
ffffffffc02080a4:	66068693          	addi	a3,a3,1632 # ffffffffc020e700 <syscalls+0xc48>
ffffffffc02080a8:	00004617          	auipc	a2,0x4
ffffffffc02080ac:	8e860613          	addi	a2,a2,-1816 # ffffffffc020b990 <commands+0x210>
ffffffffc02080b0:	03a00593          	li	a1,58
ffffffffc02080b4:	00006517          	auipc	a0,0x6
ffffffffc02080b8:	5c450513          	addi	a0,a0,1476 # ffffffffc020e678 <syscalls+0xbc0>
ffffffffc02080bc:	be2f80ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc02080c0:	00006697          	auipc	a3,0x6
ffffffffc02080c4:	5d868693          	addi	a3,a3,1496 # ffffffffc020e698 <syscalls+0xbe0>
ffffffffc02080c8:	00004617          	auipc	a2,0x4
ffffffffc02080cc:	8c860613          	addi	a2,a2,-1848 # ffffffffc020b990 <commands+0x210>
ffffffffc02080d0:	03100593          	li	a1,49
ffffffffc02080d4:	00006517          	auipc	a0,0x6
ffffffffc02080d8:	5a450513          	addi	a0,a0,1444 # ffffffffc020e678 <syscalls+0xbc0>
ffffffffc02080dc:	bc2f80ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc02080e0:	00006697          	auipc	a3,0x6
ffffffffc02080e4:	54868693          	addi	a3,a3,1352 # ffffffffc020e628 <syscalls+0xb70>
ffffffffc02080e8:	00004617          	auipc	a2,0x4
ffffffffc02080ec:	8a860613          	addi	a2,a2,-1880 # ffffffffc020b990 <commands+0x210>
ffffffffc02080f0:	02c00593          	li	a1,44
ffffffffc02080f4:	00006517          	auipc	a0,0x6
ffffffffc02080f8:	58450513          	addi	a0,a0,1412 # ffffffffc020e678 <syscalls+0xbc0>
ffffffffc02080fc:	ba2f80ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc0208100 <vfs_close>:
ffffffffc0208100:	1141                	addi	sp,sp,-16
ffffffffc0208102:	e406                	sd	ra,8(sp)
ffffffffc0208104:	e022                	sd	s0,0(sp)
ffffffffc0208106:	842a                	mv	s0,a0
ffffffffc0208108:	8cdff0ef          	jal	ra,ffffffffc02079d4 <inode_open_dec>
ffffffffc020810c:	8522                	mv	a0,s0
ffffffffc020810e:	81fff0ef          	jal	ra,ffffffffc020792c <inode_ref_dec>
ffffffffc0208112:	60a2                	ld	ra,8(sp)
ffffffffc0208114:	6402                	ld	s0,0(sp)
ffffffffc0208116:	4501                	li	a0,0
ffffffffc0208118:	0141                	addi	sp,sp,16
ffffffffc020811a:	8082                	ret

ffffffffc020811c <get_device>:
ffffffffc020811c:	7179                	addi	sp,sp,-48
ffffffffc020811e:	ec26                	sd	s1,24(sp)
ffffffffc0208120:	e84a                	sd	s2,16(sp)
ffffffffc0208122:	f406                	sd	ra,40(sp)
ffffffffc0208124:	f022                	sd	s0,32(sp)
ffffffffc0208126:	00054303          	lbu	t1,0(a0)
ffffffffc020812a:	892e                	mv	s2,a1
ffffffffc020812c:	84b2                	mv	s1,a2
ffffffffc020812e:	02030463          	beqz	t1,ffffffffc0208156 <get_device+0x3a>
ffffffffc0208132:	00150413          	addi	s0,a0,1
ffffffffc0208136:	86a2                	mv	a3,s0
ffffffffc0208138:	879a                	mv	a5,t1
ffffffffc020813a:	4701                	li	a4,0
ffffffffc020813c:	03a00813          	li	a6,58
ffffffffc0208140:	02f00893          	li	a7,47
ffffffffc0208144:	03078263          	beq	a5,a6,ffffffffc0208168 <get_device+0x4c>
ffffffffc0208148:	05178963          	beq	a5,a7,ffffffffc020819a <get_device+0x7e>
ffffffffc020814c:	0006c783          	lbu	a5,0(a3)
ffffffffc0208150:	2705                	addiw	a4,a4,1
ffffffffc0208152:	0685                	addi	a3,a3,1
ffffffffc0208154:	fbe5                	bnez	a5,ffffffffc0208144 <get_device+0x28>
ffffffffc0208156:	7402                	ld	s0,32(sp)
ffffffffc0208158:	00a93023          	sd	a0,0(s2)
ffffffffc020815c:	70a2                	ld	ra,40(sp)
ffffffffc020815e:	6942                	ld	s2,16(sp)
ffffffffc0208160:	8526                	mv	a0,s1
ffffffffc0208162:	64e2                	ld	s1,24(sp)
ffffffffc0208164:	6145                	addi	sp,sp,48
ffffffffc0208166:	a279                	j	ffffffffc02082f4 <vfs_get_curdir>
ffffffffc0208168:	cb15                	beqz	a4,ffffffffc020819c <get_device+0x80>
ffffffffc020816a:	00e507b3          	add	a5,a0,a4
ffffffffc020816e:	0705                	addi	a4,a4,1
ffffffffc0208170:	00078023          	sb	zero,0(a5)
ffffffffc0208174:	972a                	add	a4,a4,a0
ffffffffc0208176:	02f00613          	li	a2,47
ffffffffc020817a:	00074783          	lbu	a5,0(a4)
ffffffffc020817e:	86ba                	mv	a3,a4
ffffffffc0208180:	0705                	addi	a4,a4,1
ffffffffc0208182:	fec78ce3          	beq	a5,a2,ffffffffc020817a <get_device+0x5e>
ffffffffc0208186:	7402                	ld	s0,32(sp)
ffffffffc0208188:	70a2                	ld	ra,40(sp)
ffffffffc020818a:	00d93023          	sd	a3,0(s2)
ffffffffc020818e:	85a6                	mv	a1,s1
ffffffffc0208190:	6942                	ld	s2,16(sp)
ffffffffc0208192:	64e2                	ld	s1,24(sp)
ffffffffc0208194:	6145                	addi	sp,sp,48
ffffffffc0208196:	ba9ff06f          	j	ffffffffc0207d3e <vfs_get_root>
ffffffffc020819a:	ff55                	bnez	a4,ffffffffc0208156 <get_device+0x3a>
ffffffffc020819c:	02f00793          	li	a5,47
ffffffffc02081a0:	04f30563          	beq	t1,a5,ffffffffc02081ea <get_device+0xce>
ffffffffc02081a4:	03a00793          	li	a5,58
ffffffffc02081a8:	06f31663          	bne	t1,a5,ffffffffc0208214 <get_device+0xf8>
ffffffffc02081ac:	0028                	addi	a0,sp,8
ffffffffc02081ae:	146000ef          	jal	ra,ffffffffc02082f4 <vfs_get_curdir>
ffffffffc02081b2:	e515                	bnez	a0,ffffffffc02081de <get_device+0xc2>
ffffffffc02081b4:	67a2                	ld	a5,8(sp)
ffffffffc02081b6:	77a8                	ld	a0,104(a5)
ffffffffc02081b8:	cd15                	beqz	a0,ffffffffc02081f4 <get_device+0xd8>
ffffffffc02081ba:	617c                	ld	a5,192(a0)
ffffffffc02081bc:	9782                	jalr	a5
ffffffffc02081be:	87aa                	mv	a5,a0
ffffffffc02081c0:	6522                	ld	a0,8(sp)
ffffffffc02081c2:	e09c                	sd	a5,0(s1)
ffffffffc02081c4:	f68ff0ef          	jal	ra,ffffffffc020792c <inode_ref_dec>
ffffffffc02081c8:	02f00713          	li	a4,47
ffffffffc02081cc:	a011                	j	ffffffffc02081d0 <get_device+0xb4>
ffffffffc02081ce:	0405                	addi	s0,s0,1
ffffffffc02081d0:	00044783          	lbu	a5,0(s0)
ffffffffc02081d4:	fee78de3          	beq	a5,a4,ffffffffc02081ce <get_device+0xb2>
ffffffffc02081d8:	00893023          	sd	s0,0(s2)
ffffffffc02081dc:	4501                	li	a0,0
ffffffffc02081de:	70a2                	ld	ra,40(sp)
ffffffffc02081e0:	7402                	ld	s0,32(sp)
ffffffffc02081e2:	64e2                	ld	s1,24(sp)
ffffffffc02081e4:	6942                	ld	s2,16(sp)
ffffffffc02081e6:	6145                	addi	sp,sp,48
ffffffffc02081e8:	8082                	ret
ffffffffc02081ea:	8526                	mv	a0,s1
ffffffffc02081ec:	93fff0ef          	jal	ra,ffffffffc0207b2a <vfs_get_bootfs>
ffffffffc02081f0:	dd61                	beqz	a0,ffffffffc02081c8 <get_device+0xac>
ffffffffc02081f2:	b7f5                	j	ffffffffc02081de <get_device+0xc2>
ffffffffc02081f4:	00006697          	auipc	a3,0x6
ffffffffc02081f8:	59c68693          	addi	a3,a3,1436 # ffffffffc020e790 <syscalls+0xcd8>
ffffffffc02081fc:	00003617          	auipc	a2,0x3
ffffffffc0208200:	79460613          	addi	a2,a2,1940 # ffffffffc020b990 <commands+0x210>
ffffffffc0208204:	03900593          	li	a1,57
ffffffffc0208208:	00006517          	auipc	a0,0x6
ffffffffc020820c:	57050513          	addi	a0,a0,1392 # ffffffffc020e778 <syscalls+0xcc0>
ffffffffc0208210:	a8ef80ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0208214:	00006697          	auipc	a3,0x6
ffffffffc0208218:	55468693          	addi	a3,a3,1364 # ffffffffc020e768 <syscalls+0xcb0>
ffffffffc020821c:	00003617          	auipc	a2,0x3
ffffffffc0208220:	77460613          	addi	a2,a2,1908 # ffffffffc020b990 <commands+0x210>
ffffffffc0208224:	03300593          	li	a1,51
ffffffffc0208228:	00006517          	auipc	a0,0x6
ffffffffc020822c:	55050513          	addi	a0,a0,1360 # ffffffffc020e778 <syscalls+0xcc0>
ffffffffc0208230:	a6ef80ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc0208234 <vfs_lookup>:
ffffffffc0208234:	7139                	addi	sp,sp,-64
ffffffffc0208236:	f426                	sd	s1,40(sp)
ffffffffc0208238:	0830                	addi	a2,sp,24
ffffffffc020823a:	84ae                	mv	s1,a1
ffffffffc020823c:	002c                	addi	a1,sp,8
ffffffffc020823e:	f822                	sd	s0,48(sp)
ffffffffc0208240:	fc06                	sd	ra,56(sp)
ffffffffc0208242:	f04a                	sd	s2,32(sp)
ffffffffc0208244:	e42a                	sd	a0,8(sp)
ffffffffc0208246:	ed7ff0ef          	jal	ra,ffffffffc020811c <get_device>
ffffffffc020824a:	842a                	mv	s0,a0
ffffffffc020824c:	ed1d                	bnez	a0,ffffffffc020828a <vfs_lookup+0x56>
ffffffffc020824e:	67a2                	ld	a5,8(sp)
ffffffffc0208250:	6962                	ld	s2,24(sp)
ffffffffc0208252:	0007c783          	lbu	a5,0(a5)
ffffffffc0208256:	c3a9                	beqz	a5,ffffffffc0208298 <vfs_lookup+0x64>
ffffffffc0208258:	04090963          	beqz	s2,ffffffffc02082aa <vfs_lookup+0x76>
ffffffffc020825c:	07093783          	ld	a5,112(s2)
ffffffffc0208260:	c7a9                	beqz	a5,ffffffffc02082aa <vfs_lookup+0x76>
ffffffffc0208262:	7bbc                	ld	a5,112(a5)
ffffffffc0208264:	c3b9                	beqz	a5,ffffffffc02082aa <vfs_lookup+0x76>
ffffffffc0208266:	854a                	mv	a0,s2
ffffffffc0208268:	00006597          	auipc	a1,0x6
ffffffffc020826c:	59058593          	addi	a1,a1,1424 # ffffffffc020e7f8 <syscalls+0xd40>
ffffffffc0208270:	e06ff0ef          	jal	ra,ffffffffc0207876 <inode_check>
ffffffffc0208274:	07093783          	ld	a5,112(s2)
ffffffffc0208278:	65a2                	ld	a1,8(sp)
ffffffffc020827a:	6562                	ld	a0,24(sp)
ffffffffc020827c:	7bbc                	ld	a5,112(a5)
ffffffffc020827e:	8626                	mv	a2,s1
ffffffffc0208280:	9782                	jalr	a5
ffffffffc0208282:	842a                	mv	s0,a0
ffffffffc0208284:	6562                	ld	a0,24(sp)
ffffffffc0208286:	ea6ff0ef          	jal	ra,ffffffffc020792c <inode_ref_dec>
ffffffffc020828a:	70e2                	ld	ra,56(sp)
ffffffffc020828c:	8522                	mv	a0,s0
ffffffffc020828e:	7442                	ld	s0,48(sp)
ffffffffc0208290:	74a2                	ld	s1,40(sp)
ffffffffc0208292:	7902                	ld	s2,32(sp)
ffffffffc0208294:	6121                	addi	sp,sp,64
ffffffffc0208296:	8082                	ret
ffffffffc0208298:	70e2                	ld	ra,56(sp)
ffffffffc020829a:	8522                	mv	a0,s0
ffffffffc020829c:	7442                	ld	s0,48(sp)
ffffffffc020829e:	0124b023          	sd	s2,0(s1)
ffffffffc02082a2:	74a2                	ld	s1,40(sp)
ffffffffc02082a4:	7902                	ld	s2,32(sp)
ffffffffc02082a6:	6121                	addi	sp,sp,64
ffffffffc02082a8:	8082                	ret
ffffffffc02082aa:	00006697          	auipc	a3,0x6
ffffffffc02082ae:	4fe68693          	addi	a3,a3,1278 # ffffffffc020e7a8 <syscalls+0xcf0>
ffffffffc02082b2:	00003617          	auipc	a2,0x3
ffffffffc02082b6:	6de60613          	addi	a2,a2,1758 # ffffffffc020b990 <commands+0x210>
ffffffffc02082ba:	04f00593          	li	a1,79
ffffffffc02082be:	00006517          	auipc	a0,0x6
ffffffffc02082c2:	4ba50513          	addi	a0,a0,1210 # ffffffffc020e778 <syscalls+0xcc0>
ffffffffc02082c6:	9d8f80ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc02082ca <vfs_lookup_parent>:
ffffffffc02082ca:	7139                	addi	sp,sp,-64
ffffffffc02082cc:	f822                	sd	s0,48(sp)
ffffffffc02082ce:	f426                	sd	s1,40(sp)
ffffffffc02082d0:	842e                	mv	s0,a1
ffffffffc02082d2:	84b2                	mv	s1,a2
ffffffffc02082d4:	002c                	addi	a1,sp,8
ffffffffc02082d6:	0830                	addi	a2,sp,24
ffffffffc02082d8:	fc06                	sd	ra,56(sp)
ffffffffc02082da:	e42a                	sd	a0,8(sp)
ffffffffc02082dc:	e41ff0ef          	jal	ra,ffffffffc020811c <get_device>
ffffffffc02082e0:	e509                	bnez	a0,ffffffffc02082ea <vfs_lookup_parent+0x20>
ffffffffc02082e2:	67a2                	ld	a5,8(sp)
ffffffffc02082e4:	e09c                	sd	a5,0(s1)
ffffffffc02082e6:	67e2                	ld	a5,24(sp)
ffffffffc02082e8:	e01c                	sd	a5,0(s0)
ffffffffc02082ea:	70e2                	ld	ra,56(sp)
ffffffffc02082ec:	7442                	ld	s0,48(sp)
ffffffffc02082ee:	74a2                	ld	s1,40(sp)
ffffffffc02082f0:	6121                	addi	sp,sp,64
ffffffffc02082f2:	8082                	ret

ffffffffc02082f4 <vfs_get_curdir>:
ffffffffc02082f4:	0008e797          	auipc	a5,0x8e
ffffffffc02082f8:	5cc7b783          	ld	a5,1484(a5) # ffffffffc02968c0 <current>
ffffffffc02082fc:	1487b783          	ld	a5,328(a5)
ffffffffc0208300:	1101                	addi	sp,sp,-32
ffffffffc0208302:	e426                	sd	s1,8(sp)
ffffffffc0208304:	6384                	ld	s1,0(a5)
ffffffffc0208306:	ec06                	sd	ra,24(sp)
ffffffffc0208308:	e822                	sd	s0,16(sp)
ffffffffc020830a:	cc81                	beqz	s1,ffffffffc0208322 <vfs_get_curdir+0x2e>
ffffffffc020830c:	842a                	mv	s0,a0
ffffffffc020830e:	8526                	mv	a0,s1
ffffffffc0208310:	d4eff0ef          	jal	ra,ffffffffc020785e <inode_ref_inc>
ffffffffc0208314:	4501                	li	a0,0
ffffffffc0208316:	e004                	sd	s1,0(s0)
ffffffffc0208318:	60e2                	ld	ra,24(sp)
ffffffffc020831a:	6442                	ld	s0,16(sp)
ffffffffc020831c:	64a2                	ld	s1,8(sp)
ffffffffc020831e:	6105                	addi	sp,sp,32
ffffffffc0208320:	8082                	ret
ffffffffc0208322:	5541                	li	a0,-16
ffffffffc0208324:	bfd5                	j	ffffffffc0208318 <vfs_get_curdir+0x24>

ffffffffc0208326 <vfs_set_curdir>:
ffffffffc0208326:	7139                	addi	sp,sp,-64
ffffffffc0208328:	f04a                	sd	s2,32(sp)
ffffffffc020832a:	0008e917          	auipc	s2,0x8e
ffffffffc020832e:	59690913          	addi	s2,s2,1430 # ffffffffc02968c0 <current>
ffffffffc0208332:	00093783          	ld	a5,0(s2)
ffffffffc0208336:	f822                	sd	s0,48(sp)
ffffffffc0208338:	842a                	mv	s0,a0
ffffffffc020833a:	1487b503          	ld	a0,328(a5)
ffffffffc020833e:	ec4e                	sd	s3,24(sp)
ffffffffc0208340:	fc06                	sd	ra,56(sp)
ffffffffc0208342:	f426                	sd	s1,40(sp)
ffffffffc0208344:	e7ffc0ef          	jal	ra,ffffffffc02051c2 <lock_files>
ffffffffc0208348:	00093783          	ld	a5,0(s2)
ffffffffc020834c:	1487b503          	ld	a0,328(a5)
ffffffffc0208350:	00053983          	ld	s3,0(a0)
ffffffffc0208354:	07340963          	beq	s0,s3,ffffffffc02083c6 <vfs_set_curdir+0xa0>
ffffffffc0208358:	cc39                	beqz	s0,ffffffffc02083b6 <vfs_set_curdir+0x90>
ffffffffc020835a:	783c                	ld	a5,112(s0)
ffffffffc020835c:	c7bd                	beqz	a5,ffffffffc02083ca <vfs_set_curdir+0xa4>
ffffffffc020835e:	6bbc                	ld	a5,80(a5)
ffffffffc0208360:	c7ad                	beqz	a5,ffffffffc02083ca <vfs_set_curdir+0xa4>
ffffffffc0208362:	00006597          	auipc	a1,0x6
ffffffffc0208366:	50658593          	addi	a1,a1,1286 # ffffffffc020e868 <syscalls+0xdb0>
ffffffffc020836a:	8522                	mv	a0,s0
ffffffffc020836c:	d0aff0ef          	jal	ra,ffffffffc0207876 <inode_check>
ffffffffc0208370:	783c                	ld	a5,112(s0)
ffffffffc0208372:	006c                	addi	a1,sp,12
ffffffffc0208374:	8522                	mv	a0,s0
ffffffffc0208376:	6bbc                	ld	a5,80(a5)
ffffffffc0208378:	9782                	jalr	a5
ffffffffc020837a:	84aa                	mv	s1,a0
ffffffffc020837c:	e901                	bnez	a0,ffffffffc020838c <vfs_set_curdir+0x66>
ffffffffc020837e:	47b2                	lw	a5,12(sp)
ffffffffc0208380:	669d                	lui	a3,0x7
ffffffffc0208382:	6709                	lui	a4,0x2
ffffffffc0208384:	8ff5                	and	a5,a5,a3
ffffffffc0208386:	54b9                	li	s1,-18
ffffffffc0208388:	02e78063          	beq	a5,a4,ffffffffc02083a8 <vfs_set_curdir+0x82>
ffffffffc020838c:	00093783          	ld	a5,0(s2)
ffffffffc0208390:	1487b503          	ld	a0,328(a5)
ffffffffc0208394:	e35fc0ef          	jal	ra,ffffffffc02051c8 <unlock_files>
ffffffffc0208398:	70e2                	ld	ra,56(sp)
ffffffffc020839a:	7442                	ld	s0,48(sp)
ffffffffc020839c:	7902                	ld	s2,32(sp)
ffffffffc020839e:	69e2                	ld	s3,24(sp)
ffffffffc02083a0:	8526                	mv	a0,s1
ffffffffc02083a2:	74a2                	ld	s1,40(sp)
ffffffffc02083a4:	6121                	addi	sp,sp,64
ffffffffc02083a6:	8082                	ret
ffffffffc02083a8:	8522                	mv	a0,s0
ffffffffc02083aa:	cb4ff0ef          	jal	ra,ffffffffc020785e <inode_ref_inc>
ffffffffc02083ae:	00093783          	ld	a5,0(s2)
ffffffffc02083b2:	1487b503          	ld	a0,328(a5)
ffffffffc02083b6:	e100                	sd	s0,0(a0)
ffffffffc02083b8:	4481                	li	s1,0
ffffffffc02083ba:	fc098de3          	beqz	s3,ffffffffc0208394 <vfs_set_curdir+0x6e>
ffffffffc02083be:	854e                	mv	a0,s3
ffffffffc02083c0:	d6cff0ef          	jal	ra,ffffffffc020792c <inode_ref_dec>
ffffffffc02083c4:	b7e1                	j	ffffffffc020838c <vfs_set_curdir+0x66>
ffffffffc02083c6:	4481                	li	s1,0
ffffffffc02083c8:	b7f1                	j	ffffffffc0208394 <vfs_set_curdir+0x6e>
ffffffffc02083ca:	00006697          	auipc	a3,0x6
ffffffffc02083ce:	43668693          	addi	a3,a3,1078 # ffffffffc020e800 <syscalls+0xd48>
ffffffffc02083d2:	00003617          	auipc	a2,0x3
ffffffffc02083d6:	5be60613          	addi	a2,a2,1470 # ffffffffc020b990 <commands+0x210>
ffffffffc02083da:	04300593          	li	a1,67
ffffffffc02083de:	00006517          	auipc	a0,0x6
ffffffffc02083e2:	47250513          	addi	a0,a0,1138 # ffffffffc020e850 <syscalls+0xd98>
ffffffffc02083e6:	8b8f80ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc02083ea <vfs_chdir>:
ffffffffc02083ea:	1101                	addi	sp,sp,-32
ffffffffc02083ec:	002c                	addi	a1,sp,8
ffffffffc02083ee:	e822                	sd	s0,16(sp)
ffffffffc02083f0:	ec06                	sd	ra,24(sp)
ffffffffc02083f2:	e43ff0ef          	jal	ra,ffffffffc0208234 <vfs_lookup>
ffffffffc02083f6:	842a                	mv	s0,a0
ffffffffc02083f8:	c511                	beqz	a0,ffffffffc0208404 <vfs_chdir+0x1a>
ffffffffc02083fa:	60e2                	ld	ra,24(sp)
ffffffffc02083fc:	8522                	mv	a0,s0
ffffffffc02083fe:	6442                	ld	s0,16(sp)
ffffffffc0208400:	6105                	addi	sp,sp,32
ffffffffc0208402:	8082                	ret
ffffffffc0208404:	6522                	ld	a0,8(sp)
ffffffffc0208406:	f21ff0ef          	jal	ra,ffffffffc0208326 <vfs_set_curdir>
ffffffffc020840a:	842a                	mv	s0,a0
ffffffffc020840c:	6522                	ld	a0,8(sp)
ffffffffc020840e:	d1eff0ef          	jal	ra,ffffffffc020792c <inode_ref_dec>
ffffffffc0208412:	60e2                	ld	ra,24(sp)
ffffffffc0208414:	8522                	mv	a0,s0
ffffffffc0208416:	6442                	ld	s0,16(sp)
ffffffffc0208418:	6105                	addi	sp,sp,32
ffffffffc020841a:	8082                	ret

ffffffffc020841c <vfs_getcwd>:
ffffffffc020841c:	0008e797          	auipc	a5,0x8e
ffffffffc0208420:	4a47b783          	ld	a5,1188(a5) # ffffffffc02968c0 <current>
ffffffffc0208424:	1487b783          	ld	a5,328(a5)
ffffffffc0208428:	7179                	addi	sp,sp,-48
ffffffffc020842a:	ec26                	sd	s1,24(sp)
ffffffffc020842c:	6384                	ld	s1,0(a5)
ffffffffc020842e:	f406                	sd	ra,40(sp)
ffffffffc0208430:	f022                	sd	s0,32(sp)
ffffffffc0208432:	e84a                	sd	s2,16(sp)
ffffffffc0208434:	ccbd                	beqz	s1,ffffffffc02084b2 <vfs_getcwd+0x96>
ffffffffc0208436:	892a                	mv	s2,a0
ffffffffc0208438:	8526                	mv	a0,s1
ffffffffc020843a:	c24ff0ef          	jal	ra,ffffffffc020785e <inode_ref_inc>
ffffffffc020843e:	74a8                	ld	a0,104(s1)
ffffffffc0208440:	c93d                	beqz	a0,ffffffffc02084b6 <vfs_getcwd+0x9a>
ffffffffc0208442:	9b3ff0ef          	jal	ra,ffffffffc0207df4 <vfs_get_devname>
ffffffffc0208446:	842a                	mv	s0,a0
ffffffffc0208448:	7bf020ef          	jal	ra,ffffffffc020b406 <strlen>
ffffffffc020844c:	862a                	mv	a2,a0
ffffffffc020844e:	85a2                	mv	a1,s0
ffffffffc0208450:	4701                	li	a4,0
ffffffffc0208452:	4685                	li	a3,1
ffffffffc0208454:	854a                	mv	a0,s2
ffffffffc0208456:	f97fc0ef          	jal	ra,ffffffffc02053ec <iobuf_move>
ffffffffc020845a:	842a                	mv	s0,a0
ffffffffc020845c:	c919                	beqz	a0,ffffffffc0208472 <vfs_getcwd+0x56>
ffffffffc020845e:	8526                	mv	a0,s1
ffffffffc0208460:	cccff0ef          	jal	ra,ffffffffc020792c <inode_ref_dec>
ffffffffc0208464:	70a2                	ld	ra,40(sp)
ffffffffc0208466:	8522                	mv	a0,s0
ffffffffc0208468:	7402                	ld	s0,32(sp)
ffffffffc020846a:	64e2                	ld	s1,24(sp)
ffffffffc020846c:	6942                	ld	s2,16(sp)
ffffffffc020846e:	6145                	addi	sp,sp,48
ffffffffc0208470:	8082                	ret
ffffffffc0208472:	03a00793          	li	a5,58
ffffffffc0208476:	4701                	li	a4,0
ffffffffc0208478:	4685                	li	a3,1
ffffffffc020847a:	4605                	li	a2,1
ffffffffc020847c:	00f10593          	addi	a1,sp,15
ffffffffc0208480:	854a                	mv	a0,s2
ffffffffc0208482:	00f107a3          	sb	a5,15(sp)
ffffffffc0208486:	f67fc0ef          	jal	ra,ffffffffc02053ec <iobuf_move>
ffffffffc020848a:	842a                	mv	s0,a0
ffffffffc020848c:	f969                	bnez	a0,ffffffffc020845e <vfs_getcwd+0x42>
ffffffffc020848e:	78bc                	ld	a5,112(s1)
ffffffffc0208490:	c3b9                	beqz	a5,ffffffffc02084d6 <vfs_getcwd+0xba>
ffffffffc0208492:	7f9c                	ld	a5,56(a5)
ffffffffc0208494:	c3a9                	beqz	a5,ffffffffc02084d6 <vfs_getcwd+0xba>
ffffffffc0208496:	00006597          	auipc	a1,0x6
ffffffffc020849a:	43258593          	addi	a1,a1,1074 # ffffffffc020e8c8 <syscalls+0xe10>
ffffffffc020849e:	8526                	mv	a0,s1
ffffffffc02084a0:	bd6ff0ef          	jal	ra,ffffffffc0207876 <inode_check>
ffffffffc02084a4:	78bc                	ld	a5,112(s1)
ffffffffc02084a6:	85ca                	mv	a1,s2
ffffffffc02084a8:	8526                	mv	a0,s1
ffffffffc02084aa:	7f9c                	ld	a5,56(a5)
ffffffffc02084ac:	9782                	jalr	a5
ffffffffc02084ae:	842a                	mv	s0,a0
ffffffffc02084b0:	b77d                	j	ffffffffc020845e <vfs_getcwd+0x42>
ffffffffc02084b2:	5441                	li	s0,-16
ffffffffc02084b4:	bf45                	j	ffffffffc0208464 <vfs_getcwd+0x48>
ffffffffc02084b6:	00006697          	auipc	a3,0x6
ffffffffc02084ba:	2da68693          	addi	a3,a3,730 # ffffffffc020e790 <syscalls+0xcd8>
ffffffffc02084be:	00003617          	auipc	a2,0x3
ffffffffc02084c2:	4d260613          	addi	a2,a2,1234 # ffffffffc020b990 <commands+0x210>
ffffffffc02084c6:	06e00593          	li	a1,110
ffffffffc02084ca:	00006517          	auipc	a0,0x6
ffffffffc02084ce:	38650513          	addi	a0,a0,902 # ffffffffc020e850 <syscalls+0xd98>
ffffffffc02084d2:	fcdf70ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc02084d6:	00006697          	auipc	a3,0x6
ffffffffc02084da:	39a68693          	addi	a3,a3,922 # ffffffffc020e870 <syscalls+0xdb8>
ffffffffc02084de:	00003617          	auipc	a2,0x3
ffffffffc02084e2:	4b260613          	addi	a2,a2,1202 # ffffffffc020b990 <commands+0x210>
ffffffffc02084e6:	07800593          	li	a1,120
ffffffffc02084ea:	00006517          	auipc	a0,0x6
ffffffffc02084ee:	36650513          	addi	a0,a0,870 # ffffffffc020e850 <syscalls+0xd98>
ffffffffc02084f2:	fadf70ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc02084f6 <dev_lookup>:
ffffffffc02084f6:	0005c783          	lbu	a5,0(a1)
ffffffffc02084fa:	e385                	bnez	a5,ffffffffc020851a <dev_lookup+0x24>
ffffffffc02084fc:	1101                	addi	sp,sp,-32
ffffffffc02084fe:	e822                	sd	s0,16(sp)
ffffffffc0208500:	e426                	sd	s1,8(sp)
ffffffffc0208502:	ec06                	sd	ra,24(sp)
ffffffffc0208504:	84aa                	mv	s1,a0
ffffffffc0208506:	8432                	mv	s0,a2
ffffffffc0208508:	b56ff0ef          	jal	ra,ffffffffc020785e <inode_ref_inc>
ffffffffc020850c:	60e2                	ld	ra,24(sp)
ffffffffc020850e:	e004                	sd	s1,0(s0)
ffffffffc0208510:	6442                	ld	s0,16(sp)
ffffffffc0208512:	64a2                	ld	s1,8(sp)
ffffffffc0208514:	4501                	li	a0,0
ffffffffc0208516:	6105                	addi	sp,sp,32
ffffffffc0208518:	8082                	ret
ffffffffc020851a:	5541                	li	a0,-16
ffffffffc020851c:	8082                	ret

ffffffffc020851e <dev_fstat>:
ffffffffc020851e:	1101                	addi	sp,sp,-32
ffffffffc0208520:	e426                	sd	s1,8(sp)
ffffffffc0208522:	84ae                	mv	s1,a1
ffffffffc0208524:	e822                	sd	s0,16(sp)
ffffffffc0208526:	02000613          	li	a2,32
ffffffffc020852a:	842a                	mv	s0,a0
ffffffffc020852c:	4581                	li	a1,0
ffffffffc020852e:	8526                	mv	a0,s1
ffffffffc0208530:	ec06                	sd	ra,24(sp)
ffffffffc0208532:	777020ef          	jal	ra,ffffffffc020b4a8 <memset>
ffffffffc0208536:	c429                	beqz	s0,ffffffffc0208580 <dev_fstat+0x62>
ffffffffc0208538:	783c                	ld	a5,112(s0)
ffffffffc020853a:	c3b9                	beqz	a5,ffffffffc0208580 <dev_fstat+0x62>
ffffffffc020853c:	6bbc                	ld	a5,80(a5)
ffffffffc020853e:	c3a9                	beqz	a5,ffffffffc0208580 <dev_fstat+0x62>
ffffffffc0208540:	00006597          	auipc	a1,0x6
ffffffffc0208544:	32858593          	addi	a1,a1,808 # ffffffffc020e868 <syscalls+0xdb0>
ffffffffc0208548:	8522                	mv	a0,s0
ffffffffc020854a:	b2cff0ef          	jal	ra,ffffffffc0207876 <inode_check>
ffffffffc020854e:	783c                	ld	a5,112(s0)
ffffffffc0208550:	85a6                	mv	a1,s1
ffffffffc0208552:	8522                	mv	a0,s0
ffffffffc0208554:	6bbc                	ld	a5,80(a5)
ffffffffc0208556:	9782                	jalr	a5
ffffffffc0208558:	ed19                	bnez	a0,ffffffffc0208576 <dev_fstat+0x58>
ffffffffc020855a:	4c38                	lw	a4,88(s0)
ffffffffc020855c:	6785                	lui	a5,0x1
ffffffffc020855e:	23478793          	addi	a5,a5,564 # 1234 <_binary_bin_swap_img_size-0x6acc>
ffffffffc0208562:	02f71f63          	bne	a4,a5,ffffffffc02085a0 <dev_fstat+0x82>
ffffffffc0208566:	6018                	ld	a4,0(s0)
ffffffffc0208568:	641c                	ld	a5,8(s0)
ffffffffc020856a:	4685                	li	a3,1
ffffffffc020856c:	e494                	sd	a3,8(s1)
ffffffffc020856e:	02e787b3          	mul	a5,a5,a4
ffffffffc0208572:	e898                	sd	a4,16(s1)
ffffffffc0208574:	ec9c                	sd	a5,24(s1)
ffffffffc0208576:	60e2                	ld	ra,24(sp)
ffffffffc0208578:	6442                	ld	s0,16(sp)
ffffffffc020857a:	64a2                	ld	s1,8(sp)
ffffffffc020857c:	6105                	addi	sp,sp,32
ffffffffc020857e:	8082                	ret
ffffffffc0208580:	00006697          	auipc	a3,0x6
ffffffffc0208584:	28068693          	addi	a3,a3,640 # ffffffffc020e800 <syscalls+0xd48>
ffffffffc0208588:	00003617          	auipc	a2,0x3
ffffffffc020858c:	40860613          	addi	a2,a2,1032 # ffffffffc020b990 <commands+0x210>
ffffffffc0208590:	04200593          	li	a1,66
ffffffffc0208594:	00006517          	auipc	a0,0x6
ffffffffc0208598:	34450513          	addi	a0,a0,836 # ffffffffc020e8d8 <syscalls+0xe20>
ffffffffc020859c:	f03f70ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc02085a0:	00006697          	auipc	a3,0x6
ffffffffc02085a4:	02868693          	addi	a3,a3,40 # ffffffffc020e5c8 <syscalls+0xb10>
ffffffffc02085a8:	00003617          	auipc	a2,0x3
ffffffffc02085ac:	3e860613          	addi	a2,a2,1000 # ffffffffc020b990 <commands+0x210>
ffffffffc02085b0:	04500593          	li	a1,69
ffffffffc02085b4:	00006517          	auipc	a0,0x6
ffffffffc02085b8:	32450513          	addi	a0,a0,804 # ffffffffc020e8d8 <syscalls+0xe20>
ffffffffc02085bc:	ee3f70ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc02085c0 <dev_ioctl>:
ffffffffc02085c0:	c909                	beqz	a0,ffffffffc02085d2 <dev_ioctl+0x12>
ffffffffc02085c2:	4d34                	lw	a3,88(a0)
ffffffffc02085c4:	6705                	lui	a4,0x1
ffffffffc02085c6:	23470713          	addi	a4,a4,564 # 1234 <_binary_bin_swap_img_size-0x6acc>
ffffffffc02085ca:	00e69463          	bne	a3,a4,ffffffffc02085d2 <dev_ioctl+0x12>
ffffffffc02085ce:	751c                	ld	a5,40(a0)
ffffffffc02085d0:	8782                	jr	a5
ffffffffc02085d2:	1141                	addi	sp,sp,-16
ffffffffc02085d4:	00006697          	auipc	a3,0x6
ffffffffc02085d8:	ff468693          	addi	a3,a3,-12 # ffffffffc020e5c8 <syscalls+0xb10>
ffffffffc02085dc:	00003617          	auipc	a2,0x3
ffffffffc02085e0:	3b460613          	addi	a2,a2,948 # ffffffffc020b990 <commands+0x210>
ffffffffc02085e4:	03500593          	li	a1,53
ffffffffc02085e8:	00006517          	auipc	a0,0x6
ffffffffc02085ec:	2f050513          	addi	a0,a0,752 # ffffffffc020e8d8 <syscalls+0xe20>
ffffffffc02085f0:	e406                	sd	ra,8(sp)
ffffffffc02085f2:	eadf70ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc02085f6 <dev_tryseek>:
ffffffffc02085f6:	c51d                	beqz	a0,ffffffffc0208624 <dev_tryseek+0x2e>
ffffffffc02085f8:	4d38                	lw	a4,88(a0)
ffffffffc02085fa:	6785                	lui	a5,0x1
ffffffffc02085fc:	23478793          	addi	a5,a5,564 # 1234 <_binary_bin_swap_img_size-0x6acc>
ffffffffc0208600:	02f71263          	bne	a4,a5,ffffffffc0208624 <dev_tryseek+0x2e>
ffffffffc0208604:	611c                	ld	a5,0(a0)
ffffffffc0208606:	cf89                	beqz	a5,ffffffffc0208620 <dev_tryseek+0x2a>
ffffffffc0208608:	6518                	ld	a4,8(a0)
ffffffffc020860a:	02e5f6b3          	remu	a3,a1,a4
ffffffffc020860e:	ea89                	bnez	a3,ffffffffc0208620 <dev_tryseek+0x2a>
ffffffffc0208610:	0005c863          	bltz	a1,ffffffffc0208620 <dev_tryseek+0x2a>
ffffffffc0208614:	02e787b3          	mul	a5,a5,a4
ffffffffc0208618:	00f5f463          	bgeu	a1,a5,ffffffffc0208620 <dev_tryseek+0x2a>
ffffffffc020861c:	4501                	li	a0,0
ffffffffc020861e:	8082                	ret
ffffffffc0208620:	5575                	li	a0,-3
ffffffffc0208622:	8082                	ret
ffffffffc0208624:	1141                	addi	sp,sp,-16
ffffffffc0208626:	00006697          	auipc	a3,0x6
ffffffffc020862a:	fa268693          	addi	a3,a3,-94 # ffffffffc020e5c8 <syscalls+0xb10>
ffffffffc020862e:	00003617          	auipc	a2,0x3
ffffffffc0208632:	36260613          	addi	a2,a2,866 # ffffffffc020b990 <commands+0x210>
ffffffffc0208636:	05e00593          	li	a1,94
ffffffffc020863a:	00006517          	auipc	a0,0x6
ffffffffc020863e:	29e50513          	addi	a0,a0,670 # ffffffffc020e8d8 <syscalls+0xe20>
ffffffffc0208642:	e406                	sd	ra,8(sp)
ffffffffc0208644:	e5bf70ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc0208648 <dev_gettype>:
ffffffffc0208648:	c10d                	beqz	a0,ffffffffc020866a <dev_gettype+0x22>
ffffffffc020864a:	4d38                	lw	a4,88(a0)
ffffffffc020864c:	6785                	lui	a5,0x1
ffffffffc020864e:	23478793          	addi	a5,a5,564 # 1234 <_binary_bin_swap_img_size-0x6acc>
ffffffffc0208652:	00f71c63          	bne	a4,a5,ffffffffc020866a <dev_gettype+0x22>
ffffffffc0208656:	6118                	ld	a4,0(a0)
ffffffffc0208658:	6795                	lui	a5,0x5
ffffffffc020865a:	c701                	beqz	a4,ffffffffc0208662 <dev_gettype+0x1a>
ffffffffc020865c:	c19c                	sw	a5,0(a1)
ffffffffc020865e:	4501                	li	a0,0
ffffffffc0208660:	8082                	ret
ffffffffc0208662:	6791                	lui	a5,0x4
ffffffffc0208664:	c19c                	sw	a5,0(a1)
ffffffffc0208666:	4501                	li	a0,0
ffffffffc0208668:	8082                	ret
ffffffffc020866a:	1141                	addi	sp,sp,-16
ffffffffc020866c:	00006697          	auipc	a3,0x6
ffffffffc0208670:	f5c68693          	addi	a3,a3,-164 # ffffffffc020e5c8 <syscalls+0xb10>
ffffffffc0208674:	00003617          	auipc	a2,0x3
ffffffffc0208678:	31c60613          	addi	a2,a2,796 # ffffffffc020b990 <commands+0x210>
ffffffffc020867c:	05200593          	li	a1,82
ffffffffc0208680:	00006517          	auipc	a0,0x6
ffffffffc0208684:	25850513          	addi	a0,a0,600 # ffffffffc020e8d8 <syscalls+0xe20>
ffffffffc0208688:	e406                	sd	ra,8(sp)
ffffffffc020868a:	e15f70ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc020868e <dev_write>:
ffffffffc020868e:	c911                	beqz	a0,ffffffffc02086a2 <dev_write+0x14>
ffffffffc0208690:	4d34                	lw	a3,88(a0)
ffffffffc0208692:	6705                	lui	a4,0x1
ffffffffc0208694:	23470713          	addi	a4,a4,564 # 1234 <_binary_bin_swap_img_size-0x6acc>
ffffffffc0208698:	00e69563          	bne	a3,a4,ffffffffc02086a2 <dev_write+0x14>
ffffffffc020869c:	711c                	ld	a5,32(a0)
ffffffffc020869e:	4605                	li	a2,1
ffffffffc02086a0:	8782                	jr	a5
ffffffffc02086a2:	1141                	addi	sp,sp,-16
ffffffffc02086a4:	00006697          	auipc	a3,0x6
ffffffffc02086a8:	f2468693          	addi	a3,a3,-220 # ffffffffc020e5c8 <syscalls+0xb10>
ffffffffc02086ac:	00003617          	auipc	a2,0x3
ffffffffc02086b0:	2e460613          	addi	a2,a2,740 # ffffffffc020b990 <commands+0x210>
ffffffffc02086b4:	02c00593          	li	a1,44
ffffffffc02086b8:	00006517          	auipc	a0,0x6
ffffffffc02086bc:	22050513          	addi	a0,a0,544 # ffffffffc020e8d8 <syscalls+0xe20>
ffffffffc02086c0:	e406                	sd	ra,8(sp)
ffffffffc02086c2:	dddf70ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc02086c6 <dev_read>:
ffffffffc02086c6:	c911                	beqz	a0,ffffffffc02086da <dev_read+0x14>
ffffffffc02086c8:	4d34                	lw	a3,88(a0)
ffffffffc02086ca:	6705                	lui	a4,0x1
ffffffffc02086cc:	23470713          	addi	a4,a4,564 # 1234 <_binary_bin_swap_img_size-0x6acc>
ffffffffc02086d0:	00e69563          	bne	a3,a4,ffffffffc02086da <dev_read+0x14>
ffffffffc02086d4:	711c                	ld	a5,32(a0)
ffffffffc02086d6:	4601                	li	a2,0
ffffffffc02086d8:	8782                	jr	a5
ffffffffc02086da:	1141                	addi	sp,sp,-16
ffffffffc02086dc:	00006697          	auipc	a3,0x6
ffffffffc02086e0:	eec68693          	addi	a3,a3,-276 # ffffffffc020e5c8 <syscalls+0xb10>
ffffffffc02086e4:	00003617          	auipc	a2,0x3
ffffffffc02086e8:	2ac60613          	addi	a2,a2,684 # ffffffffc020b990 <commands+0x210>
ffffffffc02086ec:	02300593          	li	a1,35
ffffffffc02086f0:	00006517          	auipc	a0,0x6
ffffffffc02086f4:	1e850513          	addi	a0,a0,488 # ffffffffc020e8d8 <syscalls+0xe20>
ffffffffc02086f8:	e406                	sd	ra,8(sp)
ffffffffc02086fa:	da5f70ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc02086fe <dev_close>:
ffffffffc02086fe:	c909                	beqz	a0,ffffffffc0208710 <dev_close+0x12>
ffffffffc0208700:	4d34                	lw	a3,88(a0)
ffffffffc0208702:	6705                	lui	a4,0x1
ffffffffc0208704:	23470713          	addi	a4,a4,564 # 1234 <_binary_bin_swap_img_size-0x6acc>
ffffffffc0208708:	00e69463          	bne	a3,a4,ffffffffc0208710 <dev_close+0x12>
ffffffffc020870c:	6d1c                	ld	a5,24(a0)
ffffffffc020870e:	8782                	jr	a5
ffffffffc0208710:	1141                	addi	sp,sp,-16
ffffffffc0208712:	00006697          	auipc	a3,0x6
ffffffffc0208716:	eb668693          	addi	a3,a3,-330 # ffffffffc020e5c8 <syscalls+0xb10>
ffffffffc020871a:	00003617          	auipc	a2,0x3
ffffffffc020871e:	27660613          	addi	a2,a2,630 # ffffffffc020b990 <commands+0x210>
ffffffffc0208722:	45e9                	li	a1,26
ffffffffc0208724:	00006517          	auipc	a0,0x6
ffffffffc0208728:	1b450513          	addi	a0,a0,436 # ffffffffc020e8d8 <syscalls+0xe20>
ffffffffc020872c:	e406                	sd	ra,8(sp)
ffffffffc020872e:	d71f70ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc0208732 <dev_open>:
ffffffffc0208732:	03c5f713          	andi	a4,a1,60
ffffffffc0208736:	eb11                	bnez	a4,ffffffffc020874a <dev_open+0x18>
ffffffffc0208738:	c919                	beqz	a0,ffffffffc020874e <dev_open+0x1c>
ffffffffc020873a:	4d34                	lw	a3,88(a0)
ffffffffc020873c:	6705                	lui	a4,0x1
ffffffffc020873e:	23470713          	addi	a4,a4,564 # 1234 <_binary_bin_swap_img_size-0x6acc>
ffffffffc0208742:	00e69663          	bne	a3,a4,ffffffffc020874e <dev_open+0x1c>
ffffffffc0208746:	691c                	ld	a5,16(a0)
ffffffffc0208748:	8782                	jr	a5
ffffffffc020874a:	5575                	li	a0,-3
ffffffffc020874c:	8082                	ret
ffffffffc020874e:	1141                	addi	sp,sp,-16
ffffffffc0208750:	00006697          	auipc	a3,0x6
ffffffffc0208754:	e7868693          	addi	a3,a3,-392 # ffffffffc020e5c8 <syscalls+0xb10>
ffffffffc0208758:	00003617          	auipc	a2,0x3
ffffffffc020875c:	23860613          	addi	a2,a2,568 # ffffffffc020b990 <commands+0x210>
ffffffffc0208760:	45c5                	li	a1,17
ffffffffc0208762:	00006517          	auipc	a0,0x6
ffffffffc0208766:	17650513          	addi	a0,a0,374 # ffffffffc020e8d8 <syscalls+0xe20>
ffffffffc020876a:	e406                	sd	ra,8(sp)
ffffffffc020876c:	d33f70ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc0208770 <dev_init>:
ffffffffc0208770:	1141                	addi	sp,sp,-16
ffffffffc0208772:	e406                	sd	ra,8(sp)
ffffffffc0208774:	542000ef          	jal	ra,ffffffffc0208cb6 <dev_init_stdin>
ffffffffc0208778:	65a000ef          	jal	ra,ffffffffc0208dd2 <dev_init_stdout>
ffffffffc020877c:	60a2                	ld	ra,8(sp)
ffffffffc020877e:	0141                	addi	sp,sp,16
ffffffffc0208780:	a439                	j	ffffffffc020898e <dev_init_disk0>

ffffffffc0208782 <dev_create_inode>:
ffffffffc0208782:	6505                	lui	a0,0x1
ffffffffc0208784:	1141                	addi	sp,sp,-16
ffffffffc0208786:	23450513          	addi	a0,a0,564 # 1234 <_binary_bin_swap_img_size-0x6acc>
ffffffffc020878a:	e022                	sd	s0,0(sp)
ffffffffc020878c:	e406                	sd	ra,8(sp)
ffffffffc020878e:	852ff0ef          	jal	ra,ffffffffc02077e0 <__alloc_inode>
ffffffffc0208792:	842a                	mv	s0,a0
ffffffffc0208794:	c901                	beqz	a0,ffffffffc02087a4 <dev_create_inode+0x22>
ffffffffc0208796:	4601                	li	a2,0
ffffffffc0208798:	00006597          	auipc	a1,0x6
ffffffffc020879c:	15858593          	addi	a1,a1,344 # ffffffffc020e8f0 <dev_node_ops>
ffffffffc02087a0:	85cff0ef          	jal	ra,ffffffffc02077fc <inode_init>
ffffffffc02087a4:	60a2                	ld	ra,8(sp)
ffffffffc02087a6:	8522                	mv	a0,s0
ffffffffc02087a8:	6402                	ld	s0,0(sp)
ffffffffc02087aa:	0141                	addi	sp,sp,16
ffffffffc02087ac:	8082                	ret

ffffffffc02087ae <disk0_open>:
ffffffffc02087ae:	4501                	li	a0,0
ffffffffc02087b0:	8082                	ret

ffffffffc02087b2 <disk0_close>:
ffffffffc02087b2:	4501                	li	a0,0
ffffffffc02087b4:	8082                	ret

ffffffffc02087b6 <disk0_ioctl>:
ffffffffc02087b6:	5531                	li	a0,-20
ffffffffc02087b8:	8082                	ret

ffffffffc02087ba <disk0_io>:
ffffffffc02087ba:	659c                	ld	a5,8(a1)
ffffffffc02087bc:	7159                	addi	sp,sp,-112
ffffffffc02087be:	eca6                	sd	s1,88(sp)
ffffffffc02087c0:	f45e                	sd	s7,40(sp)
ffffffffc02087c2:	6d84                	ld	s1,24(a1)
ffffffffc02087c4:	6b85                	lui	s7,0x1
ffffffffc02087c6:	1bfd                	addi	s7,s7,-1
ffffffffc02087c8:	e4ce                	sd	s3,72(sp)
ffffffffc02087ca:	43f7d993          	srai	s3,a5,0x3f
ffffffffc02087ce:	0179f9b3          	and	s3,s3,s7
ffffffffc02087d2:	99be                	add	s3,s3,a5
ffffffffc02087d4:	8fc5                	or	a5,a5,s1
ffffffffc02087d6:	f486                	sd	ra,104(sp)
ffffffffc02087d8:	f0a2                	sd	s0,96(sp)
ffffffffc02087da:	e8ca                	sd	s2,80(sp)
ffffffffc02087dc:	e0d2                	sd	s4,64(sp)
ffffffffc02087de:	fc56                	sd	s5,56(sp)
ffffffffc02087e0:	f85a                	sd	s6,48(sp)
ffffffffc02087e2:	f062                	sd	s8,32(sp)
ffffffffc02087e4:	ec66                	sd	s9,24(sp)
ffffffffc02087e6:	e86a                	sd	s10,16(sp)
ffffffffc02087e8:	0177f7b3          	and	a5,a5,s7
ffffffffc02087ec:	10079d63          	bnez	a5,ffffffffc0208906 <disk0_io+0x14c>
ffffffffc02087f0:	40c9d993          	srai	s3,s3,0xc
ffffffffc02087f4:	00c4d713          	srli	a4,s1,0xc
ffffffffc02087f8:	2981                	sext.w	s3,s3
ffffffffc02087fa:	2701                	sext.w	a4,a4
ffffffffc02087fc:	00e987bb          	addw	a5,s3,a4
ffffffffc0208800:	6114                	ld	a3,0(a0)
ffffffffc0208802:	1782                	slli	a5,a5,0x20
ffffffffc0208804:	9381                	srli	a5,a5,0x20
ffffffffc0208806:	10f6e063          	bltu	a3,a5,ffffffffc0208906 <disk0_io+0x14c>
ffffffffc020880a:	4501                	li	a0,0
ffffffffc020880c:	ef19                	bnez	a4,ffffffffc020882a <disk0_io+0x70>
ffffffffc020880e:	70a6                	ld	ra,104(sp)
ffffffffc0208810:	7406                	ld	s0,96(sp)
ffffffffc0208812:	64e6                	ld	s1,88(sp)
ffffffffc0208814:	6946                	ld	s2,80(sp)
ffffffffc0208816:	69a6                	ld	s3,72(sp)
ffffffffc0208818:	6a06                	ld	s4,64(sp)
ffffffffc020881a:	7ae2                	ld	s5,56(sp)
ffffffffc020881c:	7b42                	ld	s6,48(sp)
ffffffffc020881e:	7ba2                	ld	s7,40(sp)
ffffffffc0208820:	7c02                	ld	s8,32(sp)
ffffffffc0208822:	6ce2                	ld	s9,24(sp)
ffffffffc0208824:	6d42                	ld	s10,16(sp)
ffffffffc0208826:	6165                	addi	sp,sp,112
ffffffffc0208828:	8082                	ret
ffffffffc020882a:	0008d517          	auipc	a0,0x8d
ffffffffc020882e:	01650513          	addi	a0,a0,22 # ffffffffc0295840 <disk0_sem>
ffffffffc0208832:	8b2e                	mv	s6,a1
ffffffffc0208834:	8c32                	mv	s8,a2
ffffffffc0208836:	0008ea97          	auipc	s5,0x8e
ffffffffc020883a:	0c2a8a93          	addi	s5,s5,194 # ffffffffc02968f8 <disk0_buffer>
ffffffffc020883e:	d27fb0ef          	jal	ra,ffffffffc0204564 <down>
ffffffffc0208842:	6c91                	lui	s9,0x4
ffffffffc0208844:	e4b9                	bnez	s1,ffffffffc0208892 <disk0_io+0xd8>
ffffffffc0208846:	a845                	j	ffffffffc02088f6 <disk0_io+0x13c>
ffffffffc0208848:	00c4d413          	srli	s0,s1,0xc
ffffffffc020884c:	0034169b          	slliw	a3,s0,0x3
ffffffffc0208850:	00068d1b          	sext.w	s10,a3
ffffffffc0208854:	1682                	slli	a3,a3,0x20
ffffffffc0208856:	2401                	sext.w	s0,s0
ffffffffc0208858:	9281                	srli	a3,a3,0x20
ffffffffc020885a:	8926                	mv	s2,s1
ffffffffc020885c:	00399a1b          	slliw	s4,s3,0x3
ffffffffc0208860:	862e                	mv	a2,a1
ffffffffc0208862:	4509                	li	a0,2
ffffffffc0208864:	85d2                	mv	a1,s4
ffffffffc0208866:	adaf80ef          	jal	ra,ffffffffc0200b40 <ide_read_secs>
ffffffffc020886a:	e165                	bnez	a0,ffffffffc020894a <disk0_io+0x190>
ffffffffc020886c:	000ab583          	ld	a1,0(s5)
ffffffffc0208870:	0038                	addi	a4,sp,8
ffffffffc0208872:	4685                	li	a3,1
ffffffffc0208874:	864a                	mv	a2,s2
ffffffffc0208876:	855a                	mv	a0,s6
ffffffffc0208878:	b75fc0ef          	jal	ra,ffffffffc02053ec <iobuf_move>
ffffffffc020887c:	67a2                	ld	a5,8(sp)
ffffffffc020887e:	09279663          	bne	a5,s2,ffffffffc020890a <disk0_io+0x150>
ffffffffc0208882:	017977b3          	and	a5,s2,s7
ffffffffc0208886:	e3d1                	bnez	a5,ffffffffc020890a <disk0_io+0x150>
ffffffffc0208888:	412484b3          	sub	s1,s1,s2
ffffffffc020888c:	013409bb          	addw	s3,s0,s3
ffffffffc0208890:	c0bd                	beqz	s1,ffffffffc02088f6 <disk0_io+0x13c>
ffffffffc0208892:	000ab583          	ld	a1,0(s5)
ffffffffc0208896:	000c1b63          	bnez	s8,ffffffffc02088ac <disk0_io+0xf2>
ffffffffc020889a:	fb94e7e3          	bltu	s1,s9,ffffffffc0208848 <disk0_io+0x8e>
ffffffffc020889e:	02000693          	li	a3,32
ffffffffc02088a2:	02000d13          	li	s10,32
ffffffffc02088a6:	4411                	li	s0,4
ffffffffc02088a8:	6911                	lui	s2,0x4
ffffffffc02088aa:	bf4d                	j	ffffffffc020885c <disk0_io+0xa2>
ffffffffc02088ac:	0038                	addi	a4,sp,8
ffffffffc02088ae:	4681                	li	a3,0
ffffffffc02088b0:	6611                	lui	a2,0x4
ffffffffc02088b2:	855a                	mv	a0,s6
ffffffffc02088b4:	b39fc0ef          	jal	ra,ffffffffc02053ec <iobuf_move>
ffffffffc02088b8:	6422                	ld	s0,8(sp)
ffffffffc02088ba:	c825                	beqz	s0,ffffffffc020892a <disk0_io+0x170>
ffffffffc02088bc:	0684e763          	bltu	s1,s0,ffffffffc020892a <disk0_io+0x170>
ffffffffc02088c0:	017477b3          	and	a5,s0,s7
ffffffffc02088c4:	e3bd                	bnez	a5,ffffffffc020892a <disk0_io+0x170>
ffffffffc02088c6:	8031                	srli	s0,s0,0xc
ffffffffc02088c8:	0034179b          	slliw	a5,s0,0x3
ffffffffc02088cc:	000ab603          	ld	a2,0(s5)
ffffffffc02088d0:	0039991b          	slliw	s2,s3,0x3
ffffffffc02088d4:	02079693          	slli	a3,a5,0x20
ffffffffc02088d8:	9281                	srli	a3,a3,0x20
ffffffffc02088da:	85ca                	mv	a1,s2
ffffffffc02088dc:	4509                	li	a0,2
ffffffffc02088de:	2401                	sext.w	s0,s0
ffffffffc02088e0:	00078a1b          	sext.w	s4,a5
ffffffffc02088e4:	af2f80ef          	jal	ra,ffffffffc0200bd6 <ide_write_secs>
ffffffffc02088e8:	e151                	bnez	a0,ffffffffc020896c <disk0_io+0x1b2>
ffffffffc02088ea:	6922                	ld	s2,8(sp)
ffffffffc02088ec:	013409bb          	addw	s3,s0,s3
ffffffffc02088f0:	412484b3          	sub	s1,s1,s2
ffffffffc02088f4:	fcd9                	bnez	s1,ffffffffc0208892 <disk0_io+0xd8>
ffffffffc02088f6:	0008d517          	auipc	a0,0x8d
ffffffffc02088fa:	f4a50513          	addi	a0,a0,-182 # ffffffffc0295840 <disk0_sem>
ffffffffc02088fe:	c63fb0ef          	jal	ra,ffffffffc0204560 <up>
ffffffffc0208902:	4501                	li	a0,0
ffffffffc0208904:	b729                	j	ffffffffc020880e <disk0_io+0x54>
ffffffffc0208906:	5575                	li	a0,-3
ffffffffc0208908:	b719                	j	ffffffffc020880e <disk0_io+0x54>
ffffffffc020890a:	00006697          	auipc	a3,0x6
ffffffffc020890e:	15e68693          	addi	a3,a3,350 # ffffffffc020ea68 <dev_node_ops+0x178>
ffffffffc0208912:	00003617          	auipc	a2,0x3
ffffffffc0208916:	07e60613          	addi	a2,a2,126 # ffffffffc020b990 <commands+0x210>
ffffffffc020891a:	06200593          	li	a1,98
ffffffffc020891e:	00006517          	auipc	a0,0x6
ffffffffc0208922:	09250513          	addi	a0,a0,146 # ffffffffc020e9b0 <dev_node_ops+0xc0>
ffffffffc0208926:	b79f70ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc020892a:	00006697          	auipc	a3,0x6
ffffffffc020892e:	04668693          	addi	a3,a3,70 # ffffffffc020e970 <dev_node_ops+0x80>
ffffffffc0208932:	00003617          	auipc	a2,0x3
ffffffffc0208936:	05e60613          	addi	a2,a2,94 # ffffffffc020b990 <commands+0x210>
ffffffffc020893a:	05700593          	li	a1,87
ffffffffc020893e:	00006517          	auipc	a0,0x6
ffffffffc0208942:	07250513          	addi	a0,a0,114 # ffffffffc020e9b0 <dev_node_ops+0xc0>
ffffffffc0208946:	b59f70ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc020894a:	88aa                	mv	a7,a0
ffffffffc020894c:	886a                	mv	a6,s10
ffffffffc020894e:	87a2                	mv	a5,s0
ffffffffc0208950:	8752                	mv	a4,s4
ffffffffc0208952:	86ce                	mv	a3,s3
ffffffffc0208954:	00006617          	auipc	a2,0x6
ffffffffc0208958:	0cc60613          	addi	a2,a2,204 # ffffffffc020ea20 <dev_node_ops+0x130>
ffffffffc020895c:	02d00593          	li	a1,45
ffffffffc0208960:	00006517          	auipc	a0,0x6
ffffffffc0208964:	05050513          	addi	a0,a0,80 # ffffffffc020e9b0 <dev_node_ops+0xc0>
ffffffffc0208968:	b37f70ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc020896c:	88aa                	mv	a7,a0
ffffffffc020896e:	8852                	mv	a6,s4
ffffffffc0208970:	87a2                	mv	a5,s0
ffffffffc0208972:	874a                	mv	a4,s2
ffffffffc0208974:	86ce                	mv	a3,s3
ffffffffc0208976:	00006617          	auipc	a2,0x6
ffffffffc020897a:	05a60613          	addi	a2,a2,90 # ffffffffc020e9d0 <dev_node_ops+0xe0>
ffffffffc020897e:	03700593          	li	a1,55
ffffffffc0208982:	00006517          	auipc	a0,0x6
ffffffffc0208986:	02e50513          	addi	a0,a0,46 # ffffffffc020e9b0 <dev_node_ops+0xc0>
ffffffffc020898a:	b15f70ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc020898e <dev_init_disk0>:
ffffffffc020898e:	1101                	addi	sp,sp,-32
ffffffffc0208990:	ec06                	sd	ra,24(sp)
ffffffffc0208992:	e822                	sd	s0,16(sp)
ffffffffc0208994:	e426                	sd	s1,8(sp)
ffffffffc0208996:	dedff0ef          	jal	ra,ffffffffc0208782 <dev_create_inode>
ffffffffc020899a:	c541                	beqz	a0,ffffffffc0208a22 <dev_init_disk0+0x94>
ffffffffc020899c:	4d38                	lw	a4,88(a0)
ffffffffc020899e:	6485                	lui	s1,0x1
ffffffffc02089a0:	23448793          	addi	a5,s1,564 # 1234 <_binary_bin_swap_img_size-0x6acc>
ffffffffc02089a4:	842a                	mv	s0,a0
ffffffffc02089a6:	0cf71f63          	bne	a4,a5,ffffffffc0208a84 <dev_init_disk0+0xf6>
ffffffffc02089aa:	4509                	li	a0,2
ffffffffc02089ac:	948f80ef          	jal	ra,ffffffffc0200af4 <ide_device_valid>
ffffffffc02089b0:	cd55                	beqz	a0,ffffffffc0208a6c <dev_init_disk0+0xde>
ffffffffc02089b2:	4509                	li	a0,2
ffffffffc02089b4:	964f80ef          	jal	ra,ffffffffc0200b18 <ide_device_size>
ffffffffc02089b8:	00355793          	srli	a5,a0,0x3
ffffffffc02089bc:	e01c                	sd	a5,0(s0)
ffffffffc02089be:	00000797          	auipc	a5,0x0
ffffffffc02089c2:	df078793          	addi	a5,a5,-528 # ffffffffc02087ae <disk0_open>
ffffffffc02089c6:	e81c                	sd	a5,16(s0)
ffffffffc02089c8:	00000797          	auipc	a5,0x0
ffffffffc02089cc:	dea78793          	addi	a5,a5,-534 # ffffffffc02087b2 <disk0_close>
ffffffffc02089d0:	ec1c                	sd	a5,24(s0)
ffffffffc02089d2:	00000797          	auipc	a5,0x0
ffffffffc02089d6:	de878793          	addi	a5,a5,-536 # ffffffffc02087ba <disk0_io>
ffffffffc02089da:	f01c                	sd	a5,32(s0)
ffffffffc02089dc:	00000797          	auipc	a5,0x0
ffffffffc02089e0:	dda78793          	addi	a5,a5,-550 # ffffffffc02087b6 <disk0_ioctl>
ffffffffc02089e4:	f41c                	sd	a5,40(s0)
ffffffffc02089e6:	4585                	li	a1,1
ffffffffc02089e8:	0008d517          	auipc	a0,0x8d
ffffffffc02089ec:	e5850513          	addi	a0,a0,-424 # ffffffffc0295840 <disk0_sem>
ffffffffc02089f0:	e404                	sd	s1,8(s0)
ffffffffc02089f2:	b69fb0ef          	jal	ra,ffffffffc020455a <sem_init>
ffffffffc02089f6:	6511                	lui	a0,0x4
ffffffffc02089f8:	d96f90ef          	jal	ra,ffffffffc0201f8e <kmalloc>
ffffffffc02089fc:	0008e797          	auipc	a5,0x8e
ffffffffc0208a00:	eea7be23          	sd	a0,-260(a5) # ffffffffc02968f8 <disk0_buffer>
ffffffffc0208a04:	c921                	beqz	a0,ffffffffc0208a54 <dev_init_disk0+0xc6>
ffffffffc0208a06:	4605                	li	a2,1
ffffffffc0208a08:	85a2                	mv	a1,s0
ffffffffc0208a0a:	00006517          	auipc	a0,0x6
ffffffffc0208a0e:	0ee50513          	addi	a0,a0,238 # ffffffffc020eaf8 <dev_node_ops+0x208>
ffffffffc0208a12:	c2cff0ef          	jal	ra,ffffffffc0207e3e <vfs_add_dev>
ffffffffc0208a16:	e115                	bnez	a0,ffffffffc0208a3a <dev_init_disk0+0xac>
ffffffffc0208a18:	60e2                	ld	ra,24(sp)
ffffffffc0208a1a:	6442                	ld	s0,16(sp)
ffffffffc0208a1c:	64a2                	ld	s1,8(sp)
ffffffffc0208a1e:	6105                	addi	sp,sp,32
ffffffffc0208a20:	8082                	ret
ffffffffc0208a22:	00006617          	auipc	a2,0x6
ffffffffc0208a26:	07660613          	addi	a2,a2,118 # ffffffffc020ea98 <dev_node_ops+0x1a8>
ffffffffc0208a2a:	08800593          	li	a1,136
ffffffffc0208a2e:	00006517          	auipc	a0,0x6
ffffffffc0208a32:	f8250513          	addi	a0,a0,-126 # ffffffffc020e9b0 <dev_node_ops+0xc0>
ffffffffc0208a36:	a69f70ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0208a3a:	86aa                	mv	a3,a0
ffffffffc0208a3c:	00006617          	auipc	a2,0x6
ffffffffc0208a40:	0c460613          	addi	a2,a2,196 # ffffffffc020eb00 <dev_node_ops+0x210>
ffffffffc0208a44:	09200593          	li	a1,146
ffffffffc0208a48:	00006517          	auipc	a0,0x6
ffffffffc0208a4c:	f6850513          	addi	a0,a0,-152 # ffffffffc020e9b0 <dev_node_ops+0xc0>
ffffffffc0208a50:	a4ff70ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0208a54:	00006617          	auipc	a2,0x6
ffffffffc0208a58:	08460613          	addi	a2,a2,132 # ffffffffc020ead8 <dev_node_ops+0x1e8>
ffffffffc0208a5c:	07f00593          	li	a1,127
ffffffffc0208a60:	00006517          	auipc	a0,0x6
ffffffffc0208a64:	f5050513          	addi	a0,a0,-176 # ffffffffc020e9b0 <dev_node_ops+0xc0>
ffffffffc0208a68:	a37f70ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0208a6c:	00006617          	auipc	a2,0x6
ffffffffc0208a70:	04c60613          	addi	a2,a2,76 # ffffffffc020eab8 <dev_node_ops+0x1c8>
ffffffffc0208a74:	07300593          	li	a1,115
ffffffffc0208a78:	00006517          	auipc	a0,0x6
ffffffffc0208a7c:	f3850513          	addi	a0,a0,-200 # ffffffffc020e9b0 <dev_node_ops+0xc0>
ffffffffc0208a80:	a1ff70ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0208a84:	00006697          	auipc	a3,0x6
ffffffffc0208a88:	b4468693          	addi	a3,a3,-1212 # ffffffffc020e5c8 <syscalls+0xb10>
ffffffffc0208a8c:	00003617          	auipc	a2,0x3
ffffffffc0208a90:	f0460613          	addi	a2,a2,-252 # ffffffffc020b990 <commands+0x210>
ffffffffc0208a94:	08c00593          	li	a1,140
ffffffffc0208a98:	00006517          	auipc	a0,0x6
ffffffffc0208a9c:	f1850513          	addi	a0,a0,-232 # ffffffffc020e9b0 <dev_node_ops+0xc0>
ffffffffc0208aa0:	9fff70ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc0208aa4 <stdin_open>:
ffffffffc0208aa4:	4501                	li	a0,0
ffffffffc0208aa6:	e191                	bnez	a1,ffffffffc0208aaa <stdin_open+0x6>
ffffffffc0208aa8:	8082                	ret
ffffffffc0208aaa:	5575                	li	a0,-3
ffffffffc0208aac:	8082                	ret

ffffffffc0208aae <stdin_close>:
ffffffffc0208aae:	4501                	li	a0,0
ffffffffc0208ab0:	8082                	ret

ffffffffc0208ab2 <stdin_ioctl>:
ffffffffc0208ab2:	5575                	li	a0,-3
ffffffffc0208ab4:	8082                	ret

ffffffffc0208ab6 <stdin_io>:
ffffffffc0208ab6:	7135                	addi	sp,sp,-160
ffffffffc0208ab8:	ed06                	sd	ra,152(sp)
ffffffffc0208aba:	e922                	sd	s0,144(sp)
ffffffffc0208abc:	e526                	sd	s1,136(sp)
ffffffffc0208abe:	e14a                	sd	s2,128(sp)
ffffffffc0208ac0:	fcce                	sd	s3,120(sp)
ffffffffc0208ac2:	f8d2                	sd	s4,112(sp)
ffffffffc0208ac4:	f4d6                	sd	s5,104(sp)
ffffffffc0208ac6:	f0da                	sd	s6,96(sp)
ffffffffc0208ac8:	ecde                	sd	s7,88(sp)
ffffffffc0208aca:	e8e2                	sd	s8,80(sp)
ffffffffc0208acc:	e4e6                	sd	s9,72(sp)
ffffffffc0208ace:	e0ea                	sd	s10,64(sp)
ffffffffc0208ad0:	fc6e                	sd	s11,56(sp)
ffffffffc0208ad2:	14061163          	bnez	a2,ffffffffc0208c14 <stdin_io+0x15e>
ffffffffc0208ad6:	0005bd83          	ld	s11,0(a1)
ffffffffc0208ada:	0185bd03          	ld	s10,24(a1)
ffffffffc0208ade:	8b2e                	mv	s6,a1
ffffffffc0208ae0:	100027f3          	csrr	a5,sstatus
ffffffffc0208ae4:	8b89                	andi	a5,a5,2
ffffffffc0208ae6:	10079e63          	bnez	a5,ffffffffc0208c02 <stdin_io+0x14c>
ffffffffc0208aea:	4401                	li	s0,0
ffffffffc0208aec:	100d0963          	beqz	s10,ffffffffc0208bfe <stdin_io+0x148>
ffffffffc0208af0:	0008e997          	auipc	s3,0x8e
ffffffffc0208af4:	e1098993          	addi	s3,s3,-496 # ffffffffc0296900 <p_rpos>
ffffffffc0208af8:	0009b783          	ld	a5,0(s3)
ffffffffc0208afc:	800004b7          	lui	s1,0x80000
ffffffffc0208b00:	6c85                	lui	s9,0x1
ffffffffc0208b02:	4a81                	li	s5,0
ffffffffc0208b04:	0008ea17          	auipc	s4,0x8e
ffffffffc0208b08:	e04a0a13          	addi	s4,s4,-508 # ffffffffc0296908 <p_wpos>
ffffffffc0208b0c:	0491                	addi	s1,s1,4
ffffffffc0208b0e:	0008d917          	auipc	s2,0x8d
ffffffffc0208b12:	d4a90913          	addi	s2,s2,-694 # ffffffffc0295858 <__wait_queue>
ffffffffc0208b16:	1cfd                	addi	s9,s9,-1
ffffffffc0208b18:	000a3703          	ld	a4,0(s4)
ffffffffc0208b1c:	000a8c1b          	sext.w	s8,s5
ffffffffc0208b20:	8be2                	mv	s7,s8
ffffffffc0208b22:	02e7d763          	bge	a5,a4,ffffffffc0208b50 <stdin_io+0x9a>
ffffffffc0208b26:	a859                	j	ffffffffc0208bbc <stdin_io+0x106>
ffffffffc0208b28:	815fe0ef          	jal	ra,ffffffffc020733c <schedule>
ffffffffc0208b2c:	100027f3          	csrr	a5,sstatus
ffffffffc0208b30:	8b89                	andi	a5,a5,2
ffffffffc0208b32:	4401                	li	s0,0
ffffffffc0208b34:	ef8d                	bnez	a5,ffffffffc0208b6e <stdin_io+0xb8>
ffffffffc0208b36:	0028                	addi	a0,sp,8
ffffffffc0208b38:	abffb0ef          	jal	ra,ffffffffc02045f6 <wait_in_queue>
ffffffffc0208b3c:	e121                	bnez	a0,ffffffffc0208b7c <stdin_io+0xc6>
ffffffffc0208b3e:	47c2                	lw	a5,16(sp)
ffffffffc0208b40:	04979563          	bne	a5,s1,ffffffffc0208b8a <stdin_io+0xd4>
ffffffffc0208b44:	0009b783          	ld	a5,0(s3)
ffffffffc0208b48:	000a3703          	ld	a4,0(s4)
ffffffffc0208b4c:	06e7c863          	blt	a5,a4,ffffffffc0208bbc <stdin_io+0x106>
ffffffffc0208b50:	8626                	mv	a2,s1
ffffffffc0208b52:	002c                	addi	a1,sp,8
ffffffffc0208b54:	854a                	mv	a0,s2
ffffffffc0208b56:	bcbfb0ef          	jal	ra,ffffffffc0204720 <wait_current_set>
ffffffffc0208b5a:	d479                	beqz	s0,ffffffffc0208b28 <stdin_io+0x72>
ffffffffc0208b5c:	910f80ef          	jal	ra,ffffffffc0200c6c <intr_enable>
ffffffffc0208b60:	fdcfe0ef          	jal	ra,ffffffffc020733c <schedule>
ffffffffc0208b64:	100027f3          	csrr	a5,sstatus
ffffffffc0208b68:	8b89                	andi	a5,a5,2
ffffffffc0208b6a:	4401                	li	s0,0
ffffffffc0208b6c:	d7e9                	beqz	a5,ffffffffc0208b36 <stdin_io+0x80>
ffffffffc0208b6e:	904f80ef          	jal	ra,ffffffffc0200c72 <intr_disable>
ffffffffc0208b72:	0028                	addi	a0,sp,8
ffffffffc0208b74:	4405                	li	s0,1
ffffffffc0208b76:	a81fb0ef          	jal	ra,ffffffffc02045f6 <wait_in_queue>
ffffffffc0208b7a:	d171                	beqz	a0,ffffffffc0208b3e <stdin_io+0x88>
ffffffffc0208b7c:	002c                	addi	a1,sp,8
ffffffffc0208b7e:	854a                	mv	a0,s2
ffffffffc0208b80:	a1dfb0ef          	jal	ra,ffffffffc020459c <wait_queue_del>
ffffffffc0208b84:	47c2                	lw	a5,16(sp)
ffffffffc0208b86:	fa978fe3          	beq	a5,s1,ffffffffc0208b44 <stdin_io+0x8e>
ffffffffc0208b8a:	e435                	bnez	s0,ffffffffc0208bf6 <stdin_io+0x140>
ffffffffc0208b8c:	060b8963          	beqz	s7,ffffffffc0208bfe <stdin_io+0x148>
ffffffffc0208b90:	018b3783          	ld	a5,24(s6)
ffffffffc0208b94:	41578ab3          	sub	s5,a5,s5
ffffffffc0208b98:	015b3c23          	sd	s5,24(s6)
ffffffffc0208b9c:	60ea                	ld	ra,152(sp)
ffffffffc0208b9e:	644a                	ld	s0,144(sp)
ffffffffc0208ba0:	64aa                	ld	s1,136(sp)
ffffffffc0208ba2:	690a                	ld	s2,128(sp)
ffffffffc0208ba4:	79e6                	ld	s3,120(sp)
ffffffffc0208ba6:	7a46                	ld	s4,112(sp)
ffffffffc0208ba8:	7aa6                	ld	s5,104(sp)
ffffffffc0208baa:	7b06                	ld	s6,96(sp)
ffffffffc0208bac:	6c46                	ld	s8,80(sp)
ffffffffc0208bae:	6ca6                	ld	s9,72(sp)
ffffffffc0208bb0:	6d06                	ld	s10,64(sp)
ffffffffc0208bb2:	7de2                	ld	s11,56(sp)
ffffffffc0208bb4:	855e                	mv	a0,s7
ffffffffc0208bb6:	6be6                	ld	s7,88(sp)
ffffffffc0208bb8:	610d                	addi	sp,sp,160
ffffffffc0208bba:	8082                	ret
ffffffffc0208bbc:	43f7d713          	srai	a4,a5,0x3f
ffffffffc0208bc0:	03475693          	srli	a3,a4,0x34
ffffffffc0208bc4:	00d78733          	add	a4,a5,a3
ffffffffc0208bc8:	01977733          	and	a4,a4,s9
ffffffffc0208bcc:	8f15                	sub	a4,a4,a3
ffffffffc0208bce:	0008d697          	auipc	a3,0x8d
ffffffffc0208bd2:	c9a68693          	addi	a3,a3,-870 # ffffffffc0295868 <stdin_buffer>
ffffffffc0208bd6:	9736                	add	a4,a4,a3
ffffffffc0208bd8:	00074683          	lbu	a3,0(a4)
ffffffffc0208bdc:	0785                	addi	a5,a5,1
ffffffffc0208bde:	015d8733          	add	a4,s11,s5
ffffffffc0208be2:	00d70023          	sb	a3,0(a4)
ffffffffc0208be6:	00f9b023          	sd	a5,0(s3)
ffffffffc0208bea:	0a85                	addi	s5,s5,1
ffffffffc0208bec:	001c0b9b          	addiw	s7,s8,1
ffffffffc0208bf0:	f3aae4e3          	bltu	s5,s10,ffffffffc0208b18 <stdin_io+0x62>
ffffffffc0208bf4:	dc51                	beqz	s0,ffffffffc0208b90 <stdin_io+0xda>
ffffffffc0208bf6:	876f80ef          	jal	ra,ffffffffc0200c6c <intr_enable>
ffffffffc0208bfa:	f80b9be3          	bnez	s7,ffffffffc0208b90 <stdin_io+0xda>
ffffffffc0208bfe:	4b81                	li	s7,0
ffffffffc0208c00:	bf71                	j	ffffffffc0208b9c <stdin_io+0xe6>
ffffffffc0208c02:	870f80ef          	jal	ra,ffffffffc0200c72 <intr_disable>
ffffffffc0208c06:	4405                	li	s0,1
ffffffffc0208c08:	ee0d14e3          	bnez	s10,ffffffffc0208af0 <stdin_io+0x3a>
ffffffffc0208c0c:	860f80ef          	jal	ra,ffffffffc0200c6c <intr_enable>
ffffffffc0208c10:	4b81                	li	s7,0
ffffffffc0208c12:	b769                	j	ffffffffc0208b9c <stdin_io+0xe6>
ffffffffc0208c14:	5bf5                	li	s7,-3
ffffffffc0208c16:	b759                	j	ffffffffc0208b9c <stdin_io+0xe6>

ffffffffc0208c18 <dev_stdin_write>:
ffffffffc0208c18:	e111                	bnez	a0,ffffffffc0208c1c <dev_stdin_write+0x4>
ffffffffc0208c1a:	8082                	ret
ffffffffc0208c1c:	1101                	addi	sp,sp,-32
ffffffffc0208c1e:	e822                	sd	s0,16(sp)
ffffffffc0208c20:	ec06                	sd	ra,24(sp)
ffffffffc0208c22:	e426                	sd	s1,8(sp)
ffffffffc0208c24:	842a                	mv	s0,a0
ffffffffc0208c26:	100027f3          	csrr	a5,sstatus
ffffffffc0208c2a:	8b89                	andi	a5,a5,2
ffffffffc0208c2c:	4481                	li	s1,0
ffffffffc0208c2e:	e3c1                	bnez	a5,ffffffffc0208cae <dev_stdin_write+0x96>
ffffffffc0208c30:	0008e597          	auipc	a1,0x8e
ffffffffc0208c34:	cd858593          	addi	a1,a1,-808 # ffffffffc0296908 <p_wpos>
ffffffffc0208c38:	6198                	ld	a4,0(a1)
ffffffffc0208c3a:	6605                	lui	a2,0x1
ffffffffc0208c3c:	fff60513          	addi	a0,a2,-1 # fff <_binary_bin_swap_img_size-0x6d01>
ffffffffc0208c40:	43f75693          	srai	a3,a4,0x3f
ffffffffc0208c44:	92d1                	srli	a3,a3,0x34
ffffffffc0208c46:	00d707b3          	add	a5,a4,a3
ffffffffc0208c4a:	8fe9                	and	a5,a5,a0
ffffffffc0208c4c:	8f95                	sub	a5,a5,a3
ffffffffc0208c4e:	0008d697          	auipc	a3,0x8d
ffffffffc0208c52:	c1a68693          	addi	a3,a3,-998 # ffffffffc0295868 <stdin_buffer>
ffffffffc0208c56:	97b6                	add	a5,a5,a3
ffffffffc0208c58:	00878023          	sb	s0,0(a5)
ffffffffc0208c5c:	0008e797          	auipc	a5,0x8e
ffffffffc0208c60:	ca47b783          	ld	a5,-860(a5) # ffffffffc0296900 <p_rpos>
ffffffffc0208c64:	40f707b3          	sub	a5,a4,a5
ffffffffc0208c68:	00c7d463          	bge	a5,a2,ffffffffc0208c70 <dev_stdin_write+0x58>
ffffffffc0208c6c:	0705                	addi	a4,a4,1
ffffffffc0208c6e:	e198                	sd	a4,0(a1)
ffffffffc0208c70:	0008d517          	auipc	a0,0x8d
ffffffffc0208c74:	be850513          	addi	a0,a0,-1048 # ffffffffc0295858 <__wait_queue>
ffffffffc0208c78:	973fb0ef          	jal	ra,ffffffffc02045ea <wait_queue_empty>
ffffffffc0208c7c:	cd09                	beqz	a0,ffffffffc0208c96 <dev_stdin_write+0x7e>
ffffffffc0208c7e:	e491                	bnez	s1,ffffffffc0208c8a <dev_stdin_write+0x72>
ffffffffc0208c80:	60e2                	ld	ra,24(sp)
ffffffffc0208c82:	6442                	ld	s0,16(sp)
ffffffffc0208c84:	64a2                	ld	s1,8(sp)
ffffffffc0208c86:	6105                	addi	sp,sp,32
ffffffffc0208c88:	8082                	ret
ffffffffc0208c8a:	6442                	ld	s0,16(sp)
ffffffffc0208c8c:	60e2                	ld	ra,24(sp)
ffffffffc0208c8e:	64a2                	ld	s1,8(sp)
ffffffffc0208c90:	6105                	addi	sp,sp,32
ffffffffc0208c92:	fdbf706f          	j	ffffffffc0200c6c <intr_enable>
ffffffffc0208c96:	800005b7          	lui	a1,0x80000
ffffffffc0208c9a:	4605                	li	a2,1
ffffffffc0208c9c:	0591                	addi	a1,a1,4
ffffffffc0208c9e:	0008d517          	auipc	a0,0x8d
ffffffffc0208ca2:	bba50513          	addi	a0,a0,-1094 # ffffffffc0295858 <__wait_queue>
ffffffffc0208ca6:	9adfb0ef          	jal	ra,ffffffffc0204652 <wakeup_queue>
ffffffffc0208caa:	d8f9                	beqz	s1,ffffffffc0208c80 <dev_stdin_write+0x68>
ffffffffc0208cac:	bff9                	j	ffffffffc0208c8a <dev_stdin_write+0x72>
ffffffffc0208cae:	fc5f70ef          	jal	ra,ffffffffc0200c72 <intr_disable>
ffffffffc0208cb2:	4485                	li	s1,1
ffffffffc0208cb4:	bfb5                	j	ffffffffc0208c30 <dev_stdin_write+0x18>

ffffffffc0208cb6 <dev_init_stdin>:
ffffffffc0208cb6:	1141                	addi	sp,sp,-16
ffffffffc0208cb8:	e406                	sd	ra,8(sp)
ffffffffc0208cba:	e022                	sd	s0,0(sp)
ffffffffc0208cbc:	ac7ff0ef          	jal	ra,ffffffffc0208782 <dev_create_inode>
ffffffffc0208cc0:	c93d                	beqz	a0,ffffffffc0208d36 <dev_init_stdin+0x80>
ffffffffc0208cc2:	4d38                	lw	a4,88(a0)
ffffffffc0208cc4:	6785                	lui	a5,0x1
ffffffffc0208cc6:	23478793          	addi	a5,a5,564 # 1234 <_binary_bin_swap_img_size-0x6acc>
ffffffffc0208cca:	842a                	mv	s0,a0
ffffffffc0208ccc:	08f71e63          	bne	a4,a5,ffffffffc0208d68 <dev_init_stdin+0xb2>
ffffffffc0208cd0:	4785                	li	a5,1
ffffffffc0208cd2:	e41c                	sd	a5,8(s0)
ffffffffc0208cd4:	00000797          	auipc	a5,0x0
ffffffffc0208cd8:	dd078793          	addi	a5,a5,-560 # ffffffffc0208aa4 <stdin_open>
ffffffffc0208cdc:	e81c                	sd	a5,16(s0)
ffffffffc0208cde:	00000797          	auipc	a5,0x0
ffffffffc0208ce2:	dd078793          	addi	a5,a5,-560 # ffffffffc0208aae <stdin_close>
ffffffffc0208ce6:	ec1c                	sd	a5,24(s0)
ffffffffc0208ce8:	00000797          	auipc	a5,0x0
ffffffffc0208cec:	dce78793          	addi	a5,a5,-562 # ffffffffc0208ab6 <stdin_io>
ffffffffc0208cf0:	f01c                	sd	a5,32(s0)
ffffffffc0208cf2:	00000797          	auipc	a5,0x0
ffffffffc0208cf6:	dc078793          	addi	a5,a5,-576 # ffffffffc0208ab2 <stdin_ioctl>
ffffffffc0208cfa:	f41c                	sd	a5,40(s0)
ffffffffc0208cfc:	0008d517          	auipc	a0,0x8d
ffffffffc0208d00:	b5c50513          	addi	a0,a0,-1188 # ffffffffc0295858 <__wait_queue>
ffffffffc0208d04:	00043023          	sd	zero,0(s0)
ffffffffc0208d08:	0008e797          	auipc	a5,0x8e
ffffffffc0208d0c:	c007b023          	sd	zero,-1024(a5) # ffffffffc0296908 <p_wpos>
ffffffffc0208d10:	0008e797          	auipc	a5,0x8e
ffffffffc0208d14:	be07b823          	sd	zero,-1040(a5) # ffffffffc0296900 <p_rpos>
ffffffffc0208d18:	87ffb0ef          	jal	ra,ffffffffc0204596 <wait_queue_init>
ffffffffc0208d1c:	4601                	li	a2,0
ffffffffc0208d1e:	85a2                	mv	a1,s0
ffffffffc0208d20:	00006517          	auipc	a0,0x6
ffffffffc0208d24:	e4050513          	addi	a0,a0,-448 # ffffffffc020eb60 <dev_node_ops+0x270>
ffffffffc0208d28:	916ff0ef          	jal	ra,ffffffffc0207e3e <vfs_add_dev>
ffffffffc0208d2c:	e10d                	bnez	a0,ffffffffc0208d4e <dev_init_stdin+0x98>
ffffffffc0208d2e:	60a2                	ld	ra,8(sp)
ffffffffc0208d30:	6402                	ld	s0,0(sp)
ffffffffc0208d32:	0141                	addi	sp,sp,16
ffffffffc0208d34:	8082                	ret
ffffffffc0208d36:	00006617          	auipc	a2,0x6
ffffffffc0208d3a:	dea60613          	addi	a2,a2,-534 # ffffffffc020eb20 <dev_node_ops+0x230>
ffffffffc0208d3e:	07500593          	li	a1,117
ffffffffc0208d42:	00006517          	auipc	a0,0x6
ffffffffc0208d46:	dfe50513          	addi	a0,a0,-514 # ffffffffc020eb40 <dev_node_ops+0x250>
ffffffffc0208d4a:	f54f70ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0208d4e:	86aa                	mv	a3,a0
ffffffffc0208d50:	00006617          	auipc	a2,0x6
ffffffffc0208d54:	e1860613          	addi	a2,a2,-488 # ffffffffc020eb68 <dev_node_ops+0x278>
ffffffffc0208d58:	07b00593          	li	a1,123
ffffffffc0208d5c:	00006517          	auipc	a0,0x6
ffffffffc0208d60:	de450513          	addi	a0,a0,-540 # ffffffffc020eb40 <dev_node_ops+0x250>
ffffffffc0208d64:	f3af70ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0208d68:	00006697          	auipc	a3,0x6
ffffffffc0208d6c:	86068693          	addi	a3,a3,-1952 # ffffffffc020e5c8 <syscalls+0xb10>
ffffffffc0208d70:	00003617          	auipc	a2,0x3
ffffffffc0208d74:	c2060613          	addi	a2,a2,-992 # ffffffffc020b990 <commands+0x210>
ffffffffc0208d78:	07700593          	li	a1,119
ffffffffc0208d7c:	00006517          	auipc	a0,0x6
ffffffffc0208d80:	dc450513          	addi	a0,a0,-572 # ffffffffc020eb40 <dev_node_ops+0x250>
ffffffffc0208d84:	f1af70ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc0208d88 <stdout_open>:
ffffffffc0208d88:	4785                	li	a5,1
ffffffffc0208d8a:	4501                	li	a0,0
ffffffffc0208d8c:	00f59363          	bne	a1,a5,ffffffffc0208d92 <stdout_open+0xa>
ffffffffc0208d90:	8082                	ret
ffffffffc0208d92:	5575                	li	a0,-3
ffffffffc0208d94:	8082                	ret

ffffffffc0208d96 <stdout_close>:
ffffffffc0208d96:	4501                	li	a0,0
ffffffffc0208d98:	8082                	ret

ffffffffc0208d9a <stdout_ioctl>:
ffffffffc0208d9a:	5575                	li	a0,-3
ffffffffc0208d9c:	8082                	ret

ffffffffc0208d9e <stdout_io>:
ffffffffc0208d9e:	ca05                	beqz	a2,ffffffffc0208dce <stdout_io+0x30>
ffffffffc0208da0:	6d9c                	ld	a5,24(a1)
ffffffffc0208da2:	1101                	addi	sp,sp,-32
ffffffffc0208da4:	e822                	sd	s0,16(sp)
ffffffffc0208da6:	e426                	sd	s1,8(sp)
ffffffffc0208da8:	ec06                	sd	ra,24(sp)
ffffffffc0208daa:	6180                	ld	s0,0(a1)
ffffffffc0208dac:	84ae                	mv	s1,a1
ffffffffc0208dae:	cb91                	beqz	a5,ffffffffc0208dc2 <stdout_io+0x24>
ffffffffc0208db0:	00044503          	lbu	a0,0(s0)
ffffffffc0208db4:	0405                	addi	s0,s0,1
ffffffffc0208db6:	c2cf70ef          	jal	ra,ffffffffc02001e2 <cputchar>
ffffffffc0208dba:	6c9c                	ld	a5,24(s1)
ffffffffc0208dbc:	17fd                	addi	a5,a5,-1
ffffffffc0208dbe:	ec9c                	sd	a5,24(s1)
ffffffffc0208dc0:	fbe5                	bnez	a5,ffffffffc0208db0 <stdout_io+0x12>
ffffffffc0208dc2:	60e2                	ld	ra,24(sp)
ffffffffc0208dc4:	6442                	ld	s0,16(sp)
ffffffffc0208dc6:	64a2                	ld	s1,8(sp)
ffffffffc0208dc8:	4501                	li	a0,0
ffffffffc0208dca:	6105                	addi	sp,sp,32
ffffffffc0208dcc:	8082                	ret
ffffffffc0208dce:	5575                	li	a0,-3
ffffffffc0208dd0:	8082                	ret

ffffffffc0208dd2 <dev_init_stdout>:
ffffffffc0208dd2:	1141                	addi	sp,sp,-16
ffffffffc0208dd4:	e406                	sd	ra,8(sp)
ffffffffc0208dd6:	9adff0ef          	jal	ra,ffffffffc0208782 <dev_create_inode>
ffffffffc0208dda:	c939                	beqz	a0,ffffffffc0208e30 <dev_init_stdout+0x5e>
ffffffffc0208ddc:	4d38                	lw	a4,88(a0)
ffffffffc0208dde:	6785                	lui	a5,0x1
ffffffffc0208de0:	23478793          	addi	a5,a5,564 # 1234 <_binary_bin_swap_img_size-0x6acc>
ffffffffc0208de4:	85aa                	mv	a1,a0
ffffffffc0208de6:	06f71e63          	bne	a4,a5,ffffffffc0208e62 <dev_init_stdout+0x90>
ffffffffc0208dea:	4785                	li	a5,1
ffffffffc0208dec:	e51c                	sd	a5,8(a0)
ffffffffc0208dee:	00000797          	auipc	a5,0x0
ffffffffc0208df2:	f9a78793          	addi	a5,a5,-102 # ffffffffc0208d88 <stdout_open>
ffffffffc0208df6:	e91c                	sd	a5,16(a0)
ffffffffc0208df8:	00000797          	auipc	a5,0x0
ffffffffc0208dfc:	f9e78793          	addi	a5,a5,-98 # ffffffffc0208d96 <stdout_close>
ffffffffc0208e00:	ed1c                	sd	a5,24(a0)
ffffffffc0208e02:	00000797          	auipc	a5,0x0
ffffffffc0208e06:	f9c78793          	addi	a5,a5,-100 # ffffffffc0208d9e <stdout_io>
ffffffffc0208e0a:	f11c                	sd	a5,32(a0)
ffffffffc0208e0c:	00000797          	auipc	a5,0x0
ffffffffc0208e10:	f8e78793          	addi	a5,a5,-114 # ffffffffc0208d9a <stdout_ioctl>
ffffffffc0208e14:	00053023          	sd	zero,0(a0)
ffffffffc0208e18:	f51c                	sd	a5,40(a0)
ffffffffc0208e1a:	4601                	li	a2,0
ffffffffc0208e1c:	00006517          	auipc	a0,0x6
ffffffffc0208e20:	dac50513          	addi	a0,a0,-596 # ffffffffc020ebc8 <dev_node_ops+0x2d8>
ffffffffc0208e24:	81aff0ef          	jal	ra,ffffffffc0207e3e <vfs_add_dev>
ffffffffc0208e28:	e105                	bnez	a0,ffffffffc0208e48 <dev_init_stdout+0x76>
ffffffffc0208e2a:	60a2                	ld	ra,8(sp)
ffffffffc0208e2c:	0141                	addi	sp,sp,16
ffffffffc0208e2e:	8082                	ret
ffffffffc0208e30:	00006617          	auipc	a2,0x6
ffffffffc0208e34:	d5860613          	addi	a2,a2,-680 # ffffffffc020eb88 <dev_node_ops+0x298>
ffffffffc0208e38:	03700593          	li	a1,55
ffffffffc0208e3c:	00006517          	auipc	a0,0x6
ffffffffc0208e40:	d6c50513          	addi	a0,a0,-660 # ffffffffc020eba8 <dev_node_ops+0x2b8>
ffffffffc0208e44:	e5af70ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0208e48:	86aa                	mv	a3,a0
ffffffffc0208e4a:	00006617          	auipc	a2,0x6
ffffffffc0208e4e:	d8660613          	addi	a2,a2,-634 # ffffffffc020ebd0 <dev_node_ops+0x2e0>
ffffffffc0208e52:	03d00593          	li	a1,61
ffffffffc0208e56:	00006517          	auipc	a0,0x6
ffffffffc0208e5a:	d5250513          	addi	a0,a0,-686 # ffffffffc020eba8 <dev_node_ops+0x2b8>
ffffffffc0208e5e:	e40f70ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0208e62:	00005697          	auipc	a3,0x5
ffffffffc0208e66:	76668693          	addi	a3,a3,1894 # ffffffffc020e5c8 <syscalls+0xb10>
ffffffffc0208e6a:	00003617          	auipc	a2,0x3
ffffffffc0208e6e:	b2660613          	addi	a2,a2,-1242 # ffffffffc020b990 <commands+0x210>
ffffffffc0208e72:	03900593          	li	a1,57
ffffffffc0208e76:	00006517          	auipc	a0,0x6
ffffffffc0208e7a:	d3250513          	addi	a0,a0,-718 # ffffffffc020eba8 <dev_node_ops+0x2b8>
ffffffffc0208e7e:	e20f70ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc0208e82 <bitmap_translate.part.0>:
ffffffffc0208e82:	1141                	addi	sp,sp,-16
ffffffffc0208e84:	00006697          	auipc	a3,0x6
ffffffffc0208e88:	d6c68693          	addi	a3,a3,-660 # ffffffffc020ebf0 <dev_node_ops+0x300>
ffffffffc0208e8c:	00003617          	auipc	a2,0x3
ffffffffc0208e90:	b0460613          	addi	a2,a2,-1276 # ffffffffc020b990 <commands+0x210>
ffffffffc0208e94:	04c00593          	li	a1,76
ffffffffc0208e98:	00006517          	auipc	a0,0x6
ffffffffc0208e9c:	d7050513          	addi	a0,a0,-656 # ffffffffc020ec08 <dev_node_ops+0x318>
ffffffffc0208ea0:	e406                	sd	ra,8(sp)
ffffffffc0208ea2:	dfcf70ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc0208ea6 <bitmap_create>:
ffffffffc0208ea6:	7139                	addi	sp,sp,-64
ffffffffc0208ea8:	fc06                	sd	ra,56(sp)
ffffffffc0208eaa:	f822                	sd	s0,48(sp)
ffffffffc0208eac:	f426                	sd	s1,40(sp)
ffffffffc0208eae:	f04a                	sd	s2,32(sp)
ffffffffc0208eb0:	ec4e                	sd	s3,24(sp)
ffffffffc0208eb2:	e852                	sd	s4,16(sp)
ffffffffc0208eb4:	e456                	sd	s5,8(sp)
ffffffffc0208eb6:	c14d                	beqz	a0,ffffffffc0208f58 <bitmap_create+0xb2>
ffffffffc0208eb8:	842a                	mv	s0,a0
ffffffffc0208eba:	4541                	li	a0,16
ffffffffc0208ebc:	8d2f90ef          	jal	ra,ffffffffc0201f8e <kmalloc>
ffffffffc0208ec0:	84aa                	mv	s1,a0
ffffffffc0208ec2:	cd25                	beqz	a0,ffffffffc0208f3a <bitmap_create+0x94>
ffffffffc0208ec4:	02041a13          	slli	s4,s0,0x20
ffffffffc0208ec8:	020a5a13          	srli	s4,s4,0x20
ffffffffc0208ecc:	01fa0793          	addi	a5,s4,31
ffffffffc0208ed0:	0057d993          	srli	s3,a5,0x5
ffffffffc0208ed4:	00299a93          	slli	s5,s3,0x2
ffffffffc0208ed8:	8556                	mv	a0,s5
ffffffffc0208eda:	894e                	mv	s2,s3
ffffffffc0208edc:	8b2f90ef          	jal	ra,ffffffffc0201f8e <kmalloc>
ffffffffc0208ee0:	c53d                	beqz	a0,ffffffffc0208f4e <bitmap_create+0xa8>
ffffffffc0208ee2:	0134a223          	sw	s3,4(s1) # ffffffff80000004 <_binary_bin_sfs_img_size+0xffffffff7ff8ad04>
ffffffffc0208ee6:	c080                	sw	s0,0(s1)
ffffffffc0208ee8:	8656                	mv	a2,s5
ffffffffc0208eea:	0ff00593          	li	a1,255
ffffffffc0208eee:	5ba020ef          	jal	ra,ffffffffc020b4a8 <memset>
ffffffffc0208ef2:	e488                	sd	a0,8(s1)
ffffffffc0208ef4:	0996                	slli	s3,s3,0x5
ffffffffc0208ef6:	053a0263          	beq	s4,s3,ffffffffc0208f3a <bitmap_create+0x94>
ffffffffc0208efa:	fff9079b          	addiw	a5,s2,-1
ffffffffc0208efe:	0057969b          	slliw	a3,a5,0x5
ffffffffc0208f02:	0054561b          	srliw	a2,s0,0x5
ffffffffc0208f06:	40d4073b          	subw	a4,s0,a3
ffffffffc0208f0a:	0054541b          	srliw	s0,s0,0x5
ffffffffc0208f0e:	08f61463          	bne	a2,a5,ffffffffc0208f96 <bitmap_create+0xf0>
ffffffffc0208f12:	fff7069b          	addiw	a3,a4,-1
ffffffffc0208f16:	47f9                	li	a5,30
ffffffffc0208f18:	04d7ef63          	bltu	a5,a3,ffffffffc0208f76 <bitmap_create+0xd0>
ffffffffc0208f1c:	1402                	slli	s0,s0,0x20
ffffffffc0208f1e:	8079                	srli	s0,s0,0x1e
ffffffffc0208f20:	9522                	add	a0,a0,s0
ffffffffc0208f22:	411c                	lw	a5,0(a0)
ffffffffc0208f24:	4585                	li	a1,1
ffffffffc0208f26:	02000613          	li	a2,32
ffffffffc0208f2a:	00e596bb          	sllw	a3,a1,a4
ffffffffc0208f2e:	8fb5                	xor	a5,a5,a3
ffffffffc0208f30:	2705                	addiw	a4,a4,1
ffffffffc0208f32:	2781                	sext.w	a5,a5
ffffffffc0208f34:	fec71be3          	bne	a4,a2,ffffffffc0208f2a <bitmap_create+0x84>
ffffffffc0208f38:	c11c                	sw	a5,0(a0)
ffffffffc0208f3a:	70e2                	ld	ra,56(sp)
ffffffffc0208f3c:	7442                	ld	s0,48(sp)
ffffffffc0208f3e:	7902                	ld	s2,32(sp)
ffffffffc0208f40:	69e2                	ld	s3,24(sp)
ffffffffc0208f42:	6a42                	ld	s4,16(sp)
ffffffffc0208f44:	6aa2                	ld	s5,8(sp)
ffffffffc0208f46:	8526                	mv	a0,s1
ffffffffc0208f48:	74a2                	ld	s1,40(sp)
ffffffffc0208f4a:	6121                	addi	sp,sp,64
ffffffffc0208f4c:	8082                	ret
ffffffffc0208f4e:	8526                	mv	a0,s1
ffffffffc0208f50:	8eef90ef          	jal	ra,ffffffffc020203e <kfree>
ffffffffc0208f54:	4481                	li	s1,0
ffffffffc0208f56:	b7d5                	j	ffffffffc0208f3a <bitmap_create+0x94>
ffffffffc0208f58:	00006697          	auipc	a3,0x6
ffffffffc0208f5c:	cc868693          	addi	a3,a3,-824 # ffffffffc020ec20 <dev_node_ops+0x330>
ffffffffc0208f60:	00003617          	auipc	a2,0x3
ffffffffc0208f64:	a3060613          	addi	a2,a2,-1488 # ffffffffc020b990 <commands+0x210>
ffffffffc0208f68:	45d5                	li	a1,21
ffffffffc0208f6a:	00006517          	auipc	a0,0x6
ffffffffc0208f6e:	c9e50513          	addi	a0,a0,-866 # ffffffffc020ec08 <dev_node_ops+0x318>
ffffffffc0208f72:	d2cf70ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0208f76:	00006697          	auipc	a3,0x6
ffffffffc0208f7a:	cea68693          	addi	a3,a3,-790 # ffffffffc020ec60 <dev_node_ops+0x370>
ffffffffc0208f7e:	00003617          	auipc	a2,0x3
ffffffffc0208f82:	a1260613          	addi	a2,a2,-1518 # ffffffffc020b990 <commands+0x210>
ffffffffc0208f86:	02b00593          	li	a1,43
ffffffffc0208f8a:	00006517          	auipc	a0,0x6
ffffffffc0208f8e:	c7e50513          	addi	a0,a0,-898 # ffffffffc020ec08 <dev_node_ops+0x318>
ffffffffc0208f92:	d0cf70ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0208f96:	00006697          	auipc	a3,0x6
ffffffffc0208f9a:	cb268693          	addi	a3,a3,-846 # ffffffffc020ec48 <dev_node_ops+0x358>
ffffffffc0208f9e:	00003617          	auipc	a2,0x3
ffffffffc0208fa2:	9f260613          	addi	a2,a2,-1550 # ffffffffc020b990 <commands+0x210>
ffffffffc0208fa6:	02a00593          	li	a1,42
ffffffffc0208faa:	00006517          	auipc	a0,0x6
ffffffffc0208fae:	c5e50513          	addi	a0,a0,-930 # ffffffffc020ec08 <dev_node_ops+0x318>
ffffffffc0208fb2:	cecf70ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc0208fb6 <bitmap_alloc>:
ffffffffc0208fb6:	4150                	lw	a2,4(a0)
ffffffffc0208fb8:	651c                	ld	a5,8(a0)
ffffffffc0208fba:	c231                	beqz	a2,ffffffffc0208ffe <bitmap_alloc+0x48>
ffffffffc0208fbc:	4701                	li	a4,0
ffffffffc0208fbe:	a029                	j	ffffffffc0208fc8 <bitmap_alloc+0x12>
ffffffffc0208fc0:	2705                	addiw	a4,a4,1
ffffffffc0208fc2:	0791                	addi	a5,a5,4
ffffffffc0208fc4:	02e60d63          	beq	a2,a4,ffffffffc0208ffe <bitmap_alloc+0x48>
ffffffffc0208fc8:	4394                	lw	a3,0(a5)
ffffffffc0208fca:	dafd                	beqz	a3,ffffffffc0208fc0 <bitmap_alloc+0xa>
ffffffffc0208fcc:	4501                	li	a0,0
ffffffffc0208fce:	4885                	li	a7,1
ffffffffc0208fd0:	8e36                	mv	t3,a3
ffffffffc0208fd2:	02000313          	li	t1,32
ffffffffc0208fd6:	a021                	j	ffffffffc0208fde <bitmap_alloc+0x28>
ffffffffc0208fd8:	2505                	addiw	a0,a0,1
ffffffffc0208fda:	02650463          	beq	a0,t1,ffffffffc0209002 <bitmap_alloc+0x4c>
ffffffffc0208fde:	00a8983b          	sllw	a6,a7,a0
ffffffffc0208fe2:	0106f633          	and	a2,a3,a6
ffffffffc0208fe6:	2601                	sext.w	a2,a2
ffffffffc0208fe8:	da65                	beqz	a2,ffffffffc0208fd8 <bitmap_alloc+0x22>
ffffffffc0208fea:	010e4833          	xor	a6,t3,a6
ffffffffc0208fee:	0057171b          	slliw	a4,a4,0x5
ffffffffc0208ff2:	9f29                	addw	a4,a4,a0
ffffffffc0208ff4:	0107a023          	sw	a6,0(a5)
ffffffffc0208ff8:	c198                	sw	a4,0(a1)
ffffffffc0208ffa:	4501                	li	a0,0
ffffffffc0208ffc:	8082                	ret
ffffffffc0208ffe:	5571                	li	a0,-4
ffffffffc0209000:	8082                	ret
ffffffffc0209002:	1141                	addi	sp,sp,-16
ffffffffc0209004:	00004697          	auipc	a3,0x4
ffffffffc0209008:	a0c68693          	addi	a3,a3,-1524 # ffffffffc020ca10 <default_pmm_manager+0x598>
ffffffffc020900c:	00003617          	auipc	a2,0x3
ffffffffc0209010:	98460613          	addi	a2,a2,-1660 # ffffffffc020b990 <commands+0x210>
ffffffffc0209014:	04300593          	li	a1,67
ffffffffc0209018:	00006517          	auipc	a0,0x6
ffffffffc020901c:	bf050513          	addi	a0,a0,-1040 # ffffffffc020ec08 <dev_node_ops+0x318>
ffffffffc0209020:	e406                	sd	ra,8(sp)
ffffffffc0209022:	c7cf70ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc0209026 <bitmap_test>:
ffffffffc0209026:	411c                	lw	a5,0(a0)
ffffffffc0209028:	00f5ff63          	bgeu	a1,a5,ffffffffc0209046 <bitmap_test+0x20>
ffffffffc020902c:	651c                	ld	a5,8(a0)
ffffffffc020902e:	0055d71b          	srliw	a4,a1,0x5
ffffffffc0209032:	070a                	slli	a4,a4,0x2
ffffffffc0209034:	97ba                	add	a5,a5,a4
ffffffffc0209036:	4388                	lw	a0,0(a5)
ffffffffc0209038:	4785                	li	a5,1
ffffffffc020903a:	00b795bb          	sllw	a1,a5,a1
ffffffffc020903e:	8d6d                	and	a0,a0,a1
ffffffffc0209040:	1502                	slli	a0,a0,0x20
ffffffffc0209042:	9101                	srli	a0,a0,0x20
ffffffffc0209044:	8082                	ret
ffffffffc0209046:	1141                	addi	sp,sp,-16
ffffffffc0209048:	e406                	sd	ra,8(sp)
ffffffffc020904a:	e39ff0ef          	jal	ra,ffffffffc0208e82 <bitmap_translate.part.0>

ffffffffc020904e <bitmap_free>:
ffffffffc020904e:	411c                	lw	a5,0(a0)
ffffffffc0209050:	1141                	addi	sp,sp,-16
ffffffffc0209052:	e406                	sd	ra,8(sp)
ffffffffc0209054:	02f5f463          	bgeu	a1,a5,ffffffffc020907c <bitmap_free+0x2e>
ffffffffc0209058:	651c                	ld	a5,8(a0)
ffffffffc020905a:	0055d71b          	srliw	a4,a1,0x5
ffffffffc020905e:	070a                	slli	a4,a4,0x2
ffffffffc0209060:	97ba                	add	a5,a5,a4
ffffffffc0209062:	4398                	lw	a4,0(a5)
ffffffffc0209064:	4685                	li	a3,1
ffffffffc0209066:	00b695bb          	sllw	a1,a3,a1
ffffffffc020906a:	00b776b3          	and	a3,a4,a1
ffffffffc020906e:	2681                	sext.w	a3,a3
ffffffffc0209070:	ea81                	bnez	a3,ffffffffc0209080 <bitmap_free+0x32>
ffffffffc0209072:	60a2                	ld	ra,8(sp)
ffffffffc0209074:	8f4d                	or	a4,a4,a1
ffffffffc0209076:	c398                	sw	a4,0(a5)
ffffffffc0209078:	0141                	addi	sp,sp,16
ffffffffc020907a:	8082                	ret
ffffffffc020907c:	e07ff0ef          	jal	ra,ffffffffc0208e82 <bitmap_translate.part.0>
ffffffffc0209080:	00006697          	auipc	a3,0x6
ffffffffc0209084:	c0868693          	addi	a3,a3,-1016 # ffffffffc020ec88 <dev_node_ops+0x398>
ffffffffc0209088:	00003617          	auipc	a2,0x3
ffffffffc020908c:	90860613          	addi	a2,a2,-1784 # ffffffffc020b990 <commands+0x210>
ffffffffc0209090:	05f00593          	li	a1,95
ffffffffc0209094:	00006517          	auipc	a0,0x6
ffffffffc0209098:	b7450513          	addi	a0,a0,-1164 # ffffffffc020ec08 <dev_node_ops+0x318>
ffffffffc020909c:	c02f70ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc02090a0 <bitmap_destroy>:
ffffffffc02090a0:	1141                	addi	sp,sp,-16
ffffffffc02090a2:	e022                	sd	s0,0(sp)
ffffffffc02090a4:	842a                	mv	s0,a0
ffffffffc02090a6:	6508                	ld	a0,8(a0)
ffffffffc02090a8:	e406                	sd	ra,8(sp)
ffffffffc02090aa:	f95f80ef          	jal	ra,ffffffffc020203e <kfree>
ffffffffc02090ae:	8522                	mv	a0,s0
ffffffffc02090b0:	6402                	ld	s0,0(sp)
ffffffffc02090b2:	60a2                	ld	ra,8(sp)
ffffffffc02090b4:	0141                	addi	sp,sp,16
ffffffffc02090b6:	f89f806f          	j	ffffffffc020203e <kfree>

ffffffffc02090ba <bitmap_getdata>:
ffffffffc02090ba:	c589                	beqz	a1,ffffffffc02090c4 <bitmap_getdata+0xa>
ffffffffc02090bc:	00456783          	lwu	a5,4(a0)
ffffffffc02090c0:	078a                	slli	a5,a5,0x2
ffffffffc02090c2:	e19c                	sd	a5,0(a1)
ffffffffc02090c4:	6508                	ld	a0,8(a0)
ffffffffc02090c6:	8082                	ret

ffffffffc02090c8 <sfs_init>:
ffffffffc02090c8:	1141                	addi	sp,sp,-16
ffffffffc02090ca:	00006517          	auipc	a0,0x6
ffffffffc02090ce:	a2e50513          	addi	a0,a0,-1490 # ffffffffc020eaf8 <dev_node_ops+0x208>
ffffffffc02090d2:	e406                	sd	ra,8(sp)
ffffffffc02090d4:	554000ef          	jal	ra,ffffffffc0209628 <sfs_mount>
ffffffffc02090d8:	e501                	bnez	a0,ffffffffc02090e0 <sfs_init+0x18>
ffffffffc02090da:	60a2                	ld	ra,8(sp)
ffffffffc02090dc:	0141                	addi	sp,sp,16
ffffffffc02090de:	8082                	ret
ffffffffc02090e0:	86aa                	mv	a3,a0
ffffffffc02090e2:	00006617          	auipc	a2,0x6
ffffffffc02090e6:	bb660613          	addi	a2,a2,-1098 # ffffffffc020ec98 <dev_node_ops+0x3a8>
ffffffffc02090ea:	45c1                	li	a1,16
ffffffffc02090ec:	00006517          	auipc	a0,0x6
ffffffffc02090f0:	bcc50513          	addi	a0,a0,-1076 # ffffffffc020ecb8 <dev_node_ops+0x3c8>
ffffffffc02090f4:	baaf70ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc02090f8 <sfs_unmount>:
ffffffffc02090f8:	1141                	addi	sp,sp,-16
ffffffffc02090fa:	e406                	sd	ra,8(sp)
ffffffffc02090fc:	e022                	sd	s0,0(sp)
ffffffffc02090fe:	cd1d                	beqz	a0,ffffffffc020913c <sfs_unmount+0x44>
ffffffffc0209100:	0b052783          	lw	a5,176(a0)
ffffffffc0209104:	842a                	mv	s0,a0
ffffffffc0209106:	eb9d                	bnez	a5,ffffffffc020913c <sfs_unmount+0x44>
ffffffffc0209108:	7158                	ld	a4,160(a0)
ffffffffc020910a:	09850793          	addi	a5,a0,152
ffffffffc020910e:	02f71563          	bne	a4,a5,ffffffffc0209138 <sfs_unmount+0x40>
ffffffffc0209112:	613c                	ld	a5,64(a0)
ffffffffc0209114:	e7a1                	bnez	a5,ffffffffc020915c <sfs_unmount+0x64>
ffffffffc0209116:	7d08                	ld	a0,56(a0)
ffffffffc0209118:	f89ff0ef          	jal	ra,ffffffffc02090a0 <bitmap_destroy>
ffffffffc020911c:	6428                	ld	a0,72(s0)
ffffffffc020911e:	f21f80ef          	jal	ra,ffffffffc020203e <kfree>
ffffffffc0209122:	7448                	ld	a0,168(s0)
ffffffffc0209124:	f1bf80ef          	jal	ra,ffffffffc020203e <kfree>
ffffffffc0209128:	8522                	mv	a0,s0
ffffffffc020912a:	f15f80ef          	jal	ra,ffffffffc020203e <kfree>
ffffffffc020912e:	4501                	li	a0,0
ffffffffc0209130:	60a2                	ld	ra,8(sp)
ffffffffc0209132:	6402                	ld	s0,0(sp)
ffffffffc0209134:	0141                	addi	sp,sp,16
ffffffffc0209136:	8082                	ret
ffffffffc0209138:	5545                	li	a0,-15
ffffffffc020913a:	bfdd                	j	ffffffffc0209130 <sfs_unmount+0x38>
ffffffffc020913c:	00006697          	auipc	a3,0x6
ffffffffc0209140:	b9468693          	addi	a3,a3,-1132 # ffffffffc020ecd0 <dev_node_ops+0x3e0>
ffffffffc0209144:	00003617          	auipc	a2,0x3
ffffffffc0209148:	84c60613          	addi	a2,a2,-1972 # ffffffffc020b990 <commands+0x210>
ffffffffc020914c:	04200593          	li	a1,66
ffffffffc0209150:	00006517          	auipc	a0,0x6
ffffffffc0209154:	bb050513          	addi	a0,a0,-1104 # ffffffffc020ed00 <dev_node_ops+0x410>
ffffffffc0209158:	b46f70ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc020915c:	00006697          	auipc	a3,0x6
ffffffffc0209160:	bbc68693          	addi	a3,a3,-1092 # ffffffffc020ed18 <dev_node_ops+0x428>
ffffffffc0209164:	00003617          	auipc	a2,0x3
ffffffffc0209168:	82c60613          	addi	a2,a2,-2004 # ffffffffc020b990 <commands+0x210>
ffffffffc020916c:	04600593          	li	a1,70
ffffffffc0209170:	00006517          	auipc	a0,0x6
ffffffffc0209174:	b9050513          	addi	a0,a0,-1136 # ffffffffc020ed00 <dev_node_ops+0x410>
ffffffffc0209178:	b26f70ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc020917c <sfs_cleanup>:
ffffffffc020917c:	1101                	addi	sp,sp,-32
ffffffffc020917e:	ec06                	sd	ra,24(sp)
ffffffffc0209180:	e822                	sd	s0,16(sp)
ffffffffc0209182:	e426                	sd	s1,8(sp)
ffffffffc0209184:	e04a                	sd	s2,0(sp)
ffffffffc0209186:	c525                	beqz	a0,ffffffffc02091ee <sfs_cleanup+0x72>
ffffffffc0209188:	0b052783          	lw	a5,176(a0)
ffffffffc020918c:	84aa                	mv	s1,a0
ffffffffc020918e:	e3a5                	bnez	a5,ffffffffc02091ee <sfs_cleanup+0x72>
ffffffffc0209190:	4158                	lw	a4,4(a0)
ffffffffc0209192:	4514                	lw	a3,8(a0)
ffffffffc0209194:	00c50913          	addi	s2,a0,12
ffffffffc0209198:	85ca                	mv	a1,s2
ffffffffc020919a:	40d7063b          	subw	a2,a4,a3
ffffffffc020919e:	00006517          	auipc	a0,0x6
ffffffffc02091a2:	b9250513          	addi	a0,a0,-1134 # ffffffffc020ed30 <dev_node_ops+0x440>
ffffffffc02091a6:	800f70ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc02091aa:	02000413          	li	s0,32
ffffffffc02091ae:	a019                	j	ffffffffc02091b4 <sfs_cleanup+0x38>
ffffffffc02091b0:	347d                	addiw	s0,s0,-1
ffffffffc02091b2:	c819                	beqz	s0,ffffffffc02091c8 <sfs_cleanup+0x4c>
ffffffffc02091b4:	7cdc                	ld	a5,184(s1)
ffffffffc02091b6:	8526                	mv	a0,s1
ffffffffc02091b8:	9782                	jalr	a5
ffffffffc02091ba:	f97d                	bnez	a0,ffffffffc02091b0 <sfs_cleanup+0x34>
ffffffffc02091bc:	60e2                	ld	ra,24(sp)
ffffffffc02091be:	6442                	ld	s0,16(sp)
ffffffffc02091c0:	64a2                	ld	s1,8(sp)
ffffffffc02091c2:	6902                	ld	s2,0(sp)
ffffffffc02091c4:	6105                	addi	sp,sp,32
ffffffffc02091c6:	8082                	ret
ffffffffc02091c8:	6442                	ld	s0,16(sp)
ffffffffc02091ca:	60e2                	ld	ra,24(sp)
ffffffffc02091cc:	64a2                	ld	s1,8(sp)
ffffffffc02091ce:	86ca                	mv	a3,s2
ffffffffc02091d0:	6902                	ld	s2,0(sp)
ffffffffc02091d2:	872a                	mv	a4,a0
ffffffffc02091d4:	00006617          	auipc	a2,0x6
ffffffffc02091d8:	b7c60613          	addi	a2,a2,-1156 # ffffffffc020ed50 <dev_node_ops+0x460>
ffffffffc02091dc:	06100593          	li	a1,97
ffffffffc02091e0:	00006517          	auipc	a0,0x6
ffffffffc02091e4:	b2050513          	addi	a0,a0,-1248 # ffffffffc020ed00 <dev_node_ops+0x410>
ffffffffc02091e8:	6105                	addi	sp,sp,32
ffffffffc02091ea:	b1cf706f          	j	ffffffffc0200506 <__warn>
ffffffffc02091ee:	00006697          	auipc	a3,0x6
ffffffffc02091f2:	ae268693          	addi	a3,a3,-1310 # ffffffffc020ecd0 <dev_node_ops+0x3e0>
ffffffffc02091f6:	00002617          	auipc	a2,0x2
ffffffffc02091fa:	79a60613          	addi	a2,a2,1946 # ffffffffc020b990 <commands+0x210>
ffffffffc02091fe:	05600593          	li	a1,86
ffffffffc0209202:	00006517          	auipc	a0,0x6
ffffffffc0209206:	afe50513          	addi	a0,a0,-1282 # ffffffffc020ed00 <dev_node_ops+0x410>
ffffffffc020920a:	a94f70ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc020920e <sfs_sync>:
ffffffffc020920e:	7179                	addi	sp,sp,-48
ffffffffc0209210:	f406                	sd	ra,40(sp)
ffffffffc0209212:	f022                	sd	s0,32(sp)
ffffffffc0209214:	ec26                	sd	s1,24(sp)
ffffffffc0209216:	e84a                	sd	s2,16(sp)
ffffffffc0209218:	e44e                	sd	s3,8(sp)
ffffffffc020921a:	e052                	sd	s4,0(sp)
ffffffffc020921c:	cd4d                	beqz	a0,ffffffffc02092d6 <sfs_sync+0xc8>
ffffffffc020921e:	0b052783          	lw	a5,176(a0)
ffffffffc0209222:	8a2a                	mv	s4,a0
ffffffffc0209224:	ebcd                	bnez	a5,ffffffffc02092d6 <sfs_sync+0xc8>
ffffffffc0209226:	52f010ef          	jal	ra,ffffffffc020af54 <lock_sfs_fs>
ffffffffc020922a:	0a0a3403          	ld	s0,160(s4)
ffffffffc020922e:	098a0913          	addi	s2,s4,152
ffffffffc0209232:	02890763          	beq	s2,s0,ffffffffc0209260 <sfs_sync+0x52>
ffffffffc0209236:	00004997          	auipc	s3,0x4
ffffffffc020923a:	0e298993          	addi	s3,s3,226 # ffffffffc020d318 <default_pmm_manager+0xea0>
ffffffffc020923e:	7c1c                	ld	a5,56(s0)
ffffffffc0209240:	fc840493          	addi	s1,s0,-56
ffffffffc0209244:	cbb5                	beqz	a5,ffffffffc02092b8 <sfs_sync+0xaa>
ffffffffc0209246:	7b9c                	ld	a5,48(a5)
ffffffffc0209248:	cba5                	beqz	a5,ffffffffc02092b8 <sfs_sync+0xaa>
ffffffffc020924a:	85ce                	mv	a1,s3
ffffffffc020924c:	8526                	mv	a0,s1
ffffffffc020924e:	e28fe0ef          	jal	ra,ffffffffc0207876 <inode_check>
ffffffffc0209252:	7c1c                	ld	a5,56(s0)
ffffffffc0209254:	8526                	mv	a0,s1
ffffffffc0209256:	7b9c                	ld	a5,48(a5)
ffffffffc0209258:	9782                	jalr	a5
ffffffffc020925a:	6400                	ld	s0,8(s0)
ffffffffc020925c:	fe8911e3          	bne	s2,s0,ffffffffc020923e <sfs_sync+0x30>
ffffffffc0209260:	8552                	mv	a0,s4
ffffffffc0209262:	503010ef          	jal	ra,ffffffffc020af64 <unlock_sfs_fs>
ffffffffc0209266:	040a3783          	ld	a5,64(s4)
ffffffffc020926a:	4501                	li	a0,0
ffffffffc020926c:	eb89                	bnez	a5,ffffffffc020927e <sfs_sync+0x70>
ffffffffc020926e:	70a2                	ld	ra,40(sp)
ffffffffc0209270:	7402                	ld	s0,32(sp)
ffffffffc0209272:	64e2                	ld	s1,24(sp)
ffffffffc0209274:	6942                	ld	s2,16(sp)
ffffffffc0209276:	69a2                	ld	s3,8(sp)
ffffffffc0209278:	6a02                	ld	s4,0(sp)
ffffffffc020927a:	6145                	addi	sp,sp,48
ffffffffc020927c:	8082                	ret
ffffffffc020927e:	040a3023          	sd	zero,64(s4)
ffffffffc0209282:	8552                	mv	a0,s4
ffffffffc0209284:	3b5010ef          	jal	ra,ffffffffc020ae38 <sfs_sync_super>
ffffffffc0209288:	cd01                	beqz	a0,ffffffffc02092a0 <sfs_sync+0x92>
ffffffffc020928a:	70a2                	ld	ra,40(sp)
ffffffffc020928c:	7402                	ld	s0,32(sp)
ffffffffc020928e:	4785                	li	a5,1
ffffffffc0209290:	04fa3023          	sd	a5,64(s4)
ffffffffc0209294:	64e2                	ld	s1,24(sp)
ffffffffc0209296:	6942                	ld	s2,16(sp)
ffffffffc0209298:	69a2                	ld	s3,8(sp)
ffffffffc020929a:	6a02                	ld	s4,0(sp)
ffffffffc020929c:	6145                	addi	sp,sp,48
ffffffffc020929e:	8082                	ret
ffffffffc02092a0:	8552                	mv	a0,s4
ffffffffc02092a2:	3dd010ef          	jal	ra,ffffffffc020ae7e <sfs_sync_freemap>
ffffffffc02092a6:	f175                	bnez	a0,ffffffffc020928a <sfs_sync+0x7c>
ffffffffc02092a8:	70a2                	ld	ra,40(sp)
ffffffffc02092aa:	7402                	ld	s0,32(sp)
ffffffffc02092ac:	64e2                	ld	s1,24(sp)
ffffffffc02092ae:	6942                	ld	s2,16(sp)
ffffffffc02092b0:	69a2                	ld	s3,8(sp)
ffffffffc02092b2:	6a02                	ld	s4,0(sp)
ffffffffc02092b4:	6145                	addi	sp,sp,48
ffffffffc02092b6:	8082                	ret
ffffffffc02092b8:	00004697          	auipc	a3,0x4
ffffffffc02092bc:	01068693          	addi	a3,a3,16 # ffffffffc020d2c8 <default_pmm_manager+0xe50>
ffffffffc02092c0:	00002617          	auipc	a2,0x2
ffffffffc02092c4:	6d060613          	addi	a2,a2,1744 # ffffffffc020b990 <commands+0x210>
ffffffffc02092c8:	45ed                	li	a1,27
ffffffffc02092ca:	00006517          	auipc	a0,0x6
ffffffffc02092ce:	a3650513          	addi	a0,a0,-1482 # ffffffffc020ed00 <dev_node_ops+0x410>
ffffffffc02092d2:	9ccf70ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc02092d6:	00006697          	auipc	a3,0x6
ffffffffc02092da:	9fa68693          	addi	a3,a3,-1542 # ffffffffc020ecd0 <dev_node_ops+0x3e0>
ffffffffc02092de:	00002617          	auipc	a2,0x2
ffffffffc02092e2:	6b260613          	addi	a2,a2,1714 # ffffffffc020b990 <commands+0x210>
ffffffffc02092e6:	45d5                	li	a1,21
ffffffffc02092e8:	00006517          	auipc	a0,0x6
ffffffffc02092ec:	a1850513          	addi	a0,a0,-1512 # ffffffffc020ed00 <dev_node_ops+0x410>
ffffffffc02092f0:	9aef70ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc02092f4 <sfs_get_root>:
ffffffffc02092f4:	1101                	addi	sp,sp,-32
ffffffffc02092f6:	ec06                	sd	ra,24(sp)
ffffffffc02092f8:	cd09                	beqz	a0,ffffffffc0209312 <sfs_get_root+0x1e>
ffffffffc02092fa:	0b052783          	lw	a5,176(a0)
ffffffffc02092fe:	eb91                	bnez	a5,ffffffffc0209312 <sfs_get_root+0x1e>
ffffffffc0209300:	4605                	li	a2,1
ffffffffc0209302:	002c                	addi	a1,sp,8
ffffffffc0209304:	366010ef          	jal	ra,ffffffffc020a66a <sfs_load_inode>
ffffffffc0209308:	e50d                	bnez	a0,ffffffffc0209332 <sfs_get_root+0x3e>
ffffffffc020930a:	60e2                	ld	ra,24(sp)
ffffffffc020930c:	6522                	ld	a0,8(sp)
ffffffffc020930e:	6105                	addi	sp,sp,32
ffffffffc0209310:	8082                	ret
ffffffffc0209312:	00006697          	auipc	a3,0x6
ffffffffc0209316:	9be68693          	addi	a3,a3,-1602 # ffffffffc020ecd0 <dev_node_ops+0x3e0>
ffffffffc020931a:	00002617          	auipc	a2,0x2
ffffffffc020931e:	67660613          	addi	a2,a2,1654 # ffffffffc020b990 <commands+0x210>
ffffffffc0209322:	03600593          	li	a1,54
ffffffffc0209326:	00006517          	auipc	a0,0x6
ffffffffc020932a:	9da50513          	addi	a0,a0,-1574 # ffffffffc020ed00 <dev_node_ops+0x410>
ffffffffc020932e:	970f70ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0209332:	86aa                	mv	a3,a0
ffffffffc0209334:	00006617          	auipc	a2,0x6
ffffffffc0209338:	a3c60613          	addi	a2,a2,-1476 # ffffffffc020ed70 <dev_node_ops+0x480>
ffffffffc020933c:	03700593          	li	a1,55
ffffffffc0209340:	00006517          	auipc	a0,0x6
ffffffffc0209344:	9c050513          	addi	a0,a0,-1600 # ffffffffc020ed00 <dev_node_ops+0x410>
ffffffffc0209348:	956f70ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc020934c <sfs_do_mount>:
ffffffffc020934c:	6518                	ld	a4,8(a0)
ffffffffc020934e:	7171                	addi	sp,sp,-176
ffffffffc0209350:	f506                	sd	ra,168(sp)
ffffffffc0209352:	f122                	sd	s0,160(sp)
ffffffffc0209354:	ed26                	sd	s1,152(sp)
ffffffffc0209356:	e94a                	sd	s2,144(sp)
ffffffffc0209358:	e54e                	sd	s3,136(sp)
ffffffffc020935a:	e152                	sd	s4,128(sp)
ffffffffc020935c:	fcd6                	sd	s5,120(sp)
ffffffffc020935e:	f8da                	sd	s6,112(sp)
ffffffffc0209360:	f4de                	sd	s7,104(sp)
ffffffffc0209362:	f0e2                	sd	s8,96(sp)
ffffffffc0209364:	ece6                	sd	s9,88(sp)
ffffffffc0209366:	e8ea                	sd	s10,80(sp)
ffffffffc0209368:	e4ee                	sd	s11,72(sp)
ffffffffc020936a:	6785                	lui	a5,0x1
ffffffffc020936c:	24f71663          	bne	a4,a5,ffffffffc02095b8 <sfs_do_mount+0x26c>
ffffffffc0209370:	892a                	mv	s2,a0
ffffffffc0209372:	4501                	li	a0,0
ffffffffc0209374:	8aae                	mv	s5,a1
ffffffffc0209376:	f00fe0ef          	jal	ra,ffffffffc0207a76 <__alloc_fs>
ffffffffc020937a:	842a                	mv	s0,a0
ffffffffc020937c:	24050463          	beqz	a0,ffffffffc02095c4 <sfs_do_mount+0x278>
ffffffffc0209380:	0b052b03          	lw	s6,176(a0)
ffffffffc0209384:	260b1263          	bnez	s6,ffffffffc02095e8 <sfs_do_mount+0x29c>
ffffffffc0209388:	03253823          	sd	s2,48(a0)
ffffffffc020938c:	6505                	lui	a0,0x1
ffffffffc020938e:	c01f80ef          	jal	ra,ffffffffc0201f8e <kmalloc>
ffffffffc0209392:	e428                	sd	a0,72(s0)
ffffffffc0209394:	84aa                	mv	s1,a0
ffffffffc0209396:	16050363          	beqz	a0,ffffffffc02094fc <sfs_do_mount+0x1b0>
ffffffffc020939a:	85aa                	mv	a1,a0
ffffffffc020939c:	4681                	li	a3,0
ffffffffc020939e:	6605                	lui	a2,0x1
ffffffffc02093a0:	1008                	addi	a0,sp,32
ffffffffc02093a2:	840fc0ef          	jal	ra,ffffffffc02053e2 <iobuf_init>
ffffffffc02093a6:	02093783          	ld	a5,32(s2)
ffffffffc02093aa:	85aa                	mv	a1,a0
ffffffffc02093ac:	4601                	li	a2,0
ffffffffc02093ae:	854a                	mv	a0,s2
ffffffffc02093b0:	9782                	jalr	a5
ffffffffc02093b2:	8a2a                	mv	s4,a0
ffffffffc02093b4:	10051e63          	bnez	a0,ffffffffc02094d0 <sfs_do_mount+0x184>
ffffffffc02093b8:	408c                	lw	a1,0(s1)
ffffffffc02093ba:	2f8dc637          	lui	a2,0x2f8dc
ffffffffc02093be:	e2a60613          	addi	a2,a2,-470 # 2f8dbe2a <_binary_bin_sfs_img_size+0x2f866b2a>
ffffffffc02093c2:	14c59863          	bne	a1,a2,ffffffffc0209512 <sfs_do_mount+0x1c6>
ffffffffc02093c6:	40dc                	lw	a5,4(s1)
ffffffffc02093c8:	00093603          	ld	a2,0(s2)
ffffffffc02093cc:	02079713          	slli	a4,a5,0x20
ffffffffc02093d0:	9301                	srli	a4,a4,0x20
ffffffffc02093d2:	12e66763          	bltu	a2,a4,ffffffffc0209500 <sfs_do_mount+0x1b4>
ffffffffc02093d6:	020485a3          	sb	zero,43(s1)
ffffffffc02093da:	0084af03          	lw	t5,8(s1)
ffffffffc02093de:	00c4ae83          	lw	t4,12(s1)
ffffffffc02093e2:	0104ae03          	lw	t3,16(s1)
ffffffffc02093e6:	0144a303          	lw	t1,20(s1)
ffffffffc02093ea:	0184a883          	lw	a7,24(s1)
ffffffffc02093ee:	01c4a803          	lw	a6,28(s1)
ffffffffc02093f2:	5090                	lw	a2,32(s1)
ffffffffc02093f4:	50d4                	lw	a3,36(s1)
ffffffffc02093f6:	5498                	lw	a4,40(s1)
ffffffffc02093f8:	6511                	lui	a0,0x4
ffffffffc02093fa:	c00c                	sw	a1,0(s0)
ffffffffc02093fc:	c05c                	sw	a5,4(s0)
ffffffffc02093fe:	01e42423          	sw	t5,8(s0)
ffffffffc0209402:	01d42623          	sw	t4,12(s0)
ffffffffc0209406:	01c42823          	sw	t3,16(s0)
ffffffffc020940a:	00642a23          	sw	t1,20(s0)
ffffffffc020940e:	01142c23          	sw	a7,24(s0)
ffffffffc0209412:	01042e23          	sw	a6,28(s0)
ffffffffc0209416:	d010                	sw	a2,32(s0)
ffffffffc0209418:	d054                	sw	a3,36(s0)
ffffffffc020941a:	d418                	sw	a4,40(s0)
ffffffffc020941c:	b73f80ef          	jal	ra,ffffffffc0201f8e <kmalloc>
ffffffffc0209420:	f448                	sd	a0,168(s0)
ffffffffc0209422:	8c2a                	mv	s8,a0
ffffffffc0209424:	18050c63          	beqz	a0,ffffffffc02095bc <sfs_do_mount+0x270>
ffffffffc0209428:	6711                	lui	a4,0x4
ffffffffc020942a:	87aa                	mv	a5,a0
ffffffffc020942c:	972a                	add	a4,a4,a0
ffffffffc020942e:	e79c                	sd	a5,8(a5)
ffffffffc0209430:	e39c                	sd	a5,0(a5)
ffffffffc0209432:	07c1                	addi	a5,a5,16
ffffffffc0209434:	fee79de3          	bne	a5,a4,ffffffffc020942e <sfs_do_mount+0xe2>
ffffffffc0209438:	0044eb83          	lwu	s7,4(s1)
ffffffffc020943c:	67a1                	lui	a5,0x8
ffffffffc020943e:	fff78993          	addi	s3,a5,-1 # 7fff <_binary_bin_swap_img_size+0x2ff>
ffffffffc0209442:	9bce                	add	s7,s7,s3
ffffffffc0209444:	77e1                	lui	a5,0xffff8
ffffffffc0209446:	00fbfbb3          	and	s7,s7,a5
ffffffffc020944a:	2b81                	sext.w	s7,s7
ffffffffc020944c:	855e                	mv	a0,s7
ffffffffc020944e:	a59ff0ef          	jal	ra,ffffffffc0208ea6 <bitmap_create>
ffffffffc0209452:	fc08                	sd	a0,56(s0)
ffffffffc0209454:	8d2a                	mv	s10,a0
ffffffffc0209456:	14050f63          	beqz	a0,ffffffffc02095b4 <sfs_do_mount+0x268>
ffffffffc020945a:	0044e783          	lwu	a5,4(s1)
ffffffffc020945e:	082c                	addi	a1,sp,24
ffffffffc0209460:	97ce                	add	a5,a5,s3
ffffffffc0209462:	00f7d713          	srli	a4,a5,0xf
ffffffffc0209466:	e43a                	sd	a4,8(sp)
ffffffffc0209468:	40f7d993          	srai	s3,a5,0xf
ffffffffc020946c:	c4fff0ef          	jal	ra,ffffffffc02090ba <bitmap_getdata>
ffffffffc0209470:	14050c63          	beqz	a0,ffffffffc02095c8 <sfs_do_mount+0x27c>
ffffffffc0209474:	00c9979b          	slliw	a5,s3,0xc
ffffffffc0209478:	66e2                	ld	a3,24(sp)
ffffffffc020947a:	1782                	slli	a5,a5,0x20
ffffffffc020947c:	9381                	srli	a5,a5,0x20
ffffffffc020947e:	14d79563          	bne	a5,a3,ffffffffc02095c8 <sfs_do_mount+0x27c>
ffffffffc0209482:	6722                	ld	a4,8(sp)
ffffffffc0209484:	6d89                	lui	s11,0x2
ffffffffc0209486:	89aa                	mv	s3,a0
ffffffffc0209488:	00c71c93          	slli	s9,a4,0xc
ffffffffc020948c:	9caa                	add	s9,s9,a0
ffffffffc020948e:	40ad8dbb          	subw	s11,s11,a0
ffffffffc0209492:	e711                	bnez	a4,ffffffffc020949e <sfs_do_mount+0x152>
ffffffffc0209494:	a079                	j	ffffffffc0209522 <sfs_do_mount+0x1d6>
ffffffffc0209496:	6785                	lui	a5,0x1
ffffffffc0209498:	99be                	add	s3,s3,a5
ffffffffc020949a:	093c8463          	beq	s9,s3,ffffffffc0209522 <sfs_do_mount+0x1d6>
ffffffffc020949e:	013d86bb          	addw	a3,s11,s3
ffffffffc02094a2:	1682                	slli	a3,a3,0x20
ffffffffc02094a4:	6605                	lui	a2,0x1
ffffffffc02094a6:	85ce                	mv	a1,s3
ffffffffc02094a8:	9281                	srli	a3,a3,0x20
ffffffffc02094aa:	1008                	addi	a0,sp,32
ffffffffc02094ac:	f37fb0ef          	jal	ra,ffffffffc02053e2 <iobuf_init>
ffffffffc02094b0:	02093783          	ld	a5,32(s2)
ffffffffc02094b4:	85aa                	mv	a1,a0
ffffffffc02094b6:	4601                	li	a2,0
ffffffffc02094b8:	854a                	mv	a0,s2
ffffffffc02094ba:	9782                	jalr	a5
ffffffffc02094bc:	dd69                	beqz	a0,ffffffffc0209496 <sfs_do_mount+0x14a>
ffffffffc02094be:	e42a                	sd	a0,8(sp)
ffffffffc02094c0:	856a                	mv	a0,s10
ffffffffc02094c2:	bdfff0ef          	jal	ra,ffffffffc02090a0 <bitmap_destroy>
ffffffffc02094c6:	67a2                	ld	a5,8(sp)
ffffffffc02094c8:	8a3e                	mv	s4,a5
ffffffffc02094ca:	8562                	mv	a0,s8
ffffffffc02094cc:	b73f80ef          	jal	ra,ffffffffc020203e <kfree>
ffffffffc02094d0:	8526                	mv	a0,s1
ffffffffc02094d2:	b6df80ef          	jal	ra,ffffffffc020203e <kfree>
ffffffffc02094d6:	8522                	mv	a0,s0
ffffffffc02094d8:	b67f80ef          	jal	ra,ffffffffc020203e <kfree>
ffffffffc02094dc:	70aa                	ld	ra,168(sp)
ffffffffc02094de:	740a                	ld	s0,160(sp)
ffffffffc02094e0:	64ea                	ld	s1,152(sp)
ffffffffc02094e2:	694a                	ld	s2,144(sp)
ffffffffc02094e4:	69aa                	ld	s3,136(sp)
ffffffffc02094e6:	7ae6                	ld	s5,120(sp)
ffffffffc02094e8:	7b46                	ld	s6,112(sp)
ffffffffc02094ea:	7ba6                	ld	s7,104(sp)
ffffffffc02094ec:	7c06                	ld	s8,96(sp)
ffffffffc02094ee:	6ce6                	ld	s9,88(sp)
ffffffffc02094f0:	6d46                	ld	s10,80(sp)
ffffffffc02094f2:	6da6                	ld	s11,72(sp)
ffffffffc02094f4:	8552                	mv	a0,s4
ffffffffc02094f6:	6a0a                	ld	s4,128(sp)
ffffffffc02094f8:	614d                	addi	sp,sp,176
ffffffffc02094fa:	8082                	ret
ffffffffc02094fc:	5a71                	li	s4,-4
ffffffffc02094fe:	bfe1                	j	ffffffffc02094d6 <sfs_do_mount+0x18a>
ffffffffc0209500:	85be                	mv	a1,a5
ffffffffc0209502:	00006517          	auipc	a0,0x6
ffffffffc0209506:	8d650513          	addi	a0,a0,-1834 # ffffffffc020edd8 <dev_node_ops+0x4e8>
ffffffffc020950a:	c9df60ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc020950e:	5a75                	li	s4,-3
ffffffffc0209510:	b7c1                	j	ffffffffc02094d0 <sfs_do_mount+0x184>
ffffffffc0209512:	00006517          	auipc	a0,0x6
ffffffffc0209516:	87e50513          	addi	a0,a0,-1922 # ffffffffc020ed90 <dev_node_ops+0x4a0>
ffffffffc020951a:	c8df60ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc020951e:	5a75                	li	s4,-3
ffffffffc0209520:	bf45                	j	ffffffffc02094d0 <sfs_do_mount+0x184>
ffffffffc0209522:	00442903          	lw	s2,4(s0)
ffffffffc0209526:	4481                	li	s1,0
ffffffffc0209528:	080b8c63          	beqz	s7,ffffffffc02095c0 <sfs_do_mount+0x274>
ffffffffc020952c:	85a6                	mv	a1,s1
ffffffffc020952e:	856a                	mv	a0,s10
ffffffffc0209530:	af7ff0ef          	jal	ra,ffffffffc0209026 <bitmap_test>
ffffffffc0209534:	c111                	beqz	a0,ffffffffc0209538 <sfs_do_mount+0x1ec>
ffffffffc0209536:	2b05                	addiw	s6,s6,1
ffffffffc0209538:	2485                	addiw	s1,s1,1
ffffffffc020953a:	fe9b99e3          	bne	s7,s1,ffffffffc020952c <sfs_do_mount+0x1e0>
ffffffffc020953e:	441c                	lw	a5,8(s0)
ffffffffc0209540:	0d679463          	bne	a5,s6,ffffffffc0209608 <sfs_do_mount+0x2bc>
ffffffffc0209544:	4585                	li	a1,1
ffffffffc0209546:	05040513          	addi	a0,s0,80
ffffffffc020954a:	04043023          	sd	zero,64(s0)
ffffffffc020954e:	80cfb0ef          	jal	ra,ffffffffc020455a <sem_init>
ffffffffc0209552:	4585                	li	a1,1
ffffffffc0209554:	06840513          	addi	a0,s0,104
ffffffffc0209558:	802fb0ef          	jal	ra,ffffffffc020455a <sem_init>
ffffffffc020955c:	4585                	li	a1,1
ffffffffc020955e:	08040513          	addi	a0,s0,128
ffffffffc0209562:	ff9fa0ef          	jal	ra,ffffffffc020455a <sem_init>
ffffffffc0209566:	09840793          	addi	a5,s0,152
ffffffffc020956a:	f05c                	sd	a5,160(s0)
ffffffffc020956c:	ec5c                	sd	a5,152(s0)
ffffffffc020956e:	874a                	mv	a4,s2
ffffffffc0209570:	86da                	mv	a3,s6
ffffffffc0209572:	4169063b          	subw	a2,s2,s6
ffffffffc0209576:	00c40593          	addi	a1,s0,12
ffffffffc020957a:	00006517          	auipc	a0,0x6
ffffffffc020957e:	8fe50513          	addi	a0,a0,-1794 # ffffffffc020ee78 <dev_node_ops+0x588>
ffffffffc0209582:	c25f60ef          	jal	ra,ffffffffc02001a6 <cprintf>
ffffffffc0209586:	00000797          	auipc	a5,0x0
ffffffffc020958a:	c8878793          	addi	a5,a5,-888 # ffffffffc020920e <sfs_sync>
ffffffffc020958e:	fc5c                	sd	a5,184(s0)
ffffffffc0209590:	00000797          	auipc	a5,0x0
ffffffffc0209594:	d6478793          	addi	a5,a5,-668 # ffffffffc02092f4 <sfs_get_root>
ffffffffc0209598:	e07c                	sd	a5,192(s0)
ffffffffc020959a:	00000797          	auipc	a5,0x0
ffffffffc020959e:	b5e78793          	addi	a5,a5,-1186 # ffffffffc02090f8 <sfs_unmount>
ffffffffc02095a2:	e47c                	sd	a5,200(s0)
ffffffffc02095a4:	00000797          	auipc	a5,0x0
ffffffffc02095a8:	bd878793          	addi	a5,a5,-1064 # ffffffffc020917c <sfs_cleanup>
ffffffffc02095ac:	e87c                	sd	a5,208(s0)
ffffffffc02095ae:	008ab023          	sd	s0,0(s5)
ffffffffc02095b2:	b72d                	j	ffffffffc02094dc <sfs_do_mount+0x190>
ffffffffc02095b4:	5a71                	li	s4,-4
ffffffffc02095b6:	bf11                	j	ffffffffc02094ca <sfs_do_mount+0x17e>
ffffffffc02095b8:	5a49                	li	s4,-14
ffffffffc02095ba:	b70d                	j	ffffffffc02094dc <sfs_do_mount+0x190>
ffffffffc02095bc:	5a71                	li	s4,-4
ffffffffc02095be:	bf09                	j	ffffffffc02094d0 <sfs_do_mount+0x184>
ffffffffc02095c0:	4b01                	li	s6,0
ffffffffc02095c2:	bfb5                	j	ffffffffc020953e <sfs_do_mount+0x1f2>
ffffffffc02095c4:	5a71                	li	s4,-4
ffffffffc02095c6:	bf19                	j	ffffffffc02094dc <sfs_do_mount+0x190>
ffffffffc02095c8:	00006697          	auipc	a3,0x6
ffffffffc02095cc:	85068693          	addi	a3,a3,-1968 # ffffffffc020ee18 <dev_node_ops+0x528>
ffffffffc02095d0:	00002617          	auipc	a2,0x2
ffffffffc02095d4:	3c060613          	addi	a2,a2,960 # ffffffffc020b990 <commands+0x210>
ffffffffc02095d8:	08600593          	li	a1,134
ffffffffc02095dc:	00005517          	auipc	a0,0x5
ffffffffc02095e0:	72450513          	addi	a0,a0,1828 # ffffffffc020ed00 <dev_node_ops+0x410>
ffffffffc02095e4:	ebbf60ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc02095e8:	00005697          	auipc	a3,0x5
ffffffffc02095ec:	6e868693          	addi	a3,a3,1768 # ffffffffc020ecd0 <dev_node_ops+0x3e0>
ffffffffc02095f0:	00002617          	auipc	a2,0x2
ffffffffc02095f4:	3a060613          	addi	a2,a2,928 # ffffffffc020b990 <commands+0x210>
ffffffffc02095f8:	0a600593          	li	a1,166
ffffffffc02095fc:	00005517          	auipc	a0,0x5
ffffffffc0209600:	70450513          	addi	a0,a0,1796 # ffffffffc020ed00 <dev_node_ops+0x410>
ffffffffc0209604:	e9bf60ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0209608:	00006697          	auipc	a3,0x6
ffffffffc020960c:	84068693          	addi	a3,a3,-1984 # ffffffffc020ee48 <dev_node_ops+0x558>
ffffffffc0209610:	00002617          	auipc	a2,0x2
ffffffffc0209614:	38060613          	addi	a2,a2,896 # ffffffffc020b990 <commands+0x210>
ffffffffc0209618:	0e300593          	li	a1,227
ffffffffc020961c:	00005517          	auipc	a0,0x5
ffffffffc0209620:	6e450513          	addi	a0,a0,1764 # ffffffffc020ed00 <dev_node_ops+0x410>
ffffffffc0209624:	e7bf60ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc0209628 <sfs_mount>:
ffffffffc0209628:	00000597          	auipc	a1,0x0
ffffffffc020962c:	d2458593          	addi	a1,a1,-732 # ffffffffc020934c <sfs_do_mount>
ffffffffc0209630:	817fe06f          	j	ffffffffc0207e46 <vfs_mount>

ffffffffc0209634 <sfs_opendir>:
ffffffffc0209634:	0235f593          	andi	a1,a1,35
ffffffffc0209638:	4501                	li	a0,0
ffffffffc020963a:	e191                	bnez	a1,ffffffffc020963e <sfs_opendir+0xa>
ffffffffc020963c:	8082                	ret
ffffffffc020963e:	553d                	li	a0,-17
ffffffffc0209640:	8082                	ret

ffffffffc0209642 <sfs_openfile>:
ffffffffc0209642:	4501                	li	a0,0
ffffffffc0209644:	8082                	ret

ffffffffc0209646 <sfs_gettype>:
ffffffffc0209646:	1141                	addi	sp,sp,-16
ffffffffc0209648:	e406                	sd	ra,8(sp)
ffffffffc020964a:	c939                	beqz	a0,ffffffffc02096a0 <sfs_gettype+0x5a>
ffffffffc020964c:	4d34                	lw	a3,88(a0)
ffffffffc020964e:	6785                	lui	a5,0x1
ffffffffc0209650:	23578713          	addi	a4,a5,565 # 1235 <_binary_bin_swap_img_size-0x6acb>
ffffffffc0209654:	04e69663          	bne	a3,a4,ffffffffc02096a0 <sfs_gettype+0x5a>
ffffffffc0209658:	6114                	ld	a3,0(a0)
ffffffffc020965a:	4709                	li	a4,2
ffffffffc020965c:	0046d683          	lhu	a3,4(a3)
ffffffffc0209660:	02e68a63          	beq	a3,a4,ffffffffc0209694 <sfs_gettype+0x4e>
ffffffffc0209664:	470d                	li	a4,3
ffffffffc0209666:	02e68163          	beq	a3,a4,ffffffffc0209688 <sfs_gettype+0x42>
ffffffffc020966a:	4705                	li	a4,1
ffffffffc020966c:	00e68f63          	beq	a3,a4,ffffffffc020968a <sfs_gettype+0x44>
ffffffffc0209670:	00006617          	auipc	a2,0x6
ffffffffc0209674:	87860613          	addi	a2,a2,-1928 # ffffffffc020eee8 <dev_node_ops+0x5f8>
ffffffffc0209678:	37800593          	li	a1,888
ffffffffc020967c:	00006517          	auipc	a0,0x6
ffffffffc0209680:	85450513          	addi	a0,a0,-1964 # ffffffffc020eed0 <dev_node_ops+0x5e0>
ffffffffc0209684:	e1bf60ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0209688:	678d                	lui	a5,0x3
ffffffffc020968a:	60a2                	ld	ra,8(sp)
ffffffffc020968c:	c19c                	sw	a5,0(a1)
ffffffffc020968e:	4501                	li	a0,0
ffffffffc0209690:	0141                	addi	sp,sp,16
ffffffffc0209692:	8082                	ret
ffffffffc0209694:	60a2                	ld	ra,8(sp)
ffffffffc0209696:	6789                	lui	a5,0x2
ffffffffc0209698:	c19c                	sw	a5,0(a1)
ffffffffc020969a:	4501                	li	a0,0
ffffffffc020969c:	0141                	addi	sp,sp,16
ffffffffc020969e:	8082                	ret
ffffffffc02096a0:	00005697          	auipc	a3,0x5
ffffffffc02096a4:	7f868693          	addi	a3,a3,2040 # ffffffffc020ee98 <dev_node_ops+0x5a8>
ffffffffc02096a8:	00002617          	auipc	a2,0x2
ffffffffc02096ac:	2e860613          	addi	a2,a2,744 # ffffffffc020b990 <commands+0x210>
ffffffffc02096b0:	36c00593          	li	a1,876
ffffffffc02096b4:	00006517          	auipc	a0,0x6
ffffffffc02096b8:	81c50513          	addi	a0,a0,-2020 # ffffffffc020eed0 <dev_node_ops+0x5e0>
ffffffffc02096bc:	de3f60ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc02096c0 <sfs_fsync>:
ffffffffc02096c0:	7179                	addi	sp,sp,-48
ffffffffc02096c2:	ec26                	sd	s1,24(sp)
ffffffffc02096c4:	7524                	ld	s1,104(a0)
ffffffffc02096c6:	f406                	sd	ra,40(sp)
ffffffffc02096c8:	f022                	sd	s0,32(sp)
ffffffffc02096ca:	e84a                	sd	s2,16(sp)
ffffffffc02096cc:	e44e                	sd	s3,8(sp)
ffffffffc02096ce:	c4bd                	beqz	s1,ffffffffc020973c <sfs_fsync+0x7c>
ffffffffc02096d0:	0b04a783          	lw	a5,176(s1)
ffffffffc02096d4:	e7a5                	bnez	a5,ffffffffc020973c <sfs_fsync+0x7c>
ffffffffc02096d6:	4d38                	lw	a4,88(a0)
ffffffffc02096d8:	6785                	lui	a5,0x1
ffffffffc02096da:	23578793          	addi	a5,a5,565 # 1235 <_binary_bin_swap_img_size-0x6acb>
ffffffffc02096de:	842a                	mv	s0,a0
ffffffffc02096e0:	06f71e63          	bne	a4,a5,ffffffffc020975c <sfs_fsync+0x9c>
ffffffffc02096e4:	691c                	ld	a5,16(a0)
ffffffffc02096e6:	4901                	li	s2,0
ffffffffc02096e8:	eb89                	bnez	a5,ffffffffc02096fa <sfs_fsync+0x3a>
ffffffffc02096ea:	70a2                	ld	ra,40(sp)
ffffffffc02096ec:	7402                	ld	s0,32(sp)
ffffffffc02096ee:	64e2                	ld	s1,24(sp)
ffffffffc02096f0:	69a2                	ld	s3,8(sp)
ffffffffc02096f2:	854a                	mv	a0,s2
ffffffffc02096f4:	6942                	ld	s2,16(sp)
ffffffffc02096f6:	6145                	addi	sp,sp,48
ffffffffc02096f8:	8082                	ret
ffffffffc02096fa:	02050993          	addi	s3,a0,32
ffffffffc02096fe:	854e                	mv	a0,s3
ffffffffc0209700:	e65fa0ef          	jal	ra,ffffffffc0204564 <down>
ffffffffc0209704:	681c                	ld	a5,16(s0)
ffffffffc0209706:	ef81                	bnez	a5,ffffffffc020971e <sfs_fsync+0x5e>
ffffffffc0209708:	854e                	mv	a0,s3
ffffffffc020970a:	e57fa0ef          	jal	ra,ffffffffc0204560 <up>
ffffffffc020970e:	70a2                	ld	ra,40(sp)
ffffffffc0209710:	7402                	ld	s0,32(sp)
ffffffffc0209712:	64e2                	ld	s1,24(sp)
ffffffffc0209714:	69a2                	ld	s3,8(sp)
ffffffffc0209716:	854a                	mv	a0,s2
ffffffffc0209718:	6942                	ld	s2,16(sp)
ffffffffc020971a:	6145                	addi	sp,sp,48
ffffffffc020971c:	8082                	ret
ffffffffc020971e:	4414                	lw	a3,8(s0)
ffffffffc0209720:	600c                	ld	a1,0(s0)
ffffffffc0209722:	00043823          	sd	zero,16(s0)
ffffffffc0209726:	4701                	li	a4,0
ffffffffc0209728:	04000613          	li	a2,64
ffffffffc020972c:	8526                	mv	a0,s1
ffffffffc020972e:	676010ef          	jal	ra,ffffffffc020ada4 <sfs_wbuf>
ffffffffc0209732:	892a                	mv	s2,a0
ffffffffc0209734:	d971                	beqz	a0,ffffffffc0209708 <sfs_fsync+0x48>
ffffffffc0209736:	4785                	li	a5,1
ffffffffc0209738:	e81c                	sd	a5,16(s0)
ffffffffc020973a:	b7f9                	j	ffffffffc0209708 <sfs_fsync+0x48>
ffffffffc020973c:	00005697          	auipc	a3,0x5
ffffffffc0209740:	59468693          	addi	a3,a3,1428 # ffffffffc020ecd0 <dev_node_ops+0x3e0>
ffffffffc0209744:	00002617          	auipc	a2,0x2
ffffffffc0209748:	24c60613          	addi	a2,a2,588 # ffffffffc020b990 <commands+0x210>
ffffffffc020974c:	2b100593          	li	a1,689
ffffffffc0209750:	00005517          	auipc	a0,0x5
ffffffffc0209754:	78050513          	addi	a0,a0,1920 # ffffffffc020eed0 <dev_node_ops+0x5e0>
ffffffffc0209758:	d47f60ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc020975c:	00005697          	auipc	a3,0x5
ffffffffc0209760:	73c68693          	addi	a3,a3,1852 # ffffffffc020ee98 <dev_node_ops+0x5a8>
ffffffffc0209764:	00002617          	auipc	a2,0x2
ffffffffc0209768:	22c60613          	addi	a2,a2,556 # ffffffffc020b990 <commands+0x210>
ffffffffc020976c:	2b200593          	li	a1,690
ffffffffc0209770:	00005517          	auipc	a0,0x5
ffffffffc0209774:	76050513          	addi	a0,a0,1888 # ffffffffc020eed0 <dev_node_ops+0x5e0>
ffffffffc0209778:	d27f60ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc020977c <sfs_fstat>:
ffffffffc020977c:	1101                	addi	sp,sp,-32
ffffffffc020977e:	e426                	sd	s1,8(sp)
ffffffffc0209780:	84ae                	mv	s1,a1
ffffffffc0209782:	e822                	sd	s0,16(sp)
ffffffffc0209784:	02000613          	li	a2,32
ffffffffc0209788:	842a                	mv	s0,a0
ffffffffc020978a:	4581                	li	a1,0
ffffffffc020978c:	8526                	mv	a0,s1
ffffffffc020978e:	ec06                	sd	ra,24(sp)
ffffffffc0209790:	519010ef          	jal	ra,ffffffffc020b4a8 <memset>
ffffffffc0209794:	c439                	beqz	s0,ffffffffc02097e2 <sfs_fstat+0x66>
ffffffffc0209796:	783c                	ld	a5,112(s0)
ffffffffc0209798:	c7a9                	beqz	a5,ffffffffc02097e2 <sfs_fstat+0x66>
ffffffffc020979a:	6bbc                	ld	a5,80(a5)
ffffffffc020979c:	c3b9                	beqz	a5,ffffffffc02097e2 <sfs_fstat+0x66>
ffffffffc020979e:	00005597          	auipc	a1,0x5
ffffffffc02097a2:	0ca58593          	addi	a1,a1,202 # ffffffffc020e868 <syscalls+0xdb0>
ffffffffc02097a6:	8522                	mv	a0,s0
ffffffffc02097a8:	8cefe0ef          	jal	ra,ffffffffc0207876 <inode_check>
ffffffffc02097ac:	783c                	ld	a5,112(s0)
ffffffffc02097ae:	85a6                	mv	a1,s1
ffffffffc02097b0:	8522                	mv	a0,s0
ffffffffc02097b2:	6bbc                	ld	a5,80(a5)
ffffffffc02097b4:	9782                	jalr	a5
ffffffffc02097b6:	e10d                	bnez	a0,ffffffffc02097d8 <sfs_fstat+0x5c>
ffffffffc02097b8:	4c38                	lw	a4,88(s0)
ffffffffc02097ba:	6785                	lui	a5,0x1
ffffffffc02097bc:	23578793          	addi	a5,a5,565 # 1235 <_binary_bin_swap_img_size-0x6acb>
ffffffffc02097c0:	04f71163          	bne	a4,a5,ffffffffc0209802 <sfs_fstat+0x86>
ffffffffc02097c4:	601c                	ld	a5,0(s0)
ffffffffc02097c6:	0067d683          	lhu	a3,6(a5)
ffffffffc02097ca:	0087e703          	lwu	a4,8(a5)
ffffffffc02097ce:	0007e783          	lwu	a5,0(a5)
ffffffffc02097d2:	e494                	sd	a3,8(s1)
ffffffffc02097d4:	e898                	sd	a4,16(s1)
ffffffffc02097d6:	ec9c                	sd	a5,24(s1)
ffffffffc02097d8:	60e2                	ld	ra,24(sp)
ffffffffc02097da:	6442                	ld	s0,16(sp)
ffffffffc02097dc:	64a2                	ld	s1,8(sp)
ffffffffc02097de:	6105                	addi	sp,sp,32
ffffffffc02097e0:	8082                	ret
ffffffffc02097e2:	00005697          	auipc	a3,0x5
ffffffffc02097e6:	01e68693          	addi	a3,a3,30 # ffffffffc020e800 <syscalls+0xd48>
ffffffffc02097ea:	00002617          	auipc	a2,0x2
ffffffffc02097ee:	1a660613          	addi	a2,a2,422 # ffffffffc020b990 <commands+0x210>
ffffffffc02097f2:	2a200593          	li	a1,674
ffffffffc02097f6:	00005517          	auipc	a0,0x5
ffffffffc02097fa:	6da50513          	addi	a0,a0,1754 # ffffffffc020eed0 <dev_node_ops+0x5e0>
ffffffffc02097fe:	ca1f60ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0209802:	00005697          	auipc	a3,0x5
ffffffffc0209806:	69668693          	addi	a3,a3,1686 # ffffffffc020ee98 <dev_node_ops+0x5a8>
ffffffffc020980a:	00002617          	auipc	a2,0x2
ffffffffc020980e:	18660613          	addi	a2,a2,390 # ffffffffc020b990 <commands+0x210>
ffffffffc0209812:	2a500593          	li	a1,677
ffffffffc0209816:	00005517          	auipc	a0,0x5
ffffffffc020981a:	6ba50513          	addi	a0,a0,1722 # ffffffffc020eed0 <dev_node_ops+0x5e0>
ffffffffc020981e:	c81f60ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc0209822 <sfs_tryseek>:
ffffffffc0209822:	080007b7          	lui	a5,0x8000
ffffffffc0209826:	04f5fd63          	bgeu	a1,a5,ffffffffc0209880 <sfs_tryseek+0x5e>
ffffffffc020982a:	1101                	addi	sp,sp,-32
ffffffffc020982c:	e822                	sd	s0,16(sp)
ffffffffc020982e:	ec06                	sd	ra,24(sp)
ffffffffc0209830:	e426                	sd	s1,8(sp)
ffffffffc0209832:	842a                	mv	s0,a0
ffffffffc0209834:	c921                	beqz	a0,ffffffffc0209884 <sfs_tryseek+0x62>
ffffffffc0209836:	4d38                	lw	a4,88(a0)
ffffffffc0209838:	6785                	lui	a5,0x1
ffffffffc020983a:	23578793          	addi	a5,a5,565 # 1235 <_binary_bin_swap_img_size-0x6acb>
ffffffffc020983e:	04f71363          	bne	a4,a5,ffffffffc0209884 <sfs_tryseek+0x62>
ffffffffc0209842:	611c                	ld	a5,0(a0)
ffffffffc0209844:	84ae                	mv	s1,a1
ffffffffc0209846:	0007e783          	lwu	a5,0(a5)
ffffffffc020984a:	02b7d563          	bge	a5,a1,ffffffffc0209874 <sfs_tryseek+0x52>
ffffffffc020984e:	793c                	ld	a5,112(a0)
ffffffffc0209850:	cbb1                	beqz	a5,ffffffffc02098a4 <sfs_tryseek+0x82>
ffffffffc0209852:	73bc                	ld	a5,96(a5)
ffffffffc0209854:	cba1                	beqz	a5,ffffffffc02098a4 <sfs_tryseek+0x82>
ffffffffc0209856:	00005597          	auipc	a1,0x5
ffffffffc020985a:	f0258593          	addi	a1,a1,-254 # ffffffffc020e758 <syscalls+0xca0>
ffffffffc020985e:	818fe0ef          	jal	ra,ffffffffc0207876 <inode_check>
ffffffffc0209862:	783c                	ld	a5,112(s0)
ffffffffc0209864:	8522                	mv	a0,s0
ffffffffc0209866:	6442                	ld	s0,16(sp)
ffffffffc0209868:	60e2                	ld	ra,24(sp)
ffffffffc020986a:	73bc                	ld	a5,96(a5)
ffffffffc020986c:	85a6                	mv	a1,s1
ffffffffc020986e:	64a2                	ld	s1,8(sp)
ffffffffc0209870:	6105                	addi	sp,sp,32
ffffffffc0209872:	8782                	jr	a5
ffffffffc0209874:	60e2                	ld	ra,24(sp)
ffffffffc0209876:	6442                	ld	s0,16(sp)
ffffffffc0209878:	64a2                	ld	s1,8(sp)
ffffffffc020987a:	4501                	li	a0,0
ffffffffc020987c:	6105                	addi	sp,sp,32
ffffffffc020987e:	8082                	ret
ffffffffc0209880:	5575                	li	a0,-3
ffffffffc0209882:	8082                	ret
ffffffffc0209884:	00005697          	auipc	a3,0x5
ffffffffc0209888:	61468693          	addi	a3,a3,1556 # ffffffffc020ee98 <dev_node_ops+0x5a8>
ffffffffc020988c:	00002617          	auipc	a2,0x2
ffffffffc0209890:	10460613          	addi	a2,a2,260 # ffffffffc020b990 <commands+0x210>
ffffffffc0209894:	38300593          	li	a1,899
ffffffffc0209898:	00005517          	auipc	a0,0x5
ffffffffc020989c:	63850513          	addi	a0,a0,1592 # ffffffffc020eed0 <dev_node_ops+0x5e0>
ffffffffc02098a0:	bfff60ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc02098a4:	00005697          	auipc	a3,0x5
ffffffffc02098a8:	e5c68693          	addi	a3,a3,-420 # ffffffffc020e700 <syscalls+0xc48>
ffffffffc02098ac:	00002617          	auipc	a2,0x2
ffffffffc02098b0:	0e460613          	addi	a2,a2,228 # ffffffffc020b990 <commands+0x210>
ffffffffc02098b4:	38500593          	li	a1,901
ffffffffc02098b8:	00005517          	auipc	a0,0x5
ffffffffc02098bc:	61850513          	addi	a0,a0,1560 # ffffffffc020eed0 <dev_node_ops+0x5e0>
ffffffffc02098c0:	bdff60ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc02098c4 <sfs_close>:
ffffffffc02098c4:	1141                	addi	sp,sp,-16
ffffffffc02098c6:	e406                	sd	ra,8(sp)
ffffffffc02098c8:	e022                	sd	s0,0(sp)
ffffffffc02098ca:	c11d                	beqz	a0,ffffffffc02098f0 <sfs_close+0x2c>
ffffffffc02098cc:	793c                	ld	a5,112(a0)
ffffffffc02098ce:	842a                	mv	s0,a0
ffffffffc02098d0:	c385                	beqz	a5,ffffffffc02098f0 <sfs_close+0x2c>
ffffffffc02098d2:	7b9c                	ld	a5,48(a5)
ffffffffc02098d4:	cf91                	beqz	a5,ffffffffc02098f0 <sfs_close+0x2c>
ffffffffc02098d6:	00004597          	auipc	a1,0x4
ffffffffc02098da:	a4258593          	addi	a1,a1,-1470 # ffffffffc020d318 <default_pmm_manager+0xea0>
ffffffffc02098de:	f99fd0ef          	jal	ra,ffffffffc0207876 <inode_check>
ffffffffc02098e2:	783c                	ld	a5,112(s0)
ffffffffc02098e4:	8522                	mv	a0,s0
ffffffffc02098e6:	6402                	ld	s0,0(sp)
ffffffffc02098e8:	60a2                	ld	ra,8(sp)
ffffffffc02098ea:	7b9c                	ld	a5,48(a5)
ffffffffc02098ec:	0141                	addi	sp,sp,16
ffffffffc02098ee:	8782                	jr	a5
ffffffffc02098f0:	00004697          	auipc	a3,0x4
ffffffffc02098f4:	9d868693          	addi	a3,a3,-1576 # ffffffffc020d2c8 <default_pmm_manager+0xe50>
ffffffffc02098f8:	00002617          	auipc	a2,0x2
ffffffffc02098fc:	09860613          	addi	a2,a2,152 # ffffffffc020b990 <commands+0x210>
ffffffffc0209900:	1f900593          	li	a1,505
ffffffffc0209904:	00005517          	auipc	a0,0x5
ffffffffc0209908:	5cc50513          	addi	a0,a0,1484 # ffffffffc020eed0 <dev_node_ops+0x5e0>
ffffffffc020990c:	b93f60ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc0209910 <sfs_io.part.0>:
ffffffffc0209910:	1141                	addi	sp,sp,-16
ffffffffc0209912:	00005697          	auipc	a3,0x5
ffffffffc0209916:	58668693          	addi	a3,a3,1414 # ffffffffc020ee98 <dev_node_ops+0x5a8>
ffffffffc020991a:	00002617          	auipc	a2,0x2
ffffffffc020991e:	07660613          	addi	a2,a2,118 # ffffffffc020b990 <commands+0x210>
ffffffffc0209922:	28100593          	li	a1,641
ffffffffc0209926:	00005517          	auipc	a0,0x5
ffffffffc020992a:	5aa50513          	addi	a0,a0,1450 # ffffffffc020eed0 <dev_node_ops+0x5e0>
ffffffffc020992e:	e406                	sd	ra,8(sp)
ffffffffc0209930:	b6ff60ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc0209934 <sfs_block_free>:
ffffffffc0209934:	1101                	addi	sp,sp,-32
ffffffffc0209936:	e426                	sd	s1,8(sp)
ffffffffc0209938:	ec06                	sd	ra,24(sp)
ffffffffc020993a:	e822                	sd	s0,16(sp)
ffffffffc020993c:	4154                	lw	a3,4(a0)
ffffffffc020993e:	84ae                	mv	s1,a1
ffffffffc0209940:	c595                	beqz	a1,ffffffffc020996c <sfs_block_free+0x38>
ffffffffc0209942:	02d5f563          	bgeu	a1,a3,ffffffffc020996c <sfs_block_free+0x38>
ffffffffc0209946:	842a                	mv	s0,a0
ffffffffc0209948:	7d08                	ld	a0,56(a0)
ffffffffc020994a:	edcff0ef          	jal	ra,ffffffffc0209026 <bitmap_test>
ffffffffc020994e:	ed05                	bnez	a0,ffffffffc0209986 <sfs_block_free+0x52>
ffffffffc0209950:	7c08                	ld	a0,56(s0)
ffffffffc0209952:	85a6                	mv	a1,s1
ffffffffc0209954:	efaff0ef          	jal	ra,ffffffffc020904e <bitmap_free>
ffffffffc0209958:	441c                	lw	a5,8(s0)
ffffffffc020995a:	4705                	li	a4,1
ffffffffc020995c:	60e2                	ld	ra,24(sp)
ffffffffc020995e:	2785                	addiw	a5,a5,1
ffffffffc0209960:	e038                	sd	a4,64(s0)
ffffffffc0209962:	c41c                	sw	a5,8(s0)
ffffffffc0209964:	6442                	ld	s0,16(sp)
ffffffffc0209966:	64a2                	ld	s1,8(sp)
ffffffffc0209968:	6105                	addi	sp,sp,32
ffffffffc020996a:	8082                	ret
ffffffffc020996c:	8726                	mv	a4,s1
ffffffffc020996e:	00005617          	auipc	a2,0x5
ffffffffc0209972:	59260613          	addi	a2,a2,1426 # ffffffffc020ef00 <dev_node_ops+0x610>
ffffffffc0209976:	05300593          	li	a1,83
ffffffffc020997a:	00005517          	auipc	a0,0x5
ffffffffc020997e:	55650513          	addi	a0,a0,1366 # ffffffffc020eed0 <dev_node_ops+0x5e0>
ffffffffc0209982:	b1df60ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0209986:	00005697          	auipc	a3,0x5
ffffffffc020998a:	5b268693          	addi	a3,a3,1458 # ffffffffc020ef38 <dev_node_ops+0x648>
ffffffffc020998e:	00002617          	auipc	a2,0x2
ffffffffc0209992:	00260613          	addi	a2,a2,2 # ffffffffc020b990 <commands+0x210>
ffffffffc0209996:	06b00593          	li	a1,107
ffffffffc020999a:	00005517          	auipc	a0,0x5
ffffffffc020999e:	53650513          	addi	a0,a0,1334 # ffffffffc020eed0 <dev_node_ops+0x5e0>
ffffffffc02099a2:	afdf60ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc02099a6 <sfs_reclaim>:
ffffffffc02099a6:	1101                	addi	sp,sp,-32
ffffffffc02099a8:	e426                	sd	s1,8(sp)
ffffffffc02099aa:	7524                	ld	s1,104(a0)
ffffffffc02099ac:	ec06                	sd	ra,24(sp)
ffffffffc02099ae:	e822                	sd	s0,16(sp)
ffffffffc02099b0:	e04a                	sd	s2,0(sp)
ffffffffc02099b2:	0e048a63          	beqz	s1,ffffffffc0209aa6 <sfs_reclaim+0x100>
ffffffffc02099b6:	0b04a783          	lw	a5,176(s1)
ffffffffc02099ba:	0e079663          	bnez	a5,ffffffffc0209aa6 <sfs_reclaim+0x100>
ffffffffc02099be:	4d38                	lw	a4,88(a0)
ffffffffc02099c0:	6785                	lui	a5,0x1
ffffffffc02099c2:	23578793          	addi	a5,a5,565 # 1235 <_binary_bin_swap_img_size-0x6acb>
ffffffffc02099c6:	842a                	mv	s0,a0
ffffffffc02099c8:	10f71f63          	bne	a4,a5,ffffffffc0209ae6 <sfs_reclaim+0x140>
ffffffffc02099cc:	8526                	mv	a0,s1
ffffffffc02099ce:	586010ef          	jal	ra,ffffffffc020af54 <lock_sfs_fs>
ffffffffc02099d2:	4c1c                	lw	a5,24(s0)
ffffffffc02099d4:	0ef05963          	blez	a5,ffffffffc0209ac6 <sfs_reclaim+0x120>
ffffffffc02099d8:	fff7871b          	addiw	a4,a5,-1
ffffffffc02099dc:	cc18                	sw	a4,24(s0)
ffffffffc02099de:	eb59                	bnez	a4,ffffffffc0209a74 <sfs_reclaim+0xce>
ffffffffc02099e0:	05c42903          	lw	s2,92(s0)
ffffffffc02099e4:	08091863          	bnez	s2,ffffffffc0209a74 <sfs_reclaim+0xce>
ffffffffc02099e8:	601c                	ld	a5,0(s0)
ffffffffc02099ea:	0067d783          	lhu	a5,6(a5)
ffffffffc02099ee:	e785                	bnez	a5,ffffffffc0209a16 <sfs_reclaim+0x70>
ffffffffc02099f0:	783c                	ld	a5,112(s0)
ffffffffc02099f2:	10078a63          	beqz	a5,ffffffffc0209b06 <sfs_reclaim+0x160>
ffffffffc02099f6:	73bc                	ld	a5,96(a5)
ffffffffc02099f8:	10078763          	beqz	a5,ffffffffc0209b06 <sfs_reclaim+0x160>
ffffffffc02099fc:	00005597          	auipc	a1,0x5
ffffffffc0209a00:	d5c58593          	addi	a1,a1,-676 # ffffffffc020e758 <syscalls+0xca0>
ffffffffc0209a04:	8522                	mv	a0,s0
ffffffffc0209a06:	e71fd0ef          	jal	ra,ffffffffc0207876 <inode_check>
ffffffffc0209a0a:	783c                	ld	a5,112(s0)
ffffffffc0209a0c:	4581                	li	a1,0
ffffffffc0209a0e:	8522                	mv	a0,s0
ffffffffc0209a10:	73bc                	ld	a5,96(a5)
ffffffffc0209a12:	9782                	jalr	a5
ffffffffc0209a14:	e559                	bnez	a0,ffffffffc0209aa2 <sfs_reclaim+0xfc>
ffffffffc0209a16:	681c                	ld	a5,16(s0)
ffffffffc0209a18:	c39d                	beqz	a5,ffffffffc0209a3e <sfs_reclaim+0x98>
ffffffffc0209a1a:	783c                	ld	a5,112(s0)
ffffffffc0209a1c:	10078563          	beqz	a5,ffffffffc0209b26 <sfs_reclaim+0x180>
ffffffffc0209a20:	7b9c                	ld	a5,48(a5)
ffffffffc0209a22:	10078263          	beqz	a5,ffffffffc0209b26 <sfs_reclaim+0x180>
ffffffffc0209a26:	8522                	mv	a0,s0
ffffffffc0209a28:	00004597          	auipc	a1,0x4
ffffffffc0209a2c:	8f058593          	addi	a1,a1,-1808 # ffffffffc020d318 <default_pmm_manager+0xea0>
ffffffffc0209a30:	e47fd0ef          	jal	ra,ffffffffc0207876 <inode_check>
ffffffffc0209a34:	783c                	ld	a5,112(s0)
ffffffffc0209a36:	8522                	mv	a0,s0
ffffffffc0209a38:	7b9c                	ld	a5,48(a5)
ffffffffc0209a3a:	9782                	jalr	a5
ffffffffc0209a3c:	e13d                	bnez	a0,ffffffffc0209aa2 <sfs_reclaim+0xfc>
ffffffffc0209a3e:	7c18                	ld	a4,56(s0)
ffffffffc0209a40:	603c                	ld	a5,64(s0)
ffffffffc0209a42:	8526                	mv	a0,s1
ffffffffc0209a44:	e71c                	sd	a5,8(a4)
ffffffffc0209a46:	e398                	sd	a4,0(a5)
ffffffffc0209a48:	6438                	ld	a4,72(s0)
ffffffffc0209a4a:	683c                	ld	a5,80(s0)
ffffffffc0209a4c:	e71c                	sd	a5,8(a4)
ffffffffc0209a4e:	e398                	sd	a4,0(a5)
ffffffffc0209a50:	514010ef          	jal	ra,ffffffffc020af64 <unlock_sfs_fs>
ffffffffc0209a54:	6008                	ld	a0,0(s0)
ffffffffc0209a56:	00655783          	lhu	a5,6(a0)
ffffffffc0209a5a:	cb85                	beqz	a5,ffffffffc0209a8a <sfs_reclaim+0xe4>
ffffffffc0209a5c:	de2f80ef          	jal	ra,ffffffffc020203e <kfree>
ffffffffc0209a60:	8522                	mv	a0,s0
ffffffffc0209a62:	da9fd0ef          	jal	ra,ffffffffc020780a <inode_kill>
ffffffffc0209a66:	60e2                	ld	ra,24(sp)
ffffffffc0209a68:	6442                	ld	s0,16(sp)
ffffffffc0209a6a:	64a2                	ld	s1,8(sp)
ffffffffc0209a6c:	854a                	mv	a0,s2
ffffffffc0209a6e:	6902                	ld	s2,0(sp)
ffffffffc0209a70:	6105                	addi	sp,sp,32
ffffffffc0209a72:	8082                	ret
ffffffffc0209a74:	5945                	li	s2,-15
ffffffffc0209a76:	8526                	mv	a0,s1
ffffffffc0209a78:	4ec010ef          	jal	ra,ffffffffc020af64 <unlock_sfs_fs>
ffffffffc0209a7c:	60e2                	ld	ra,24(sp)
ffffffffc0209a7e:	6442                	ld	s0,16(sp)
ffffffffc0209a80:	64a2                	ld	s1,8(sp)
ffffffffc0209a82:	854a                	mv	a0,s2
ffffffffc0209a84:	6902                	ld	s2,0(sp)
ffffffffc0209a86:	6105                	addi	sp,sp,32
ffffffffc0209a88:	8082                	ret
ffffffffc0209a8a:	440c                	lw	a1,8(s0)
ffffffffc0209a8c:	8526                	mv	a0,s1
ffffffffc0209a8e:	ea7ff0ef          	jal	ra,ffffffffc0209934 <sfs_block_free>
ffffffffc0209a92:	6008                	ld	a0,0(s0)
ffffffffc0209a94:	5d4c                	lw	a1,60(a0)
ffffffffc0209a96:	d1f9                	beqz	a1,ffffffffc0209a5c <sfs_reclaim+0xb6>
ffffffffc0209a98:	8526                	mv	a0,s1
ffffffffc0209a9a:	e9bff0ef          	jal	ra,ffffffffc0209934 <sfs_block_free>
ffffffffc0209a9e:	6008                	ld	a0,0(s0)
ffffffffc0209aa0:	bf75                	j	ffffffffc0209a5c <sfs_reclaim+0xb6>
ffffffffc0209aa2:	892a                	mv	s2,a0
ffffffffc0209aa4:	bfc9                	j	ffffffffc0209a76 <sfs_reclaim+0xd0>
ffffffffc0209aa6:	00005697          	auipc	a3,0x5
ffffffffc0209aaa:	22a68693          	addi	a3,a3,554 # ffffffffc020ecd0 <dev_node_ops+0x3e0>
ffffffffc0209aae:	00002617          	auipc	a2,0x2
ffffffffc0209ab2:	ee260613          	addi	a2,a2,-286 # ffffffffc020b990 <commands+0x210>
ffffffffc0209ab6:	34100593          	li	a1,833
ffffffffc0209aba:	00005517          	auipc	a0,0x5
ffffffffc0209abe:	41650513          	addi	a0,a0,1046 # ffffffffc020eed0 <dev_node_ops+0x5e0>
ffffffffc0209ac2:	9ddf60ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0209ac6:	00005697          	auipc	a3,0x5
ffffffffc0209aca:	49268693          	addi	a3,a3,1170 # ffffffffc020ef58 <dev_node_ops+0x668>
ffffffffc0209ace:	00002617          	auipc	a2,0x2
ffffffffc0209ad2:	ec260613          	addi	a2,a2,-318 # ffffffffc020b990 <commands+0x210>
ffffffffc0209ad6:	34700593          	li	a1,839
ffffffffc0209ada:	00005517          	auipc	a0,0x5
ffffffffc0209ade:	3f650513          	addi	a0,a0,1014 # ffffffffc020eed0 <dev_node_ops+0x5e0>
ffffffffc0209ae2:	9bdf60ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0209ae6:	00005697          	auipc	a3,0x5
ffffffffc0209aea:	3b268693          	addi	a3,a3,946 # ffffffffc020ee98 <dev_node_ops+0x5a8>
ffffffffc0209aee:	00002617          	auipc	a2,0x2
ffffffffc0209af2:	ea260613          	addi	a2,a2,-350 # ffffffffc020b990 <commands+0x210>
ffffffffc0209af6:	34200593          	li	a1,834
ffffffffc0209afa:	00005517          	auipc	a0,0x5
ffffffffc0209afe:	3d650513          	addi	a0,a0,982 # ffffffffc020eed0 <dev_node_ops+0x5e0>
ffffffffc0209b02:	99df60ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0209b06:	00005697          	auipc	a3,0x5
ffffffffc0209b0a:	bfa68693          	addi	a3,a3,-1030 # ffffffffc020e700 <syscalls+0xc48>
ffffffffc0209b0e:	00002617          	auipc	a2,0x2
ffffffffc0209b12:	e8260613          	addi	a2,a2,-382 # ffffffffc020b990 <commands+0x210>
ffffffffc0209b16:	34c00593          	li	a1,844
ffffffffc0209b1a:	00005517          	auipc	a0,0x5
ffffffffc0209b1e:	3b650513          	addi	a0,a0,950 # ffffffffc020eed0 <dev_node_ops+0x5e0>
ffffffffc0209b22:	97df60ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0209b26:	00003697          	auipc	a3,0x3
ffffffffc0209b2a:	7a268693          	addi	a3,a3,1954 # ffffffffc020d2c8 <default_pmm_manager+0xe50>
ffffffffc0209b2e:	00002617          	auipc	a2,0x2
ffffffffc0209b32:	e6260613          	addi	a2,a2,-414 # ffffffffc020b990 <commands+0x210>
ffffffffc0209b36:	35100593          	li	a1,849
ffffffffc0209b3a:	00005517          	auipc	a0,0x5
ffffffffc0209b3e:	39650513          	addi	a0,a0,918 # ffffffffc020eed0 <dev_node_ops+0x5e0>
ffffffffc0209b42:	95df60ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc0209b46 <sfs_block_alloc>:
ffffffffc0209b46:	1101                	addi	sp,sp,-32
ffffffffc0209b48:	e822                	sd	s0,16(sp)
ffffffffc0209b4a:	842a                	mv	s0,a0
ffffffffc0209b4c:	7d08                	ld	a0,56(a0)
ffffffffc0209b4e:	e426                	sd	s1,8(sp)
ffffffffc0209b50:	ec06                	sd	ra,24(sp)
ffffffffc0209b52:	84ae                	mv	s1,a1
ffffffffc0209b54:	c62ff0ef          	jal	ra,ffffffffc0208fb6 <bitmap_alloc>
ffffffffc0209b58:	e90d                	bnez	a0,ffffffffc0209b8a <sfs_block_alloc+0x44>
ffffffffc0209b5a:	441c                	lw	a5,8(s0)
ffffffffc0209b5c:	cbad                	beqz	a5,ffffffffc0209bce <sfs_block_alloc+0x88>
ffffffffc0209b5e:	37fd                	addiw	a5,a5,-1
ffffffffc0209b60:	c41c                	sw	a5,8(s0)
ffffffffc0209b62:	408c                	lw	a1,0(s1)
ffffffffc0209b64:	4785                	li	a5,1
ffffffffc0209b66:	e03c                	sd	a5,64(s0)
ffffffffc0209b68:	4054                	lw	a3,4(s0)
ffffffffc0209b6a:	c58d                	beqz	a1,ffffffffc0209b94 <sfs_block_alloc+0x4e>
ffffffffc0209b6c:	02d5f463          	bgeu	a1,a3,ffffffffc0209b94 <sfs_block_alloc+0x4e>
ffffffffc0209b70:	7c08                	ld	a0,56(s0)
ffffffffc0209b72:	cb4ff0ef          	jal	ra,ffffffffc0209026 <bitmap_test>
ffffffffc0209b76:	ed05                	bnez	a0,ffffffffc0209bae <sfs_block_alloc+0x68>
ffffffffc0209b78:	8522                	mv	a0,s0
ffffffffc0209b7a:	6442                	ld	s0,16(sp)
ffffffffc0209b7c:	408c                	lw	a1,0(s1)
ffffffffc0209b7e:	60e2                	ld	ra,24(sp)
ffffffffc0209b80:	64a2                	ld	s1,8(sp)
ffffffffc0209b82:	4605                	li	a2,1
ffffffffc0209b84:	6105                	addi	sp,sp,32
ffffffffc0209b86:	36e0106f          	j	ffffffffc020aef4 <sfs_clear_block>
ffffffffc0209b8a:	60e2                	ld	ra,24(sp)
ffffffffc0209b8c:	6442                	ld	s0,16(sp)
ffffffffc0209b8e:	64a2                	ld	s1,8(sp)
ffffffffc0209b90:	6105                	addi	sp,sp,32
ffffffffc0209b92:	8082                	ret
ffffffffc0209b94:	872e                	mv	a4,a1
ffffffffc0209b96:	00005617          	auipc	a2,0x5
ffffffffc0209b9a:	36a60613          	addi	a2,a2,874 # ffffffffc020ef00 <dev_node_ops+0x610>
ffffffffc0209b9e:	05300593          	li	a1,83
ffffffffc0209ba2:	00005517          	auipc	a0,0x5
ffffffffc0209ba6:	32e50513          	addi	a0,a0,814 # ffffffffc020eed0 <dev_node_ops+0x5e0>
ffffffffc0209baa:	8f5f60ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0209bae:	00005697          	auipc	a3,0x5
ffffffffc0209bb2:	3e268693          	addi	a3,a3,994 # ffffffffc020ef90 <dev_node_ops+0x6a0>
ffffffffc0209bb6:	00002617          	auipc	a2,0x2
ffffffffc0209bba:	dda60613          	addi	a2,a2,-550 # ffffffffc020b990 <commands+0x210>
ffffffffc0209bbe:	06100593          	li	a1,97
ffffffffc0209bc2:	00005517          	auipc	a0,0x5
ffffffffc0209bc6:	30e50513          	addi	a0,a0,782 # ffffffffc020eed0 <dev_node_ops+0x5e0>
ffffffffc0209bca:	8d5f60ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0209bce:	00005697          	auipc	a3,0x5
ffffffffc0209bd2:	3a268693          	addi	a3,a3,930 # ffffffffc020ef70 <dev_node_ops+0x680>
ffffffffc0209bd6:	00002617          	auipc	a2,0x2
ffffffffc0209bda:	dba60613          	addi	a2,a2,-582 # ffffffffc020b990 <commands+0x210>
ffffffffc0209bde:	05f00593          	li	a1,95
ffffffffc0209be2:	00005517          	auipc	a0,0x5
ffffffffc0209be6:	2ee50513          	addi	a0,a0,750 # ffffffffc020eed0 <dev_node_ops+0x5e0>
ffffffffc0209bea:	8b5f60ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc0209bee <sfs_bmap_load_nolock>:
ffffffffc0209bee:	7159                	addi	sp,sp,-112
ffffffffc0209bf0:	f85a                	sd	s6,48(sp)
ffffffffc0209bf2:	0005bb03          	ld	s6,0(a1)
ffffffffc0209bf6:	f45e                	sd	s7,40(sp)
ffffffffc0209bf8:	f486                	sd	ra,104(sp)
ffffffffc0209bfa:	008b2b83          	lw	s7,8(s6)
ffffffffc0209bfe:	f0a2                	sd	s0,96(sp)
ffffffffc0209c00:	eca6                	sd	s1,88(sp)
ffffffffc0209c02:	e8ca                	sd	s2,80(sp)
ffffffffc0209c04:	e4ce                	sd	s3,72(sp)
ffffffffc0209c06:	e0d2                	sd	s4,64(sp)
ffffffffc0209c08:	fc56                	sd	s5,56(sp)
ffffffffc0209c0a:	f062                	sd	s8,32(sp)
ffffffffc0209c0c:	ec66                	sd	s9,24(sp)
ffffffffc0209c0e:	18cbe363          	bltu	s7,a2,ffffffffc0209d94 <sfs_bmap_load_nolock+0x1a6>
ffffffffc0209c12:	47ad                	li	a5,11
ffffffffc0209c14:	8aae                	mv	s5,a1
ffffffffc0209c16:	8432                	mv	s0,a2
ffffffffc0209c18:	84aa                	mv	s1,a0
ffffffffc0209c1a:	89b6                	mv	s3,a3
ffffffffc0209c1c:	04c7f563          	bgeu	a5,a2,ffffffffc0209c66 <sfs_bmap_load_nolock+0x78>
ffffffffc0209c20:	ff46071b          	addiw	a4,a2,-12
ffffffffc0209c24:	0007069b          	sext.w	a3,a4
ffffffffc0209c28:	3ff00793          	li	a5,1023
ffffffffc0209c2c:	1ad7e163          	bltu	a5,a3,ffffffffc0209dce <sfs_bmap_load_nolock+0x1e0>
ffffffffc0209c30:	03cb2a03          	lw	s4,60(s6)
ffffffffc0209c34:	02071793          	slli	a5,a4,0x20
ffffffffc0209c38:	c602                	sw	zero,12(sp)
ffffffffc0209c3a:	c452                	sw	s4,8(sp)
ffffffffc0209c3c:	01e7dc13          	srli	s8,a5,0x1e
ffffffffc0209c40:	0e0a1e63          	bnez	s4,ffffffffc0209d3c <sfs_bmap_load_nolock+0x14e>
ffffffffc0209c44:	0acb8663          	beq	s7,a2,ffffffffc0209cf0 <sfs_bmap_load_nolock+0x102>
ffffffffc0209c48:	4a01                	li	s4,0
ffffffffc0209c4a:	40d4                	lw	a3,4(s1)
ffffffffc0209c4c:	8752                	mv	a4,s4
ffffffffc0209c4e:	00005617          	auipc	a2,0x5
ffffffffc0209c52:	2b260613          	addi	a2,a2,690 # ffffffffc020ef00 <dev_node_ops+0x610>
ffffffffc0209c56:	05300593          	li	a1,83
ffffffffc0209c5a:	00005517          	auipc	a0,0x5
ffffffffc0209c5e:	27650513          	addi	a0,a0,630 # ffffffffc020eed0 <dev_node_ops+0x5e0>
ffffffffc0209c62:	83df60ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0209c66:	02061793          	slli	a5,a2,0x20
ffffffffc0209c6a:	01e7da13          	srli	s4,a5,0x1e
ffffffffc0209c6e:	9a5a                	add	s4,s4,s6
ffffffffc0209c70:	00ca2583          	lw	a1,12(s4)
ffffffffc0209c74:	c22e                	sw	a1,4(sp)
ffffffffc0209c76:	ed99                	bnez	a1,ffffffffc0209c94 <sfs_bmap_load_nolock+0xa6>
ffffffffc0209c78:	fccb98e3          	bne	s7,a2,ffffffffc0209c48 <sfs_bmap_load_nolock+0x5a>
ffffffffc0209c7c:	004c                	addi	a1,sp,4
ffffffffc0209c7e:	ec9ff0ef          	jal	ra,ffffffffc0209b46 <sfs_block_alloc>
ffffffffc0209c82:	892a                	mv	s2,a0
ffffffffc0209c84:	e921                	bnez	a0,ffffffffc0209cd4 <sfs_bmap_load_nolock+0xe6>
ffffffffc0209c86:	4592                	lw	a1,4(sp)
ffffffffc0209c88:	4705                	li	a4,1
ffffffffc0209c8a:	00ba2623          	sw	a1,12(s4)
ffffffffc0209c8e:	00eab823          	sd	a4,16(s5)
ffffffffc0209c92:	d9dd                	beqz	a1,ffffffffc0209c48 <sfs_bmap_load_nolock+0x5a>
ffffffffc0209c94:	40d4                	lw	a3,4(s1)
ffffffffc0209c96:	10d5ff63          	bgeu	a1,a3,ffffffffc0209db4 <sfs_bmap_load_nolock+0x1c6>
ffffffffc0209c9a:	7c88                	ld	a0,56(s1)
ffffffffc0209c9c:	b8aff0ef          	jal	ra,ffffffffc0209026 <bitmap_test>
ffffffffc0209ca0:	18051363          	bnez	a0,ffffffffc0209e26 <sfs_bmap_load_nolock+0x238>
ffffffffc0209ca4:	4a12                	lw	s4,4(sp)
ffffffffc0209ca6:	fa0a02e3          	beqz	s4,ffffffffc0209c4a <sfs_bmap_load_nolock+0x5c>
ffffffffc0209caa:	40dc                	lw	a5,4(s1)
ffffffffc0209cac:	f8fa7fe3          	bgeu	s4,a5,ffffffffc0209c4a <sfs_bmap_load_nolock+0x5c>
ffffffffc0209cb0:	7c88                	ld	a0,56(s1)
ffffffffc0209cb2:	85d2                	mv	a1,s4
ffffffffc0209cb4:	b72ff0ef          	jal	ra,ffffffffc0209026 <bitmap_test>
ffffffffc0209cb8:	12051763          	bnez	a0,ffffffffc0209de6 <sfs_bmap_load_nolock+0x1f8>
ffffffffc0209cbc:	008b9763          	bne	s7,s0,ffffffffc0209cca <sfs_bmap_load_nolock+0xdc>
ffffffffc0209cc0:	008b2783          	lw	a5,8(s6)
ffffffffc0209cc4:	2785                	addiw	a5,a5,1
ffffffffc0209cc6:	00fb2423          	sw	a5,8(s6)
ffffffffc0209cca:	4901                	li	s2,0
ffffffffc0209ccc:	00098463          	beqz	s3,ffffffffc0209cd4 <sfs_bmap_load_nolock+0xe6>
ffffffffc0209cd0:	0149a023          	sw	s4,0(s3)
ffffffffc0209cd4:	70a6                	ld	ra,104(sp)
ffffffffc0209cd6:	7406                	ld	s0,96(sp)
ffffffffc0209cd8:	64e6                	ld	s1,88(sp)
ffffffffc0209cda:	69a6                	ld	s3,72(sp)
ffffffffc0209cdc:	6a06                	ld	s4,64(sp)
ffffffffc0209cde:	7ae2                	ld	s5,56(sp)
ffffffffc0209ce0:	7b42                	ld	s6,48(sp)
ffffffffc0209ce2:	7ba2                	ld	s7,40(sp)
ffffffffc0209ce4:	7c02                	ld	s8,32(sp)
ffffffffc0209ce6:	6ce2                	ld	s9,24(sp)
ffffffffc0209ce8:	854a                	mv	a0,s2
ffffffffc0209cea:	6946                	ld	s2,80(sp)
ffffffffc0209cec:	6165                	addi	sp,sp,112
ffffffffc0209cee:	8082                	ret
ffffffffc0209cf0:	002c                	addi	a1,sp,8
ffffffffc0209cf2:	e55ff0ef          	jal	ra,ffffffffc0209b46 <sfs_block_alloc>
ffffffffc0209cf6:	892a                	mv	s2,a0
ffffffffc0209cf8:	00c10c93          	addi	s9,sp,12
ffffffffc0209cfc:	fd61                	bnez	a0,ffffffffc0209cd4 <sfs_bmap_load_nolock+0xe6>
ffffffffc0209cfe:	85e6                	mv	a1,s9
ffffffffc0209d00:	8526                	mv	a0,s1
ffffffffc0209d02:	e45ff0ef          	jal	ra,ffffffffc0209b46 <sfs_block_alloc>
ffffffffc0209d06:	892a                	mv	s2,a0
ffffffffc0209d08:	e925                	bnez	a0,ffffffffc0209d78 <sfs_bmap_load_nolock+0x18a>
ffffffffc0209d0a:	46a2                	lw	a3,8(sp)
ffffffffc0209d0c:	85e6                	mv	a1,s9
ffffffffc0209d0e:	8762                	mv	a4,s8
ffffffffc0209d10:	4611                	li	a2,4
ffffffffc0209d12:	8526                	mv	a0,s1
ffffffffc0209d14:	090010ef          	jal	ra,ffffffffc020ada4 <sfs_wbuf>
ffffffffc0209d18:	45b2                	lw	a1,12(sp)
ffffffffc0209d1a:	892a                	mv	s2,a0
ffffffffc0209d1c:	e939                	bnez	a0,ffffffffc0209d72 <sfs_bmap_load_nolock+0x184>
ffffffffc0209d1e:	03cb2683          	lw	a3,60(s6)
ffffffffc0209d22:	4722                	lw	a4,8(sp)
ffffffffc0209d24:	c22e                	sw	a1,4(sp)
ffffffffc0209d26:	f6d706e3          	beq	a4,a3,ffffffffc0209c92 <sfs_bmap_load_nolock+0xa4>
ffffffffc0209d2a:	eef1                	bnez	a3,ffffffffc0209e06 <sfs_bmap_load_nolock+0x218>
ffffffffc0209d2c:	02eb2e23          	sw	a4,60(s6)
ffffffffc0209d30:	4705                	li	a4,1
ffffffffc0209d32:	00eab823          	sd	a4,16(s5)
ffffffffc0209d36:	f00589e3          	beqz	a1,ffffffffc0209c48 <sfs_bmap_load_nolock+0x5a>
ffffffffc0209d3a:	bfa9                	j	ffffffffc0209c94 <sfs_bmap_load_nolock+0xa6>
ffffffffc0209d3c:	00c10c93          	addi	s9,sp,12
ffffffffc0209d40:	8762                	mv	a4,s8
ffffffffc0209d42:	86d2                	mv	a3,s4
ffffffffc0209d44:	4611                	li	a2,4
ffffffffc0209d46:	85e6                	mv	a1,s9
ffffffffc0209d48:	7dd000ef          	jal	ra,ffffffffc020ad24 <sfs_rbuf>
ffffffffc0209d4c:	892a                	mv	s2,a0
ffffffffc0209d4e:	f159                	bnez	a0,ffffffffc0209cd4 <sfs_bmap_load_nolock+0xe6>
ffffffffc0209d50:	45b2                	lw	a1,12(sp)
ffffffffc0209d52:	e995                	bnez	a1,ffffffffc0209d86 <sfs_bmap_load_nolock+0x198>
ffffffffc0209d54:	fa8b85e3          	beq	s7,s0,ffffffffc0209cfe <sfs_bmap_load_nolock+0x110>
ffffffffc0209d58:	03cb2703          	lw	a4,60(s6)
ffffffffc0209d5c:	47a2                	lw	a5,8(sp)
ffffffffc0209d5e:	c202                	sw	zero,4(sp)
ffffffffc0209d60:	eee784e3          	beq	a5,a4,ffffffffc0209c48 <sfs_bmap_load_nolock+0x5a>
ffffffffc0209d64:	e34d                	bnez	a4,ffffffffc0209e06 <sfs_bmap_load_nolock+0x218>
ffffffffc0209d66:	02fb2e23          	sw	a5,60(s6)
ffffffffc0209d6a:	4785                	li	a5,1
ffffffffc0209d6c:	00fab823          	sd	a5,16(s5)
ffffffffc0209d70:	bde1                	j	ffffffffc0209c48 <sfs_bmap_load_nolock+0x5a>
ffffffffc0209d72:	8526                	mv	a0,s1
ffffffffc0209d74:	bc1ff0ef          	jal	ra,ffffffffc0209934 <sfs_block_free>
ffffffffc0209d78:	45a2                	lw	a1,8(sp)
ffffffffc0209d7a:	f4ba0de3          	beq	s4,a1,ffffffffc0209cd4 <sfs_bmap_load_nolock+0xe6>
ffffffffc0209d7e:	8526                	mv	a0,s1
ffffffffc0209d80:	bb5ff0ef          	jal	ra,ffffffffc0209934 <sfs_block_free>
ffffffffc0209d84:	bf81                	j	ffffffffc0209cd4 <sfs_bmap_load_nolock+0xe6>
ffffffffc0209d86:	03cb2683          	lw	a3,60(s6)
ffffffffc0209d8a:	4722                	lw	a4,8(sp)
ffffffffc0209d8c:	c22e                	sw	a1,4(sp)
ffffffffc0209d8e:	f8e69ee3          	bne	a3,a4,ffffffffc0209d2a <sfs_bmap_load_nolock+0x13c>
ffffffffc0209d92:	b709                	j	ffffffffc0209c94 <sfs_bmap_load_nolock+0xa6>
ffffffffc0209d94:	00005697          	auipc	a3,0x5
ffffffffc0209d98:	22468693          	addi	a3,a3,548 # ffffffffc020efb8 <dev_node_ops+0x6c8>
ffffffffc0209d9c:	00002617          	auipc	a2,0x2
ffffffffc0209da0:	bf460613          	addi	a2,a2,-1036 # ffffffffc020b990 <commands+0x210>
ffffffffc0209da4:	15e00593          	li	a1,350
ffffffffc0209da8:	00005517          	auipc	a0,0x5
ffffffffc0209dac:	12850513          	addi	a0,a0,296 # ffffffffc020eed0 <dev_node_ops+0x5e0>
ffffffffc0209db0:	eeef60ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0209db4:	872e                	mv	a4,a1
ffffffffc0209db6:	00005617          	auipc	a2,0x5
ffffffffc0209dba:	14a60613          	addi	a2,a2,330 # ffffffffc020ef00 <dev_node_ops+0x610>
ffffffffc0209dbe:	05300593          	li	a1,83
ffffffffc0209dc2:	00005517          	auipc	a0,0x5
ffffffffc0209dc6:	10e50513          	addi	a0,a0,270 # ffffffffc020eed0 <dev_node_ops+0x5e0>
ffffffffc0209dca:	ed4f60ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0209dce:	00005617          	auipc	a2,0x5
ffffffffc0209dd2:	21a60613          	addi	a2,a2,538 # ffffffffc020efe8 <dev_node_ops+0x6f8>
ffffffffc0209dd6:	11a00593          	li	a1,282
ffffffffc0209dda:	00005517          	auipc	a0,0x5
ffffffffc0209dde:	0f650513          	addi	a0,a0,246 # ffffffffc020eed0 <dev_node_ops+0x5e0>
ffffffffc0209de2:	ebcf60ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0209de6:	00005697          	auipc	a3,0x5
ffffffffc0209dea:	15268693          	addi	a3,a3,338 # ffffffffc020ef38 <dev_node_ops+0x648>
ffffffffc0209dee:	00002617          	auipc	a2,0x2
ffffffffc0209df2:	ba260613          	addi	a2,a2,-1118 # ffffffffc020b990 <commands+0x210>
ffffffffc0209df6:	16500593          	li	a1,357
ffffffffc0209dfa:	00005517          	auipc	a0,0x5
ffffffffc0209dfe:	0d650513          	addi	a0,a0,214 # ffffffffc020eed0 <dev_node_ops+0x5e0>
ffffffffc0209e02:	e9cf60ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0209e06:	00005697          	auipc	a3,0x5
ffffffffc0209e0a:	1ca68693          	addi	a3,a3,458 # ffffffffc020efd0 <dev_node_ops+0x6e0>
ffffffffc0209e0e:	00002617          	auipc	a2,0x2
ffffffffc0209e12:	b8260613          	addi	a2,a2,-1150 # ffffffffc020b990 <commands+0x210>
ffffffffc0209e16:	11400593          	li	a1,276
ffffffffc0209e1a:	00005517          	auipc	a0,0x5
ffffffffc0209e1e:	0b650513          	addi	a0,a0,182 # ffffffffc020eed0 <dev_node_ops+0x5e0>
ffffffffc0209e22:	e7cf60ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc0209e26:	00005697          	auipc	a3,0x5
ffffffffc0209e2a:	1f268693          	addi	a3,a3,498 # ffffffffc020f018 <dev_node_ops+0x728>
ffffffffc0209e2e:	00002617          	auipc	a2,0x2
ffffffffc0209e32:	b6260613          	addi	a2,a2,-1182 # ffffffffc020b990 <commands+0x210>
ffffffffc0209e36:	11d00593          	li	a1,285
ffffffffc0209e3a:	00005517          	auipc	a0,0x5
ffffffffc0209e3e:	09650513          	addi	a0,a0,150 # ffffffffc020eed0 <dev_node_ops+0x5e0>
ffffffffc0209e42:	e5cf60ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc0209e46 <sfs_io_nolock>:
ffffffffc0209e46:	7175                	addi	sp,sp,-144
ffffffffc0209e48:	f0d2                	sd	s4,96(sp)
ffffffffc0209e4a:	8a2e                	mv	s4,a1
ffffffffc0209e4c:	618c                	ld	a1,0(a1)
ffffffffc0209e4e:	e506                	sd	ra,136(sp)
ffffffffc0209e50:	e122                	sd	s0,128(sp)
ffffffffc0209e52:	0045d883          	lhu	a7,4(a1)
ffffffffc0209e56:	fca6                	sd	s1,120(sp)
ffffffffc0209e58:	f8ca                	sd	s2,112(sp)
ffffffffc0209e5a:	f4ce                	sd	s3,104(sp)
ffffffffc0209e5c:	ecd6                	sd	s5,88(sp)
ffffffffc0209e5e:	e8da                	sd	s6,80(sp)
ffffffffc0209e60:	e4de                	sd	s7,72(sp)
ffffffffc0209e62:	e0e2                	sd	s8,64(sp)
ffffffffc0209e64:	fc66                	sd	s9,56(sp)
ffffffffc0209e66:	f86a                	sd	s10,48(sp)
ffffffffc0209e68:	f46e                	sd	s11,40(sp)
ffffffffc0209e6a:	4809                	li	a6,2
ffffffffc0209e6c:	19088763          	beq	a7,a6,ffffffffc0209ffa <sfs_io_nolock+0x1b4>
ffffffffc0209e70:	00073a83          	ld	s5,0(a4) # 4000 <_binary_bin_swap_img_size-0x3d00>
ffffffffc0209e74:	8c3a                	mv	s8,a4
ffffffffc0209e76:	000c3023          	sd	zero,0(s8)
ffffffffc0209e7a:	08000737          	lui	a4,0x8000
ffffffffc0209e7e:	84b6                	mv	s1,a3
ffffffffc0209e80:	8d36                	mv	s10,a3
ffffffffc0209e82:	9ab6                	add	s5,s5,a3
ffffffffc0209e84:	16e6f963          	bgeu	a3,a4,ffffffffc0209ff6 <sfs_io_nolock+0x1b0>
ffffffffc0209e88:	16dac763          	blt	s5,a3,ffffffffc0209ff6 <sfs_io_nolock+0x1b0>
ffffffffc0209e8c:	892a                	mv	s2,a0
ffffffffc0209e8e:	4501                	li	a0,0
ffffffffc0209e90:	0d568163          	beq	a3,s5,ffffffffc0209f52 <sfs_io_nolock+0x10c>
ffffffffc0209e94:	8432                	mv	s0,a2
ffffffffc0209e96:	01577463          	bgeu	a4,s5,ffffffffc0209e9e <sfs_io_nolock+0x58>
ffffffffc0209e9a:	08000ab7          	lui	s5,0x8000
ffffffffc0209e9e:	cbe9                	beqz	a5,ffffffffc0209f70 <sfs_io_nolock+0x12a>
ffffffffc0209ea0:	00001797          	auipc	a5,0x1
ffffffffc0209ea4:	f0478793          	addi	a5,a5,-252 # ffffffffc020ada4 <sfs_wbuf>
ffffffffc0209ea8:	00001c97          	auipc	s9,0x1
ffffffffc0209eac:	e1cc8c93          	addi	s9,s9,-484 # ffffffffc020acc4 <sfs_wblock>
ffffffffc0209eb0:	e03e                	sd	a5,0(sp)
ffffffffc0209eb2:	6705                	lui	a4,0x1
ffffffffc0209eb4:	40c4dd93          	srai	s11,s1,0xc
ffffffffc0209eb8:	40cadb13          	srai	s6,s5,0xc
ffffffffc0209ebc:	fff70b93          	addi	s7,a4,-1 # fff <_binary_bin_swap_img_size-0x6d01>
ffffffffc0209ec0:	41bb07bb          	subw	a5,s6,s11
ffffffffc0209ec4:	0174fbb3          	and	s7,s1,s7
ffffffffc0209ec8:	8b3e                	mv	s6,a5
ffffffffc0209eca:	2d81                	sext.w	s11,s11
ffffffffc0209ecc:	89de                	mv	s3,s7
ffffffffc0209ece:	020b8b63          	beqz	s7,ffffffffc0209f04 <sfs_io_nolock+0xbe>
ffffffffc0209ed2:	409a89b3          	sub	s3,s5,s1
ffffffffc0209ed6:	efd5                	bnez	a5,ffffffffc0209f92 <sfs_io_nolock+0x14c>
ffffffffc0209ed8:	0874                	addi	a3,sp,28
ffffffffc0209eda:	866e                	mv	a2,s11
ffffffffc0209edc:	85d2                	mv	a1,s4
ffffffffc0209ede:	854a                	mv	a0,s2
ffffffffc0209ee0:	e43e                	sd	a5,8(sp)
ffffffffc0209ee2:	d0dff0ef          	jal	ra,ffffffffc0209bee <sfs_bmap_load_nolock>
ffffffffc0209ee6:	e161                	bnez	a0,ffffffffc0209fa6 <sfs_io_nolock+0x160>
ffffffffc0209ee8:	46f2                	lw	a3,28(sp)
ffffffffc0209eea:	6782                	ld	a5,0(sp)
ffffffffc0209eec:	875e                	mv	a4,s7
ffffffffc0209eee:	864e                	mv	a2,s3
ffffffffc0209ef0:	85a2                	mv	a1,s0
ffffffffc0209ef2:	854a                	mv	a0,s2
ffffffffc0209ef4:	9782                	jalr	a5
ffffffffc0209ef6:	e945                	bnez	a0,ffffffffc0209fa6 <sfs_io_nolock+0x160>
ffffffffc0209ef8:	67a2                	ld	a5,8(sp)
ffffffffc0209efa:	cf85                	beqz	a5,ffffffffc0209f32 <sfs_io_nolock+0xec>
ffffffffc0209efc:	944e                	add	s0,s0,s3
ffffffffc0209efe:	2d85                	addiw	s11,s11,1
ffffffffc0209f00:	fffb079b          	addiw	a5,s6,-1
ffffffffc0209f04:	cfd5                	beqz	a5,ffffffffc0209fc0 <sfs_io_nolock+0x17a>
ffffffffc0209f06:	01b78bbb          	addw	s7,a5,s11
ffffffffc0209f0a:	6b05                	lui	s6,0x1
ffffffffc0209f0c:	a821                	j	ffffffffc0209f24 <sfs_io_nolock+0xde>
ffffffffc0209f0e:	4672                	lw	a2,28(sp)
ffffffffc0209f10:	4685                	li	a3,1
ffffffffc0209f12:	85a2                	mv	a1,s0
ffffffffc0209f14:	854a                	mv	a0,s2
ffffffffc0209f16:	9c82                	jalr	s9
ffffffffc0209f18:	ed09                	bnez	a0,ffffffffc0209f32 <sfs_io_nolock+0xec>
ffffffffc0209f1a:	2d85                	addiw	s11,s11,1
ffffffffc0209f1c:	99da                	add	s3,s3,s6
ffffffffc0209f1e:	945a                	add	s0,s0,s6
ffffffffc0209f20:	0b7d8163          	beq	s11,s7,ffffffffc0209fc2 <sfs_io_nolock+0x17c>
ffffffffc0209f24:	0874                	addi	a3,sp,28
ffffffffc0209f26:	866e                	mv	a2,s11
ffffffffc0209f28:	85d2                	mv	a1,s4
ffffffffc0209f2a:	854a                	mv	a0,s2
ffffffffc0209f2c:	cc3ff0ef          	jal	ra,ffffffffc0209bee <sfs_bmap_load_nolock>
ffffffffc0209f30:	dd79                	beqz	a0,ffffffffc0209f0e <sfs_io_nolock+0xc8>
ffffffffc0209f32:	01348d33          	add	s10,s1,s3
ffffffffc0209f36:	000a3783          	ld	a5,0(s4)
ffffffffc0209f3a:	013c3023          	sd	s3,0(s8)
ffffffffc0209f3e:	0007e703          	lwu	a4,0(a5)
ffffffffc0209f42:	01a77863          	bgeu	a4,s10,ffffffffc0209f52 <sfs_io_nolock+0x10c>
ffffffffc0209f46:	013484bb          	addw	s1,s1,s3
ffffffffc0209f4a:	c384                	sw	s1,0(a5)
ffffffffc0209f4c:	4785                	li	a5,1
ffffffffc0209f4e:	00fa3823          	sd	a5,16(s4)
ffffffffc0209f52:	60aa                	ld	ra,136(sp)
ffffffffc0209f54:	640a                	ld	s0,128(sp)
ffffffffc0209f56:	74e6                	ld	s1,120(sp)
ffffffffc0209f58:	7946                	ld	s2,112(sp)
ffffffffc0209f5a:	79a6                	ld	s3,104(sp)
ffffffffc0209f5c:	7a06                	ld	s4,96(sp)
ffffffffc0209f5e:	6ae6                	ld	s5,88(sp)
ffffffffc0209f60:	6b46                	ld	s6,80(sp)
ffffffffc0209f62:	6ba6                	ld	s7,72(sp)
ffffffffc0209f64:	6c06                	ld	s8,64(sp)
ffffffffc0209f66:	7ce2                	ld	s9,56(sp)
ffffffffc0209f68:	7d42                	ld	s10,48(sp)
ffffffffc0209f6a:	7da2                	ld	s11,40(sp)
ffffffffc0209f6c:	6149                	addi	sp,sp,144
ffffffffc0209f6e:	8082                	ret
ffffffffc0209f70:	0005e783          	lwu	a5,0(a1)
ffffffffc0209f74:	4501                	li	a0,0
ffffffffc0209f76:	fcf4dee3          	bge	s1,a5,ffffffffc0209f52 <sfs_io_nolock+0x10c>
ffffffffc0209f7a:	0357c863          	blt	a5,s5,ffffffffc0209faa <sfs_io_nolock+0x164>
ffffffffc0209f7e:	00001797          	auipc	a5,0x1
ffffffffc0209f82:	da678793          	addi	a5,a5,-602 # ffffffffc020ad24 <sfs_rbuf>
ffffffffc0209f86:	00001c97          	auipc	s9,0x1
ffffffffc0209f8a:	cdec8c93          	addi	s9,s9,-802 # ffffffffc020ac64 <sfs_rblock>
ffffffffc0209f8e:	e03e                	sd	a5,0(sp)
ffffffffc0209f90:	b70d                	j	ffffffffc0209eb2 <sfs_io_nolock+0x6c>
ffffffffc0209f92:	0874                	addi	a3,sp,28
ffffffffc0209f94:	866e                	mv	a2,s11
ffffffffc0209f96:	85d2                	mv	a1,s4
ffffffffc0209f98:	854a                	mv	a0,s2
ffffffffc0209f9a:	417709b3          	sub	s3,a4,s7
ffffffffc0209f9e:	e43e                	sd	a5,8(sp)
ffffffffc0209fa0:	c4fff0ef          	jal	ra,ffffffffc0209bee <sfs_bmap_load_nolock>
ffffffffc0209fa4:	d131                	beqz	a0,ffffffffc0209ee8 <sfs_io_nolock+0xa2>
ffffffffc0209fa6:	4981                	li	s3,0
ffffffffc0209fa8:	b779                	j	ffffffffc0209f36 <sfs_io_nolock+0xf0>
ffffffffc0209faa:	8abe                	mv	s5,a5
ffffffffc0209fac:	00001797          	auipc	a5,0x1
ffffffffc0209fb0:	d7878793          	addi	a5,a5,-648 # ffffffffc020ad24 <sfs_rbuf>
ffffffffc0209fb4:	00001c97          	auipc	s9,0x1
ffffffffc0209fb8:	cb0c8c93          	addi	s9,s9,-848 # ffffffffc020ac64 <sfs_rblock>
ffffffffc0209fbc:	e03e                	sd	a5,0(sp)
ffffffffc0209fbe:	bdd5                	j	ffffffffc0209eb2 <sfs_io_nolock+0x6c>
ffffffffc0209fc0:	8bee                	mv	s7,s11
ffffffffc0209fc2:	1ad2                	slli	s5,s5,0x34
ffffffffc0209fc4:	034adb13          	srli	s6,s5,0x34
ffffffffc0209fc8:	000a9663          	bnez	s5,ffffffffc0209fd4 <sfs_io_nolock+0x18e>
ffffffffc0209fcc:	01348d33          	add	s10,s1,s3
ffffffffc0209fd0:	4501                	li	a0,0
ffffffffc0209fd2:	b795                	j	ffffffffc0209f36 <sfs_io_nolock+0xf0>
ffffffffc0209fd4:	0874                	addi	a3,sp,28
ffffffffc0209fd6:	865e                	mv	a2,s7
ffffffffc0209fd8:	85d2                	mv	a1,s4
ffffffffc0209fda:	854a                	mv	a0,s2
ffffffffc0209fdc:	c13ff0ef          	jal	ra,ffffffffc0209bee <sfs_bmap_load_nolock>
ffffffffc0209fe0:	f929                	bnez	a0,ffffffffc0209f32 <sfs_io_nolock+0xec>
ffffffffc0209fe2:	46f2                	lw	a3,28(sp)
ffffffffc0209fe4:	6782                	ld	a5,0(sp)
ffffffffc0209fe6:	4701                	li	a4,0
ffffffffc0209fe8:	865a                	mv	a2,s6
ffffffffc0209fea:	85a2                	mv	a1,s0
ffffffffc0209fec:	854a                	mv	a0,s2
ffffffffc0209fee:	9782                	jalr	a5
ffffffffc0209ff0:	f129                	bnez	a0,ffffffffc0209f32 <sfs_io_nolock+0xec>
ffffffffc0209ff2:	99da                	add	s3,s3,s6
ffffffffc0209ff4:	bf3d                	j	ffffffffc0209f32 <sfs_io_nolock+0xec>
ffffffffc0209ff6:	5575                	li	a0,-3
ffffffffc0209ff8:	bfa9                	j	ffffffffc0209f52 <sfs_io_nolock+0x10c>
ffffffffc0209ffa:	00005697          	auipc	a3,0x5
ffffffffc0209ffe:	04668693          	addi	a3,a3,70 # ffffffffc020f040 <dev_node_ops+0x750>
ffffffffc020a002:	00002617          	auipc	a2,0x2
ffffffffc020a006:	98e60613          	addi	a2,a2,-1650 # ffffffffc020b990 <commands+0x210>
ffffffffc020a00a:	20200593          	li	a1,514
ffffffffc020a00e:	00005517          	auipc	a0,0x5
ffffffffc020a012:	ec250513          	addi	a0,a0,-318 # ffffffffc020eed0 <dev_node_ops+0x5e0>
ffffffffc020a016:	c88f60ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc020a01a <sfs_read>:
ffffffffc020a01a:	7139                	addi	sp,sp,-64
ffffffffc020a01c:	f04a                	sd	s2,32(sp)
ffffffffc020a01e:	06853903          	ld	s2,104(a0)
ffffffffc020a022:	fc06                	sd	ra,56(sp)
ffffffffc020a024:	f822                	sd	s0,48(sp)
ffffffffc020a026:	f426                	sd	s1,40(sp)
ffffffffc020a028:	ec4e                	sd	s3,24(sp)
ffffffffc020a02a:	04090f63          	beqz	s2,ffffffffc020a088 <sfs_read+0x6e>
ffffffffc020a02e:	0b092783          	lw	a5,176(s2)
ffffffffc020a032:	ebb9                	bnez	a5,ffffffffc020a088 <sfs_read+0x6e>
ffffffffc020a034:	4d38                	lw	a4,88(a0)
ffffffffc020a036:	6785                	lui	a5,0x1
ffffffffc020a038:	23578793          	addi	a5,a5,565 # 1235 <_binary_bin_swap_img_size-0x6acb>
ffffffffc020a03c:	842a                	mv	s0,a0
ffffffffc020a03e:	06f71563          	bne	a4,a5,ffffffffc020a0a8 <sfs_read+0x8e>
ffffffffc020a042:	02050993          	addi	s3,a0,32
ffffffffc020a046:	854e                	mv	a0,s3
ffffffffc020a048:	84ae                	mv	s1,a1
ffffffffc020a04a:	d1afa0ef          	jal	ra,ffffffffc0204564 <down>
ffffffffc020a04e:	0184b803          	ld	a6,24(s1)
ffffffffc020a052:	6494                	ld	a3,8(s1)
ffffffffc020a054:	6090                	ld	a2,0(s1)
ffffffffc020a056:	85a2                	mv	a1,s0
ffffffffc020a058:	4781                	li	a5,0
ffffffffc020a05a:	0038                	addi	a4,sp,8
ffffffffc020a05c:	854a                	mv	a0,s2
ffffffffc020a05e:	e442                	sd	a6,8(sp)
ffffffffc020a060:	de7ff0ef          	jal	ra,ffffffffc0209e46 <sfs_io_nolock>
ffffffffc020a064:	65a2                	ld	a1,8(sp)
ffffffffc020a066:	842a                	mv	s0,a0
ffffffffc020a068:	ed81                	bnez	a1,ffffffffc020a080 <sfs_read+0x66>
ffffffffc020a06a:	854e                	mv	a0,s3
ffffffffc020a06c:	cf4fa0ef          	jal	ra,ffffffffc0204560 <up>
ffffffffc020a070:	70e2                	ld	ra,56(sp)
ffffffffc020a072:	8522                	mv	a0,s0
ffffffffc020a074:	7442                	ld	s0,48(sp)
ffffffffc020a076:	74a2                	ld	s1,40(sp)
ffffffffc020a078:	7902                	ld	s2,32(sp)
ffffffffc020a07a:	69e2                	ld	s3,24(sp)
ffffffffc020a07c:	6121                	addi	sp,sp,64
ffffffffc020a07e:	8082                	ret
ffffffffc020a080:	8526                	mv	a0,s1
ffffffffc020a082:	bd6fb0ef          	jal	ra,ffffffffc0205458 <iobuf_skip>
ffffffffc020a086:	b7d5                	j	ffffffffc020a06a <sfs_read+0x50>
ffffffffc020a088:	00005697          	auipc	a3,0x5
ffffffffc020a08c:	c4868693          	addi	a3,a3,-952 # ffffffffc020ecd0 <dev_node_ops+0x3e0>
ffffffffc020a090:	00002617          	auipc	a2,0x2
ffffffffc020a094:	90060613          	addi	a2,a2,-1792 # ffffffffc020b990 <commands+0x210>
ffffffffc020a098:	28000593          	li	a1,640
ffffffffc020a09c:	00005517          	auipc	a0,0x5
ffffffffc020a0a0:	e3450513          	addi	a0,a0,-460 # ffffffffc020eed0 <dev_node_ops+0x5e0>
ffffffffc020a0a4:	bfaf60ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc020a0a8:	869ff0ef          	jal	ra,ffffffffc0209910 <sfs_io.part.0>

ffffffffc020a0ac <sfs_write>:
ffffffffc020a0ac:	7139                	addi	sp,sp,-64
ffffffffc020a0ae:	f04a                	sd	s2,32(sp)
ffffffffc020a0b0:	06853903          	ld	s2,104(a0)
ffffffffc020a0b4:	fc06                	sd	ra,56(sp)
ffffffffc020a0b6:	f822                	sd	s0,48(sp)
ffffffffc020a0b8:	f426                	sd	s1,40(sp)
ffffffffc020a0ba:	ec4e                	sd	s3,24(sp)
ffffffffc020a0bc:	04090f63          	beqz	s2,ffffffffc020a11a <sfs_write+0x6e>
ffffffffc020a0c0:	0b092783          	lw	a5,176(s2)
ffffffffc020a0c4:	ebb9                	bnez	a5,ffffffffc020a11a <sfs_write+0x6e>
ffffffffc020a0c6:	4d38                	lw	a4,88(a0)
ffffffffc020a0c8:	6785                	lui	a5,0x1
ffffffffc020a0ca:	23578793          	addi	a5,a5,565 # 1235 <_binary_bin_swap_img_size-0x6acb>
ffffffffc020a0ce:	842a                	mv	s0,a0
ffffffffc020a0d0:	06f71563          	bne	a4,a5,ffffffffc020a13a <sfs_write+0x8e>
ffffffffc020a0d4:	02050993          	addi	s3,a0,32
ffffffffc020a0d8:	854e                	mv	a0,s3
ffffffffc020a0da:	84ae                	mv	s1,a1
ffffffffc020a0dc:	c88fa0ef          	jal	ra,ffffffffc0204564 <down>
ffffffffc020a0e0:	0184b803          	ld	a6,24(s1)
ffffffffc020a0e4:	6494                	ld	a3,8(s1)
ffffffffc020a0e6:	6090                	ld	a2,0(s1)
ffffffffc020a0e8:	85a2                	mv	a1,s0
ffffffffc020a0ea:	4785                	li	a5,1
ffffffffc020a0ec:	0038                	addi	a4,sp,8
ffffffffc020a0ee:	854a                	mv	a0,s2
ffffffffc020a0f0:	e442                	sd	a6,8(sp)
ffffffffc020a0f2:	d55ff0ef          	jal	ra,ffffffffc0209e46 <sfs_io_nolock>
ffffffffc020a0f6:	65a2                	ld	a1,8(sp)
ffffffffc020a0f8:	842a                	mv	s0,a0
ffffffffc020a0fa:	ed81                	bnez	a1,ffffffffc020a112 <sfs_write+0x66>
ffffffffc020a0fc:	854e                	mv	a0,s3
ffffffffc020a0fe:	c62fa0ef          	jal	ra,ffffffffc0204560 <up>
ffffffffc020a102:	70e2                	ld	ra,56(sp)
ffffffffc020a104:	8522                	mv	a0,s0
ffffffffc020a106:	7442                	ld	s0,48(sp)
ffffffffc020a108:	74a2                	ld	s1,40(sp)
ffffffffc020a10a:	7902                	ld	s2,32(sp)
ffffffffc020a10c:	69e2                	ld	s3,24(sp)
ffffffffc020a10e:	6121                	addi	sp,sp,64
ffffffffc020a110:	8082                	ret
ffffffffc020a112:	8526                	mv	a0,s1
ffffffffc020a114:	b44fb0ef          	jal	ra,ffffffffc0205458 <iobuf_skip>
ffffffffc020a118:	b7d5                	j	ffffffffc020a0fc <sfs_write+0x50>
ffffffffc020a11a:	00005697          	auipc	a3,0x5
ffffffffc020a11e:	bb668693          	addi	a3,a3,-1098 # ffffffffc020ecd0 <dev_node_ops+0x3e0>
ffffffffc020a122:	00002617          	auipc	a2,0x2
ffffffffc020a126:	86e60613          	addi	a2,a2,-1938 # ffffffffc020b990 <commands+0x210>
ffffffffc020a12a:	28000593          	li	a1,640
ffffffffc020a12e:	00005517          	auipc	a0,0x5
ffffffffc020a132:	da250513          	addi	a0,a0,-606 # ffffffffc020eed0 <dev_node_ops+0x5e0>
ffffffffc020a136:	b68f60ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc020a13a:	fd6ff0ef          	jal	ra,ffffffffc0209910 <sfs_io.part.0>

ffffffffc020a13e <sfs_dirent_read_nolock>:
ffffffffc020a13e:	6198                	ld	a4,0(a1)
ffffffffc020a140:	7179                	addi	sp,sp,-48
ffffffffc020a142:	f406                	sd	ra,40(sp)
ffffffffc020a144:	00475883          	lhu	a7,4(a4)
ffffffffc020a148:	f022                	sd	s0,32(sp)
ffffffffc020a14a:	ec26                	sd	s1,24(sp)
ffffffffc020a14c:	4809                	li	a6,2
ffffffffc020a14e:	05089b63          	bne	a7,a6,ffffffffc020a1a4 <sfs_dirent_read_nolock+0x66>
ffffffffc020a152:	4718                	lw	a4,8(a4)
ffffffffc020a154:	87b2                	mv	a5,a2
ffffffffc020a156:	2601                	sext.w	a2,a2
ffffffffc020a158:	04e7f663          	bgeu	a5,a4,ffffffffc020a1a4 <sfs_dirent_read_nolock+0x66>
ffffffffc020a15c:	84b6                	mv	s1,a3
ffffffffc020a15e:	0074                	addi	a3,sp,12
ffffffffc020a160:	842a                	mv	s0,a0
ffffffffc020a162:	a8dff0ef          	jal	ra,ffffffffc0209bee <sfs_bmap_load_nolock>
ffffffffc020a166:	c511                	beqz	a0,ffffffffc020a172 <sfs_dirent_read_nolock+0x34>
ffffffffc020a168:	70a2                	ld	ra,40(sp)
ffffffffc020a16a:	7402                	ld	s0,32(sp)
ffffffffc020a16c:	64e2                	ld	s1,24(sp)
ffffffffc020a16e:	6145                	addi	sp,sp,48
ffffffffc020a170:	8082                	ret
ffffffffc020a172:	45b2                	lw	a1,12(sp)
ffffffffc020a174:	4054                	lw	a3,4(s0)
ffffffffc020a176:	c5b9                	beqz	a1,ffffffffc020a1c4 <sfs_dirent_read_nolock+0x86>
ffffffffc020a178:	04d5f663          	bgeu	a1,a3,ffffffffc020a1c4 <sfs_dirent_read_nolock+0x86>
ffffffffc020a17c:	7c08                	ld	a0,56(s0)
ffffffffc020a17e:	ea9fe0ef          	jal	ra,ffffffffc0209026 <bitmap_test>
ffffffffc020a182:	ed31                	bnez	a0,ffffffffc020a1de <sfs_dirent_read_nolock+0xa0>
ffffffffc020a184:	46b2                	lw	a3,12(sp)
ffffffffc020a186:	4701                	li	a4,0
ffffffffc020a188:	10400613          	li	a2,260
ffffffffc020a18c:	85a6                	mv	a1,s1
ffffffffc020a18e:	8522                	mv	a0,s0
ffffffffc020a190:	395000ef          	jal	ra,ffffffffc020ad24 <sfs_rbuf>
ffffffffc020a194:	f971                	bnez	a0,ffffffffc020a168 <sfs_dirent_read_nolock+0x2a>
ffffffffc020a196:	100481a3          	sb	zero,259(s1)
ffffffffc020a19a:	70a2                	ld	ra,40(sp)
ffffffffc020a19c:	7402                	ld	s0,32(sp)
ffffffffc020a19e:	64e2                	ld	s1,24(sp)
ffffffffc020a1a0:	6145                	addi	sp,sp,48
ffffffffc020a1a2:	8082                	ret
ffffffffc020a1a4:	00005697          	auipc	a3,0x5
ffffffffc020a1a8:	ebc68693          	addi	a3,a3,-324 # ffffffffc020f060 <dev_node_ops+0x770>
ffffffffc020a1ac:	00001617          	auipc	a2,0x1
ffffffffc020a1b0:	7e460613          	addi	a2,a2,2020 # ffffffffc020b990 <commands+0x210>
ffffffffc020a1b4:	18600593          	li	a1,390
ffffffffc020a1b8:	00005517          	auipc	a0,0x5
ffffffffc020a1bc:	d1850513          	addi	a0,a0,-744 # ffffffffc020eed0 <dev_node_ops+0x5e0>
ffffffffc020a1c0:	adef60ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc020a1c4:	872e                	mv	a4,a1
ffffffffc020a1c6:	00005617          	auipc	a2,0x5
ffffffffc020a1ca:	d3a60613          	addi	a2,a2,-710 # ffffffffc020ef00 <dev_node_ops+0x610>
ffffffffc020a1ce:	05300593          	li	a1,83
ffffffffc020a1d2:	00005517          	auipc	a0,0x5
ffffffffc020a1d6:	cfe50513          	addi	a0,a0,-770 # ffffffffc020eed0 <dev_node_ops+0x5e0>
ffffffffc020a1da:	ac4f60ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc020a1de:	00005697          	auipc	a3,0x5
ffffffffc020a1e2:	d5a68693          	addi	a3,a3,-678 # ffffffffc020ef38 <dev_node_ops+0x648>
ffffffffc020a1e6:	00001617          	auipc	a2,0x1
ffffffffc020a1ea:	7aa60613          	addi	a2,a2,1962 # ffffffffc020b990 <commands+0x210>
ffffffffc020a1ee:	18d00593          	li	a1,397
ffffffffc020a1f2:	00005517          	auipc	a0,0x5
ffffffffc020a1f6:	cde50513          	addi	a0,a0,-802 # ffffffffc020eed0 <dev_node_ops+0x5e0>
ffffffffc020a1fa:	aa4f60ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc020a1fe <sfs_getdirentry>:
ffffffffc020a1fe:	715d                	addi	sp,sp,-80
ffffffffc020a200:	ec56                	sd	s5,24(sp)
ffffffffc020a202:	8aaa                	mv	s5,a0
ffffffffc020a204:	10400513          	li	a0,260
ffffffffc020a208:	e85a                	sd	s6,16(sp)
ffffffffc020a20a:	e486                	sd	ra,72(sp)
ffffffffc020a20c:	e0a2                	sd	s0,64(sp)
ffffffffc020a20e:	fc26                	sd	s1,56(sp)
ffffffffc020a210:	f84a                	sd	s2,48(sp)
ffffffffc020a212:	f44e                	sd	s3,40(sp)
ffffffffc020a214:	f052                	sd	s4,32(sp)
ffffffffc020a216:	e45e                	sd	s7,8(sp)
ffffffffc020a218:	e062                	sd	s8,0(sp)
ffffffffc020a21a:	8b2e                	mv	s6,a1
ffffffffc020a21c:	d73f70ef          	jal	ra,ffffffffc0201f8e <kmalloc>
ffffffffc020a220:	cd61                	beqz	a0,ffffffffc020a2f8 <sfs_getdirentry+0xfa>
ffffffffc020a222:	068abb83          	ld	s7,104(s5) # 8000068 <_binary_bin_sfs_img_size+0x7f8ad68>
ffffffffc020a226:	0c0b8b63          	beqz	s7,ffffffffc020a2fc <sfs_getdirentry+0xfe>
ffffffffc020a22a:	0b0ba783          	lw	a5,176(s7) # 10b0 <_binary_bin_swap_img_size-0x6c50>
ffffffffc020a22e:	e7f9                	bnez	a5,ffffffffc020a2fc <sfs_getdirentry+0xfe>
ffffffffc020a230:	058aa703          	lw	a4,88(s5)
ffffffffc020a234:	6785                	lui	a5,0x1
ffffffffc020a236:	23578793          	addi	a5,a5,565 # 1235 <_binary_bin_swap_img_size-0x6acb>
ffffffffc020a23a:	0ef71163          	bne	a4,a5,ffffffffc020a31c <sfs_getdirentry+0x11e>
ffffffffc020a23e:	008b3983          	ld	s3,8(s6) # 1008 <_binary_bin_swap_img_size-0x6cf8>
ffffffffc020a242:	892a                	mv	s2,a0
ffffffffc020a244:	0a09c163          	bltz	s3,ffffffffc020a2e6 <sfs_getdirentry+0xe8>
ffffffffc020a248:	0ff9f793          	zext.b	a5,s3
ffffffffc020a24c:	efc9                	bnez	a5,ffffffffc020a2e6 <sfs_getdirentry+0xe8>
ffffffffc020a24e:	000ab783          	ld	a5,0(s5)
ffffffffc020a252:	0089d993          	srli	s3,s3,0x8
ffffffffc020a256:	2981                	sext.w	s3,s3
ffffffffc020a258:	479c                	lw	a5,8(a5)
ffffffffc020a25a:	0937eb63          	bltu	a5,s3,ffffffffc020a2f0 <sfs_getdirentry+0xf2>
ffffffffc020a25e:	020a8c13          	addi	s8,s5,32
ffffffffc020a262:	8562                	mv	a0,s8
ffffffffc020a264:	b00fa0ef          	jal	ra,ffffffffc0204564 <down>
ffffffffc020a268:	000ab783          	ld	a5,0(s5)
ffffffffc020a26c:	0087aa03          	lw	s4,8(a5)
ffffffffc020a270:	07405663          	blez	s4,ffffffffc020a2dc <sfs_getdirentry+0xde>
ffffffffc020a274:	4481                	li	s1,0
ffffffffc020a276:	a811                	j	ffffffffc020a28a <sfs_getdirentry+0x8c>
ffffffffc020a278:	00092783          	lw	a5,0(s2)
ffffffffc020a27c:	c781                	beqz	a5,ffffffffc020a284 <sfs_getdirentry+0x86>
ffffffffc020a27e:	02098263          	beqz	s3,ffffffffc020a2a2 <sfs_getdirentry+0xa4>
ffffffffc020a282:	39fd                	addiw	s3,s3,-1
ffffffffc020a284:	2485                	addiw	s1,s1,1
ffffffffc020a286:	049a0b63          	beq	s4,s1,ffffffffc020a2dc <sfs_getdirentry+0xde>
ffffffffc020a28a:	86ca                	mv	a3,s2
ffffffffc020a28c:	8626                	mv	a2,s1
ffffffffc020a28e:	85d6                	mv	a1,s5
ffffffffc020a290:	855e                	mv	a0,s7
ffffffffc020a292:	eadff0ef          	jal	ra,ffffffffc020a13e <sfs_dirent_read_nolock>
ffffffffc020a296:	842a                	mv	s0,a0
ffffffffc020a298:	d165                	beqz	a0,ffffffffc020a278 <sfs_getdirentry+0x7a>
ffffffffc020a29a:	8562                	mv	a0,s8
ffffffffc020a29c:	ac4fa0ef          	jal	ra,ffffffffc0204560 <up>
ffffffffc020a2a0:	a831                	j	ffffffffc020a2bc <sfs_getdirentry+0xbe>
ffffffffc020a2a2:	8562                	mv	a0,s8
ffffffffc020a2a4:	abcfa0ef          	jal	ra,ffffffffc0204560 <up>
ffffffffc020a2a8:	4701                	li	a4,0
ffffffffc020a2aa:	4685                	li	a3,1
ffffffffc020a2ac:	10000613          	li	a2,256
ffffffffc020a2b0:	00490593          	addi	a1,s2,4
ffffffffc020a2b4:	855a                	mv	a0,s6
ffffffffc020a2b6:	936fb0ef          	jal	ra,ffffffffc02053ec <iobuf_move>
ffffffffc020a2ba:	842a                	mv	s0,a0
ffffffffc020a2bc:	854a                	mv	a0,s2
ffffffffc020a2be:	d81f70ef          	jal	ra,ffffffffc020203e <kfree>
ffffffffc020a2c2:	60a6                	ld	ra,72(sp)
ffffffffc020a2c4:	8522                	mv	a0,s0
ffffffffc020a2c6:	6406                	ld	s0,64(sp)
ffffffffc020a2c8:	74e2                	ld	s1,56(sp)
ffffffffc020a2ca:	7942                	ld	s2,48(sp)
ffffffffc020a2cc:	79a2                	ld	s3,40(sp)
ffffffffc020a2ce:	7a02                	ld	s4,32(sp)
ffffffffc020a2d0:	6ae2                	ld	s5,24(sp)
ffffffffc020a2d2:	6b42                	ld	s6,16(sp)
ffffffffc020a2d4:	6ba2                	ld	s7,8(sp)
ffffffffc020a2d6:	6c02                	ld	s8,0(sp)
ffffffffc020a2d8:	6161                	addi	sp,sp,80
ffffffffc020a2da:	8082                	ret
ffffffffc020a2dc:	8562                	mv	a0,s8
ffffffffc020a2de:	5441                	li	s0,-16
ffffffffc020a2e0:	a80fa0ef          	jal	ra,ffffffffc0204560 <up>
ffffffffc020a2e4:	bfe1                	j	ffffffffc020a2bc <sfs_getdirentry+0xbe>
ffffffffc020a2e6:	854a                	mv	a0,s2
ffffffffc020a2e8:	d57f70ef          	jal	ra,ffffffffc020203e <kfree>
ffffffffc020a2ec:	5475                	li	s0,-3
ffffffffc020a2ee:	bfd1                	j	ffffffffc020a2c2 <sfs_getdirentry+0xc4>
ffffffffc020a2f0:	d4ff70ef          	jal	ra,ffffffffc020203e <kfree>
ffffffffc020a2f4:	5441                	li	s0,-16
ffffffffc020a2f6:	b7f1                	j	ffffffffc020a2c2 <sfs_getdirentry+0xc4>
ffffffffc020a2f8:	5471                	li	s0,-4
ffffffffc020a2fa:	b7e1                	j	ffffffffc020a2c2 <sfs_getdirentry+0xc4>
ffffffffc020a2fc:	00005697          	auipc	a3,0x5
ffffffffc020a300:	9d468693          	addi	a3,a3,-1580 # ffffffffc020ecd0 <dev_node_ops+0x3e0>
ffffffffc020a304:	00001617          	auipc	a2,0x1
ffffffffc020a308:	68c60613          	addi	a2,a2,1676 # ffffffffc020b990 <commands+0x210>
ffffffffc020a30c:	32300593          	li	a1,803
ffffffffc020a310:	00005517          	auipc	a0,0x5
ffffffffc020a314:	bc050513          	addi	a0,a0,-1088 # ffffffffc020eed0 <dev_node_ops+0x5e0>
ffffffffc020a318:	986f60ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc020a31c:	00005697          	auipc	a3,0x5
ffffffffc020a320:	b7c68693          	addi	a3,a3,-1156 # ffffffffc020ee98 <dev_node_ops+0x5a8>
ffffffffc020a324:	00001617          	auipc	a2,0x1
ffffffffc020a328:	66c60613          	addi	a2,a2,1644 # ffffffffc020b990 <commands+0x210>
ffffffffc020a32c:	32400593          	li	a1,804
ffffffffc020a330:	00005517          	auipc	a0,0x5
ffffffffc020a334:	ba050513          	addi	a0,a0,-1120 # ffffffffc020eed0 <dev_node_ops+0x5e0>
ffffffffc020a338:	966f60ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc020a33c <sfs_dirent_search_nolock.constprop.0>:
ffffffffc020a33c:	715d                	addi	sp,sp,-80
ffffffffc020a33e:	f052                	sd	s4,32(sp)
ffffffffc020a340:	8a2a                	mv	s4,a0
ffffffffc020a342:	8532                	mv	a0,a2
ffffffffc020a344:	f44e                	sd	s3,40(sp)
ffffffffc020a346:	e85a                	sd	s6,16(sp)
ffffffffc020a348:	e45e                	sd	s7,8(sp)
ffffffffc020a34a:	e486                	sd	ra,72(sp)
ffffffffc020a34c:	e0a2                	sd	s0,64(sp)
ffffffffc020a34e:	fc26                	sd	s1,56(sp)
ffffffffc020a350:	f84a                	sd	s2,48(sp)
ffffffffc020a352:	ec56                	sd	s5,24(sp)
ffffffffc020a354:	e062                	sd	s8,0(sp)
ffffffffc020a356:	8b32                	mv	s6,a2
ffffffffc020a358:	89ae                	mv	s3,a1
ffffffffc020a35a:	8bb6                	mv	s7,a3
ffffffffc020a35c:	0aa010ef          	jal	ra,ffffffffc020b406 <strlen>
ffffffffc020a360:	0ff00793          	li	a5,255
ffffffffc020a364:	06a7ef63          	bltu	a5,a0,ffffffffc020a3e2 <sfs_dirent_search_nolock.constprop.0+0xa6>
ffffffffc020a368:	10400513          	li	a0,260
ffffffffc020a36c:	c23f70ef          	jal	ra,ffffffffc0201f8e <kmalloc>
ffffffffc020a370:	892a                	mv	s2,a0
ffffffffc020a372:	c535                	beqz	a0,ffffffffc020a3de <sfs_dirent_search_nolock.constprop.0+0xa2>
ffffffffc020a374:	0009b783          	ld	a5,0(s3)
ffffffffc020a378:	0087aa83          	lw	s5,8(a5)
ffffffffc020a37c:	05505a63          	blez	s5,ffffffffc020a3d0 <sfs_dirent_search_nolock.constprop.0+0x94>
ffffffffc020a380:	4481                	li	s1,0
ffffffffc020a382:	00450c13          	addi	s8,a0,4
ffffffffc020a386:	a829                	j	ffffffffc020a3a0 <sfs_dirent_search_nolock.constprop.0+0x64>
ffffffffc020a388:	00092783          	lw	a5,0(s2)
ffffffffc020a38c:	c799                	beqz	a5,ffffffffc020a39a <sfs_dirent_search_nolock.constprop.0+0x5e>
ffffffffc020a38e:	85e2                	mv	a1,s8
ffffffffc020a390:	855a                	mv	a0,s6
ffffffffc020a392:	0bc010ef          	jal	ra,ffffffffc020b44e <strcmp>
ffffffffc020a396:	842a                	mv	s0,a0
ffffffffc020a398:	cd15                	beqz	a0,ffffffffc020a3d4 <sfs_dirent_search_nolock.constprop.0+0x98>
ffffffffc020a39a:	2485                	addiw	s1,s1,1
ffffffffc020a39c:	029a8a63          	beq	s5,s1,ffffffffc020a3d0 <sfs_dirent_search_nolock.constprop.0+0x94>
ffffffffc020a3a0:	86ca                	mv	a3,s2
ffffffffc020a3a2:	8626                	mv	a2,s1
ffffffffc020a3a4:	85ce                	mv	a1,s3
ffffffffc020a3a6:	8552                	mv	a0,s4
ffffffffc020a3a8:	d97ff0ef          	jal	ra,ffffffffc020a13e <sfs_dirent_read_nolock>
ffffffffc020a3ac:	842a                	mv	s0,a0
ffffffffc020a3ae:	dd69                	beqz	a0,ffffffffc020a388 <sfs_dirent_search_nolock.constprop.0+0x4c>
ffffffffc020a3b0:	854a                	mv	a0,s2
ffffffffc020a3b2:	c8df70ef          	jal	ra,ffffffffc020203e <kfree>
ffffffffc020a3b6:	60a6                	ld	ra,72(sp)
ffffffffc020a3b8:	8522                	mv	a0,s0
ffffffffc020a3ba:	6406                	ld	s0,64(sp)
ffffffffc020a3bc:	74e2                	ld	s1,56(sp)
ffffffffc020a3be:	7942                	ld	s2,48(sp)
ffffffffc020a3c0:	79a2                	ld	s3,40(sp)
ffffffffc020a3c2:	7a02                	ld	s4,32(sp)
ffffffffc020a3c4:	6ae2                	ld	s5,24(sp)
ffffffffc020a3c6:	6b42                	ld	s6,16(sp)
ffffffffc020a3c8:	6ba2                	ld	s7,8(sp)
ffffffffc020a3ca:	6c02                	ld	s8,0(sp)
ffffffffc020a3cc:	6161                	addi	sp,sp,80
ffffffffc020a3ce:	8082                	ret
ffffffffc020a3d0:	5441                	li	s0,-16
ffffffffc020a3d2:	bff9                	j	ffffffffc020a3b0 <sfs_dirent_search_nolock.constprop.0+0x74>
ffffffffc020a3d4:	00092783          	lw	a5,0(s2)
ffffffffc020a3d8:	00fba023          	sw	a5,0(s7)
ffffffffc020a3dc:	bfd1                	j	ffffffffc020a3b0 <sfs_dirent_search_nolock.constprop.0+0x74>
ffffffffc020a3de:	5471                	li	s0,-4
ffffffffc020a3e0:	bfd9                	j	ffffffffc020a3b6 <sfs_dirent_search_nolock.constprop.0+0x7a>
ffffffffc020a3e2:	00005697          	auipc	a3,0x5
ffffffffc020a3e6:	cce68693          	addi	a3,a3,-818 # ffffffffc020f0b0 <dev_node_ops+0x7c0>
ffffffffc020a3ea:	00001617          	auipc	a2,0x1
ffffffffc020a3ee:	5a660613          	addi	a2,a2,1446 # ffffffffc020b990 <commands+0x210>
ffffffffc020a3f2:	19c00593          	li	a1,412
ffffffffc020a3f6:	00005517          	auipc	a0,0x5
ffffffffc020a3fa:	ada50513          	addi	a0,a0,-1318 # ffffffffc020eed0 <dev_node_ops+0x5e0>
ffffffffc020a3fe:	8a0f60ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc020a402 <sfs_truncfile>:
ffffffffc020a402:	7175                	addi	sp,sp,-144
ffffffffc020a404:	e506                	sd	ra,136(sp)
ffffffffc020a406:	e122                	sd	s0,128(sp)
ffffffffc020a408:	fca6                	sd	s1,120(sp)
ffffffffc020a40a:	f8ca                	sd	s2,112(sp)
ffffffffc020a40c:	f4ce                	sd	s3,104(sp)
ffffffffc020a40e:	f0d2                	sd	s4,96(sp)
ffffffffc020a410:	ecd6                	sd	s5,88(sp)
ffffffffc020a412:	e8da                	sd	s6,80(sp)
ffffffffc020a414:	e4de                	sd	s7,72(sp)
ffffffffc020a416:	e0e2                	sd	s8,64(sp)
ffffffffc020a418:	fc66                	sd	s9,56(sp)
ffffffffc020a41a:	f86a                	sd	s10,48(sp)
ffffffffc020a41c:	f46e                	sd	s11,40(sp)
ffffffffc020a41e:	080007b7          	lui	a5,0x8000
ffffffffc020a422:	16b7e463          	bltu	a5,a1,ffffffffc020a58a <sfs_truncfile+0x188>
ffffffffc020a426:	06853c83          	ld	s9,104(a0)
ffffffffc020a42a:	89aa                	mv	s3,a0
ffffffffc020a42c:	160c8163          	beqz	s9,ffffffffc020a58e <sfs_truncfile+0x18c>
ffffffffc020a430:	0b0ca783          	lw	a5,176(s9)
ffffffffc020a434:	14079d63          	bnez	a5,ffffffffc020a58e <sfs_truncfile+0x18c>
ffffffffc020a438:	4d38                	lw	a4,88(a0)
ffffffffc020a43a:	6405                	lui	s0,0x1
ffffffffc020a43c:	23540793          	addi	a5,s0,565 # 1235 <_binary_bin_swap_img_size-0x6acb>
ffffffffc020a440:	16f71763          	bne	a4,a5,ffffffffc020a5ae <sfs_truncfile+0x1ac>
ffffffffc020a444:	00053a83          	ld	s5,0(a0)
ffffffffc020a448:	147d                	addi	s0,s0,-1
ffffffffc020a44a:	942e                	add	s0,s0,a1
ffffffffc020a44c:	000ae783          	lwu	a5,0(s5)
ffffffffc020a450:	8031                	srli	s0,s0,0xc
ffffffffc020a452:	8a2e                	mv	s4,a1
ffffffffc020a454:	2401                	sext.w	s0,s0
ffffffffc020a456:	02b79763          	bne	a5,a1,ffffffffc020a484 <sfs_truncfile+0x82>
ffffffffc020a45a:	008aa783          	lw	a5,8(s5)
ffffffffc020a45e:	4901                	li	s2,0
ffffffffc020a460:	18879763          	bne	a5,s0,ffffffffc020a5ee <sfs_truncfile+0x1ec>
ffffffffc020a464:	60aa                	ld	ra,136(sp)
ffffffffc020a466:	640a                	ld	s0,128(sp)
ffffffffc020a468:	74e6                	ld	s1,120(sp)
ffffffffc020a46a:	79a6                	ld	s3,104(sp)
ffffffffc020a46c:	7a06                	ld	s4,96(sp)
ffffffffc020a46e:	6ae6                	ld	s5,88(sp)
ffffffffc020a470:	6b46                	ld	s6,80(sp)
ffffffffc020a472:	6ba6                	ld	s7,72(sp)
ffffffffc020a474:	6c06                	ld	s8,64(sp)
ffffffffc020a476:	7ce2                	ld	s9,56(sp)
ffffffffc020a478:	7d42                	ld	s10,48(sp)
ffffffffc020a47a:	7da2                	ld	s11,40(sp)
ffffffffc020a47c:	854a                	mv	a0,s2
ffffffffc020a47e:	7946                	ld	s2,112(sp)
ffffffffc020a480:	6149                	addi	sp,sp,144
ffffffffc020a482:	8082                	ret
ffffffffc020a484:	02050b13          	addi	s6,a0,32
ffffffffc020a488:	855a                	mv	a0,s6
ffffffffc020a48a:	8dafa0ef          	jal	ra,ffffffffc0204564 <down>
ffffffffc020a48e:	008aa483          	lw	s1,8(s5)
ffffffffc020a492:	0a84e663          	bltu	s1,s0,ffffffffc020a53e <sfs_truncfile+0x13c>
ffffffffc020a496:	0c947163          	bgeu	s0,s1,ffffffffc020a558 <sfs_truncfile+0x156>
ffffffffc020a49a:	4dad                	li	s11,11
ffffffffc020a49c:	4b85                	li	s7,1
ffffffffc020a49e:	a09d                	j	ffffffffc020a504 <sfs_truncfile+0x102>
ffffffffc020a4a0:	ff37091b          	addiw	s2,a4,-13
ffffffffc020a4a4:	0009079b          	sext.w	a5,s2
ffffffffc020a4a8:	3ff00713          	li	a4,1023
ffffffffc020a4ac:	04f76563          	bltu	a4,a5,ffffffffc020a4f6 <sfs_truncfile+0xf4>
ffffffffc020a4b0:	03cd2c03          	lw	s8,60(s10)
ffffffffc020a4b4:	040c0163          	beqz	s8,ffffffffc020a4f6 <sfs_truncfile+0xf4>
ffffffffc020a4b8:	004ca783          	lw	a5,4(s9)
ffffffffc020a4bc:	18fc7963          	bgeu	s8,a5,ffffffffc020a64e <sfs_truncfile+0x24c>
ffffffffc020a4c0:	038cb503          	ld	a0,56(s9)
ffffffffc020a4c4:	85e2                	mv	a1,s8
ffffffffc020a4c6:	b61fe0ef          	jal	ra,ffffffffc0209026 <bitmap_test>
ffffffffc020a4ca:	16051263          	bnez	a0,ffffffffc020a62e <sfs_truncfile+0x22c>
ffffffffc020a4ce:	02091793          	slli	a5,s2,0x20
ffffffffc020a4d2:	01e7d713          	srli	a4,a5,0x1e
ffffffffc020a4d6:	86e2                	mv	a3,s8
ffffffffc020a4d8:	4611                	li	a2,4
ffffffffc020a4da:	082c                	addi	a1,sp,24
ffffffffc020a4dc:	8566                	mv	a0,s9
ffffffffc020a4de:	e43a                	sd	a4,8(sp)
ffffffffc020a4e0:	ce02                	sw	zero,28(sp)
ffffffffc020a4e2:	043000ef          	jal	ra,ffffffffc020ad24 <sfs_rbuf>
ffffffffc020a4e6:	892a                	mv	s2,a0
ffffffffc020a4e8:	e141                	bnez	a0,ffffffffc020a568 <sfs_truncfile+0x166>
ffffffffc020a4ea:	47e2                	lw	a5,24(sp)
ffffffffc020a4ec:	6722                	ld	a4,8(sp)
ffffffffc020a4ee:	e3c9                	bnez	a5,ffffffffc020a570 <sfs_truncfile+0x16e>
ffffffffc020a4f0:	008d2603          	lw	a2,8(s10)
ffffffffc020a4f4:	367d                	addiw	a2,a2,-1
ffffffffc020a4f6:	00cd2423          	sw	a2,8(s10)
ffffffffc020a4fa:	0179b823          	sd	s7,16(s3)
ffffffffc020a4fe:	34fd                	addiw	s1,s1,-1
ffffffffc020a500:	04940a63          	beq	s0,s1,ffffffffc020a554 <sfs_truncfile+0x152>
ffffffffc020a504:	0009bd03          	ld	s10,0(s3)
ffffffffc020a508:	008d2703          	lw	a4,8(s10)
ffffffffc020a50c:	c369                	beqz	a4,ffffffffc020a5ce <sfs_truncfile+0x1cc>
ffffffffc020a50e:	fff7079b          	addiw	a5,a4,-1
ffffffffc020a512:	0007861b          	sext.w	a2,a5
ffffffffc020a516:	f8cde5e3          	bltu	s11,a2,ffffffffc020a4a0 <sfs_truncfile+0x9e>
ffffffffc020a51a:	02079713          	slli	a4,a5,0x20
ffffffffc020a51e:	01e75793          	srli	a5,a4,0x1e
ffffffffc020a522:	00fd0933          	add	s2,s10,a5
ffffffffc020a526:	00c92583          	lw	a1,12(s2)
ffffffffc020a52a:	d5f1                	beqz	a1,ffffffffc020a4f6 <sfs_truncfile+0xf4>
ffffffffc020a52c:	8566                	mv	a0,s9
ffffffffc020a52e:	c06ff0ef          	jal	ra,ffffffffc0209934 <sfs_block_free>
ffffffffc020a532:	00092623          	sw	zero,12(s2)
ffffffffc020a536:	008d2603          	lw	a2,8(s10)
ffffffffc020a53a:	367d                	addiw	a2,a2,-1
ffffffffc020a53c:	bf6d                	j	ffffffffc020a4f6 <sfs_truncfile+0xf4>
ffffffffc020a53e:	4681                	li	a3,0
ffffffffc020a540:	8626                	mv	a2,s1
ffffffffc020a542:	85ce                	mv	a1,s3
ffffffffc020a544:	8566                	mv	a0,s9
ffffffffc020a546:	ea8ff0ef          	jal	ra,ffffffffc0209bee <sfs_bmap_load_nolock>
ffffffffc020a54a:	892a                	mv	s2,a0
ffffffffc020a54c:	ed11                	bnez	a0,ffffffffc020a568 <sfs_truncfile+0x166>
ffffffffc020a54e:	2485                	addiw	s1,s1,1
ffffffffc020a550:	fe9417e3          	bne	s0,s1,ffffffffc020a53e <sfs_truncfile+0x13c>
ffffffffc020a554:	008aa483          	lw	s1,8(s5)
ffffffffc020a558:	0a941b63          	bne	s0,s1,ffffffffc020a60e <sfs_truncfile+0x20c>
ffffffffc020a55c:	014aa023          	sw	s4,0(s5)
ffffffffc020a560:	4785                	li	a5,1
ffffffffc020a562:	00f9b823          	sd	a5,16(s3)
ffffffffc020a566:	4901                	li	s2,0
ffffffffc020a568:	855a                	mv	a0,s6
ffffffffc020a56a:	ff7f90ef          	jal	ra,ffffffffc0204560 <up>
ffffffffc020a56e:	bddd                	j	ffffffffc020a464 <sfs_truncfile+0x62>
ffffffffc020a570:	86e2                	mv	a3,s8
ffffffffc020a572:	4611                	li	a2,4
ffffffffc020a574:	086c                	addi	a1,sp,28
ffffffffc020a576:	8566                	mv	a0,s9
ffffffffc020a578:	02d000ef          	jal	ra,ffffffffc020ada4 <sfs_wbuf>
ffffffffc020a57c:	892a                	mv	s2,a0
ffffffffc020a57e:	f56d                	bnez	a0,ffffffffc020a568 <sfs_truncfile+0x166>
ffffffffc020a580:	45e2                	lw	a1,24(sp)
ffffffffc020a582:	8566                	mv	a0,s9
ffffffffc020a584:	bb0ff0ef          	jal	ra,ffffffffc0209934 <sfs_block_free>
ffffffffc020a588:	b7a5                	j	ffffffffc020a4f0 <sfs_truncfile+0xee>
ffffffffc020a58a:	5975                	li	s2,-3
ffffffffc020a58c:	bde1                	j	ffffffffc020a464 <sfs_truncfile+0x62>
ffffffffc020a58e:	00004697          	auipc	a3,0x4
ffffffffc020a592:	74268693          	addi	a3,a3,1858 # ffffffffc020ecd0 <dev_node_ops+0x3e0>
ffffffffc020a596:	00001617          	auipc	a2,0x1
ffffffffc020a59a:	3fa60613          	addi	a2,a2,1018 # ffffffffc020b990 <commands+0x210>
ffffffffc020a59e:	39200593          	li	a1,914
ffffffffc020a5a2:	00005517          	auipc	a0,0x5
ffffffffc020a5a6:	92e50513          	addi	a0,a0,-1746 # ffffffffc020eed0 <dev_node_ops+0x5e0>
ffffffffc020a5aa:	ef5f50ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc020a5ae:	00005697          	auipc	a3,0x5
ffffffffc020a5b2:	8ea68693          	addi	a3,a3,-1814 # ffffffffc020ee98 <dev_node_ops+0x5a8>
ffffffffc020a5b6:	00001617          	auipc	a2,0x1
ffffffffc020a5ba:	3da60613          	addi	a2,a2,986 # ffffffffc020b990 <commands+0x210>
ffffffffc020a5be:	39300593          	li	a1,915
ffffffffc020a5c2:	00005517          	auipc	a0,0x5
ffffffffc020a5c6:	90e50513          	addi	a0,a0,-1778 # ffffffffc020eed0 <dev_node_ops+0x5e0>
ffffffffc020a5ca:	ed5f50ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc020a5ce:	00005697          	auipc	a3,0x5
ffffffffc020a5d2:	b2268693          	addi	a3,a3,-1246 # ffffffffc020f0f0 <dev_node_ops+0x800>
ffffffffc020a5d6:	00001617          	auipc	a2,0x1
ffffffffc020a5da:	3ba60613          	addi	a2,a2,954 # ffffffffc020b990 <commands+0x210>
ffffffffc020a5de:	17600593          	li	a1,374
ffffffffc020a5e2:	00005517          	auipc	a0,0x5
ffffffffc020a5e6:	8ee50513          	addi	a0,a0,-1810 # ffffffffc020eed0 <dev_node_ops+0x5e0>
ffffffffc020a5ea:	eb5f50ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc020a5ee:	00005697          	auipc	a3,0x5
ffffffffc020a5f2:	aea68693          	addi	a3,a3,-1302 # ffffffffc020f0d8 <dev_node_ops+0x7e8>
ffffffffc020a5f6:	00001617          	auipc	a2,0x1
ffffffffc020a5fa:	39a60613          	addi	a2,a2,922 # ffffffffc020b990 <commands+0x210>
ffffffffc020a5fe:	39a00593          	li	a1,922
ffffffffc020a602:	00005517          	auipc	a0,0x5
ffffffffc020a606:	8ce50513          	addi	a0,a0,-1842 # ffffffffc020eed0 <dev_node_ops+0x5e0>
ffffffffc020a60a:	e95f50ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc020a60e:	00005697          	auipc	a3,0x5
ffffffffc020a612:	b3268693          	addi	a3,a3,-1230 # ffffffffc020f140 <dev_node_ops+0x850>
ffffffffc020a616:	00001617          	auipc	a2,0x1
ffffffffc020a61a:	37a60613          	addi	a2,a2,890 # ffffffffc020b990 <commands+0x210>
ffffffffc020a61e:	3b300593          	li	a1,947
ffffffffc020a622:	00005517          	auipc	a0,0x5
ffffffffc020a626:	8ae50513          	addi	a0,a0,-1874 # ffffffffc020eed0 <dev_node_ops+0x5e0>
ffffffffc020a62a:	e75f50ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc020a62e:	00005697          	auipc	a3,0x5
ffffffffc020a632:	ada68693          	addi	a3,a3,-1318 # ffffffffc020f108 <dev_node_ops+0x818>
ffffffffc020a636:	00001617          	auipc	a2,0x1
ffffffffc020a63a:	35a60613          	addi	a2,a2,858 # ffffffffc020b990 <commands+0x210>
ffffffffc020a63e:	12700593          	li	a1,295
ffffffffc020a642:	00005517          	auipc	a0,0x5
ffffffffc020a646:	88e50513          	addi	a0,a0,-1906 # ffffffffc020eed0 <dev_node_ops+0x5e0>
ffffffffc020a64a:	e55f50ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc020a64e:	8762                	mv	a4,s8
ffffffffc020a650:	86be                	mv	a3,a5
ffffffffc020a652:	00005617          	auipc	a2,0x5
ffffffffc020a656:	8ae60613          	addi	a2,a2,-1874 # ffffffffc020ef00 <dev_node_ops+0x610>
ffffffffc020a65a:	05300593          	li	a1,83
ffffffffc020a65e:	00005517          	auipc	a0,0x5
ffffffffc020a662:	87250513          	addi	a0,a0,-1934 # ffffffffc020eed0 <dev_node_ops+0x5e0>
ffffffffc020a666:	e39f50ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc020a66a <sfs_load_inode>:
ffffffffc020a66a:	7139                	addi	sp,sp,-64
ffffffffc020a66c:	fc06                	sd	ra,56(sp)
ffffffffc020a66e:	f822                	sd	s0,48(sp)
ffffffffc020a670:	f426                	sd	s1,40(sp)
ffffffffc020a672:	f04a                	sd	s2,32(sp)
ffffffffc020a674:	84b2                	mv	s1,a2
ffffffffc020a676:	892a                	mv	s2,a0
ffffffffc020a678:	ec4e                	sd	s3,24(sp)
ffffffffc020a67a:	e852                	sd	s4,16(sp)
ffffffffc020a67c:	89ae                	mv	s3,a1
ffffffffc020a67e:	e456                	sd	s5,8(sp)
ffffffffc020a680:	0d5000ef          	jal	ra,ffffffffc020af54 <lock_sfs_fs>
ffffffffc020a684:	45a9                	li	a1,10
ffffffffc020a686:	8526                	mv	a0,s1
ffffffffc020a688:	0a893403          	ld	s0,168(s2)
ffffffffc020a68c:	0e9000ef          	jal	ra,ffffffffc020af74 <hash32>
ffffffffc020a690:	02051793          	slli	a5,a0,0x20
ffffffffc020a694:	01c7d713          	srli	a4,a5,0x1c
ffffffffc020a698:	9722                	add	a4,a4,s0
ffffffffc020a69a:	843a                	mv	s0,a4
ffffffffc020a69c:	a029                	j	ffffffffc020a6a6 <sfs_load_inode+0x3c>
ffffffffc020a69e:	fc042783          	lw	a5,-64(s0)
ffffffffc020a6a2:	10978863          	beq	a5,s1,ffffffffc020a7b2 <sfs_load_inode+0x148>
ffffffffc020a6a6:	6400                	ld	s0,8(s0)
ffffffffc020a6a8:	fe871be3          	bne	a4,s0,ffffffffc020a69e <sfs_load_inode+0x34>
ffffffffc020a6ac:	04000513          	li	a0,64
ffffffffc020a6b0:	8dff70ef          	jal	ra,ffffffffc0201f8e <kmalloc>
ffffffffc020a6b4:	8aaa                	mv	s5,a0
ffffffffc020a6b6:	16050563          	beqz	a0,ffffffffc020a820 <sfs_load_inode+0x1b6>
ffffffffc020a6ba:	00492683          	lw	a3,4(s2)
ffffffffc020a6be:	18048363          	beqz	s1,ffffffffc020a844 <sfs_load_inode+0x1da>
ffffffffc020a6c2:	18d4f163          	bgeu	s1,a3,ffffffffc020a844 <sfs_load_inode+0x1da>
ffffffffc020a6c6:	03893503          	ld	a0,56(s2)
ffffffffc020a6ca:	85a6                	mv	a1,s1
ffffffffc020a6cc:	95bfe0ef          	jal	ra,ffffffffc0209026 <bitmap_test>
ffffffffc020a6d0:	18051763          	bnez	a0,ffffffffc020a85e <sfs_load_inode+0x1f4>
ffffffffc020a6d4:	4701                	li	a4,0
ffffffffc020a6d6:	86a6                	mv	a3,s1
ffffffffc020a6d8:	04000613          	li	a2,64
ffffffffc020a6dc:	85d6                	mv	a1,s5
ffffffffc020a6de:	854a                	mv	a0,s2
ffffffffc020a6e0:	644000ef          	jal	ra,ffffffffc020ad24 <sfs_rbuf>
ffffffffc020a6e4:	842a                	mv	s0,a0
ffffffffc020a6e6:	0e051563          	bnez	a0,ffffffffc020a7d0 <sfs_load_inode+0x166>
ffffffffc020a6ea:	006ad783          	lhu	a5,6(s5)
ffffffffc020a6ee:	12078b63          	beqz	a5,ffffffffc020a824 <sfs_load_inode+0x1ba>
ffffffffc020a6f2:	6405                	lui	s0,0x1
ffffffffc020a6f4:	23540513          	addi	a0,s0,565 # 1235 <_binary_bin_swap_img_size-0x6acb>
ffffffffc020a6f8:	8e8fd0ef          	jal	ra,ffffffffc02077e0 <__alloc_inode>
ffffffffc020a6fc:	8a2a                	mv	s4,a0
ffffffffc020a6fe:	c961                	beqz	a0,ffffffffc020a7ce <sfs_load_inode+0x164>
ffffffffc020a700:	004ad683          	lhu	a3,4(s5)
ffffffffc020a704:	4785                	li	a5,1
ffffffffc020a706:	0cf69c63          	bne	a3,a5,ffffffffc020a7de <sfs_load_inode+0x174>
ffffffffc020a70a:	864a                	mv	a2,s2
ffffffffc020a70c:	00005597          	auipc	a1,0x5
ffffffffc020a710:	b4458593          	addi	a1,a1,-1212 # ffffffffc020f250 <sfs_node_fileops>
ffffffffc020a714:	8e8fd0ef          	jal	ra,ffffffffc02077fc <inode_init>
ffffffffc020a718:	058a2783          	lw	a5,88(s4)
ffffffffc020a71c:	23540413          	addi	s0,s0,565
ffffffffc020a720:	0e879063          	bne	a5,s0,ffffffffc020a800 <sfs_load_inode+0x196>
ffffffffc020a724:	4785                	li	a5,1
ffffffffc020a726:	00fa2c23          	sw	a5,24(s4)
ffffffffc020a72a:	015a3023          	sd	s5,0(s4)
ffffffffc020a72e:	009a2423          	sw	s1,8(s4)
ffffffffc020a732:	000a3823          	sd	zero,16(s4)
ffffffffc020a736:	4585                	li	a1,1
ffffffffc020a738:	020a0513          	addi	a0,s4,32
ffffffffc020a73c:	e1ff90ef          	jal	ra,ffffffffc020455a <sem_init>
ffffffffc020a740:	058a2703          	lw	a4,88(s4)
ffffffffc020a744:	6785                	lui	a5,0x1
ffffffffc020a746:	23578793          	addi	a5,a5,565 # 1235 <_binary_bin_swap_img_size-0x6acb>
ffffffffc020a74a:	14f71663          	bne	a4,a5,ffffffffc020a896 <sfs_load_inode+0x22c>
ffffffffc020a74e:	0a093703          	ld	a4,160(s2)
ffffffffc020a752:	038a0793          	addi	a5,s4,56
ffffffffc020a756:	008a2503          	lw	a0,8(s4)
ffffffffc020a75a:	e31c                	sd	a5,0(a4)
ffffffffc020a75c:	0af93023          	sd	a5,160(s2)
ffffffffc020a760:	09890793          	addi	a5,s2,152
ffffffffc020a764:	0a893403          	ld	s0,168(s2)
ffffffffc020a768:	45a9                	li	a1,10
ffffffffc020a76a:	04ea3023          	sd	a4,64(s4)
ffffffffc020a76e:	02fa3c23          	sd	a5,56(s4)
ffffffffc020a772:	003000ef          	jal	ra,ffffffffc020af74 <hash32>
ffffffffc020a776:	02051713          	slli	a4,a0,0x20
ffffffffc020a77a:	01c75793          	srli	a5,a4,0x1c
ffffffffc020a77e:	97a2                	add	a5,a5,s0
ffffffffc020a780:	6798                	ld	a4,8(a5)
ffffffffc020a782:	048a0693          	addi	a3,s4,72
ffffffffc020a786:	e314                	sd	a3,0(a4)
ffffffffc020a788:	e794                	sd	a3,8(a5)
ffffffffc020a78a:	04ea3823          	sd	a4,80(s4)
ffffffffc020a78e:	04fa3423          	sd	a5,72(s4)
ffffffffc020a792:	854a                	mv	a0,s2
ffffffffc020a794:	7d0000ef          	jal	ra,ffffffffc020af64 <unlock_sfs_fs>
ffffffffc020a798:	4401                	li	s0,0
ffffffffc020a79a:	0149b023          	sd	s4,0(s3)
ffffffffc020a79e:	70e2                	ld	ra,56(sp)
ffffffffc020a7a0:	8522                	mv	a0,s0
ffffffffc020a7a2:	7442                	ld	s0,48(sp)
ffffffffc020a7a4:	74a2                	ld	s1,40(sp)
ffffffffc020a7a6:	7902                	ld	s2,32(sp)
ffffffffc020a7a8:	69e2                	ld	s3,24(sp)
ffffffffc020a7aa:	6a42                	ld	s4,16(sp)
ffffffffc020a7ac:	6aa2                	ld	s5,8(sp)
ffffffffc020a7ae:	6121                	addi	sp,sp,64
ffffffffc020a7b0:	8082                	ret
ffffffffc020a7b2:	fb840a13          	addi	s4,s0,-72
ffffffffc020a7b6:	8552                	mv	a0,s4
ffffffffc020a7b8:	8a6fd0ef          	jal	ra,ffffffffc020785e <inode_ref_inc>
ffffffffc020a7bc:	4785                	li	a5,1
ffffffffc020a7be:	fcf51ae3          	bne	a0,a5,ffffffffc020a792 <sfs_load_inode+0x128>
ffffffffc020a7c2:	fd042783          	lw	a5,-48(s0)
ffffffffc020a7c6:	2785                	addiw	a5,a5,1
ffffffffc020a7c8:	fcf42823          	sw	a5,-48(s0)
ffffffffc020a7cc:	b7d9                	j	ffffffffc020a792 <sfs_load_inode+0x128>
ffffffffc020a7ce:	5471                	li	s0,-4
ffffffffc020a7d0:	8556                	mv	a0,s5
ffffffffc020a7d2:	86df70ef          	jal	ra,ffffffffc020203e <kfree>
ffffffffc020a7d6:	854a                	mv	a0,s2
ffffffffc020a7d8:	78c000ef          	jal	ra,ffffffffc020af64 <unlock_sfs_fs>
ffffffffc020a7dc:	b7c9                	j	ffffffffc020a79e <sfs_load_inode+0x134>
ffffffffc020a7de:	4789                	li	a5,2
ffffffffc020a7e0:	08f69f63          	bne	a3,a5,ffffffffc020a87e <sfs_load_inode+0x214>
ffffffffc020a7e4:	864a                	mv	a2,s2
ffffffffc020a7e6:	00005597          	auipc	a1,0x5
ffffffffc020a7ea:	9ea58593          	addi	a1,a1,-1558 # ffffffffc020f1d0 <sfs_node_dirops>
ffffffffc020a7ee:	80efd0ef          	jal	ra,ffffffffc02077fc <inode_init>
ffffffffc020a7f2:	058a2703          	lw	a4,88(s4)
ffffffffc020a7f6:	6785                	lui	a5,0x1
ffffffffc020a7f8:	23578793          	addi	a5,a5,565 # 1235 <_binary_bin_swap_img_size-0x6acb>
ffffffffc020a7fc:	f2f704e3          	beq	a4,a5,ffffffffc020a724 <sfs_load_inode+0xba>
ffffffffc020a800:	00004697          	auipc	a3,0x4
ffffffffc020a804:	69868693          	addi	a3,a3,1688 # ffffffffc020ee98 <dev_node_ops+0x5a8>
ffffffffc020a808:	00001617          	auipc	a2,0x1
ffffffffc020a80c:	18860613          	addi	a2,a2,392 # ffffffffc020b990 <commands+0x210>
ffffffffc020a810:	07900593          	li	a1,121
ffffffffc020a814:	00004517          	auipc	a0,0x4
ffffffffc020a818:	6bc50513          	addi	a0,a0,1724 # ffffffffc020eed0 <dev_node_ops+0x5e0>
ffffffffc020a81c:	c83f50ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc020a820:	5471                	li	s0,-4
ffffffffc020a822:	bf55                	j	ffffffffc020a7d6 <sfs_load_inode+0x16c>
ffffffffc020a824:	00005697          	auipc	a3,0x5
ffffffffc020a828:	93468693          	addi	a3,a3,-1740 # ffffffffc020f158 <dev_node_ops+0x868>
ffffffffc020a82c:	00001617          	auipc	a2,0x1
ffffffffc020a830:	16460613          	addi	a2,a2,356 # ffffffffc020b990 <commands+0x210>
ffffffffc020a834:	0af00593          	li	a1,175
ffffffffc020a838:	00004517          	auipc	a0,0x4
ffffffffc020a83c:	69850513          	addi	a0,a0,1688 # ffffffffc020eed0 <dev_node_ops+0x5e0>
ffffffffc020a840:	c5ff50ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc020a844:	8726                	mv	a4,s1
ffffffffc020a846:	00004617          	auipc	a2,0x4
ffffffffc020a84a:	6ba60613          	addi	a2,a2,1722 # ffffffffc020ef00 <dev_node_ops+0x610>
ffffffffc020a84e:	05300593          	li	a1,83
ffffffffc020a852:	00004517          	auipc	a0,0x4
ffffffffc020a856:	67e50513          	addi	a0,a0,1662 # ffffffffc020eed0 <dev_node_ops+0x5e0>
ffffffffc020a85a:	c45f50ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc020a85e:	00004697          	auipc	a3,0x4
ffffffffc020a862:	6da68693          	addi	a3,a3,1754 # ffffffffc020ef38 <dev_node_ops+0x648>
ffffffffc020a866:	00001617          	auipc	a2,0x1
ffffffffc020a86a:	12a60613          	addi	a2,a2,298 # ffffffffc020b990 <commands+0x210>
ffffffffc020a86e:	0aa00593          	li	a1,170
ffffffffc020a872:	00004517          	auipc	a0,0x4
ffffffffc020a876:	65e50513          	addi	a0,a0,1630 # ffffffffc020eed0 <dev_node_ops+0x5e0>
ffffffffc020a87a:	c25f50ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc020a87e:	00004617          	auipc	a2,0x4
ffffffffc020a882:	66a60613          	addi	a2,a2,1642 # ffffffffc020eee8 <dev_node_ops+0x5f8>
ffffffffc020a886:	02e00593          	li	a1,46
ffffffffc020a88a:	00004517          	auipc	a0,0x4
ffffffffc020a88e:	64650513          	addi	a0,a0,1606 # ffffffffc020eed0 <dev_node_ops+0x5e0>
ffffffffc020a892:	c0df50ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc020a896:	00004697          	auipc	a3,0x4
ffffffffc020a89a:	60268693          	addi	a3,a3,1538 # ffffffffc020ee98 <dev_node_ops+0x5a8>
ffffffffc020a89e:	00001617          	auipc	a2,0x1
ffffffffc020a8a2:	0f260613          	addi	a2,a2,242 # ffffffffc020b990 <commands+0x210>
ffffffffc020a8a6:	0b300593          	li	a1,179
ffffffffc020a8aa:	00004517          	auipc	a0,0x4
ffffffffc020a8ae:	62650513          	addi	a0,a0,1574 # ffffffffc020eed0 <dev_node_ops+0x5e0>
ffffffffc020a8b2:	bedf50ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc020a8b6 <sfs_lookup>:
ffffffffc020a8b6:	7139                	addi	sp,sp,-64
ffffffffc020a8b8:	ec4e                	sd	s3,24(sp)
ffffffffc020a8ba:	06853983          	ld	s3,104(a0)
ffffffffc020a8be:	fc06                	sd	ra,56(sp)
ffffffffc020a8c0:	f822                	sd	s0,48(sp)
ffffffffc020a8c2:	f426                	sd	s1,40(sp)
ffffffffc020a8c4:	f04a                	sd	s2,32(sp)
ffffffffc020a8c6:	e852                	sd	s4,16(sp)
ffffffffc020a8c8:	0a098c63          	beqz	s3,ffffffffc020a980 <sfs_lookup+0xca>
ffffffffc020a8cc:	0b09a783          	lw	a5,176(s3)
ffffffffc020a8d0:	ebc5                	bnez	a5,ffffffffc020a980 <sfs_lookup+0xca>
ffffffffc020a8d2:	0005c783          	lbu	a5,0(a1)
ffffffffc020a8d6:	84ae                	mv	s1,a1
ffffffffc020a8d8:	c7c1                	beqz	a5,ffffffffc020a960 <sfs_lookup+0xaa>
ffffffffc020a8da:	02f00713          	li	a4,47
ffffffffc020a8de:	08e78163          	beq	a5,a4,ffffffffc020a960 <sfs_lookup+0xaa>
ffffffffc020a8e2:	842a                	mv	s0,a0
ffffffffc020a8e4:	8a32                	mv	s4,a2
ffffffffc020a8e6:	f79fc0ef          	jal	ra,ffffffffc020785e <inode_ref_inc>
ffffffffc020a8ea:	4c38                	lw	a4,88(s0)
ffffffffc020a8ec:	6785                	lui	a5,0x1
ffffffffc020a8ee:	23578793          	addi	a5,a5,565 # 1235 <_binary_bin_swap_img_size-0x6acb>
ffffffffc020a8f2:	0af71763          	bne	a4,a5,ffffffffc020a9a0 <sfs_lookup+0xea>
ffffffffc020a8f6:	6018                	ld	a4,0(s0)
ffffffffc020a8f8:	4789                	li	a5,2
ffffffffc020a8fa:	00475703          	lhu	a4,4(a4)
ffffffffc020a8fe:	04f71c63          	bne	a4,a5,ffffffffc020a956 <sfs_lookup+0xa0>
ffffffffc020a902:	02040913          	addi	s2,s0,32
ffffffffc020a906:	854a                	mv	a0,s2
ffffffffc020a908:	c5df90ef          	jal	ra,ffffffffc0204564 <down>
ffffffffc020a90c:	8626                	mv	a2,s1
ffffffffc020a90e:	0054                	addi	a3,sp,4
ffffffffc020a910:	85a2                	mv	a1,s0
ffffffffc020a912:	854e                	mv	a0,s3
ffffffffc020a914:	a29ff0ef          	jal	ra,ffffffffc020a33c <sfs_dirent_search_nolock.constprop.0>
ffffffffc020a918:	84aa                	mv	s1,a0
ffffffffc020a91a:	854a                	mv	a0,s2
ffffffffc020a91c:	c45f90ef          	jal	ra,ffffffffc0204560 <up>
ffffffffc020a920:	cc89                	beqz	s1,ffffffffc020a93a <sfs_lookup+0x84>
ffffffffc020a922:	8522                	mv	a0,s0
ffffffffc020a924:	808fd0ef          	jal	ra,ffffffffc020792c <inode_ref_dec>
ffffffffc020a928:	70e2                	ld	ra,56(sp)
ffffffffc020a92a:	7442                	ld	s0,48(sp)
ffffffffc020a92c:	7902                	ld	s2,32(sp)
ffffffffc020a92e:	69e2                	ld	s3,24(sp)
ffffffffc020a930:	6a42                	ld	s4,16(sp)
ffffffffc020a932:	8526                	mv	a0,s1
ffffffffc020a934:	74a2                	ld	s1,40(sp)
ffffffffc020a936:	6121                	addi	sp,sp,64
ffffffffc020a938:	8082                	ret
ffffffffc020a93a:	4612                	lw	a2,4(sp)
ffffffffc020a93c:	002c                	addi	a1,sp,8
ffffffffc020a93e:	854e                	mv	a0,s3
ffffffffc020a940:	d2bff0ef          	jal	ra,ffffffffc020a66a <sfs_load_inode>
ffffffffc020a944:	84aa                	mv	s1,a0
ffffffffc020a946:	8522                	mv	a0,s0
ffffffffc020a948:	fe5fc0ef          	jal	ra,ffffffffc020792c <inode_ref_dec>
ffffffffc020a94c:	fcf1                	bnez	s1,ffffffffc020a928 <sfs_lookup+0x72>
ffffffffc020a94e:	67a2                	ld	a5,8(sp)
ffffffffc020a950:	00fa3023          	sd	a5,0(s4)
ffffffffc020a954:	bfd1                	j	ffffffffc020a928 <sfs_lookup+0x72>
ffffffffc020a956:	8522                	mv	a0,s0
ffffffffc020a958:	fd5fc0ef          	jal	ra,ffffffffc020792c <inode_ref_dec>
ffffffffc020a95c:	54b9                	li	s1,-18
ffffffffc020a95e:	b7e9                	j	ffffffffc020a928 <sfs_lookup+0x72>
ffffffffc020a960:	00005697          	auipc	a3,0x5
ffffffffc020a964:	81068693          	addi	a3,a3,-2032 # ffffffffc020f170 <dev_node_ops+0x880>
ffffffffc020a968:	00001617          	auipc	a2,0x1
ffffffffc020a96c:	02860613          	addi	a2,a2,40 # ffffffffc020b990 <commands+0x210>
ffffffffc020a970:	3c300593          	li	a1,963
ffffffffc020a974:	00004517          	auipc	a0,0x4
ffffffffc020a978:	55c50513          	addi	a0,a0,1372 # ffffffffc020eed0 <dev_node_ops+0x5e0>
ffffffffc020a97c:	b23f50ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc020a980:	00004697          	auipc	a3,0x4
ffffffffc020a984:	35068693          	addi	a3,a3,848 # ffffffffc020ecd0 <dev_node_ops+0x3e0>
ffffffffc020a988:	00001617          	auipc	a2,0x1
ffffffffc020a98c:	00860613          	addi	a2,a2,8 # ffffffffc020b990 <commands+0x210>
ffffffffc020a990:	3c200593          	li	a1,962
ffffffffc020a994:	00004517          	auipc	a0,0x4
ffffffffc020a998:	53c50513          	addi	a0,a0,1340 # ffffffffc020eed0 <dev_node_ops+0x5e0>
ffffffffc020a99c:	b03f50ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc020a9a0:	00004697          	auipc	a3,0x4
ffffffffc020a9a4:	4f868693          	addi	a3,a3,1272 # ffffffffc020ee98 <dev_node_ops+0x5a8>
ffffffffc020a9a8:	00001617          	auipc	a2,0x1
ffffffffc020a9ac:	fe860613          	addi	a2,a2,-24 # ffffffffc020b990 <commands+0x210>
ffffffffc020a9b0:	3c500593          	li	a1,965
ffffffffc020a9b4:	00004517          	auipc	a0,0x4
ffffffffc020a9b8:	51c50513          	addi	a0,a0,1308 # ffffffffc020eed0 <dev_node_ops+0x5e0>
ffffffffc020a9bc:	ae3f50ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc020a9c0 <sfs_namefile>:
ffffffffc020a9c0:	6d98                	ld	a4,24(a1)
ffffffffc020a9c2:	7175                	addi	sp,sp,-144
ffffffffc020a9c4:	e506                	sd	ra,136(sp)
ffffffffc020a9c6:	e122                	sd	s0,128(sp)
ffffffffc020a9c8:	fca6                	sd	s1,120(sp)
ffffffffc020a9ca:	f8ca                	sd	s2,112(sp)
ffffffffc020a9cc:	f4ce                	sd	s3,104(sp)
ffffffffc020a9ce:	f0d2                	sd	s4,96(sp)
ffffffffc020a9d0:	ecd6                	sd	s5,88(sp)
ffffffffc020a9d2:	e8da                	sd	s6,80(sp)
ffffffffc020a9d4:	e4de                	sd	s7,72(sp)
ffffffffc020a9d6:	e0e2                	sd	s8,64(sp)
ffffffffc020a9d8:	fc66                	sd	s9,56(sp)
ffffffffc020a9da:	f86a                	sd	s10,48(sp)
ffffffffc020a9dc:	f46e                	sd	s11,40(sp)
ffffffffc020a9de:	e42e                	sd	a1,8(sp)
ffffffffc020a9e0:	4789                	li	a5,2
ffffffffc020a9e2:	1ae7f363          	bgeu	a5,a4,ffffffffc020ab88 <sfs_namefile+0x1c8>
ffffffffc020a9e6:	89aa                	mv	s3,a0
ffffffffc020a9e8:	10400513          	li	a0,260
ffffffffc020a9ec:	da2f70ef          	jal	ra,ffffffffc0201f8e <kmalloc>
ffffffffc020a9f0:	842a                	mv	s0,a0
ffffffffc020a9f2:	18050b63          	beqz	a0,ffffffffc020ab88 <sfs_namefile+0x1c8>
ffffffffc020a9f6:	0689b483          	ld	s1,104(s3)
ffffffffc020a9fa:	1e048963          	beqz	s1,ffffffffc020abec <sfs_namefile+0x22c>
ffffffffc020a9fe:	0b04a783          	lw	a5,176(s1)
ffffffffc020aa02:	1e079563          	bnez	a5,ffffffffc020abec <sfs_namefile+0x22c>
ffffffffc020aa06:	0589ac83          	lw	s9,88(s3)
ffffffffc020aa0a:	6785                	lui	a5,0x1
ffffffffc020aa0c:	23578793          	addi	a5,a5,565 # 1235 <_binary_bin_swap_img_size-0x6acb>
ffffffffc020aa10:	1afc9e63          	bne	s9,a5,ffffffffc020abcc <sfs_namefile+0x20c>
ffffffffc020aa14:	6722                	ld	a4,8(sp)
ffffffffc020aa16:	854e                	mv	a0,s3
ffffffffc020aa18:	8ace                	mv	s5,s3
ffffffffc020aa1a:	6f1c                	ld	a5,24(a4)
ffffffffc020aa1c:	00073b03          	ld	s6,0(a4)
ffffffffc020aa20:	02098a13          	addi	s4,s3,32
ffffffffc020aa24:	ffe78b93          	addi	s7,a5,-2
ffffffffc020aa28:	9b3e                	add	s6,s6,a5
ffffffffc020aa2a:	00004d17          	auipc	s10,0x4
ffffffffc020aa2e:	766d0d13          	addi	s10,s10,1894 # ffffffffc020f190 <dev_node_ops+0x8a0>
ffffffffc020aa32:	e2dfc0ef          	jal	ra,ffffffffc020785e <inode_ref_inc>
ffffffffc020aa36:	00440c13          	addi	s8,s0,4
ffffffffc020aa3a:	e066                	sd	s9,0(sp)
ffffffffc020aa3c:	8552                	mv	a0,s4
ffffffffc020aa3e:	b27f90ef          	jal	ra,ffffffffc0204564 <down>
ffffffffc020aa42:	0854                	addi	a3,sp,20
ffffffffc020aa44:	866a                	mv	a2,s10
ffffffffc020aa46:	85d6                	mv	a1,s5
ffffffffc020aa48:	8526                	mv	a0,s1
ffffffffc020aa4a:	8f3ff0ef          	jal	ra,ffffffffc020a33c <sfs_dirent_search_nolock.constprop.0>
ffffffffc020aa4e:	8daa                	mv	s11,a0
ffffffffc020aa50:	8552                	mv	a0,s4
ffffffffc020aa52:	b0ff90ef          	jal	ra,ffffffffc0204560 <up>
ffffffffc020aa56:	020d8863          	beqz	s11,ffffffffc020aa86 <sfs_namefile+0xc6>
ffffffffc020aa5a:	854e                	mv	a0,s3
ffffffffc020aa5c:	ed1fc0ef          	jal	ra,ffffffffc020792c <inode_ref_dec>
ffffffffc020aa60:	8522                	mv	a0,s0
ffffffffc020aa62:	ddcf70ef          	jal	ra,ffffffffc020203e <kfree>
ffffffffc020aa66:	60aa                	ld	ra,136(sp)
ffffffffc020aa68:	640a                	ld	s0,128(sp)
ffffffffc020aa6a:	74e6                	ld	s1,120(sp)
ffffffffc020aa6c:	7946                	ld	s2,112(sp)
ffffffffc020aa6e:	79a6                	ld	s3,104(sp)
ffffffffc020aa70:	7a06                	ld	s4,96(sp)
ffffffffc020aa72:	6ae6                	ld	s5,88(sp)
ffffffffc020aa74:	6b46                	ld	s6,80(sp)
ffffffffc020aa76:	6ba6                	ld	s7,72(sp)
ffffffffc020aa78:	6c06                	ld	s8,64(sp)
ffffffffc020aa7a:	7ce2                	ld	s9,56(sp)
ffffffffc020aa7c:	7d42                	ld	s10,48(sp)
ffffffffc020aa7e:	856e                	mv	a0,s11
ffffffffc020aa80:	7da2                	ld	s11,40(sp)
ffffffffc020aa82:	6149                	addi	sp,sp,144
ffffffffc020aa84:	8082                	ret
ffffffffc020aa86:	4652                	lw	a2,20(sp)
ffffffffc020aa88:	082c                	addi	a1,sp,24
ffffffffc020aa8a:	8526                	mv	a0,s1
ffffffffc020aa8c:	bdfff0ef          	jal	ra,ffffffffc020a66a <sfs_load_inode>
ffffffffc020aa90:	8daa                	mv	s11,a0
ffffffffc020aa92:	f561                	bnez	a0,ffffffffc020aa5a <sfs_namefile+0x9a>
ffffffffc020aa94:	854e                	mv	a0,s3
ffffffffc020aa96:	008aa903          	lw	s2,8(s5)
ffffffffc020aa9a:	e93fc0ef          	jal	ra,ffffffffc020792c <inode_ref_dec>
ffffffffc020aa9e:	6ce2                	ld	s9,24(sp)
ffffffffc020aaa0:	0b3c8463          	beq	s9,s3,ffffffffc020ab48 <sfs_namefile+0x188>
ffffffffc020aaa4:	100c8463          	beqz	s9,ffffffffc020abac <sfs_namefile+0x1ec>
ffffffffc020aaa8:	058ca703          	lw	a4,88(s9)
ffffffffc020aaac:	6782                	ld	a5,0(sp)
ffffffffc020aaae:	0ef71f63          	bne	a4,a5,ffffffffc020abac <sfs_namefile+0x1ec>
ffffffffc020aab2:	008ca703          	lw	a4,8(s9)
ffffffffc020aab6:	8ae6                	mv	s5,s9
ffffffffc020aab8:	0d270a63          	beq	a4,s2,ffffffffc020ab8c <sfs_namefile+0x1cc>
ffffffffc020aabc:	000cb703          	ld	a4,0(s9)
ffffffffc020aac0:	4789                	li	a5,2
ffffffffc020aac2:	00475703          	lhu	a4,4(a4)
ffffffffc020aac6:	0cf71363          	bne	a4,a5,ffffffffc020ab8c <sfs_namefile+0x1cc>
ffffffffc020aaca:	020c8a13          	addi	s4,s9,32
ffffffffc020aace:	8552                	mv	a0,s4
ffffffffc020aad0:	a95f90ef          	jal	ra,ffffffffc0204564 <down>
ffffffffc020aad4:	000cb703          	ld	a4,0(s9)
ffffffffc020aad8:	00872983          	lw	s3,8(a4)
ffffffffc020aadc:	01304963          	bgtz	s3,ffffffffc020aaee <sfs_namefile+0x12e>
ffffffffc020aae0:	a899                	j	ffffffffc020ab36 <sfs_namefile+0x176>
ffffffffc020aae2:	4018                	lw	a4,0(s0)
ffffffffc020aae4:	01270e63          	beq	a4,s2,ffffffffc020ab00 <sfs_namefile+0x140>
ffffffffc020aae8:	2d85                	addiw	s11,s11,1
ffffffffc020aaea:	05b98663          	beq	s3,s11,ffffffffc020ab36 <sfs_namefile+0x176>
ffffffffc020aaee:	86a2                	mv	a3,s0
ffffffffc020aaf0:	866e                	mv	a2,s11
ffffffffc020aaf2:	85e6                	mv	a1,s9
ffffffffc020aaf4:	8526                	mv	a0,s1
ffffffffc020aaf6:	e48ff0ef          	jal	ra,ffffffffc020a13e <sfs_dirent_read_nolock>
ffffffffc020aafa:	872a                	mv	a4,a0
ffffffffc020aafc:	d17d                	beqz	a0,ffffffffc020aae2 <sfs_namefile+0x122>
ffffffffc020aafe:	a82d                	j	ffffffffc020ab38 <sfs_namefile+0x178>
ffffffffc020ab00:	8552                	mv	a0,s4
ffffffffc020ab02:	a5ff90ef          	jal	ra,ffffffffc0204560 <up>
ffffffffc020ab06:	8562                	mv	a0,s8
ffffffffc020ab08:	0ff000ef          	jal	ra,ffffffffc020b406 <strlen>
ffffffffc020ab0c:	00150793          	addi	a5,a0,1
ffffffffc020ab10:	862a                	mv	a2,a0
ffffffffc020ab12:	06fbe863          	bltu	s7,a5,ffffffffc020ab82 <sfs_namefile+0x1c2>
ffffffffc020ab16:	fff64913          	not	s2,a2
ffffffffc020ab1a:	995a                	add	s2,s2,s6
ffffffffc020ab1c:	85e2                	mv	a1,s8
ffffffffc020ab1e:	854a                	mv	a0,s2
ffffffffc020ab20:	40fb8bb3          	sub	s7,s7,a5
ffffffffc020ab24:	1d7000ef          	jal	ra,ffffffffc020b4fa <memcpy>
ffffffffc020ab28:	02f00793          	li	a5,47
ffffffffc020ab2c:	fefb0fa3          	sb	a5,-1(s6)
ffffffffc020ab30:	89e6                	mv	s3,s9
ffffffffc020ab32:	8b4a                	mv	s6,s2
ffffffffc020ab34:	b721                	j	ffffffffc020aa3c <sfs_namefile+0x7c>
ffffffffc020ab36:	5741                	li	a4,-16
ffffffffc020ab38:	8552                	mv	a0,s4
ffffffffc020ab3a:	e03a                	sd	a4,0(sp)
ffffffffc020ab3c:	a25f90ef          	jal	ra,ffffffffc0204560 <up>
ffffffffc020ab40:	6702                	ld	a4,0(sp)
ffffffffc020ab42:	89e6                	mv	s3,s9
ffffffffc020ab44:	8dba                	mv	s11,a4
ffffffffc020ab46:	bf11                	j	ffffffffc020aa5a <sfs_namefile+0x9a>
ffffffffc020ab48:	854e                	mv	a0,s3
ffffffffc020ab4a:	de3fc0ef          	jal	ra,ffffffffc020792c <inode_ref_dec>
ffffffffc020ab4e:	64a2                	ld	s1,8(sp)
ffffffffc020ab50:	85da                	mv	a1,s6
ffffffffc020ab52:	6c98                	ld	a4,24(s1)
ffffffffc020ab54:	6088                	ld	a0,0(s1)
ffffffffc020ab56:	1779                	addi	a4,a4,-2
ffffffffc020ab58:	41770bb3          	sub	s7,a4,s7
ffffffffc020ab5c:	865e                	mv	a2,s7
ffffffffc020ab5e:	0505                	addi	a0,a0,1
ffffffffc020ab60:	15b000ef          	jal	ra,ffffffffc020b4ba <memmove>
ffffffffc020ab64:	02f00713          	li	a4,47
ffffffffc020ab68:	fee50fa3          	sb	a4,-1(a0)
ffffffffc020ab6c:	955e                	add	a0,a0,s7
ffffffffc020ab6e:	00050023          	sb	zero,0(a0)
ffffffffc020ab72:	85de                	mv	a1,s7
ffffffffc020ab74:	8526                	mv	a0,s1
ffffffffc020ab76:	8e3fa0ef          	jal	ra,ffffffffc0205458 <iobuf_skip>
ffffffffc020ab7a:	8522                	mv	a0,s0
ffffffffc020ab7c:	cc2f70ef          	jal	ra,ffffffffc020203e <kfree>
ffffffffc020ab80:	b5dd                	j	ffffffffc020aa66 <sfs_namefile+0xa6>
ffffffffc020ab82:	89e6                	mv	s3,s9
ffffffffc020ab84:	5df1                	li	s11,-4
ffffffffc020ab86:	bdd1                	j	ffffffffc020aa5a <sfs_namefile+0x9a>
ffffffffc020ab88:	5df1                	li	s11,-4
ffffffffc020ab8a:	bdf1                	j	ffffffffc020aa66 <sfs_namefile+0xa6>
ffffffffc020ab8c:	00004697          	auipc	a3,0x4
ffffffffc020ab90:	60c68693          	addi	a3,a3,1548 # ffffffffc020f198 <dev_node_ops+0x8a8>
ffffffffc020ab94:	00001617          	auipc	a2,0x1
ffffffffc020ab98:	dfc60613          	addi	a2,a2,-516 # ffffffffc020b990 <commands+0x210>
ffffffffc020ab9c:	2e200593          	li	a1,738
ffffffffc020aba0:	00004517          	auipc	a0,0x4
ffffffffc020aba4:	33050513          	addi	a0,a0,816 # ffffffffc020eed0 <dev_node_ops+0x5e0>
ffffffffc020aba8:	8f7f50ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc020abac:	00004697          	auipc	a3,0x4
ffffffffc020abb0:	2ec68693          	addi	a3,a3,748 # ffffffffc020ee98 <dev_node_ops+0x5a8>
ffffffffc020abb4:	00001617          	auipc	a2,0x1
ffffffffc020abb8:	ddc60613          	addi	a2,a2,-548 # ffffffffc020b990 <commands+0x210>
ffffffffc020abbc:	2e100593          	li	a1,737
ffffffffc020abc0:	00004517          	auipc	a0,0x4
ffffffffc020abc4:	31050513          	addi	a0,a0,784 # ffffffffc020eed0 <dev_node_ops+0x5e0>
ffffffffc020abc8:	8d7f50ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc020abcc:	00004697          	auipc	a3,0x4
ffffffffc020abd0:	2cc68693          	addi	a3,a3,716 # ffffffffc020ee98 <dev_node_ops+0x5a8>
ffffffffc020abd4:	00001617          	auipc	a2,0x1
ffffffffc020abd8:	dbc60613          	addi	a2,a2,-580 # ffffffffc020b990 <commands+0x210>
ffffffffc020abdc:	2ce00593          	li	a1,718
ffffffffc020abe0:	00004517          	auipc	a0,0x4
ffffffffc020abe4:	2f050513          	addi	a0,a0,752 # ffffffffc020eed0 <dev_node_ops+0x5e0>
ffffffffc020abe8:	8b7f50ef          	jal	ra,ffffffffc020049e <__panic>
ffffffffc020abec:	00004697          	auipc	a3,0x4
ffffffffc020abf0:	0e468693          	addi	a3,a3,228 # ffffffffc020ecd0 <dev_node_ops+0x3e0>
ffffffffc020abf4:	00001617          	auipc	a2,0x1
ffffffffc020abf8:	d9c60613          	addi	a2,a2,-612 # ffffffffc020b990 <commands+0x210>
ffffffffc020abfc:	2cd00593          	li	a1,717
ffffffffc020ac00:	00004517          	auipc	a0,0x4
ffffffffc020ac04:	2d050513          	addi	a0,a0,720 # ffffffffc020eed0 <dev_node_ops+0x5e0>
ffffffffc020ac08:	897f50ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc020ac0c <sfs_rwblock_nolock>:
ffffffffc020ac0c:	7139                	addi	sp,sp,-64
ffffffffc020ac0e:	f822                	sd	s0,48(sp)
ffffffffc020ac10:	f426                	sd	s1,40(sp)
ffffffffc020ac12:	fc06                	sd	ra,56(sp)
ffffffffc020ac14:	842a                	mv	s0,a0
ffffffffc020ac16:	84b6                	mv	s1,a3
ffffffffc020ac18:	e211                	bnez	a2,ffffffffc020ac1c <sfs_rwblock_nolock+0x10>
ffffffffc020ac1a:	e715                	bnez	a4,ffffffffc020ac46 <sfs_rwblock_nolock+0x3a>
ffffffffc020ac1c:	405c                	lw	a5,4(s0)
ffffffffc020ac1e:	02f67463          	bgeu	a2,a5,ffffffffc020ac46 <sfs_rwblock_nolock+0x3a>
ffffffffc020ac22:	00c6169b          	slliw	a3,a2,0xc
ffffffffc020ac26:	1682                	slli	a3,a3,0x20
ffffffffc020ac28:	6605                	lui	a2,0x1
ffffffffc020ac2a:	9281                	srli	a3,a3,0x20
ffffffffc020ac2c:	850a                	mv	a0,sp
ffffffffc020ac2e:	fb4fa0ef          	jal	ra,ffffffffc02053e2 <iobuf_init>
ffffffffc020ac32:	85aa                	mv	a1,a0
ffffffffc020ac34:	7808                	ld	a0,48(s0)
ffffffffc020ac36:	8626                	mv	a2,s1
ffffffffc020ac38:	7118                	ld	a4,32(a0)
ffffffffc020ac3a:	9702                	jalr	a4
ffffffffc020ac3c:	70e2                	ld	ra,56(sp)
ffffffffc020ac3e:	7442                	ld	s0,48(sp)
ffffffffc020ac40:	74a2                	ld	s1,40(sp)
ffffffffc020ac42:	6121                	addi	sp,sp,64
ffffffffc020ac44:	8082                	ret
ffffffffc020ac46:	00004697          	auipc	a3,0x4
ffffffffc020ac4a:	68a68693          	addi	a3,a3,1674 # ffffffffc020f2d0 <sfs_node_fileops+0x80>
ffffffffc020ac4e:	00001617          	auipc	a2,0x1
ffffffffc020ac52:	d4260613          	addi	a2,a2,-702 # ffffffffc020b990 <commands+0x210>
ffffffffc020ac56:	45d5                	li	a1,21
ffffffffc020ac58:	00004517          	auipc	a0,0x4
ffffffffc020ac5c:	6b050513          	addi	a0,a0,1712 # ffffffffc020f308 <sfs_node_fileops+0xb8>
ffffffffc020ac60:	83ff50ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc020ac64 <sfs_rblock>:
ffffffffc020ac64:	7139                	addi	sp,sp,-64
ffffffffc020ac66:	ec4e                	sd	s3,24(sp)
ffffffffc020ac68:	89b6                	mv	s3,a3
ffffffffc020ac6a:	f822                	sd	s0,48(sp)
ffffffffc020ac6c:	f04a                	sd	s2,32(sp)
ffffffffc020ac6e:	e852                	sd	s4,16(sp)
ffffffffc020ac70:	fc06                	sd	ra,56(sp)
ffffffffc020ac72:	f426                	sd	s1,40(sp)
ffffffffc020ac74:	e456                	sd	s5,8(sp)
ffffffffc020ac76:	8a2a                	mv	s4,a0
ffffffffc020ac78:	892e                	mv	s2,a1
ffffffffc020ac7a:	8432                	mv	s0,a2
ffffffffc020ac7c:	2e0000ef          	jal	ra,ffffffffc020af5c <lock_sfs_io>
ffffffffc020ac80:	04098063          	beqz	s3,ffffffffc020acc0 <sfs_rblock+0x5c>
ffffffffc020ac84:	013409bb          	addw	s3,s0,s3
ffffffffc020ac88:	6a85                	lui	s5,0x1
ffffffffc020ac8a:	a021                	j	ffffffffc020ac92 <sfs_rblock+0x2e>
ffffffffc020ac8c:	9956                	add	s2,s2,s5
ffffffffc020ac8e:	02898963          	beq	s3,s0,ffffffffc020acc0 <sfs_rblock+0x5c>
ffffffffc020ac92:	8622                	mv	a2,s0
ffffffffc020ac94:	85ca                	mv	a1,s2
ffffffffc020ac96:	4705                	li	a4,1
ffffffffc020ac98:	4681                	li	a3,0
ffffffffc020ac9a:	8552                	mv	a0,s4
ffffffffc020ac9c:	f71ff0ef          	jal	ra,ffffffffc020ac0c <sfs_rwblock_nolock>
ffffffffc020aca0:	84aa                	mv	s1,a0
ffffffffc020aca2:	2405                	addiw	s0,s0,1
ffffffffc020aca4:	d565                	beqz	a0,ffffffffc020ac8c <sfs_rblock+0x28>
ffffffffc020aca6:	8552                	mv	a0,s4
ffffffffc020aca8:	2c4000ef          	jal	ra,ffffffffc020af6c <unlock_sfs_io>
ffffffffc020acac:	70e2                	ld	ra,56(sp)
ffffffffc020acae:	7442                	ld	s0,48(sp)
ffffffffc020acb0:	7902                	ld	s2,32(sp)
ffffffffc020acb2:	69e2                	ld	s3,24(sp)
ffffffffc020acb4:	6a42                	ld	s4,16(sp)
ffffffffc020acb6:	6aa2                	ld	s5,8(sp)
ffffffffc020acb8:	8526                	mv	a0,s1
ffffffffc020acba:	74a2                	ld	s1,40(sp)
ffffffffc020acbc:	6121                	addi	sp,sp,64
ffffffffc020acbe:	8082                	ret
ffffffffc020acc0:	4481                	li	s1,0
ffffffffc020acc2:	b7d5                	j	ffffffffc020aca6 <sfs_rblock+0x42>

ffffffffc020acc4 <sfs_wblock>:
ffffffffc020acc4:	7139                	addi	sp,sp,-64
ffffffffc020acc6:	ec4e                	sd	s3,24(sp)
ffffffffc020acc8:	89b6                	mv	s3,a3
ffffffffc020acca:	f822                	sd	s0,48(sp)
ffffffffc020accc:	f04a                	sd	s2,32(sp)
ffffffffc020acce:	e852                	sd	s4,16(sp)
ffffffffc020acd0:	fc06                	sd	ra,56(sp)
ffffffffc020acd2:	f426                	sd	s1,40(sp)
ffffffffc020acd4:	e456                	sd	s5,8(sp)
ffffffffc020acd6:	8a2a                	mv	s4,a0
ffffffffc020acd8:	892e                	mv	s2,a1
ffffffffc020acda:	8432                	mv	s0,a2
ffffffffc020acdc:	280000ef          	jal	ra,ffffffffc020af5c <lock_sfs_io>
ffffffffc020ace0:	04098063          	beqz	s3,ffffffffc020ad20 <sfs_wblock+0x5c>
ffffffffc020ace4:	013409bb          	addw	s3,s0,s3
ffffffffc020ace8:	6a85                	lui	s5,0x1
ffffffffc020acea:	a021                	j	ffffffffc020acf2 <sfs_wblock+0x2e>
ffffffffc020acec:	9956                	add	s2,s2,s5
ffffffffc020acee:	02898963          	beq	s3,s0,ffffffffc020ad20 <sfs_wblock+0x5c>
ffffffffc020acf2:	8622                	mv	a2,s0
ffffffffc020acf4:	85ca                	mv	a1,s2
ffffffffc020acf6:	4705                	li	a4,1
ffffffffc020acf8:	4685                	li	a3,1
ffffffffc020acfa:	8552                	mv	a0,s4
ffffffffc020acfc:	f11ff0ef          	jal	ra,ffffffffc020ac0c <sfs_rwblock_nolock>
ffffffffc020ad00:	84aa                	mv	s1,a0
ffffffffc020ad02:	2405                	addiw	s0,s0,1
ffffffffc020ad04:	d565                	beqz	a0,ffffffffc020acec <sfs_wblock+0x28>
ffffffffc020ad06:	8552                	mv	a0,s4
ffffffffc020ad08:	264000ef          	jal	ra,ffffffffc020af6c <unlock_sfs_io>
ffffffffc020ad0c:	70e2                	ld	ra,56(sp)
ffffffffc020ad0e:	7442                	ld	s0,48(sp)
ffffffffc020ad10:	7902                	ld	s2,32(sp)
ffffffffc020ad12:	69e2                	ld	s3,24(sp)
ffffffffc020ad14:	6a42                	ld	s4,16(sp)
ffffffffc020ad16:	6aa2                	ld	s5,8(sp)
ffffffffc020ad18:	8526                	mv	a0,s1
ffffffffc020ad1a:	74a2                	ld	s1,40(sp)
ffffffffc020ad1c:	6121                	addi	sp,sp,64
ffffffffc020ad1e:	8082                	ret
ffffffffc020ad20:	4481                	li	s1,0
ffffffffc020ad22:	b7d5                	j	ffffffffc020ad06 <sfs_wblock+0x42>

ffffffffc020ad24 <sfs_rbuf>:
ffffffffc020ad24:	7179                	addi	sp,sp,-48
ffffffffc020ad26:	f406                	sd	ra,40(sp)
ffffffffc020ad28:	f022                	sd	s0,32(sp)
ffffffffc020ad2a:	ec26                	sd	s1,24(sp)
ffffffffc020ad2c:	e84a                	sd	s2,16(sp)
ffffffffc020ad2e:	e44e                	sd	s3,8(sp)
ffffffffc020ad30:	e052                	sd	s4,0(sp)
ffffffffc020ad32:	6785                	lui	a5,0x1
ffffffffc020ad34:	04f77863          	bgeu	a4,a5,ffffffffc020ad84 <sfs_rbuf+0x60>
ffffffffc020ad38:	84ba                	mv	s1,a4
ffffffffc020ad3a:	9732                	add	a4,a4,a2
ffffffffc020ad3c:	89b2                	mv	s3,a2
ffffffffc020ad3e:	04e7e363          	bltu	a5,a4,ffffffffc020ad84 <sfs_rbuf+0x60>
ffffffffc020ad42:	8936                	mv	s2,a3
ffffffffc020ad44:	842a                	mv	s0,a0
ffffffffc020ad46:	8a2e                	mv	s4,a1
ffffffffc020ad48:	214000ef          	jal	ra,ffffffffc020af5c <lock_sfs_io>
ffffffffc020ad4c:	642c                	ld	a1,72(s0)
ffffffffc020ad4e:	864a                	mv	a2,s2
ffffffffc020ad50:	4705                	li	a4,1
ffffffffc020ad52:	4681                	li	a3,0
ffffffffc020ad54:	8522                	mv	a0,s0
ffffffffc020ad56:	eb7ff0ef          	jal	ra,ffffffffc020ac0c <sfs_rwblock_nolock>
ffffffffc020ad5a:	892a                	mv	s2,a0
ffffffffc020ad5c:	cd09                	beqz	a0,ffffffffc020ad76 <sfs_rbuf+0x52>
ffffffffc020ad5e:	8522                	mv	a0,s0
ffffffffc020ad60:	20c000ef          	jal	ra,ffffffffc020af6c <unlock_sfs_io>
ffffffffc020ad64:	70a2                	ld	ra,40(sp)
ffffffffc020ad66:	7402                	ld	s0,32(sp)
ffffffffc020ad68:	64e2                	ld	s1,24(sp)
ffffffffc020ad6a:	69a2                	ld	s3,8(sp)
ffffffffc020ad6c:	6a02                	ld	s4,0(sp)
ffffffffc020ad6e:	854a                	mv	a0,s2
ffffffffc020ad70:	6942                	ld	s2,16(sp)
ffffffffc020ad72:	6145                	addi	sp,sp,48
ffffffffc020ad74:	8082                	ret
ffffffffc020ad76:	642c                	ld	a1,72(s0)
ffffffffc020ad78:	864e                	mv	a2,s3
ffffffffc020ad7a:	8552                	mv	a0,s4
ffffffffc020ad7c:	95a6                	add	a1,a1,s1
ffffffffc020ad7e:	77c000ef          	jal	ra,ffffffffc020b4fa <memcpy>
ffffffffc020ad82:	bff1                	j	ffffffffc020ad5e <sfs_rbuf+0x3a>
ffffffffc020ad84:	00004697          	auipc	a3,0x4
ffffffffc020ad88:	59c68693          	addi	a3,a3,1436 # ffffffffc020f320 <sfs_node_fileops+0xd0>
ffffffffc020ad8c:	00001617          	auipc	a2,0x1
ffffffffc020ad90:	c0460613          	addi	a2,a2,-1020 # ffffffffc020b990 <commands+0x210>
ffffffffc020ad94:	05500593          	li	a1,85
ffffffffc020ad98:	00004517          	auipc	a0,0x4
ffffffffc020ad9c:	57050513          	addi	a0,a0,1392 # ffffffffc020f308 <sfs_node_fileops+0xb8>
ffffffffc020ada0:	efef50ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc020ada4 <sfs_wbuf>:
ffffffffc020ada4:	7139                	addi	sp,sp,-64
ffffffffc020ada6:	fc06                	sd	ra,56(sp)
ffffffffc020ada8:	f822                	sd	s0,48(sp)
ffffffffc020adaa:	f426                	sd	s1,40(sp)
ffffffffc020adac:	f04a                	sd	s2,32(sp)
ffffffffc020adae:	ec4e                	sd	s3,24(sp)
ffffffffc020adb0:	e852                	sd	s4,16(sp)
ffffffffc020adb2:	e456                	sd	s5,8(sp)
ffffffffc020adb4:	6785                	lui	a5,0x1
ffffffffc020adb6:	06f77163          	bgeu	a4,a5,ffffffffc020ae18 <sfs_wbuf+0x74>
ffffffffc020adba:	893a                	mv	s2,a4
ffffffffc020adbc:	9732                	add	a4,a4,a2
ffffffffc020adbe:	8a32                	mv	s4,a2
ffffffffc020adc0:	04e7ec63          	bltu	a5,a4,ffffffffc020ae18 <sfs_wbuf+0x74>
ffffffffc020adc4:	842a                	mv	s0,a0
ffffffffc020adc6:	89b6                	mv	s3,a3
ffffffffc020adc8:	8aae                	mv	s5,a1
ffffffffc020adca:	192000ef          	jal	ra,ffffffffc020af5c <lock_sfs_io>
ffffffffc020adce:	642c                	ld	a1,72(s0)
ffffffffc020add0:	4705                	li	a4,1
ffffffffc020add2:	4681                	li	a3,0
ffffffffc020add4:	864e                	mv	a2,s3
ffffffffc020add6:	8522                	mv	a0,s0
ffffffffc020add8:	e35ff0ef          	jal	ra,ffffffffc020ac0c <sfs_rwblock_nolock>
ffffffffc020addc:	84aa                	mv	s1,a0
ffffffffc020adde:	cd11                	beqz	a0,ffffffffc020adfa <sfs_wbuf+0x56>
ffffffffc020ade0:	8522                	mv	a0,s0
ffffffffc020ade2:	18a000ef          	jal	ra,ffffffffc020af6c <unlock_sfs_io>
ffffffffc020ade6:	70e2                	ld	ra,56(sp)
ffffffffc020ade8:	7442                	ld	s0,48(sp)
ffffffffc020adea:	7902                	ld	s2,32(sp)
ffffffffc020adec:	69e2                	ld	s3,24(sp)
ffffffffc020adee:	6a42                	ld	s4,16(sp)
ffffffffc020adf0:	6aa2                	ld	s5,8(sp)
ffffffffc020adf2:	8526                	mv	a0,s1
ffffffffc020adf4:	74a2                	ld	s1,40(sp)
ffffffffc020adf6:	6121                	addi	sp,sp,64
ffffffffc020adf8:	8082                	ret
ffffffffc020adfa:	6428                	ld	a0,72(s0)
ffffffffc020adfc:	8652                	mv	a2,s4
ffffffffc020adfe:	85d6                	mv	a1,s5
ffffffffc020ae00:	954a                	add	a0,a0,s2
ffffffffc020ae02:	6f8000ef          	jal	ra,ffffffffc020b4fa <memcpy>
ffffffffc020ae06:	642c                	ld	a1,72(s0)
ffffffffc020ae08:	4705                	li	a4,1
ffffffffc020ae0a:	4685                	li	a3,1
ffffffffc020ae0c:	864e                	mv	a2,s3
ffffffffc020ae0e:	8522                	mv	a0,s0
ffffffffc020ae10:	dfdff0ef          	jal	ra,ffffffffc020ac0c <sfs_rwblock_nolock>
ffffffffc020ae14:	84aa                	mv	s1,a0
ffffffffc020ae16:	b7e9                	j	ffffffffc020ade0 <sfs_wbuf+0x3c>
ffffffffc020ae18:	00004697          	auipc	a3,0x4
ffffffffc020ae1c:	50868693          	addi	a3,a3,1288 # ffffffffc020f320 <sfs_node_fileops+0xd0>
ffffffffc020ae20:	00001617          	auipc	a2,0x1
ffffffffc020ae24:	b7060613          	addi	a2,a2,-1168 # ffffffffc020b990 <commands+0x210>
ffffffffc020ae28:	06b00593          	li	a1,107
ffffffffc020ae2c:	00004517          	auipc	a0,0x4
ffffffffc020ae30:	4dc50513          	addi	a0,a0,1244 # ffffffffc020f308 <sfs_node_fileops+0xb8>
ffffffffc020ae34:	e6af50ef          	jal	ra,ffffffffc020049e <__panic>

ffffffffc020ae38 <sfs_sync_super>:
ffffffffc020ae38:	1101                	addi	sp,sp,-32
ffffffffc020ae3a:	ec06                	sd	ra,24(sp)
ffffffffc020ae3c:	e822                	sd	s0,16(sp)
ffffffffc020ae3e:	e426                	sd	s1,8(sp)
ffffffffc020ae40:	842a                	mv	s0,a0
ffffffffc020ae42:	11a000ef          	jal	ra,ffffffffc020af5c <lock_sfs_io>
ffffffffc020ae46:	6428                	ld	a0,72(s0)
ffffffffc020ae48:	6605                	lui	a2,0x1
ffffffffc020ae4a:	4581                	li	a1,0
ffffffffc020ae4c:	65c000ef          	jal	ra,ffffffffc020b4a8 <memset>
ffffffffc020ae50:	6428                	ld	a0,72(s0)
ffffffffc020ae52:	85a2                	mv	a1,s0
ffffffffc020ae54:	02c00613          	li	a2,44
ffffffffc020ae58:	6a2000ef          	jal	ra,ffffffffc020b4fa <memcpy>
ffffffffc020ae5c:	642c                	ld	a1,72(s0)
ffffffffc020ae5e:	4701                	li	a4,0
ffffffffc020ae60:	4685                	li	a3,1
ffffffffc020ae62:	4601                	li	a2,0
ffffffffc020ae64:	8522                	mv	a0,s0
ffffffffc020ae66:	da7ff0ef          	jal	ra,ffffffffc020ac0c <sfs_rwblock_nolock>
ffffffffc020ae6a:	84aa                	mv	s1,a0
ffffffffc020ae6c:	8522                	mv	a0,s0
ffffffffc020ae6e:	0fe000ef          	jal	ra,ffffffffc020af6c <unlock_sfs_io>
ffffffffc020ae72:	60e2                	ld	ra,24(sp)
ffffffffc020ae74:	6442                	ld	s0,16(sp)
ffffffffc020ae76:	8526                	mv	a0,s1
ffffffffc020ae78:	64a2                	ld	s1,8(sp)
ffffffffc020ae7a:	6105                	addi	sp,sp,32
ffffffffc020ae7c:	8082                	ret

ffffffffc020ae7e <sfs_sync_freemap>:
ffffffffc020ae7e:	7139                	addi	sp,sp,-64
ffffffffc020ae80:	ec4e                	sd	s3,24(sp)
ffffffffc020ae82:	e852                	sd	s4,16(sp)
ffffffffc020ae84:	00456983          	lwu	s3,4(a0)
ffffffffc020ae88:	8a2a                	mv	s4,a0
ffffffffc020ae8a:	7d08                	ld	a0,56(a0)
ffffffffc020ae8c:	67a1                	lui	a5,0x8
ffffffffc020ae8e:	17fd                	addi	a5,a5,-1
ffffffffc020ae90:	4581                	li	a1,0
ffffffffc020ae92:	f822                	sd	s0,48(sp)
ffffffffc020ae94:	fc06                	sd	ra,56(sp)
ffffffffc020ae96:	f426                	sd	s1,40(sp)
ffffffffc020ae98:	f04a                	sd	s2,32(sp)
ffffffffc020ae9a:	e456                	sd	s5,8(sp)
ffffffffc020ae9c:	99be                	add	s3,s3,a5
ffffffffc020ae9e:	a1cfe0ef          	jal	ra,ffffffffc02090ba <bitmap_getdata>
ffffffffc020aea2:	00f9d993          	srli	s3,s3,0xf
ffffffffc020aea6:	842a                	mv	s0,a0
ffffffffc020aea8:	8552                	mv	a0,s4
ffffffffc020aeaa:	0b2000ef          	jal	ra,ffffffffc020af5c <lock_sfs_io>
ffffffffc020aeae:	04098163          	beqz	s3,ffffffffc020aef0 <sfs_sync_freemap+0x72>
ffffffffc020aeb2:	09b2                	slli	s3,s3,0xc
ffffffffc020aeb4:	99a2                	add	s3,s3,s0
ffffffffc020aeb6:	4909                	li	s2,2
ffffffffc020aeb8:	6a85                	lui	s5,0x1
ffffffffc020aeba:	a021                	j	ffffffffc020aec2 <sfs_sync_freemap+0x44>
ffffffffc020aebc:	2905                	addiw	s2,s2,1
ffffffffc020aebe:	02898963          	beq	s3,s0,ffffffffc020aef0 <sfs_sync_freemap+0x72>
ffffffffc020aec2:	85a2                	mv	a1,s0
ffffffffc020aec4:	864a                	mv	a2,s2
ffffffffc020aec6:	4705                	li	a4,1
ffffffffc020aec8:	4685                	li	a3,1
ffffffffc020aeca:	8552                	mv	a0,s4
ffffffffc020aecc:	d41ff0ef          	jal	ra,ffffffffc020ac0c <sfs_rwblock_nolock>
ffffffffc020aed0:	84aa                	mv	s1,a0
ffffffffc020aed2:	9456                	add	s0,s0,s5
ffffffffc020aed4:	d565                	beqz	a0,ffffffffc020aebc <sfs_sync_freemap+0x3e>
ffffffffc020aed6:	8552                	mv	a0,s4
ffffffffc020aed8:	094000ef          	jal	ra,ffffffffc020af6c <unlock_sfs_io>
ffffffffc020aedc:	70e2                	ld	ra,56(sp)
ffffffffc020aede:	7442                	ld	s0,48(sp)
ffffffffc020aee0:	7902                	ld	s2,32(sp)
ffffffffc020aee2:	69e2                	ld	s3,24(sp)
ffffffffc020aee4:	6a42                	ld	s4,16(sp)
ffffffffc020aee6:	6aa2                	ld	s5,8(sp)
ffffffffc020aee8:	8526                	mv	a0,s1
ffffffffc020aeea:	74a2                	ld	s1,40(sp)
ffffffffc020aeec:	6121                	addi	sp,sp,64
ffffffffc020aeee:	8082                	ret
ffffffffc020aef0:	4481                	li	s1,0
ffffffffc020aef2:	b7d5                	j	ffffffffc020aed6 <sfs_sync_freemap+0x58>

ffffffffc020aef4 <sfs_clear_block>:
ffffffffc020aef4:	7179                	addi	sp,sp,-48
ffffffffc020aef6:	f022                	sd	s0,32(sp)
ffffffffc020aef8:	e84a                	sd	s2,16(sp)
ffffffffc020aefa:	e44e                	sd	s3,8(sp)
ffffffffc020aefc:	f406                	sd	ra,40(sp)
ffffffffc020aefe:	89b2                	mv	s3,a2
ffffffffc020af00:	ec26                	sd	s1,24(sp)
ffffffffc020af02:	892a                	mv	s2,a0
ffffffffc020af04:	842e                	mv	s0,a1
ffffffffc020af06:	056000ef          	jal	ra,ffffffffc020af5c <lock_sfs_io>
ffffffffc020af0a:	04893503          	ld	a0,72(s2)
ffffffffc020af0e:	6605                	lui	a2,0x1
ffffffffc020af10:	4581                	li	a1,0
ffffffffc020af12:	596000ef          	jal	ra,ffffffffc020b4a8 <memset>
ffffffffc020af16:	02098d63          	beqz	s3,ffffffffc020af50 <sfs_clear_block+0x5c>
ffffffffc020af1a:	013409bb          	addw	s3,s0,s3
ffffffffc020af1e:	a019                	j	ffffffffc020af24 <sfs_clear_block+0x30>
ffffffffc020af20:	02898863          	beq	s3,s0,ffffffffc020af50 <sfs_clear_block+0x5c>
ffffffffc020af24:	04893583          	ld	a1,72(s2)
ffffffffc020af28:	8622                	mv	a2,s0
ffffffffc020af2a:	4705                	li	a4,1
ffffffffc020af2c:	4685                	li	a3,1
ffffffffc020af2e:	854a                	mv	a0,s2
ffffffffc020af30:	cddff0ef          	jal	ra,ffffffffc020ac0c <sfs_rwblock_nolock>
ffffffffc020af34:	84aa                	mv	s1,a0
ffffffffc020af36:	2405                	addiw	s0,s0,1
ffffffffc020af38:	d565                	beqz	a0,ffffffffc020af20 <sfs_clear_block+0x2c>
ffffffffc020af3a:	854a                	mv	a0,s2
ffffffffc020af3c:	030000ef          	jal	ra,ffffffffc020af6c <unlock_sfs_io>
ffffffffc020af40:	70a2                	ld	ra,40(sp)
ffffffffc020af42:	7402                	ld	s0,32(sp)
ffffffffc020af44:	6942                	ld	s2,16(sp)
ffffffffc020af46:	69a2                	ld	s3,8(sp)
ffffffffc020af48:	8526                	mv	a0,s1
ffffffffc020af4a:	64e2                	ld	s1,24(sp)
ffffffffc020af4c:	6145                	addi	sp,sp,48
ffffffffc020af4e:	8082                	ret
ffffffffc020af50:	4481                	li	s1,0
ffffffffc020af52:	b7e5                	j	ffffffffc020af3a <sfs_clear_block+0x46>

ffffffffc020af54 <lock_sfs_fs>:
ffffffffc020af54:	05050513          	addi	a0,a0,80
ffffffffc020af58:	e0cf906f          	j	ffffffffc0204564 <down>

ffffffffc020af5c <lock_sfs_io>:
ffffffffc020af5c:	06850513          	addi	a0,a0,104
ffffffffc020af60:	e04f906f          	j	ffffffffc0204564 <down>

ffffffffc020af64 <unlock_sfs_fs>:
ffffffffc020af64:	05050513          	addi	a0,a0,80
ffffffffc020af68:	df8f906f          	j	ffffffffc0204560 <up>

ffffffffc020af6c <unlock_sfs_io>:
ffffffffc020af6c:	06850513          	addi	a0,a0,104
ffffffffc020af70:	df0f906f          	j	ffffffffc0204560 <up>

ffffffffc020af74 <hash32>:
ffffffffc020af74:	9e3707b7          	lui	a5,0x9e370
ffffffffc020af78:	2785                	addiw	a5,a5,1
ffffffffc020af7a:	02a7853b          	mulw	a0,a5,a0
ffffffffc020af7e:	02000793          	li	a5,32
ffffffffc020af82:	9f8d                	subw	a5,a5,a1
ffffffffc020af84:	00f5553b          	srlw	a0,a0,a5
ffffffffc020af88:	8082                	ret

ffffffffc020af8a <printnum>:
ffffffffc020af8a:	02071893          	slli	a7,a4,0x20
ffffffffc020af8e:	7139                	addi	sp,sp,-64
ffffffffc020af90:	0208d893          	srli	a7,a7,0x20
ffffffffc020af94:	e456                	sd	s5,8(sp)
ffffffffc020af96:	0316fab3          	remu	s5,a3,a7
ffffffffc020af9a:	f822                	sd	s0,48(sp)
ffffffffc020af9c:	f426                	sd	s1,40(sp)
ffffffffc020af9e:	f04a                	sd	s2,32(sp)
ffffffffc020afa0:	ec4e                	sd	s3,24(sp)
ffffffffc020afa2:	fc06                	sd	ra,56(sp)
ffffffffc020afa4:	e852                	sd	s4,16(sp)
ffffffffc020afa6:	84aa                	mv	s1,a0
ffffffffc020afa8:	89ae                	mv	s3,a1
ffffffffc020afaa:	8932                	mv	s2,a2
ffffffffc020afac:	fff7841b          	addiw	s0,a5,-1
ffffffffc020afb0:	2a81                	sext.w	s5,s5
ffffffffc020afb2:	0516f163          	bgeu	a3,a7,ffffffffc020aff4 <printnum+0x6a>
ffffffffc020afb6:	8a42                	mv	s4,a6
ffffffffc020afb8:	00805863          	blez	s0,ffffffffc020afc8 <printnum+0x3e>
ffffffffc020afbc:	347d                	addiw	s0,s0,-1
ffffffffc020afbe:	864e                	mv	a2,s3
ffffffffc020afc0:	85ca                	mv	a1,s2
ffffffffc020afc2:	8552                	mv	a0,s4
ffffffffc020afc4:	9482                	jalr	s1
ffffffffc020afc6:	f87d                	bnez	s0,ffffffffc020afbc <printnum+0x32>
ffffffffc020afc8:	1a82                	slli	s5,s5,0x20
ffffffffc020afca:	00004797          	auipc	a5,0x4
ffffffffc020afce:	39e78793          	addi	a5,a5,926 # ffffffffc020f368 <sfs_node_fileops+0x118>
ffffffffc020afd2:	020ada93          	srli	s5,s5,0x20
ffffffffc020afd6:	9abe                	add	s5,s5,a5
ffffffffc020afd8:	7442                	ld	s0,48(sp)
ffffffffc020afda:	000ac503          	lbu	a0,0(s5) # 1000 <_binary_bin_swap_img_size-0x6d00>
ffffffffc020afde:	70e2                	ld	ra,56(sp)
ffffffffc020afe0:	6a42                	ld	s4,16(sp)
ffffffffc020afe2:	6aa2                	ld	s5,8(sp)
ffffffffc020afe4:	864e                	mv	a2,s3
ffffffffc020afe6:	85ca                	mv	a1,s2
ffffffffc020afe8:	69e2                	ld	s3,24(sp)
ffffffffc020afea:	7902                	ld	s2,32(sp)
ffffffffc020afec:	87a6                	mv	a5,s1
ffffffffc020afee:	74a2                	ld	s1,40(sp)
ffffffffc020aff0:	6121                	addi	sp,sp,64
ffffffffc020aff2:	8782                	jr	a5
ffffffffc020aff4:	0316d6b3          	divu	a3,a3,a7
ffffffffc020aff8:	87a2                	mv	a5,s0
ffffffffc020affa:	f91ff0ef          	jal	ra,ffffffffc020af8a <printnum>
ffffffffc020affe:	b7e9                	j	ffffffffc020afc8 <printnum+0x3e>

ffffffffc020b000 <sprintputch>:
ffffffffc020b000:	499c                	lw	a5,16(a1)
ffffffffc020b002:	6198                	ld	a4,0(a1)
ffffffffc020b004:	6594                	ld	a3,8(a1)
ffffffffc020b006:	2785                	addiw	a5,a5,1
ffffffffc020b008:	c99c                	sw	a5,16(a1)
ffffffffc020b00a:	00d77763          	bgeu	a4,a3,ffffffffc020b018 <sprintputch+0x18>
ffffffffc020b00e:	00170793          	addi	a5,a4,1
ffffffffc020b012:	e19c                	sd	a5,0(a1)
ffffffffc020b014:	00a70023          	sb	a0,0(a4)
ffffffffc020b018:	8082                	ret

ffffffffc020b01a <vprintfmt>:
ffffffffc020b01a:	7119                	addi	sp,sp,-128
ffffffffc020b01c:	f4a6                	sd	s1,104(sp)
ffffffffc020b01e:	f0ca                	sd	s2,96(sp)
ffffffffc020b020:	ecce                	sd	s3,88(sp)
ffffffffc020b022:	e8d2                	sd	s4,80(sp)
ffffffffc020b024:	e4d6                	sd	s5,72(sp)
ffffffffc020b026:	e0da                	sd	s6,64(sp)
ffffffffc020b028:	fc5e                	sd	s7,56(sp)
ffffffffc020b02a:	ec6e                	sd	s11,24(sp)
ffffffffc020b02c:	fc86                	sd	ra,120(sp)
ffffffffc020b02e:	f8a2                	sd	s0,112(sp)
ffffffffc020b030:	f862                	sd	s8,48(sp)
ffffffffc020b032:	f466                	sd	s9,40(sp)
ffffffffc020b034:	f06a                	sd	s10,32(sp)
ffffffffc020b036:	89aa                	mv	s3,a0
ffffffffc020b038:	892e                	mv	s2,a1
ffffffffc020b03a:	84b2                	mv	s1,a2
ffffffffc020b03c:	8db6                	mv	s11,a3
ffffffffc020b03e:	8aba                	mv	s5,a4
ffffffffc020b040:	02500a13          	li	s4,37
ffffffffc020b044:	5bfd                	li	s7,-1
ffffffffc020b046:	00004b17          	auipc	s6,0x4
ffffffffc020b04a:	34eb0b13          	addi	s6,s6,846 # ffffffffc020f394 <sfs_node_fileops+0x144>
ffffffffc020b04e:	000dc503          	lbu	a0,0(s11) # 2000 <_binary_bin_swap_img_size-0x5d00>
ffffffffc020b052:	001d8413          	addi	s0,s11,1
ffffffffc020b056:	01450b63          	beq	a0,s4,ffffffffc020b06c <vprintfmt+0x52>
ffffffffc020b05a:	c129                	beqz	a0,ffffffffc020b09c <vprintfmt+0x82>
ffffffffc020b05c:	864a                	mv	a2,s2
ffffffffc020b05e:	85a6                	mv	a1,s1
ffffffffc020b060:	0405                	addi	s0,s0,1
ffffffffc020b062:	9982                	jalr	s3
ffffffffc020b064:	fff44503          	lbu	a0,-1(s0)
ffffffffc020b068:	ff4519e3          	bne	a0,s4,ffffffffc020b05a <vprintfmt+0x40>
ffffffffc020b06c:	00044583          	lbu	a1,0(s0)
ffffffffc020b070:	02000813          	li	a6,32
ffffffffc020b074:	4d01                	li	s10,0
ffffffffc020b076:	4301                	li	t1,0
ffffffffc020b078:	5cfd                	li	s9,-1
ffffffffc020b07a:	5c7d                	li	s8,-1
ffffffffc020b07c:	05500513          	li	a0,85
ffffffffc020b080:	48a5                	li	a7,9
ffffffffc020b082:	fdd5861b          	addiw	a2,a1,-35
ffffffffc020b086:	0ff67613          	zext.b	a2,a2
ffffffffc020b08a:	00140d93          	addi	s11,s0,1
ffffffffc020b08e:	04c56263          	bltu	a0,a2,ffffffffc020b0d2 <vprintfmt+0xb8>
ffffffffc020b092:	060a                	slli	a2,a2,0x2
ffffffffc020b094:	965a                	add	a2,a2,s6
ffffffffc020b096:	4214                	lw	a3,0(a2)
ffffffffc020b098:	96da                	add	a3,a3,s6
ffffffffc020b09a:	8682                	jr	a3
ffffffffc020b09c:	70e6                	ld	ra,120(sp)
ffffffffc020b09e:	7446                	ld	s0,112(sp)
ffffffffc020b0a0:	74a6                	ld	s1,104(sp)
ffffffffc020b0a2:	7906                	ld	s2,96(sp)
ffffffffc020b0a4:	69e6                	ld	s3,88(sp)
ffffffffc020b0a6:	6a46                	ld	s4,80(sp)
ffffffffc020b0a8:	6aa6                	ld	s5,72(sp)
ffffffffc020b0aa:	6b06                	ld	s6,64(sp)
ffffffffc020b0ac:	7be2                	ld	s7,56(sp)
ffffffffc020b0ae:	7c42                	ld	s8,48(sp)
ffffffffc020b0b0:	7ca2                	ld	s9,40(sp)
ffffffffc020b0b2:	7d02                	ld	s10,32(sp)
ffffffffc020b0b4:	6de2                	ld	s11,24(sp)
ffffffffc020b0b6:	6109                	addi	sp,sp,128
ffffffffc020b0b8:	8082                	ret
ffffffffc020b0ba:	882e                	mv	a6,a1
ffffffffc020b0bc:	00144583          	lbu	a1,1(s0)
ffffffffc020b0c0:	846e                	mv	s0,s11
ffffffffc020b0c2:	00140d93          	addi	s11,s0,1
ffffffffc020b0c6:	fdd5861b          	addiw	a2,a1,-35
ffffffffc020b0ca:	0ff67613          	zext.b	a2,a2
ffffffffc020b0ce:	fcc572e3          	bgeu	a0,a2,ffffffffc020b092 <vprintfmt+0x78>
ffffffffc020b0d2:	864a                	mv	a2,s2
ffffffffc020b0d4:	85a6                	mv	a1,s1
ffffffffc020b0d6:	02500513          	li	a0,37
ffffffffc020b0da:	9982                	jalr	s3
ffffffffc020b0dc:	fff44783          	lbu	a5,-1(s0)
ffffffffc020b0e0:	8da2                	mv	s11,s0
ffffffffc020b0e2:	f74786e3          	beq	a5,s4,ffffffffc020b04e <vprintfmt+0x34>
ffffffffc020b0e6:	ffedc783          	lbu	a5,-2(s11)
ffffffffc020b0ea:	1dfd                	addi	s11,s11,-1
ffffffffc020b0ec:	ff479de3          	bne	a5,s4,ffffffffc020b0e6 <vprintfmt+0xcc>
ffffffffc020b0f0:	bfb9                	j	ffffffffc020b04e <vprintfmt+0x34>
ffffffffc020b0f2:	fd058c9b          	addiw	s9,a1,-48
ffffffffc020b0f6:	00144583          	lbu	a1,1(s0)
ffffffffc020b0fa:	846e                	mv	s0,s11
ffffffffc020b0fc:	fd05869b          	addiw	a3,a1,-48
ffffffffc020b100:	0005861b          	sext.w	a2,a1
ffffffffc020b104:	02d8e463          	bltu	a7,a3,ffffffffc020b12c <vprintfmt+0x112>
ffffffffc020b108:	00144583          	lbu	a1,1(s0)
ffffffffc020b10c:	002c969b          	slliw	a3,s9,0x2
ffffffffc020b110:	0196873b          	addw	a4,a3,s9
ffffffffc020b114:	0017171b          	slliw	a4,a4,0x1
ffffffffc020b118:	9f31                	addw	a4,a4,a2
ffffffffc020b11a:	fd05869b          	addiw	a3,a1,-48
ffffffffc020b11e:	0405                	addi	s0,s0,1
ffffffffc020b120:	fd070c9b          	addiw	s9,a4,-48
ffffffffc020b124:	0005861b          	sext.w	a2,a1
ffffffffc020b128:	fed8f0e3          	bgeu	a7,a3,ffffffffc020b108 <vprintfmt+0xee>
ffffffffc020b12c:	f40c5be3          	bgez	s8,ffffffffc020b082 <vprintfmt+0x68>
ffffffffc020b130:	8c66                	mv	s8,s9
ffffffffc020b132:	5cfd                	li	s9,-1
ffffffffc020b134:	b7b9                	j	ffffffffc020b082 <vprintfmt+0x68>
ffffffffc020b136:	fffc4693          	not	a3,s8
ffffffffc020b13a:	96fd                	srai	a3,a3,0x3f
ffffffffc020b13c:	00dc77b3          	and	a5,s8,a3
ffffffffc020b140:	00144583          	lbu	a1,1(s0)
ffffffffc020b144:	00078c1b          	sext.w	s8,a5
ffffffffc020b148:	846e                	mv	s0,s11
ffffffffc020b14a:	bf25                	j	ffffffffc020b082 <vprintfmt+0x68>
ffffffffc020b14c:	000aac83          	lw	s9,0(s5)
ffffffffc020b150:	00144583          	lbu	a1,1(s0)
ffffffffc020b154:	0aa1                	addi	s5,s5,8
ffffffffc020b156:	846e                	mv	s0,s11
ffffffffc020b158:	bfd1                	j	ffffffffc020b12c <vprintfmt+0x112>
ffffffffc020b15a:	4705                	li	a4,1
ffffffffc020b15c:	008a8613          	addi	a2,s5,8
ffffffffc020b160:	00674463          	blt	a4,t1,ffffffffc020b168 <vprintfmt+0x14e>
ffffffffc020b164:	1c030c63          	beqz	t1,ffffffffc020b33c <vprintfmt+0x322>
ffffffffc020b168:	000ab683          	ld	a3,0(s5)
ffffffffc020b16c:	4741                	li	a4,16
ffffffffc020b16e:	8ab2                	mv	s5,a2
ffffffffc020b170:	2801                	sext.w	a6,a6
ffffffffc020b172:	87e2                	mv	a5,s8
ffffffffc020b174:	8626                	mv	a2,s1
ffffffffc020b176:	85ca                	mv	a1,s2
ffffffffc020b178:	854e                	mv	a0,s3
ffffffffc020b17a:	e11ff0ef          	jal	ra,ffffffffc020af8a <printnum>
ffffffffc020b17e:	bdc1                	j	ffffffffc020b04e <vprintfmt+0x34>
ffffffffc020b180:	000aa503          	lw	a0,0(s5)
ffffffffc020b184:	864a                	mv	a2,s2
ffffffffc020b186:	85a6                	mv	a1,s1
ffffffffc020b188:	0aa1                	addi	s5,s5,8
ffffffffc020b18a:	9982                	jalr	s3
ffffffffc020b18c:	b5c9                	j	ffffffffc020b04e <vprintfmt+0x34>
ffffffffc020b18e:	4705                	li	a4,1
ffffffffc020b190:	008a8613          	addi	a2,s5,8
ffffffffc020b194:	00674463          	blt	a4,t1,ffffffffc020b19c <vprintfmt+0x182>
ffffffffc020b198:	18030d63          	beqz	t1,ffffffffc020b332 <vprintfmt+0x318>
ffffffffc020b19c:	000ab683          	ld	a3,0(s5)
ffffffffc020b1a0:	4729                	li	a4,10
ffffffffc020b1a2:	8ab2                	mv	s5,a2
ffffffffc020b1a4:	b7f1                	j	ffffffffc020b170 <vprintfmt+0x156>
ffffffffc020b1a6:	00144583          	lbu	a1,1(s0)
ffffffffc020b1aa:	4d05                	li	s10,1
ffffffffc020b1ac:	846e                	mv	s0,s11
ffffffffc020b1ae:	bdd1                	j	ffffffffc020b082 <vprintfmt+0x68>
ffffffffc020b1b0:	864a                	mv	a2,s2
ffffffffc020b1b2:	85a6                	mv	a1,s1
ffffffffc020b1b4:	02500513          	li	a0,37
ffffffffc020b1b8:	9982                	jalr	s3
ffffffffc020b1ba:	bd51                	j	ffffffffc020b04e <vprintfmt+0x34>
ffffffffc020b1bc:	00144583          	lbu	a1,1(s0)
ffffffffc020b1c0:	2305                	addiw	t1,t1,1
ffffffffc020b1c2:	846e                	mv	s0,s11
ffffffffc020b1c4:	bd7d                	j	ffffffffc020b082 <vprintfmt+0x68>
ffffffffc020b1c6:	4705                	li	a4,1
ffffffffc020b1c8:	008a8613          	addi	a2,s5,8
ffffffffc020b1cc:	00674463          	blt	a4,t1,ffffffffc020b1d4 <vprintfmt+0x1ba>
ffffffffc020b1d0:	14030c63          	beqz	t1,ffffffffc020b328 <vprintfmt+0x30e>
ffffffffc020b1d4:	000ab683          	ld	a3,0(s5)
ffffffffc020b1d8:	4721                	li	a4,8
ffffffffc020b1da:	8ab2                	mv	s5,a2
ffffffffc020b1dc:	bf51                	j	ffffffffc020b170 <vprintfmt+0x156>
ffffffffc020b1de:	03000513          	li	a0,48
ffffffffc020b1e2:	864a                	mv	a2,s2
ffffffffc020b1e4:	85a6                	mv	a1,s1
ffffffffc020b1e6:	e042                	sd	a6,0(sp)
ffffffffc020b1e8:	9982                	jalr	s3
ffffffffc020b1ea:	864a                	mv	a2,s2
ffffffffc020b1ec:	85a6                	mv	a1,s1
ffffffffc020b1ee:	07800513          	li	a0,120
ffffffffc020b1f2:	9982                	jalr	s3
ffffffffc020b1f4:	0aa1                	addi	s5,s5,8
ffffffffc020b1f6:	6802                	ld	a6,0(sp)
ffffffffc020b1f8:	4741                	li	a4,16
ffffffffc020b1fa:	ff8ab683          	ld	a3,-8(s5)
ffffffffc020b1fe:	bf8d                	j	ffffffffc020b170 <vprintfmt+0x156>
ffffffffc020b200:	000ab403          	ld	s0,0(s5)
ffffffffc020b204:	008a8793          	addi	a5,s5,8
ffffffffc020b208:	e03e                	sd	a5,0(sp)
ffffffffc020b20a:	14040c63          	beqz	s0,ffffffffc020b362 <vprintfmt+0x348>
ffffffffc020b20e:	11805063          	blez	s8,ffffffffc020b30e <vprintfmt+0x2f4>
ffffffffc020b212:	02d00693          	li	a3,45
ffffffffc020b216:	0cd81963          	bne	a6,a3,ffffffffc020b2e8 <vprintfmt+0x2ce>
ffffffffc020b21a:	00044683          	lbu	a3,0(s0)
ffffffffc020b21e:	0006851b          	sext.w	a0,a3
ffffffffc020b222:	ce8d                	beqz	a3,ffffffffc020b25c <vprintfmt+0x242>
ffffffffc020b224:	00140a93          	addi	s5,s0,1
ffffffffc020b228:	05e00413          	li	s0,94
ffffffffc020b22c:	000cc563          	bltz	s9,ffffffffc020b236 <vprintfmt+0x21c>
ffffffffc020b230:	3cfd                	addiw	s9,s9,-1
ffffffffc020b232:	037c8363          	beq	s9,s7,ffffffffc020b258 <vprintfmt+0x23e>
ffffffffc020b236:	864a                	mv	a2,s2
ffffffffc020b238:	85a6                	mv	a1,s1
ffffffffc020b23a:	100d0663          	beqz	s10,ffffffffc020b346 <vprintfmt+0x32c>
ffffffffc020b23e:	3681                	addiw	a3,a3,-32
ffffffffc020b240:	10d47363          	bgeu	s0,a3,ffffffffc020b346 <vprintfmt+0x32c>
ffffffffc020b244:	03f00513          	li	a0,63
ffffffffc020b248:	9982                	jalr	s3
ffffffffc020b24a:	000ac683          	lbu	a3,0(s5)
ffffffffc020b24e:	3c7d                	addiw	s8,s8,-1
ffffffffc020b250:	0a85                	addi	s5,s5,1
ffffffffc020b252:	0006851b          	sext.w	a0,a3
ffffffffc020b256:	faf9                	bnez	a3,ffffffffc020b22c <vprintfmt+0x212>
ffffffffc020b258:	01805a63          	blez	s8,ffffffffc020b26c <vprintfmt+0x252>
ffffffffc020b25c:	3c7d                	addiw	s8,s8,-1
ffffffffc020b25e:	864a                	mv	a2,s2
ffffffffc020b260:	85a6                	mv	a1,s1
ffffffffc020b262:	02000513          	li	a0,32
ffffffffc020b266:	9982                	jalr	s3
ffffffffc020b268:	fe0c1ae3          	bnez	s8,ffffffffc020b25c <vprintfmt+0x242>
ffffffffc020b26c:	6a82                	ld	s5,0(sp)
ffffffffc020b26e:	b3c5                	j	ffffffffc020b04e <vprintfmt+0x34>
ffffffffc020b270:	4705                	li	a4,1
ffffffffc020b272:	008a8d13          	addi	s10,s5,8
ffffffffc020b276:	00674463          	blt	a4,t1,ffffffffc020b27e <vprintfmt+0x264>
ffffffffc020b27a:	0a030463          	beqz	t1,ffffffffc020b322 <vprintfmt+0x308>
ffffffffc020b27e:	000ab403          	ld	s0,0(s5)
ffffffffc020b282:	0c044463          	bltz	s0,ffffffffc020b34a <vprintfmt+0x330>
ffffffffc020b286:	86a2                	mv	a3,s0
ffffffffc020b288:	8aea                	mv	s5,s10
ffffffffc020b28a:	4729                	li	a4,10
ffffffffc020b28c:	b5d5                	j	ffffffffc020b170 <vprintfmt+0x156>
ffffffffc020b28e:	000aa783          	lw	a5,0(s5)
ffffffffc020b292:	46e1                	li	a3,24
ffffffffc020b294:	0aa1                	addi	s5,s5,8
ffffffffc020b296:	41f7d71b          	sraiw	a4,a5,0x1f
ffffffffc020b29a:	8fb9                	xor	a5,a5,a4
ffffffffc020b29c:	40e7873b          	subw	a4,a5,a4
ffffffffc020b2a0:	02e6c663          	blt	a3,a4,ffffffffc020b2cc <vprintfmt+0x2b2>
ffffffffc020b2a4:	00371793          	slli	a5,a4,0x3
ffffffffc020b2a8:	00004697          	auipc	a3,0x4
ffffffffc020b2ac:	42068693          	addi	a3,a3,1056 # ffffffffc020f6c8 <error_string>
ffffffffc020b2b0:	97b6                	add	a5,a5,a3
ffffffffc020b2b2:	639c                	ld	a5,0(a5)
ffffffffc020b2b4:	cf81                	beqz	a5,ffffffffc020b2cc <vprintfmt+0x2b2>
ffffffffc020b2b6:	873e                	mv	a4,a5
ffffffffc020b2b8:	00000697          	auipc	a3,0x0
ffffffffc020b2bc:	28868693          	addi	a3,a3,648 # ffffffffc020b540 <etext+0x2e>
ffffffffc020b2c0:	8626                	mv	a2,s1
ffffffffc020b2c2:	85ca                	mv	a1,s2
ffffffffc020b2c4:	854e                	mv	a0,s3
ffffffffc020b2c6:	0d4000ef          	jal	ra,ffffffffc020b39a <printfmt>
ffffffffc020b2ca:	b351                	j	ffffffffc020b04e <vprintfmt+0x34>
ffffffffc020b2cc:	00004697          	auipc	a3,0x4
ffffffffc020b2d0:	0bc68693          	addi	a3,a3,188 # ffffffffc020f388 <sfs_node_fileops+0x138>
ffffffffc020b2d4:	8626                	mv	a2,s1
ffffffffc020b2d6:	85ca                	mv	a1,s2
ffffffffc020b2d8:	854e                	mv	a0,s3
ffffffffc020b2da:	0c0000ef          	jal	ra,ffffffffc020b39a <printfmt>
ffffffffc020b2de:	bb85                	j	ffffffffc020b04e <vprintfmt+0x34>
ffffffffc020b2e0:	00004417          	auipc	s0,0x4
ffffffffc020b2e4:	0a040413          	addi	s0,s0,160 # ffffffffc020f380 <sfs_node_fileops+0x130>
ffffffffc020b2e8:	85e6                	mv	a1,s9
ffffffffc020b2ea:	8522                	mv	a0,s0
ffffffffc020b2ec:	e442                	sd	a6,8(sp)
ffffffffc020b2ee:	132000ef          	jal	ra,ffffffffc020b420 <strnlen>
ffffffffc020b2f2:	40ac0c3b          	subw	s8,s8,a0
ffffffffc020b2f6:	01805c63          	blez	s8,ffffffffc020b30e <vprintfmt+0x2f4>
ffffffffc020b2fa:	6822                	ld	a6,8(sp)
ffffffffc020b2fc:	00080a9b          	sext.w	s5,a6
ffffffffc020b300:	3c7d                	addiw	s8,s8,-1
ffffffffc020b302:	864a                	mv	a2,s2
ffffffffc020b304:	85a6                	mv	a1,s1
ffffffffc020b306:	8556                	mv	a0,s5
ffffffffc020b308:	9982                	jalr	s3
ffffffffc020b30a:	fe0c1be3          	bnez	s8,ffffffffc020b300 <vprintfmt+0x2e6>
ffffffffc020b30e:	00044683          	lbu	a3,0(s0)
ffffffffc020b312:	00140a93          	addi	s5,s0,1
ffffffffc020b316:	0006851b          	sext.w	a0,a3
ffffffffc020b31a:	daa9                	beqz	a3,ffffffffc020b26c <vprintfmt+0x252>
ffffffffc020b31c:	05e00413          	li	s0,94
ffffffffc020b320:	b731                	j	ffffffffc020b22c <vprintfmt+0x212>
ffffffffc020b322:	000aa403          	lw	s0,0(s5)
ffffffffc020b326:	bfb1                	j	ffffffffc020b282 <vprintfmt+0x268>
ffffffffc020b328:	000ae683          	lwu	a3,0(s5)
ffffffffc020b32c:	4721                	li	a4,8
ffffffffc020b32e:	8ab2                	mv	s5,a2
ffffffffc020b330:	b581                	j	ffffffffc020b170 <vprintfmt+0x156>
ffffffffc020b332:	000ae683          	lwu	a3,0(s5)
ffffffffc020b336:	4729                	li	a4,10
ffffffffc020b338:	8ab2                	mv	s5,a2
ffffffffc020b33a:	bd1d                	j	ffffffffc020b170 <vprintfmt+0x156>
ffffffffc020b33c:	000ae683          	lwu	a3,0(s5)
ffffffffc020b340:	4741                	li	a4,16
ffffffffc020b342:	8ab2                	mv	s5,a2
ffffffffc020b344:	b535                	j	ffffffffc020b170 <vprintfmt+0x156>
ffffffffc020b346:	9982                	jalr	s3
ffffffffc020b348:	b709                	j	ffffffffc020b24a <vprintfmt+0x230>
ffffffffc020b34a:	864a                	mv	a2,s2
ffffffffc020b34c:	85a6                	mv	a1,s1
ffffffffc020b34e:	02d00513          	li	a0,45
ffffffffc020b352:	e042                	sd	a6,0(sp)
ffffffffc020b354:	9982                	jalr	s3
ffffffffc020b356:	6802                	ld	a6,0(sp)
ffffffffc020b358:	8aea                	mv	s5,s10
ffffffffc020b35a:	408006b3          	neg	a3,s0
ffffffffc020b35e:	4729                	li	a4,10
ffffffffc020b360:	bd01                	j	ffffffffc020b170 <vprintfmt+0x156>
ffffffffc020b362:	03805163          	blez	s8,ffffffffc020b384 <vprintfmt+0x36a>
ffffffffc020b366:	02d00693          	li	a3,45
ffffffffc020b36a:	f6d81be3          	bne	a6,a3,ffffffffc020b2e0 <vprintfmt+0x2c6>
ffffffffc020b36e:	00004417          	auipc	s0,0x4
ffffffffc020b372:	01240413          	addi	s0,s0,18 # ffffffffc020f380 <sfs_node_fileops+0x130>
ffffffffc020b376:	02800693          	li	a3,40
ffffffffc020b37a:	02800513          	li	a0,40
ffffffffc020b37e:	00140a93          	addi	s5,s0,1
ffffffffc020b382:	b55d                	j	ffffffffc020b228 <vprintfmt+0x20e>
ffffffffc020b384:	00004a97          	auipc	s5,0x4
ffffffffc020b388:	ffda8a93          	addi	s5,s5,-3 # ffffffffc020f381 <sfs_node_fileops+0x131>
ffffffffc020b38c:	02800513          	li	a0,40
ffffffffc020b390:	02800693          	li	a3,40
ffffffffc020b394:	05e00413          	li	s0,94
ffffffffc020b398:	bd51                	j	ffffffffc020b22c <vprintfmt+0x212>

ffffffffc020b39a <printfmt>:
ffffffffc020b39a:	7139                	addi	sp,sp,-64
ffffffffc020b39c:	02010313          	addi	t1,sp,32
ffffffffc020b3a0:	f03a                	sd	a4,32(sp)
ffffffffc020b3a2:	871a                	mv	a4,t1
ffffffffc020b3a4:	ec06                	sd	ra,24(sp)
ffffffffc020b3a6:	f43e                	sd	a5,40(sp)
ffffffffc020b3a8:	f842                	sd	a6,48(sp)
ffffffffc020b3aa:	fc46                	sd	a7,56(sp)
ffffffffc020b3ac:	e41a                	sd	t1,8(sp)
ffffffffc020b3ae:	c6dff0ef          	jal	ra,ffffffffc020b01a <vprintfmt>
ffffffffc020b3b2:	60e2                	ld	ra,24(sp)
ffffffffc020b3b4:	6121                	addi	sp,sp,64
ffffffffc020b3b6:	8082                	ret

ffffffffc020b3b8 <snprintf>:
ffffffffc020b3b8:	711d                	addi	sp,sp,-96
ffffffffc020b3ba:	15fd                	addi	a1,a1,-1
ffffffffc020b3bc:	03810313          	addi	t1,sp,56
ffffffffc020b3c0:	95aa                	add	a1,a1,a0
ffffffffc020b3c2:	f406                	sd	ra,40(sp)
ffffffffc020b3c4:	fc36                	sd	a3,56(sp)
ffffffffc020b3c6:	e0ba                	sd	a4,64(sp)
ffffffffc020b3c8:	e4be                	sd	a5,72(sp)
ffffffffc020b3ca:	e8c2                	sd	a6,80(sp)
ffffffffc020b3cc:	ecc6                	sd	a7,88(sp)
ffffffffc020b3ce:	e01a                	sd	t1,0(sp)
ffffffffc020b3d0:	e42a                	sd	a0,8(sp)
ffffffffc020b3d2:	e82e                	sd	a1,16(sp)
ffffffffc020b3d4:	cc02                	sw	zero,24(sp)
ffffffffc020b3d6:	c515                	beqz	a0,ffffffffc020b402 <snprintf+0x4a>
ffffffffc020b3d8:	02a5e563          	bltu	a1,a0,ffffffffc020b402 <snprintf+0x4a>
ffffffffc020b3dc:	75dd                	lui	a1,0xffff7
ffffffffc020b3de:	86b2                	mv	a3,a2
ffffffffc020b3e0:	00000517          	auipc	a0,0x0
ffffffffc020b3e4:	c2050513          	addi	a0,a0,-992 # ffffffffc020b000 <sprintputch>
ffffffffc020b3e8:	871a                	mv	a4,t1
ffffffffc020b3ea:	0030                	addi	a2,sp,8
ffffffffc020b3ec:	ad958593          	addi	a1,a1,-1319 # ffffffffffff6ad9 <end+0x3fd601c9>
ffffffffc020b3f0:	c2bff0ef          	jal	ra,ffffffffc020b01a <vprintfmt>
ffffffffc020b3f4:	67a2                	ld	a5,8(sp)
ffffffffc020b3f6:	00078023          	sb	zero,0(a5)
ffffffffc020b3fa:	4562                	lw	a0,24(sp)
ffffffffc020b3fc:	70a2                	ld	ra,40(sp)
ffffffffc020b3fe:	6125                	addi	sp,sp,96
ffffffffc020b400:	8082                	ret
ffffffffc020b402:	5575                	li	a0,-3
ffffffffc020b404:	bfe5                	j	ffffffffc020b3fc <snprintf+0x44>

ffffffffc020b406 <strlen>:
ffffffffc020b406:	00054783          	lbu	a5,0(a0)
ffffffffc020b40a:	872a                	mv	a4,a0
ffffffffc020b40c:	4501                	li	a0,0
ffffffffc020b40e:	cb81                	beqz	a5,ffffffffc020b41e <strlen+0x18>
ffffffffc020b410:	0505                	addi	a0,a0,1
ffffffffc020b412:	00a707b3          	add	a5,a4,a0
ffffffffc020b416:	0007c783          	lbu	a5,0(a5)
ffffffffc020b41a:	fbfd                	bnez	a5,ffffffffc020b410 <strlen+0xa>
ffffffffc020b41c:	8082                	ret
ffffffffc020b41e:	8082                	ret

ffffffffc020b420 <strnlen>:
ffffffffc020b420:	4781                	li	a5,0
ffffffffc020b422:	e589                	bnez	a1,ffffffffc020b42c <strnlen+0xc>
ffffffffc020b424:	a811                	j	ffffffffc020b438 <strnlen+0x18>
ffffffffc020b426:	0785                	addi	a5,a5,1
ffffffffc020b428:	00f58863          	beq	a1,a5,ffffffffc020b438 <strnlen+0x18>
ffffffffc020b42c:	00f50733          	add	a4,a0,a5
ffffffffc020b430:	00074703          	lbu	a4,0(a4)
ffffffffc020b434:	fb6d                	bnez	a4,ffffffffc020b426 <strnlen+0x6>
ffffffffc020b436:	85be                	mv	a1,a5
ffffffffc020b438:	852e                	mv	a0,a1
ffffffffc020b43a:	8082                	ret

ffffffffc020b43c <strcpy>:
ffffffffc020b43c:	87aa                	mv	a5,a0
ffffffffc020b43e:	0005c703          	lbu	a4,0(a1)
ffffffffc020b442:	0785                	addi	a5,a5,1
ffffffffc020b444:	0585                	addi	a1,a1,1
ffffffffc020b446:	fee78fa3          	sb	a4,-1(a5)
ffffffffc020b44a:	fb75                	bnez	a4,ffffffffc020b43e <strcpy+0x2>
ffffffffc020b44c:	8082                	ret

ffffffffc020b44e <strcmp>:
ffffffffc020b44e:	00054783          	lbu	a5,0(a0)
ffffffffc020b452:	0005c703          	lbu	a4,0(a1)
ffffffffc020b456:	cb89                	beqz	a5,ffffffffc020b468 <strcmp+0x1a>
ffffffffc020b458:	0505                	addi	a0,a0,1
ffffffffc020b45a:	0585                	addi	a1,a1,1
ffffffffc020b45c:	fee789e3          	beq	a5,a4,ffffffffc020b44e <strcmp>
ffffffffc020b460:	0007851b          	sext.w	a0,a5
ffffffffc020b464:	9d19                	subw	a0,a0,a4
ffffffffc020b466:	8082                	ret
ffffffffc020b468:	4501                	li	a0,0
ffffffffc020b46a:	bfed                	j	ffffffffc020b464 <strcmp+0x16>

ffffffffc020b46c <strncmp>:
ffffffffc020b46c:	c20d                	beqz	a2,ffffffffc020b48e <strncmp+0x22>
ffffffffc020b46e:	962e                	add	a2,a2,a1
ffffffffc020b470:	a031                	j	ffffffffc020b47c <strncmp+0x10>
ffffffffc020b472:	0505                	addi	a0,a0,1
ffffffffc020b474:	00e79a63          	bne	a5,a4,ffffffffc020b488 <strncmp+0x1c>
ffffffffc020b478:	00b60b63          	beq	a2,a1,ffffffffc020b48e <strncmp+0x22>
ffffffffc020b47c:	00054783          	lbu	a5,0(a0)
ffffffffc020b480:	0585                	addi	a1,a1,1
ffffffffc020b482:	fff5c703          	lbu	a4,-1(a1)
ffffffffc020b486:	f7f5                	bnez	a5,ffffffffc020b472 <strncmp+0x6>
ffffffffc020b488:	40e7853b          	subw	a0,a5,a4
ffffffffc020b48c:	8082                	ret
ffffffffc020b48e:	4501                	li	a0,0
ffffffffc020b490:	8082                	ret

ffffffffc020b492 <strchr>:
ffffffffc020b492:	00054783          	lbu	a5,0(a0)
ffffffffc020b496:	c799                	beqz	a5,ffffffffc020b4a4 <strchr+0x12>
ffffffffc020b498:	00f58763          	beq	a1,a5,ffffffffc020b4a6 <strchr+0x14>
ffffffffc020b49c:	00154783          	lbu	a5,1(a0)
ffffffffc020b4a0:	0505                	addi	a0,a0,1
ffffffffc020b4a2:	fbfd                	bnez	a5,ffffffffc020b498 <strchr+0x6>
ffffffffc020b4a4:	4501                	li	a0,0
ffffffffc020b4a6:	8082                	ret

ffffffffc020b4a8 <memset>:
ffffffffc020b4a8:	ca01                	beqz	a2,ffffffffc020b4b8 <memset+0x10>
ffffffffc020b4aa:	962a                	add	a2,a2,a0
ffffffffc020b4ac:	87aa                	mv	a5,a0
ffffffffc020b4ae:	0785                	addi	a5,a5,1
ffffffffc020b4b0:	feb78fa3          	sb	a1,-1(a5)
ffffffffc020b4b4:	fec79de3          	bne	a5,a2,ffffffffc020b4ae <memset+0x6>
ffffffffc020b4b8:	8082                	ret

ffffffffc020b4ba <memmove>:
ffffffffc020b4ba:	02a5f263          	bgeu	a1,a0,ffffffffc020b4de <memmove+0x24>
ffffffffc020b4be:	00c587b3          	add	a5,a1,a2
ffffffffc020b4c2:	00f57e63          	bgeu	a0,a5,ffffffffc020b4de <memmove+0x24>
ffffffffc020b4c6:	00c50733          	add	a4,a0,a2
ffffffffc020b4ca:	c615                	beqz	a2,ffffffffc020b4f6 <memmove+0x3c>
ffffffffc020b4cc:	fff7c683          	lbu	a3,-1(a5)
ffffffffc020b4d0:	17fd                	addi	a5,a5,-1
ffffffffc020b4d2:	177d                	addi	a4,a4,-1
ffffffffc020b4d4:	00d70023          	sb	a3,0(a4)
ffffffffc020b4d8:	fef59ae3          	bne	a1,a5,ffffffffc020b4cc <memmove+0x12>
ffffffffc020b4dc:	8082                	ret
ffffffffc020b4de:	00c586b3          	add	a3,a1,a2
ffffffffc020b4e2:	87aa                	mv	a5,a0
ffffffffc020b4e4:	ca11                	beqz	a2,ffffffffc020b4f8 <memmove+0x3e>
ffffffffc020b4e6:	0005c703          	lbu	a4,0(a1)
ffffffffc020b4ea:	0585                	addi	a1,a1,1
ffffffffc020b4ec:	0785                	addi	a5,a5,1
ffffffffc020b4ee:	fee78fa3          	sb	a4,-1(a5)
ffffffffc020b4f2:	fed59ae3          	bne	a1,a3,ffffffffc020b4e6 <memmove+0x2c>
ffffffffc020b4f6:	8082                	ret
ffffffffc020b4f8:	8082                	ret

ffffffffc020b4fa <memcpy>:
ffffffffc020b4fa:	ca19                	beqz	a2,ffffffffc020b510 <memcpy+0x16>
ffffffffc020b4fc:	962e                	add	a2,a2,a1
ffffffffc020b4fe:	87aa                	mv	a5,a0
ffffffffc020b500:	0005c703          	lbu	a4,0(a1)
ffffffffc020b504:	0585                	addi	a1,a1,1
ffffffffc020b506:	0785                	addi	a5,a5,1
ffffffffc020b508:	fee78fa3          	sb	a4,-1(a5)
ffffffffc020b50c:	fec59ae3          	bne	a1,a2,ffffffffc020b500 <memcpy+0x6>
ffffffffc020b510:	8082                	ret
