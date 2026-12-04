sub_1b7186194:
0x1b7186194:  7f 23 03 d5   pacibsp
0x1b7186198:  ff 43 02 d1   sub	sp, sp, #0x90
0x1b718619c:  e9 23 04 6d   stp	d9, d8, [sp, #0x40]
0x1b71861a0:  f8 5f 05 a9   stp	x24, x23, [sp, #0x50]
0x1b71861a4:  f6 57 06 a9   stp	x22, x21, [sp, #0x60]
0x1b71861a8:  f4 4f 07 a9   stp	x20, x19, [sp, #0x70]
0x1b71861ac:  fd 7b 08 a9   stp	fp, lr, [sp, #0x80]
0x1b71861b0:  fd 03 02 91   add	fp, sp, #0x80
0x1b71861b4:  f4 03 05 aa   mov	x20, x5
0x1b71861b8:  f5 03 01 aa   mov	x21, x1
0x1b71861bc:  f3 03 00 aa   mov	x19, x0
0x1b71861c0:  16 10 40 f9   ldr	x22, [x0, #0x20]
0x1b71861c4:  08 00 40 f9   ldr	x8, [x0]
0x1b71861c8:  08 01 40 f9   ldr	x8, [x8]
0x1b71861cc:  89 7c 06 53   lsr	w9, w4, #0x6
0x1b71861d0:  0b 6d 57 f9   ldr	x11, [x8, #0x2ed8]
0x1b71861d4:  0a 69 57 f9   ldr	x10, [x8, #0x2ed0]
0x1b71861d8:  6b 01 0a cb   sub	x11, x11, x10
0x1b71861dc:  3f 0d 8b eb   cmp	x9, x11, asr #0x3
0x1b71861e0:  a2 01 00 54   b.hs	0x1b7186214
0x1b71861e4:  49 79 69 f8   ldr	x9, [x10, x9, lsl #0x3]
0x1b71861e8:  69 01 00 b4   cbz	x9, 0x1b7186214
0x1b71861ec:  8b fc 60 d3   lsr	x11, x4, #0x20
0x1b71861f0:  8c 14 40 92   and	x12, x4, #0x3f
0x1b71861f4:  2a 11 0c 8b   add	x10, x9, x12, lsl #0x4
0x1b71861f8:  49 01 40 f9   ldr	x9, [x10]
0x1b71861fc:  3f 01 0b eb   cmp	x9, x11
0x1b7186200:  a1 00 00 54   b.ne	0x1b7186214
0x1b7186204:  09 75 57 f9   ldr	x9, [x8, #0x2ee8]
0x1b7186208:  4a 05 40 f9   ldr	x10, [x10, #0x8]
0x1b718620c:  2a 0d 0a 8b   add	x10, x9, x10, lsl #0x3
0x1b7186210:  03 00 00 14   b	0x1b718621c
0x1b7186214:  0a 79 57 f9   ldr	x10, [x8, #0x2ef0]
0x1b7186218:  09 75 57 f9   ldr	x9, [x8, #0x2ee8]
0x1b718621c:  49 01 09 cb   sub	x9, x10, x9
0x1b7186220:  2a fd 43 93   asr	x10, x9, #0x3
0x1b7186224:  4a fd 46 d3   lsr	x10, x10, #0x6
0x1b7186228:  0c 85 57 f9   ldr	x12, [x8, #0x2f08]
0x1b718622c:  0b 81 57 f9   ldr	x11, [x8, #0x2f00]
0x1b7186230:  8c 01 0b cb   sub	x12, x12, x11
0x1b7186234:  5f 0d 8c eb   cmp	x10, x12, asr #0x3
0x1b7186238:  62 20 00 54   b.hs	0x1b7186644
0x1b718623c:  0c 91 57 f9   ldr	x12, [x8, #0x2f20]
0x1b7186240:  08 8d 57 f9   ldr	x8, [x8, #0x2f18]
0x1b7186244:  8c 01 08 cb   sub	x12, x12, x8
0x1b7186248:  5f 0d 8c eb   cmp	x10, x12, asr #0x3
0x1b718624c:  c2 1f 00 54   b.hs	0x1b7186644
0x1b7186250:  08 79 6a f8   ldr	x8, [x8, x10, lsl #0x3]
0x1b7186254:  29 21 43 d3   ubfx	x9, x9, #0x3, #0x6
0x1b7186258:  0c 1d 09 8b   add	x12, x8, x9, lsl #0x7
0x1b718625c:  68 79 6a f8   ldr	x8, [x11, x10, lsl #0x3]
0x1b7186260:  29 05 09 8b   add	x9, x9, x9, lsl #0x1
0x1b7186264:  0a 79 69 f8   ldr	x10, [x8, x9, lsl #0x3]
0x1b7186268:  4a 05 00 91   add	x10, x10, #0x1
0x1b718626c:  0a 79 29 f8   str	x10, [x8, x9, lsl #0x3]
0x1b7186270:  87 19 40 ad   ldp	q7, q6, [x12]
0x1b7186274:  85 11 41 ad   ldp	q5, q4, [x12, #0x20]
0x1b7186278:  83 09 42 ad   ldp	q3, q2, [x12, #0x40]
0x1b718627c:  81 01 43 ad   ldp	q1, q0, [x12, #0x60]
0x1b7186280:  68 a6 40 a9   ldp	x8, x9, [x19, #0x8]
0x1b7186284:  12 4d 40 ad   ldp	q18, q19, [x8]
0x1b7186288:  15 51 41 ad   ldp	q21, q20, [x8, #0x20]
0x1b718628c:  16 5d 42 ad   ldp	q22, q23, [x8, #0x40]
0x1b7186290:  19 61 43 ad   ldp	q25, q24, [x8, #0x60]
0x1b7186294:  70 92 c7 4f   fmul	v16.2d, v19.2d, v7.d[0]
0x1b7186298:  51 92 c7 4f   fmul	v17.2d, v18.2d, v7.d[0]
0x1b718629c:  b1 1a c7 4f   fmla	v17.2d, v21.2d, v7.d[1]
0x1b71862a0:  90 1a c7 4f   fmla	v16.2d, v20.2d, v7.d[1]
0x1b71862a4:  f0 12 c6 4f   fmla	v16.2d, v23.2d, v6.d[0]
0x1b71862a8:  d1 12 c6 4f   fmla	v17.2d, v22.2d, v6.d[0]
0x1b71862ac:  31 1b c6 4f   fmla	v17.2d, v25.2d, v6.d[1]
0x1b71862b0:  10 1b c6 4f   fmla	v16.2d, v24.2d, v6.d[1]
0x1b71862b4:  46 92 c5 4f   fmul	v6.2d, v18.2d, v5.d[0]
0x1b71862b8:  67 92 c5 4f   fmul	v7.2d, v19.2d, v5.d[0]
0x1b71862bc:  87 1a c5 4f   fmla	v7.2d, v20.2d, v5.d[1]
0x1b71862c0:  a6 1a c5 4f   fmla	v6.2d, v21.2d, v5.d[1]
0x1b71862c4:  c6 12 c4 4f   fmla	v6.2d, v22.2d, v4.d[0]
0x1b71862c8:  e7 12 c4 4f   fmla	v7.2d, v23.2d, v4.d[0]
0x1b71862cc:  07 1b c4 4f   fmla	v7.2d, v24.2d, v4.d[1]
0x1b71862d0:  26 1b c4 4f   fmla	v6.2d, v25.2d, v4.d[1]
0x1b71862d4:  64 92 c3 4f   fmul	v4.2d, v19.2d, v3.d[0]
0x1b71862d8:  45 92 c3 4f   fmul	v5.2d, v18.2d, v3.d[0]
0x1b71862dc:  a5 1a c3 4f   fmla	v5.2d, v21.2d, v3.d[1]
0x1b71862e0:  84 1a c3 4f   fmla	v4.2d, v20.2d, v3.d[1]
0x1b71862e4:  e4 12 c2 4f   fmla	v4.2d, v23.2d, v2.d[0]
0x1b71862e8:  c5 12 c2 4f   fmla	v5.2d, v22.2d, v2.d[0]
0x1b71862ec:  25 1b c2 4f   fmla	v5.2d, v25.2d, v2.d[1]
0x1b71862f0:  04 1b c2 4f   fmla	v4.2d, v24.2d, v2.d[1]
0x1b71862f4:  42 92 c1 4f   fmul	v2.2d, v18.2d, v1.d[0]
0x1b71862f8:  63 92 c1 4f   fmul	v3.2d, v19.2d, v1.d[0]
0x1b71862fc:  83 1a c1 4f   fmla	v3.2d, v20.2d, v1.d[1]
0x1b7186300:  a2 1a c1 4f   fmla	v2.2d, v21.2d, v1.d[1]
0x1b7186304:  c2 12 c0 4f   fmla	v2.2d, v22.2d, v0.d[0]
0x1b7186308:  e3 12 c0 4f   fmla	v3.2d, v23.2d, v0.d[0]
0x1b718630c:  03 1b c0 4f   fmla	v3.2d, v24.2d, v0.d[1]
0x1b7186310:  22 1b c0 4f   fmla	v2.2d, v25.2d, v0.d[1]
0x1b7186314:  60 04 40 2d   ldp	s0, s1, [x3]
0x1b7186318:  72 4c 43 2d   ldp	s18, s19, [x3, #0x18]
0x1b718631c:  75 50 41 2d   ldp	s21, s20, [x3, #0x8]
0x1b7186320:  76 5c 42 2d   ldp	s22, s23, [x3, #0x10]
0x1b7186324:  79 60 44 2d   ldp	s25, s24, [x3, #0x20]
0x1b7186328:  7a 6c 45 2d   ldp	s26, s27, [x3, #0x28]
0x1b718632c:  00 c0 22 1e   fcvt	d0, s0
0x1b7186330:  21 c0 22 1e   fcvt	d1, s1
0x1b7186334:  b5 c2 22 1e   fcvt	d21, s21
0x1b7186338:  94 c2 22 1e   fcvt	d20, s20
0x1b718633c:  d6 c2 22 1e   fcvt	d22, s22
0x1b7186340:  f7 c2 22 1e   fcvt	d23, s23
0x1b7186344:  52 c2 22 1e   fcvt	d18, s18
0x1b7186348:  73 c2 22 1e   fcvt	d19, s19
0x1b718634c:  39 c3 22 1e   fcvt	d25, s25
0x1b7186350:  18 c3 22 1e   fcvt	d24, s24
0x1b7186354:  5a c3 22 1e   fcvt	d26, s26
0x1b7186358:  7b c3 22 1e   fcvt	d27, s27
0x1b718635c:  1c 92 c0 4f   fmul	v28.2d, v16.2d, v0.d[0]
0x1b7186360:  20 92 c0 4f   fmul	v0.2d, v17.2d, v0.d[0]
0x1b7186364:  c0 10 c1 4f   fmla	v0.2d, v6.2d, v1.d[0]
0x1b7186368:  fc 10 c1 4f   fmla	v28.2d, v7.2d, v1.d[0]
0x1b718636c:  9c 10 d5 4f   fmla	v28.2d, v4.2d, v21.d[0]
0x1b7186370:  a0 10 d5 4f   fmla	v0.2d, v5.2d, v21.d[0]
0x1b7186374:  01 e4 00 6f   movi	v1.2d, #0
0x1b7186378:  20 cc 62 4e   fmla	v0.2d, v1.2d, v2.2d
0x1b718637c:  3c cc 63 4e   fmla	v28.2d, v1.2d, v3.2d
0x1b7186380:  15 92 d4 4f   fmul	v21.2d, v16.2d, v20.d[0]
0x1b7186384:  34 92 d4 4f   fmul	v20.2d, v17.2d, v20.d[0]
0x1b7186388:  d4 10 d6 4f   fmla	v20.2d, v6.2d, v22.d[0]
0x1b718638c:  f5 10 d6 4f   fmla	v21.2d, v7.2d, v22.d[0]
0x1b7186390:  95 10 d7 4f   fmla	v21.2d, v4.2d, v23.d[0]
0x1b7186394:  b4 10 d7 4f   fmla	v20.2d, v5.2d, v23.d[0]
0x1b7186398:  34 cc 62 4e   fmla	v20.2d, v1.2d, v2.2d
0x1b718639c:  35 cc 63 4e   fmla	v21.2d, v1.2d, v3.2d
0x1b71863a0:  16 92 d2 4f   fmul	v22.2d, v16.2d, v18.d[0]
0x1b71863a4:  32 92 d2 4f   fmul	v18.2d, v17.2d, v18.d[0]
0x1b71863a8:  d2 10 d3 4f   fmla	v18.2d, v6.2d, v19.d[0]
0x1b71863ac:  f6 10 d3 4f   fmla	v22.2d, v7.2d, v19.d[0]
0x1b71863b0:  96 10 d9 4f   fmla	v22.2d, v4.2d, v25.d[0]
0x1b71863b4:  b2 10 d9 4f   fmla	v18.2d, v5.2d, v25.d[0]
0x1b71863b8:  32 cc 62 4e   fmla	v18.2d, v1.2d, v2.2d
0x1b71863bc:  36 cc 63 4e   fmla	v22.2d, v1.2d, v3.2d
0x1b71863c0:  21 92 d8 4f   fmul	v1.2d, v17.2d, v24.d[0]
0x1b71863c4:  10 92 d8 4f   fmul	v16.2d, v16.2d, v24.d[0]
0x1b71863c8:  f0 10 da 4f   fmla	v16.2d, v7.2d, v26.d[0]
0x1b71863cc:  c1 10 da 4f   fmla	v1.2d, v6.2d, v26.d[0]
0x1b71863d0:  a1 10 db 4f   fmla	v1.2d, v5.2d, v27.d[0]
0x1b71863d4:  90 10 db 4f   fmla	v16.2d, v4.2d, v27.d[0]
0x1b71863d8:  03 d6 63 4e   fadd	v3.2d, v16.2d, v3.2d
0x1b71863dc:  21 d4 62 4e   fadd	v1.2d, v1.2d, v2.2d
0x1b71863e0:  77 0e 40 f9   ldr	x23, [x19, #0x18]
0x1b71863e4:  e8 02 40 f9   ldr	x8, [x23]
0x1b71863e8:  29 15 40 f9   ldr	x9, [x9, #0x28]
0x1b71863ec:  08 dd 78 d3   lsl	x8, x8, #0x8
0x1b71863f0:  38 01 08 8b   add	x24, x9, x8
0x1b71863f4:  88 6b 61 0e   fcvtn	v8.2s, v28.2d
0x1b71863f8:  a4 6a 61 0e   fcvtn	v4.2s, v21.2d
0x1b71863fc:  c2 6a 61 0e   fcvtn	v2.2s, v22.2d
0x1b7186400:  e4 0b 01 ad   stp	q4, q2, [sp, #0x20]
0x1b7186404:  22 68 61 4e   fcvtn2	v2.4s, v1.2d
0x1b7186408:  02 83 82 3c   stur	q2, [x24, #0x28]
0x1b718640c:  61 68 61 0e   fcvtn	v1.2s, v3.2d
0x1b7186410:  01 1f 00 fd   str	d1, [x24, #0x38]
0x1b7186414:  48 3c 00 12   and	w8, w2, #0xffff
0x1b7186418:  08 c3 00 b9   str	w8, [x24, #0xc0]
0x1b718641c:  81 1e b4 4e   mov	v1.16b, v20.16b
0x1b7186420:  01 44 18 6e   mov	v1.d[1], v0.d[1]
0x1b7186424:  21 68 61 0e   fcvtn	v1.2s, v1.2d
0x1b7186428:  80 46 18 6e   mov	v0.d[1], v20.d[1]
0x1b718642c:  02 68 61 0e   fcvtn	v2.2s, v0.2d
0x1b7186430:  e1 0b 00 ad   stp	q1, q2, [sp]
0x1b7186434:  40 1c a2 4e   mov	v0.16b, v2.16b
0x1b7186438:  20 24 0c 6e   mov	v0.s[1], v1.s[1]
0x1b718643c:  49 6a 61 0e   fcvtn	v9.2s, v18.2d
0x1b7186440:  00 23 00 6d   stp	d0, d8, [x24]
0x1b7186444:  20 1c a1 4e   mov	v0.16b, v1.16b
0x1b7186448:  40 24 0c 6e   mov	v0.s[1], v2.s[1]
0x1b718644c:  00 13 01 6d   stp	d0, d4, [x24, #0x10]
0x1b7186450:  09 13 00 fd   str	d9, [x24, #0x20]
0x1b7186454:  a1 02 40 2d   ldp	s1, s0, [x21]
0x1b7186458:  01 c7 00 bd   str	s1, [x24, #0xc4]
0x1b718645c:  e5 97 3e 94   bl	0x1b812c3f0
0x1b7186460:  00 cb 00 bd   str	s0, [x24, #0xc8]
0x1b7186464:  a0 0a 40 bd   ldr	s0, [x21, #0x8]
0x1b7186468:  00 a3 00 bd   str	s0, [x24, #0xa0]
0x1b718646c:  a0 0e 40 bd   ldr	s0, [x21, #0xc]
0x1b7186470:  00 a7 00 bd   str	s0, [x24, #0xa4]
0x1b7186474:  a0 12 40 bd   ldr	s0, [x21, #0x10]
0x1b7186478:  00 ab 00 bd   str	s0, [x24, #0xa8]
0x1b718647c:  a0 42 41 fc   ldur	d0, [x21, #0x14]
0x1b7186480:  a1 1e 40 bd   ldr	s1, [x21, #0x1c]
0x1b7186484:  02 08 a0 0e   rev64	v2.2s, v0.2s
0x1b7186488:  e5 0f 40 ad   ldp	q5, q3, [sp]
0x1b718648c:  42 dc 25 2e   fmul	v2.2s, v2.2s, v5.2s
0x1b7186490:  62 cc 20 0e   fmla	v2.2s, v3.2s, v0.2s
0x1b7186494:  22 11 81 0f   fmla	v2.2s, v9.2s, v1.s[0]
0x1b7186498:  03 dc 28 2e   fmul	v3.2s, v0.2s, v8.2s
0x1b718649c:  e4 0b c0 3d   ldr	q4, [sp, #0x20]
0x1b71864a0:  83 10 a0 5f   fmla	s3, s4, v0.s[1]
0x1b71864a4:  e0 0f c0 3d   ldr	q0, [sp, #0x30]
0x1b71864a8:  20 0c 00 1f   fmadd	s0, s1, s0, s3
0x1b71864ac:  02 5b 00 fd   str	d2, [x24, #0xb0]
0x1b71864b0:  00 bb 00 bd   str	s0, [x24, #0xb8]
0x1b71864b4:  a1 02 44 2d   ldp	s1, s0, [x21, #0x20]
0x1b71864b8:  00 38 21 1e   fsub	s0, s0, s1
0x1b71864bc:  00 cf 00 bd   str	s0, [x24, #0xcc]
0x1b71864c0:  a0 22 40 bd   ldr	s0, [x21, #0x20]
0x1b71864c4:  00 d3 00 bd   str	s0, [x24, #0xd0]
0x1b71864c8:  a0 2a 40 bd   ldr	s0, [x21, #0x28]
0x1b71864cc:  00 e3 00 bd   str	s0, [x24, #0xe0]
0x1b71864d0:  a0 2e 40 bd   ldr	s0, [x21, #0x2c]
0x1b71864d4:  00 e7 00 bd   str	s0, [x24, #0xe4]
0x1b71864d8:  a0 32 40 bd   ldr	s0, [x21, #0x30]
0x1b71864dc:  00 eb 00 bd   str	s0, [x24, #0xe8]
0x1b71864e0:  a1 16 40 fd   ldr	d1, [x21, #0x28]
0x1b71864e4:  a8 f2 00 91   add	x8, x21, #0x3c
0x1b71864e8:  a2 42 43 fc   ldur	d2, [x21, #0x34]
0x1b71864ec:  02 81 40 4d   ld1	{v2.s}[2], [x8]
0x1b71864f0:  01 04 14 6e   mov	v1.s[2], v0.s[0]
0x1b71864f4:  40 d4 a1 4e   fsub	v0.4s, v2.4s, v1.4s
0x1b71864f8:  01 e8 a0 4e   fcmlt	v1.4s, v0.4s, #0.00000000
0x1b71864fc:  00 1c 61 4e   bic	v0.16b, v0.16b, v1.16b
0x1b7186500:  08 e3 03 91   add	x8, x24, #0xf8
0x1b7186504:  00 81 00 4d   st1	{v0.s}[2], [x8]
0x1b7186508:  00 7b 00 fd   str	d0, [x24, #0xf0]
0x1b718650c:  80 02 40 bd   ldr	s0, [x20]
0x1b7186510:  00 43 00 bd   str	s0, [x24, #0x40]
0x1b7186514:  80 06 40 bd   ldr	s0, [x20, #0x4]
0x1b7186518:  00 47 00 bd   str	s0, [x24, #0x44]
0x1b718651c:  80 0a 40 bd   ldr	s0, [x20, #0x8]
0x1b7186520:  00 4b 00 bd   str	s0, [x24, #0x48]
0x1b7186524:  80 0e 40 bd   ldr	s0, [x20, #0xc]
0x1b7186528:  00 4f 00 bd   str	s0, [x24, #0x4c]
0x1b718652c:  80 12 40 bd   ldr	s0, [x20, #0x10]
0x1b7186530:  00 53 00 bd   str	s0, [x24, #0x50]
0x1b7186534:  80 16 40 bd   ldr	s0, [x20, #0x14]
0x1b7186538:  00 57 00 bd   str	s0, [x24, #0x54]
0x1b718653c:  80 1a 40 bd   ldr	s0, [x20, #0x18]
0x1b7186540:  00 5b 00 bd   str	s0, [x24, #0x58]
0x1b7186544:  80 1e 40 bd   ldr	s0, [x20, #0x1c]
0x1b7186548:  00 5f 00 bd   str	s0, [x24, #0x5c]
0x1b718654c:  80 22 40 bd   ldr	s0, [x20, #0x20]
0x1b7186550:  00 63 00 bd   str	s0, [x24, #0x60]
0x1b7186554:  80 26 40 bd   ldr	s0, [x20, #0x24]
0x1b7186558:  00 67 00 bd   str	s0, [x24, #0x64]
0x1b718655c:  80 2a 40 bd   ldr	s0, [x20, #0x28]
0x1b7186560:  00 6b 00 bd   str	s0, [x24, #0x68]
0x1b7186564:  80 2e 40 bd   ldr	s0, [x20, #0x2c]
0x1b7186568:  00 6f 00 bd   str	s0, [x24, #0x6c]
0x1b718656c:  80 32 40 bd   ldr	s0, [x20, #0x30]
0x1b7186570:  00 73 00 bd   str	s0, [x24, #0x70]
0x1b7186574:  80 36 40 bd   ldr	s0, [x20, #0x34]
0x1b7186578:  00 77 00 bd   str	s0, [x24, #0x74]
0x1b718657c:  80 3a 40 bd   ldr	s0, [x20, #0x38]
0x1b7186580:  00 7b 00 bd   str	s0, [x24, #0x78]
0x1b7186584:  80 3e 40 bd   ldr	s0, [x20, #0x3c]
0x1b7186588:  00 7f 00 bd   str	s0, [x24, #0x7c]
0x1b718658c:  80 42 40 bd   ldr	s0, [x20, #0x40]
0x1b7186590:  00 83 00 bd   str	s0, [x24, #0x80]
0x1b7186594:  80 46 40 bd   ldr	s0, [x20, #0x44]
0x1b7186598:  00 87 00 bd   str	s0, [x24, #0x84]
0x1b718659c:  80 4a 40 bd   ldr	s0, [x20, #0x48]
0x1b71865a0:  00 8b 00 bd   str	s0, [x24, #0x88]
0x1b71865a4:  80 4e 40 bd   ldr	s0, [x20, #0x4c]
0x1b71865a8:  00 8f 00 bd   str	s0, [x24, #0x8c]
0x1b71865ac:  80 52 40 bd   ldr	s0, [x20, #0x50]
0x1b71865b0:  00 93 00 bd   str	s0, [x24, #0x90]
0x1b71865b4:  80 56 40 bd   ldr	s0, [x20, #0x54]
0x1b71865b8:  00 97 00 bd   str	s0, [x24, #0x94]
0x1b71865bc:  80 5a 40 bd   ldr	s0, [x20, #0x58]
0x1b71865c0:  00 9b 00 bd   str	s0, [x24, #0x98]
0x1b71865c4:  80 5e 40 bd   ldr	s0, [x20, #0x5c]
0x1b71865c8:  00 9f 00 bd   str	s0, [x24, #0x9c]
0x1b71865cc:  c0 28 1c 90   adrp	x0, 0x1ef69e000
0x1b71865d0:  00 e0 31 91   add	x0, x0, #0xc78
0x1b71865d4:  08 00 40 f9   ldr	x8, [x0]
0x1b71865d8:  1f 09 3f d6   blraaz	x8
0x1b71865dc:  09 00 40 39   ldrb	w9, [x0]
0x1b71865e0:  3f 15 00 f1   cmp	x9, #0x5
0x1b71865e4:  02 03 00 54   b.hs	0x1b7186644
0x1b71865e8:  c0 28 1c 90   adrp	x0, 0x1ef69e000
0x1b71865ec:  00 80 31 91   add	x0, x0, #0xc60
0x1b71865f0:  08 00 40 f9   ldr	x8, [x0]
0x1b71865f4:  1f 09 3f d6   blraaz	x8
0x1b71865f8:  c8 02 40 f9   ldr	x8, [x22]
0x1b71865fc:  e2 02 40 b9   ldr	w2, [x23]
0x1b7186600:  2a e1 79 d3   lsl	x10, x9, #0x7
0x1b7186604:  49 11 09 cb   sub	x9, x10, x9, lsl #0x4
0x1b7186608:  0a 00 09 8b   add	x10, x0, x9
0x1b718660c:  41 19 40 b9   ldr	w1, [x10, #0x18]
0x1b7186610:  e0 03 08 aa   mov	x0, x8
0x1b7186614:  0d 00 00 94   bl	0x1b7186648
0x1b7186618:  68 0e 40 f9   ldr	x8, [x19, #0x18]
0x1b718661c:  09 01 40 f9   ldr	x9, [x8]
0x1b7186620:  29 05 00 91   add	x9, x9, #0x1
0x1b7186624:  09 01 00 f9   str	x9, [x8]
0x1b7186628:  fd 7b 48 a9   ldp	fp, lr, [sp, #0x80]
0x1b718662c:  f4 4f 47 a9   ldp	x20, x19, [sp, #0x70]
0x1b7186630:  f6 57 46 a9   ldp	x22, x21, [sp, #0x60]
0x1b7186634:  f8 5f 45 a9   ldp	x24, x23, [sp, #0x50]
0x1b7186638:  e9 23 44 6d   ldp	d9, d8, [sp, #0x40]
0x1b718663c:  ff 43 02 91   add	sp, sp, #0x90
0x1b7186640:  ff 0f 5f d6   retab
0x1b7186644:  20 00 20 d4   brk	#0x1
0x1b7186648:  7f 23 03 d5   pacibsp
0x1b718664c:  ff 83 02 d1   sub	sp, sp, #0xa0
0x1b7186650:  f8 5f 06 a9   stp	x24, x23, [sp, #0x60]
0x1b7186654:  f6 57 07 a9   stp	x22, x21, [sp, #0x70]
0x1b7186658:  f4 4f 08 a9   stp	x20, x19, [sp, #0x80]
0x1b718665c:  fd 7b 09 a9   stp	fp, lr, [sp, #0x90]
0x1b7186660:  fd 43 02 91   add	fp, sp, #0x90
0x1b7186664:  f3 03 01 aa   mov	x19, x1
0x1b7186668:  f4 03 00 aa   mov	x20, x0
0x1b718666c:  08 80 14 90   adrp	x8, 0x1e0186000
0x1b7186670:  08 11 41 f9   ldr	x8, [x8, #0x220]
0x1b7186674:  08 01 40 f9   ldr	x8, [x8]
0x1b7186678:  a8 83 1c f8   stur	x8, [fp, #-0x38]
0x1b718667c:  f6 43 00 91   add	x22, sp, #0x10
0x1b7186680:  b0 64 17 f0   adrp	x16, 0x1e5e1d000
0x1b7186684:  10 a2 06 91   add	x16, x16, #0x1a8
0x1b7186688:  10 42 00 91   add	x16, x16, #0x10
0x1b718668c:  f1 03 16 aa   mov	x17, x22
0x1b7186690:  51 ef e2 f2   movk	x17, #0x177a, lsl #0x30
0x1b7186694:  30 0a c1 da   pacda	x16, x17
0x1b7186698:  f0 0b 01 a9   stp	x16, x2, [sp, #0x10]
0x1b718669c:  e1 5b 02 a9   stp	x1, x22, [sp, #0x20]
0x1b71866a0:  e8 c3 00 91   add	x8, sp, #0x30
0x1b71866a4:  e8 27 00 f9   str	x8, [sp, #0x48]
0x1b71866a8:  b0 64 17 f0   adrp	x16, 0x1e5e1d000
0x1b71866ac:  10 a2 06 91   add	x16, x16, #0x1a8
0x1b71866b0:  10 42 00 91   add	x16, x16, #0x10
0x1b71866b4:  f1 03 08 aa   mov	x17, x8
0x1b71866b8:  51 ef e2 f2   movk	x17, #0x177a, lsl #0x30
0x1b71866bc:  30 0a c1 da   pacda	x16, x17
0x1b71866c0:  f0 1b 00 f9   str	x16, [sp, #0x30]
0x1b71866c4:  e0 83 c1 3c   ldur	q0, [sp, #0x18]
0x1b71866c8:  e0 83 83 3c   stur	q0, [sp, #0x38]
0x1b71866cc:  ff 53 00 b9   str	wzr, [sp, #0x50]
0x1b71866d0:  c0 28 1c 90   adrp	x0, 0x1ef69e000
0x1b71866d4:  00 e0 31 91   add	x0, x0, #0xc78
0x1b71866d8:  08 00 40 f9   ldr	x8, [x0]
0x1b71866dc:  1f 09 3f d6   blraaz	x8
0x1b71866e0:  08 00 40 39   ldrb	w8, [x0]
0x1b71866e4:  1f 15 00 f1   cmp	x8, #0x5
0x1b71866e8:  02 0c 00 54   b.hs	0x1b7186868
0x1b71866ec:  c0 28 1c 90   adrp	x0, 0x1ef69e000
0x1b71866f0:  00 80 31 91   add	x0, x0, #0xc60
0x1b71866f4:  09 00 40 f9   ldr	x9, [x0]
0x1b71866f8:  3f 09 3f d6   blraaz	x9
0x1b71866fc:  09 e1 79 d3   lsl	x9, x8, #0x7
0x1b7186700:  28 11 08 cb   sub	x8, x9, x8, lsl #0x4
0x1b7186704:  09 00 08 8b   add	x9, x0, x8
0x1b7186708:  28 09 40 f9   ldr	x8, [x9, #0x10]
0x1b718670c:  1f 05 00 b1   cmn	x8, #0x1
0x1b7186710:  40 04 00 54   b.eq	0x1b7186798
0x1b7186714:  89 2a 47 a9   ldp	x9, x10, [x20, #0x70]
0x1b7186718:  4a 01 09 cb   sub	x10, x10, x9
0x1b718671c:  4a fd 43 93   asr	x10, x10, #0x3
0x1b7186720:  eb f3 01 b2   mov	x11, #0xaaaaaaaaaaaaaaaa
0x1b7186724:  6b 55 95 f2   movk	x11, #0xaaab
0x1b7186728:  4a 7d 0b 9b   mul	x10, x10, x11
0x1b718672c:  1f 01 0a eb   cmp	x8, x10
0x1b7186730:  c2 09 00 54   b.hs	0x1b7186868
0x1b7186734:  08 05 08 8b   add	x8, x8, x8, lsl #0x1
0x1b7186738:  35 0d 08 8b   add	x21, x9, x8, lsl #0x3
0x1b718673c:  b7 a2 40 a9   ldp	x23, x8, [x21, #0x8]
0x1b7186740:  ff 02 08 eb   cmp	x23, x8
0x1b7186744:  42 09 00 54   b.hs	0x1b718686c
0x1b7186748:  ff 02 00 39   strb	wzr, [x23]
0x1b718674c:  08 00 80 12   mov	w8, #0xffffffff
0x1b7186750:  e8 22 00 b9   str	w8, [x23, #0x20]
0x1b7186754:  f8 53 40 b9   ldr	w24, [sp, #0x50]
0x1b7186758:  1f 07 00 31   cmn	w24, #0x1
0x1b718675c:  20 01 00 54   b.eq	0x1b7186780
0x1b7186760:  f7 07 00 f9   str	x23, [sp, #0x8]
0x1b7186764:  88 66 17 90   adrp	x8, 0x1e5e56000
0x1b7186768:  08 41 0f 91   add	x8, x8, #0x3d0
0x1b718676c:  08 59 78 f8   ldr	x8, [x8, w24, uxtw #0x3]
0x1b7186770:  e0 23 00 91   add	x0, sp, #0x8
0x1b7186774:  e1 c3 00 91   add	x1, sp, #0x30
0x1b7186778:  1f 09 3f d6   blraaz	x8
0x1b718677c:  f8 22 00 b9   str	w24, [x23, #0x20]
0x1b7186780:  e0 a2 00 91   add	x0, x23, #0x28
0x1b7186784:  a0 06 00 f9   str	x0, [x21, #0x8]
0x1b7186788:  e8 53 40 b9   ldr	w8, [sp, #0x50]
0x1b718678c:  1f 05 00 31   cmn	w8, #0x1
0x1b7186790:  61 00 00 54   b.ne	0x1b718679c
0x1b7186794:  08 00 00 14   b	0x1b71867b4
0x1b7186798:  08 00 80 52   mov	w8, #0
0x1b718679c:  69 66 17 d0   adrp	x9, 0x1e5e54000
0x1b71867a0:  29 21 04 91   add	x9, x9, #0x108
0x1b71867a4:  28 59 68 f8   ldr	x8, [x9, w8, uxtw #0x3]
0x1b71867a8:  e0 23 00 91   add	x0, sp, #0x8
0x1b71867ac:  e1 c3 00 91   add	x1, sp, #0x30
0x1b71867b0:  1f 09 3f d6   blraaz	x8
0x1b71867b4:  08 00 80 12   mov	w8, #0xffffffff
0x1b71867b8:  e8 53 00 b9   str	w8, [sp, #0x50]
0x1b71867bc:  e0 17 40 f9   ldr	x0, [sp, #0x28]
0x1b71867c0:  e8 43 00 91   add	x8, sp, #0x10
0x1b71867c4:  1f 00 08 eb   cmp	x0, x8
0x1b71867c8:  40 01 00 54   b.eq	0x1b71867f0
0x1b71867cc:  e0 01 00 b4   cbz	x0, 0x1b7186808
0x1b71867d0:  10 00 40 f9   ldr	x16, [x0]
0x1b71867d4:  f1 03 00 aa   mov	x17, x0
0x1b71867d8:  51 ef e2 f2   movk	x17, #0x177a, lsl #0x30
0x1b71867dc:  30 1a c1 da   autda	x16, x17
0x1b71867e0:  08 8e 42 f8   ldr	x8, [x16, #0x28]!
0x1b71867e4:  90 a2 fc f2   movk	x16, #0xe514, lsl #0x30
0x1b71867e8:  10 09 3f d7   blraa	x8, x16
0x1b71867ec:  07 00 00 14   b	0x1b7186808
0x1b71867f0:  56 ef e2 f2   movk	x22, #0x177a, lsl #0x30
0x1b71867f4:  10 00 40 f9   ldr	x16, [x0]
0x1b71867f8:  d0 1a c1 da   autda	x16, x22
0x1b71867fc:  08 0e 42 f8   ldr	x8, [x16, #0x20]!
0x1b7186800:  90 a4 e8 f2   movk	x16, #0x4524, lsl #0x30
0x1b7186804:  10 09 3f d7   blraa	x8, x16
0x1b7186808:  08 77 1b f0   adrp	x8, 0x1ee069000
0x1b718680c:  08 01 3c 91   add	x8, x8, #0xf00
0x1b7186810:  08 c1 bf 38   ldaprb	w8, [x8]
0x1b7186814:  e2 76 1b f0   adrp	x2, 0x1ee065000
0x1b7186818:  42 80 36 91   add	x2, x2, #0xda0
0x1b718681c:  08 03 00 36   tbz	w8, #0, 0x1b718687c
0x1b7186820:  41 00 40 f9   ldr	x1, [x2]

