0x1905ac334:  7f 23 03 d5   pacibsp
0x1905ac338:  ff 03 02 d1   sub	sp, sp, #0x80
0x1905ac33c:  fa 67 03 a9   stp	x26, x25, [sp, #0x30]
0x1905ac340:  f8 5f 04 a9   stp	x24, x23, [sp, #0x40]
0x1905ac344:  f6 57 05 a9   stp	x22, x21, [sp, #0x50]
0x1905ac348:  f4 4f 06 a9   stp	x20, x19, [sp, #0x60]
0x1905ac34c:  fd 7b 07 a9   stp	fp, lr, [sp, #0x70]
0x1905ac350:  fd c3 01 91   add	fp, sp, #0x70
0x1905ac354:  f4 03 04 aa   mov	x20, x4
0x1905ac358:  f5 03 03 aa   mov	x21, x3
0x1905ac35c:  f6 03 02 aa   mov	x22, x2
0x1905ac360:  f7 03 01 aa   mov	x23, x1
0x1905ac364:  f3 03 00 aa   mov	x19, x0
0x1905ac368:  58 00 40 f9   ldr	x24, [x2]
0x1905ac36c:  ff 27 00 b9   str	wzr, [sp, #0x24]
0x1905ac370:  e1 93 00 91   add	x1, sp, #0x24
0x1905ac374:  e0 03 17 aa   mov	x0, x23
0x1905ac378:  59 53 00 94   bl	0x1905c10dc
0x1905ac37c:  00 07 00 36   tbz	w0, #0, 0x1905ac45c
0x1905ac380:  f9 27 40 b9   ldr	w25, [sp, #0x24]
0x1905ac384:  79 26 01 39   strb	w25, [x19, #0x49]
0x1905ac388:  c8 02 40 f9   ldr	x8, [x22]
0x1905ac38c:  68 3a 00 b9   str	w8, [x19, #0x38]
0x1905ac390:  19 02 00 35   cbnz	w25, 0x1905ac3d0
0x1905ac394:  08 00 80 d2   mov	x8, #0
0x1905ac398:  68 0a 00 f9   str	x8, [x19, #0x10]
0x1905ac39c:  20 00 80 52   mov	w0, #0x1
0x1905ac3a0:  45 00 00 14   b	0x1905ac4b4
0x1905ac3a4:  09 08 40 f9   ldr	x9, [x0, #0x10]
0x1905ac3a8:  88 02 40 f9   ldr	x8, [x20]
0x1905ac3ac:  08 11 42 f9   ldr	x8, [x8, #0x420]
0x1905ac3b0:  ca 02 40 f9   ldr	x10, [x22]
0x1905ac3b4:  4b 05 0a 8b   add	x11, x10, x10, lsl #0x1
0x1905ac3b8:  0c 0d 0b 8b   add	x12, x8, x11, lsl #0x3
0x1905ac3bc:  89 05 00 f9   str	x9, [x12, #0x8]
0x1905ac3c0:  49 05 00 91   add	x9, x10, #0x1
0x1905ac3c4:  c9 02 00 f9   str	x9, [x22]
0x1905ac3c8:  39 07 00 71   subs	w25, w25, #0x1
0x1905ac3cc:  20 08 00 54   b.eq	0x1905ac4d0
0x1905ac3d0:  ff 23 00 b9   str	wzr, [sp, #0x20]
0x1905ac3d4:  e1 83 00 91   add	x1, sp, #0x20
0x1905ac3d8:  e0 03 17 aa   mov	x0, x23
0x1905ac3dc:  40 53 00 94   bl	0x1905c10dc
0x1905ac3e0:  80 04 00 34   cbz	w0, 0x1905ac470
0x1905ac3e4:  e1 73 00 91   add	x1, sp, #0x1c
0x1905ac3e8:  e0 03 17 aa   mov	x0, x23
0x1905ac3ec:  3c 53 00 94   bl	0x1905c10dc
0x1905ac3f0:  40 04 00 34   cbz	w0, 0x1905ac478
0x1905ac3f4:  e8 23 40 b9   ldr	w8, [sp, #0x20]
0x1905ac3f8:  bf 02 08 eb   cmp	x21, x8
0x1905ac3fc:  29 04 00 54   b.ls	0x1905ac480
0x1905ac400:  ca 02 40 f9   ldr	x10, [x22]
0x1905ac404:  89 02 40 f9   ldr	x9, [x20]
0x1905ac408:  2b 15 42 f9   ldr	x11, [x9, #0x428]
0x1905ac40c:  5f 01 0b eb   cmp	x10, x11
0x1905ac410:  c2 03 00 54   b.hs	0x1905ac488
0x1905ac414:  2b b1 41 f9   ldr	x11, [x9, #0x360]
0x1905ac418:  6c 01 08 8b   add	x12, x11, x8
0x1905ac41c:  2b 11 42 f9   ldr	x11, [x9, #0x420]
0x1905ac420:  4a 05 0a 8b   add	x10, x10, x10, lsl #0x1
0x1905ac424:  6c 79 2a f8   str	x12, [x11, x10, lsl #0x3]
0x1905ac428:  21 c1 41 f9   ldr	x1, [x9, #0x380]
0x1905ac42c:  22 c5 41 f9   ldr	x2, [x9, #0x388]
0x1905ac430:  e8 17 00 f9   str	x8, [sp, #0x28]
0x1905ac434:  30 02 00 b0   adrp	x16, 0x1905f1000
0x1905ac438:  10 62 2a 91   add	x16, x16, #0xa98
0x1905ac43c:  f0 23 c1 da   paciza	x16
0x1905ac440:  e4 03 10 aa   mov	x4, x16
0x1905ac444:  e0 a3 00 91   add	x0, sp, #0x28
0x1905ac448:  03 03 80 52   mov	w3, #0x18
0x1905ac44c:  59 42 ed 95   bl	0x1980fcdb0
0x1905ac450:  a0 fa ff b5   cbnz	x0, 0x1905ac3a4
0x1905ac454:  09 00 80 d2   mov	x9, #0
0x1905ac458:  d4 ff ff 17   b	0x1905ac3a8
0x1905ac45c:  c8 de 27 d0   adrp	x8, 0x1e0186000
0x1905ac460:  08 15 41 f9   ldr	x8, [x8, #0x228]
0x1905ac464:  00 01 40 f9   ldr	x0, [x8]
0x1905ac468:  48 86 80 52   mov	w8, #0x432
0x1905ac46c:  0b 00 00 14   b	0x1905ac498
0x1905ac470:  08 87 80 52   mov	w8, #0x438
0x1905ac474:  06 00 00 14   b	0x1905ac48c
0x1905ac478:  28 87 80 52   mov	w8, #0x439
0x1905ac47c:  04 00 00 14   b	0x1905ac48c
0x1905ac480:  48 87 80 52   mov	w8, #0x43a
0x1905ac484:  02 00 00 14   b	0x1905ac48c
0x1905ac488:  68 87 80 52   mov	w8, #0x43b
0x1905ac48c:  c9 de 27 d0   adrp	x9, 0x1e0186000
0x1905ac490:  29 15 41 f9   ldr	x9, [x9, #0x228]
0x1905ac494:  20 01 40 f9   ldr	x0, [x9]
0x1905ac498:  29 6e 01 d0   adrp	x9, 0x193372000
0x1905ac49c:  29 f5 35 91   add	x9, x9, #0xd7d
0x1905ac4a0:  e9 23 00 a9   stp	x9, x8, [sp]
0x1905ac4a4:  21 6e 01 d0   adrp	x1, 0x193372000
0x1905ac4a8:  21 e4 3a 91   add	x1, x1, #0xeb9
0x1905ac4ac:  41 43 ed 95   bl	0x1980fd1b0
0x1905ac4b0:  00 00 80 52   mov	w0, #0
0x1905ac4b4:  fd 7b 47 a9   ldp	fp, lr, [sp, #0x70]
0x1905ac4b8:  f4 4f 46 a9   ldp	x20, x19, [sp, #0x60]
0x1905ac4bc:  f6 57 45 a9   ldp	x22, x21, [sp, #0x50]
0x1905ac4c0:  f8 5f 44 a9   ldp	x24, x23, [sp, #0x40]
0x1905ac4c4:  fa 67 43 a9   ldp	x26, x25, [sp, #0x30]
0x1905ac4c8:  ff 03 02 91   add	sp, sp, #0x80
0x1905ac4cc:  ff 0f 5f d6   retab
0x1905ac4d0:  69 26 41 39   ldrb	w9, [x19, #0x49]
0x1905ac4d4:  09 f6 ff 34   cbz	w9, 0x1905ac394
0x1905ac4d8:  09 07 18 8b   add	x9, x24, x24, lsl #0x1
0x1905ac4dc:  08 79 69 f8   ldr	x8, [x8, x9, lsl #0x3]
0x1905ac4e0:  ae ff ff 17   b	0x1905ac398
0x1905ac4e4:  00 00 00 00   udf	#0
0x1905ac4e8:  00 00 00 00   udf	#0

