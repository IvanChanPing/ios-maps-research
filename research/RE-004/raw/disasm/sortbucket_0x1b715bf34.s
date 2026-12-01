sub_1b715bf34:
0x1b715bf34:  7f 23 03 d5   pacibsp
0x1b715bf38:  ff 83 01 d1   sub	sp, sp, #0x60
0x1b715bf3c:  e9 23 02 6d   stp	d9, d8, [sp, #0x20]
0x1b715bf40:  f6 57 03 a9   stp	x22, x21, [sp, #0x30]
0x1b715bf44:  f4 4f 04 a9   stp	x20, x19, [sp, #0x40]
0x1b715bf48:  fd 7b 05 a9   stp	fp, lr, [sp, #0x50]
0x1b715bf4c:  fd 43 01 91   add	fp, sp, #0x50
0x1b715bf50:  f3 03 02 aa   mov	x19, x2
0x1b715bf54:  f4 03 00 aa   mov	x20, x0
0x1b715bf58:  08 e4 00 6f   movi	v8.2d, #0
0x1b715bf5c:  18 e4 00 6f   movi	v24.2d, #0
0x1b715bf60:  19 e4 00 6f   movi	v25.2d, #0
0x1b715bf64:  07 00 00 14   b	0x1b715bf80
0x1b715bf68:  e0 03 14 aa   mov	x0, x20
0x1b715bf6c:  e2 03 15 aa   mov	x2, x21
0x1b715bf70:  f1 ff ff 97   bl	0x1b715bf34
0x1b715bf74:  19 e4 00 6f   movi	v25.2d, #0
0x1b715bf78:  18 e4 00 6f   movi	v24.2d, #0
0x1b715bf7c:  e1 03 15 aa   mov	x1, x21
0x1b715bf80:  68 02 01 cb   sub	x8, x19, x1
0x1b715bf84:  08 fd 44 93   asr	x8, x8, #0x4
0x1b715bf88:  1f 09 00 f1   cmp	x8, #0x2
0x1b715bf8c:  24 20 53 fa   ccmp	x1, x19, #0x4, cs
0x1b715bf90:  20 1e 00 54   b.eq	0x1b715c354
0x1b715bf94:  09 00 80 52   mov	w9, #0
0x1b715bf98:  00 e4 00 6f   movi	v0.2d, #0
0x1b715bf9c:  ea 03 13 aa   mov	x10, x19
0x1b715bfa0:  ec 03 01 aa   mov	x12, x1
0x1b715bfa4:  eb 03 01 aa   mov	x11, x1
0x1b715bfa8:  6d 05 41 f8   ldr	x13, [x11], #0x10
0x1b715bfac:  a1 19 40 bd   ldr	s1, [x13, #0x18]
0x1b715bfb0:  3f 01 00 72   tst	w9, #0x1
0x1b715bfb4:  02 1c 28 1e   fcsel	s2, s0, s8, ne
0x1b715bfb8:  20 20 22 1e   fcmp	s1, s2
0x1b715bfbc:  ed d7 9f 1a   cset	w13, gt
0x1b715bfc0:  20 cc 20 1e   fcsel	s0, s1, s0, gt
0x1b715bfc4:  a9 01 09 2a   orr	w9, w13, w9
0x1b715bfc8:  8a c1 8a 9a   csel	x10, x12, x10, gt
0x1b715bfcc:  ec 03 0b aa   mov	x12, x11
0x1b715bfd0:  7f 01 13 eb   cmp	x11, x19
0x1b715bfd4:  a1 fe ff 54   b.ne	0x1b715bfa8
0x1b715bfd8:  5f 01 13 eb   cmp	x10, x19
0x1b715bfdc:  c0 1b 00 54   b.eq	0x1b715c354
0x1b715bfe0:  09 00 80 d2   mov	x9, #0
0x1b715bfe4:  4a 01 40 f9   ldr	x10, [x10]
0x1b715bfe8:  80 02 c0 3d   ldr	q0, [x20]
0x1b715bfec:  84 0a 40 fd   ldr	d4, [x20, #0x10]
0x1b715bff0:  01 e4 00 6f   movi	v1.2d, #0
0x1b715bff4:  81 04 08 6e   mov	v1.d[0], v4.d[0]
0x1b715bff8:  43 09 41 ad   ldp	q3, q2, [x10, #0x20]
0x1b715bffc:  45 1c a2 4e   mov	v5.16b, v2.16b
0x1b715c000:  25 07 18 6e   mov	v5.d[1], v25.d[0]
0x1b715c004:  a6 dc 61 6e   fmul	v6.2d, v5.2d, v1.2d
0x1b715c008:  06 cc 63 4e   fmla	v6.2d, v0.2d, v3.2d
0x1b715c00c:  c7 40 06 6e   ext	v7.16b, v6.16b, v6.16b, #0x8
0x1b715c010:  46 78 d8 4e   zip2	v6.2d, v2.2d, v24.2d
0x1b715c014:  e7 d4 66 4e   fadd	v7.2d, v7.2d, v6.2d
0x1b715c018:  e7 d8 70 7e   faddp	d7, v7.2d
0x1b715c01c:  eb 03 01 aa   mov	x11, x1
0x1b715c020:  e8 20 60 1e   fcmp	d7, #0.00000000
0x1b715c024:  ec c7 9f 1a   cset	w12, le
0x1b715c028:  6d 05 41 f8   ldr	x13, [x11], #0x10
0x1b715c02c:  b0 01 c0 3d   ldr	q16, [x13]
0x1b715c030:  b1 09 40 fd   ldr	d17, [x13, #0x10]
0x1b715c034:  31 de 65 6e   fmul	v17.2d, v17.2d, v5.2d
0x1b715c038:  71 cc 70 4e   fmla	v17.2d, v3.2d, v16.2d
0x1b715c03c:  30 42 11 6e   ext	v16.16b, v17.16b, v17.16b, #0x8
0x1b715c040:  10 d6 66 4e   fadd	v16.2d, v16.2d, v6.2d
0x1b715c044:  10 da 70 7e   faddp	d16, v16.2d
0x1b715c048:  08 22 60 1e   fcmp	d16, #0.00000000
0x1b715c04c:  ed d7 9f 1a   cset	w13, gt
0x1b715c050:  8c 01 0d 4a   eor	w12, w12, w13
0x1b715c054:  29 01 0c 8b   add	x9, x9, x12
0x1b715c058:  7f 01 13 eb   cmp	x11, x19
0x1b715c05c:  21 fe ff 54   b.ne	0x1b715c020
0x1b715c060:  0b 00 80 d2   mov	x11, #0
0x1b715c064:  45 19 42 ad   ldp	q5, q6, [x10, #0x40]
0x1b715c068:  c7 1c a6 4e   mov	v7.16b, v6.16b
0x1b715c06c:  27 07 18 6e   mov	v7.d[1], v25.d[0]
0x1b715c070:  f0 dc 61 6e   fmul	v16.2d, v7.2d, v1.2d
0x1b715c074:  10 cc 65 4e   fmla	v16.2d, v0.2d, v5.2d
0x1b715c078:  11 42 10 6e   ext	v17.16b, v16.16b, v16.16b, #0x8
0x1b715c07c:  d0 78 d8 4e   zip2	v16.2d, v6.2d, v24.2d
0x1b715c080:  31 d6 70 4e   fadd	v17.2d, v17.2d, v16.2d
0x1b715c084:  31 da 70 7e   faddp	d17, v17.2d
0x1b715c088:  ec 03 01 aa   mov	x12, x1
0x1b715c08c:  28 22 60 1e   fcmp	d17, #0.00000000
0x1b715c090:  ed c7 9f 1a   cset	w13, le
0x1b715c094:  8e 05 41 f8   ldr	x14, [x12], #0x10
0x1b715c098:  d2 01 c0 3d   ldr	q18, [x14]
0x1b715c09c:  d3 09 40 fd   ldr	d19, [x14, #0x10]
0x1b715c0a0:  73 de 67 6e   fmul	v19.2d, v19.2d, v7.2d
0x1b715c0a4:  b3 cc 72 4e   fmla	v19.2d, v5.2d, v18.2d
0x1b715c0a8:  72 42 13 6e   ext	v18.16b, v19.16b, v19.16b, #0x8
0x1b715c0ac:  52 d6 70 4e   fadd	v18.2d, v18.2d, v16.2d
0x1b715c0b0:  52 da 70 7e   faddp	d18, v18.2d
0x1b715c0b4:  48 22 60 1e   fcmp	d18, #0.00000000
0x1b715c0b8:  ee d7 9f 1a   cset	w14, gt
0x1b715c0bc:  ad 01 0e 4a   eor	w13, w13, w14
0x1b715c0c0:  6b 01 0d 8b   add	x11, x11, x13
0x1b715c0c4:  9f 01 13 eb   cmp	x12, x19
0x1b715c0c8:  21 fe ff 54   b.ne	0x1b715c08c
0x1b715c0cc:  0c 00 80 d2   mov	x12, #0
0x1b715c0d0:  50 1d 43 ad   ldp	q16, q7, [x10, #0x60]
0x1b715c0d4:  f1 1c a7 4e   mov	v17.16b, v7.16b
0x1b715c0d8:  31 07 18 6e   mov	v17.d[1], v25.d[0]
0x1b715c0dc:  32 de 61 6e   fmul	v18.2d, v17.2d, v1.2d
0x1b715c0e0:  12 cc 70 4e   fmla	v18.2d, v0.2d, v16.2d
0x1b715c0e4:  53 42 12 6e   ext	v19.16b, v18.16b, v18.16b, #0x8
0x1b715c0e8:  f2 78 d8 4e   zip2	v18.2d, v7.2d, v24.2d
0x1b715c0ec:  73 d6 72 4e   fadd	v19.2d, v19.2d, v18.2d
0x1b715c0f0:  73 da 70 7e   faddp	d19, v19.2d
0x1b715c0f4:  ed 03 01 aa   mov	x13, x1
0x1b715c0f8:  68 22 60 1e   fcmp	d19, #0.00000000
0x1b715c0fc:  ee c7 9f 1a   cset	w14, le
0x1b715c100:  af 05 41 f8   ldr	x15, [x13], #0x10
0x1b715c104:  f4 01 c0 3d   ldr	q20, [x15]
0x1b715c108:  f5 09 40 fd   ldr	d21, [x15, #0x10]
0x1b715c10c:  b5 de 71 6e   fmul	v21.2d, v21.2d, v17.2d
0x1b715c110:  15 ce 74 4e   fmla	v21.2d, v16.2d, v20.2d
0x1b715c114:  b4 42 15 6e   ext	v20.16b, v21.16b, v21.16b, #0x8
0x1b715c118:  94 d6 72 4e   fadd	v20.2d, v20.2d, v18.2d
0x1b715c11c:  94 da 70 7e   faddp	d20, v20.2d
0x1b715c120:  88 22 60 1e   fcmp	d20, #0.00000000
0x1b715c124:  ef d7 9f 1a   cset	w15, gt
0x1b715c128:  ce 01 0f 4a   eor	w14, w14, w15
0x1b715c12c:  8c 01 0e 8b   add	x12, x12, x14
0x1b715c130:  bf 01 13 eb   cmp	x13, x19
0x1b715c134:  21 fe ff 54   b.ne	0x1b715c0f8
0x1b715c138:  0d 00 80 d2   mov	x13, #0
0x1b715c13c:  51 49 44 ad   ldp	q17, q18, [x10, #0x80]
0x1b715c140:  53 1e b2 4e   mov	v19.16b, v18.16b
0x1b715c144:  33 07 18 6e   mov	v19.d[1], v25.d[0]
0x1b715c148:  74 de 61 6e   fmul	v20.2d, v19.2d, v1.2d
0x1b715c14c:  14 cc 71 4e   fmla	v20.2d, v0.2d, v17.2d
0x1b715c150:  95 42 14 6e   ext	v21.16b, v20.16b, v20.16b, #0x8
0x1b715c154:  54 7a d8 4e   zip2	v20.2d, v18.2d, v24.2d
0x1b715c158:  b5 d6 74 4e   fadd	v21.2d, v21.2d, v20.2d
0x1b715c15c:  b5 da 70 7e   faddp	d21, v21.2d
0x1b715c160:  ea 03 01 aa   mov	x10, x1
0x1b715c164:  a8 22 60 1e   fcmp	d21, #0.00000000
0x1b715c168:  ee c7 9f 1a   cset	w14, le
0x1b715c16c:  4f 05 41 f8   ldr	x15, [x10], #0x10
0x1b715c170:  f6 01 c0 3d   ldr	q22, [x15]
0x1b715c174:  f7 09 40 fd   ldr	d23, [x15, #0x10]
0x1b715c178:  f7 de 73 6e   fmul	v23.2d, v23.2d, v19.2d
0x1b715c17c:  37 ce 76 4e   fmla	v23.2d, v17.2d, v22.2d
0x1b715c180:  f6 42 17 6e   ext	v22.16b, v23.16b, v23.16b, #0x8
0x1b715c184:  d6 d6 74 4e   fadd	v22.2d, v22.2d, v20.2d
0x1b715c188:  d6 da 70 7e   faddp	d22, v22.2d
0x1b715c18c:  c8 22 60 1e   fcmp	d22, #0.00000000
0x1b715c190:  ef d7 9f 1a   cset	w15, gt
0x1b715c194:  ce 01 0f 4a   eor	w14, w14, w15
0x1b715c198:  ad 01 0e 8b   add	x13, x13, x14
0x1b715c19c:  5f 01 13 eb   cmp	x10, x19
0x1b715c1a0:  21 fe ff 54   b.ne	0x1b715c164
0x1b715c1a4:  0a 01 09 cb   sub	x10, x8, x9
0x1b715c1a8:  5f 01 09 eb   cmp	x10, x9
0x1b715c1ac:  4e 81 89 9a   csel	x14, x10, x9, hi
0x1b715c1b0:  df 01 08 eb   cmp	x14, x8
0x1b715c1b4:  2a 31 88 9a   csel	x10, x9, x8, cc
0x1b715c1b8:  2f 31 9f 9a   csel	x15, x9, xzr, cc
0x1b715c1bc:  09 01 0b cb   sub	x9, x8, x11
0x1b715c1c0:  3f 01 0b eb   cmp	x9, x11
0x1b715c1c4:  29 81 8b 9a   csel	x9, x9, x11, hi
0x1b715c1c8:  3f 01 0a eb   cmp	x9, x10
0x1b715c1cc:  f0 27 9f 1a   cset	w16, cc
0x1b715c1d0:  71 31 8f 9a   csel	x17, x11, x15, cc
0x1b715c1d4:  df 01 08 eb   cmp	x14, x8
0x1b715c1d8:  10 26 9f 1a   csinc	w16, w16, wzr, cs
0x1b715c1dc:  0b 01 0c cb   sub	x11, x8, x12
0x1b715c1e0:  7f 01 0c eb   cmp	x11, x12
0x1b715c1e4:  6b 81 8c 9a   csel	x11, x11, x12, hi
0x1b715c1e8:  1f 02 00 71   cmp	w16, #0
0x1b715c1ec:  2f 12 88 9a   csel	x15, x17, x8, ne
0x1b715c1f0:  7f 01 0f eb   cmp	x11, x15
0x1b715c1f4:  91 31 91 9a   csel	x17, x12, x17, cc
0x1b715c1f8:  00 26 9f 1a   csinc	w0, w16, wzr, cs
0x1b715c1fc:  0c 01 0d cb   sub	x12, x8, x13
0x1b715c200:  9f 01 0d eb   cmp	x12, x13
0x1b715c204:  8c 81 8d 9a   csel	x12, x12, x13, hi
0x1b715c208:  1f 00 00 71   cmp	w0, #0
0x1b715c20c:  30 12 88 9a   csel	x16, x17, x8, ne
0x1b715c210:  9f 01 10 eb   cmp	x12, x16
0x1b715c214:  43 00 00 54   b.lo	0x1b715c21c
0x1b715c218:  a0 08 00 36   tbz	w0, #0, 0x1b715c32c
0x1b715c21c:  9f 01 10 eb   cmp	x12, x16
0x1b715c220:  ad 31 91 9a   csel	x13, x13, x17, cc
0x1b715c224:  ad ed 7c d3   lsl	x13, x13, #0x4
0x1b715c228:  b5 01 01 8b   add	x21, x13, x1
0x1b715c22c:  ed e9 ff b4   cbz	x13, 0x1b715bf68
0x1b715c230:  c4 01 67 9e   fmov	d4, x14
0x1b715c234:  13 01 67 9e   fmov	d19, x8
0x1b715c238:  64 36 e4 6e   cmhi	v4.2d, v19.2d, v4.2d
0x1b715c23c:  84 04 08 4e   dup	v4.2d, v4.d[0]
0x1b715c240:  83 1c 23 4e   and	v3.16b, v4.16b, v3.16b
0x1b715c244:  24 01 67 9e   fmov	d4, x9
0x1b715c248:  53 01 67 9e   fmov	d19, x10
0x1b715c24c:  64 36 e4 6e   cmhi	v4.2d, v19.2d, v4.2d
0x1b715c250:  84 04 08 4e   dup	v4.2d, v4.d[0]
0x1b715c254:  c2 1c a4 6e   bit	v2.16b, v6.16b, v4.16b
0x1b715c258:  a3 1c a4 6e   bit	v3.16b, v5.16b, v4.16b
0x1b715c25c:  e4 01 67 9e   fmov	d4, x15
0x1b715c260:  65 01 67 9e   fmov	d5, x11
0x1b715c264:  84 34 e5 6e   cmhi	v4.2d, v4.2d, v5.2d
0x1b715c268:  84 04 08 4e   dup	v4.2d, v4.d[0]
0x1b715c26c:  03 1e a4 6e   bit	v3.16b, v16.16b, v4.16b
0x1b715c270:  e2 1c a4 6e   bit	v2.16b, v7.16b, v4.16b
0x1b715c274:  04 02 67 9e   fmov	d4, x16
0x1b715c278:  85 01 67 9e   fmov	d5, x12
0x1b715c27c:  84 34 e5 6e   cmhi	v4.2d, v4.2d, v5.2d
0x1b715c280:  84 04 08 4e   dup	v4.2d, v4.d[0]
0x1b715c284:  85 1c a4 4e   mov	v5.16b, v4.16b
0x1b715c288:  45 1e 62 6e   bsl	v5.16b, v18.16b, v2.16b
0x1b715c28c:  82 1c a4 4e   mov	v2.16b, v4.16b
0x1b715c290:  22 1e 63 6e   bsl	v2.16b, v17.16b, v3.16b
0x1b715c294:  a6 78 d8 4e   zip2	v6.2d, v5.2d, v24.2d
0x1b715c298:  a3 04 18 5e   mov	d3, v5.d[1]
0x1b715c29c:  a4 1c a5 4e   mov	v4.16b, v5.16b
0x1b715c2a0:  24 07 18 6e   mov	v4.d[1], v25.d[0]
0x1b715c2a4:  21 dc 64 6e   fmul	v1.2d, v1.2d, v4.2d
0x1b715c2a8:  41 cc 60 4e   fmla	v1.2d, v2.2d, v0.2d
0x1b715c2ac:  20 40 01 6e   ext	v0.16b, v1.16b, v1.16b, #0x8
0x1b715c2b0:  00 d4 66 4e   fadd	v0.2d, v0.2d, v6.2d
0x1b715c2b4:  00 d8 70 7e   faddp	d0, v0.2d
0x1b715c2b8:  e8 03 01 aa   mov	x8, x1
0x1b715c2bc:  e9 03 15 aa   mov	x9, x21
0x1b715c2c0:  04 00 00 14   b	0x1b715c2d0
0x1b715c2c4:  08 41 00 91   add	x8, x8, #0x10
0x1b715c2c8:  1f 01 15 eb   cmp	x8, x21
0x1b715c2cc:  e0 e4 ff 54   b.eq	0x1b715bf68
0x1b715c2d0:  08 20 60 1e   fcmp	d0, #0.00000000
0x1b715c2d4:  ea d7 9f 1a   cset	w10, gt
0x1b715c2d8:  0b 01 40 f9   ldr	x11, [x8]
0x1b715c2dc:  61 01 c0 3d   ldr	q1, [x11]
0x1b715c2e0:  65 09 40 fd   ldr	d5, [x11, #0x10]
0x1b715c2e4:  a5 dc 64 6e   fmul	v5.2d, v5.2d, v4.2d
0x1b715c2e8:  45 cc 61 4e   fmla	v5.2d, v2.2d, v1.2d
0x1b715c2ec:  a1 04 18 5e   mov	d1, v5.d[1]
0x1b715c2f0:  65 28 65 1e   fadd	d5, d3, d5
0x1b715c2f4:  21 28 65 1e   fadd	d1, d1, d5
0x1b715c2f8:  28 20 60 1e   fcmp	d1, #0.00000000
0x1b715c2fc:  eb d7 9f 1a   cset	w11, gt
0x1b715c300:  5f 01 0b 6b   cmp	w10, w11
0x1b715c304:  00 fe ff 54   b.eq	0x1b715c2c4
0x1b715c308:  01 01 c0 3d   ldr	q1, [x8]
0x1b715c30c:  e1 03 80 3d   str	q1, [sp]
0x1b715c310:  21 01 c0 3d   ldr	q1, [x9]
0x1b715c314:  01 01 80 3d   str	q1, [x8]
0x1b715c318:  e1 03 c0 3d   ldr	q1, [sp]
0x1b715c31c:  21 05 81 3c   str	q1, [x9], #0x10
0x1b715c320:  1f 01 15 eb   cmp	x8, x21
0x1b715c324:  61 fd ff 54   b.ne	0x1b715c2d0
0x1b715c328:  10 ff ff 17   b	0x1b715bf68
0x1b715c32c:  e0 03 80 3d   str	q0, [sp]
0x1b715c330:  e4 0b 00 fd   str	d4, [sp, #0x10]
0x1b715c334:  08 11 c0 da   clz	x8, x8
0x1b715c338:  08 f9 7f d3   lsl	x8, x8, #0x1
0x1b715c33c:  e2 03 00 91   mov	x2, sp
0x1b715c340:  03 15 7f d2   eor	x3, x8, #0x7e
0x1b715c344:  e0 03 01 aa   mov	x0, x1
0x1b715c348:  e1 03 13 aa   mov	x1, x19
0x1b715c34c:  24 00 80 52   mov	w4, #0x1
0x1b715c350:  07 00 00 94   bl	0x1b715c36c
0x1b715c354:  fd 7b 45 a9   ldp	fp, lr, [sp, #0x50]
0x1b715c358:  f4 4f 44 a9   ldp	x20, x19, [sp, #0x40]
0x1b715c35c:  f6 57 43 a9   ldp	x22, x21, [sp, #0x30]
0x1b715c360:  e9 23 42 6d   ldp	d9, d8, [sp, #0x20]
0x1b715c364:  ff 83 01 91   add	sp, sp, #0x60
0x1b715c368:  ff 0f 5f d6   retab
0x1b715c36c:  7f 23 03 d5   pacibsp
0x1b715c370:  ff c3 02 d1   sub	sp, sp, #0xb0
0x1b715c374:  fc 6f 05 a9   stp	x28, x27, [sp, #0x50]
0x1b715c378:  fa 67 06 a9   stp	x26, x25, [sp, #0x60]
0x1b715c37c:  f8 5f 07 a9   stp	x24, x23, [sp, #0x70]
0x1b715c380:  f6 57 08 a9   stp	x22, x21, [sp, #0x80]
0x1b715c384:  f4 4f 09 a9   stp	x20, x19, [sp, #0x90]
0x1b715c388:  fd 7b 0a a9   stp	fp, lr, [sp, #0xa0]
0x1b715c38c:  fd 83 02 91   add	fp, sp, #0xa0
0x1b715c390:  f8 03 04 aa   mov	x24, x4
0x1b715c394:  f7 03 03 aa   mov	x23, x3
0x1b715c398:  f4 03 02 aa   mov	x20, x2
0x1b715c39c:  f5 03 01 aa   mov	x21, x1
0x1b715c3a0:  f3 03 00 aa   mov	x19, x0
0x1b715c3a4:  b6 42 00 d1   sub	x22, x21, #0x10
0x1b715c3a8:  a8 82 00 d1   sub	x8, x21, #0x20
0x1b715c3ac:  e8 07 00 f9   str	x8, [sp, #0x8]
0x1b715c3b0:  bc c2 00 d1   sub	x28, x21, #0x30
0x1b715c3b4:  f9 03 13 aa   mov	x25, x19
0x1b715c3b8:  f3 03 19 aa   mov	x19, x25
0x1b715c3bc:  a8 02 19 cb   sub	x8, x21, x25
0x1b715c3c0:  09 fd 44 93   asr	x9, x8, #0x4
0x1b715c3c4:  28 09 00 f1   subs	x8, x9, #0x2
0x1b715c3c8:  ac 00 00 54   b.gt	0x1b715c3dc
0x1b715c3cc:  e3 d1 00 54   b.lo	0x1b715de08
0x1b715c3d0:  3f 09 00 f1   cmp	x9, #0x2
0x1b715c3d4:  01 01 00 54   b.ne	0x1b715c3f4
0x1b715c3d8:  f9 03 00 14   b	0x1b715d3bc
0x1b715c3dc:  3f 0d 00 f1   cmp	x9, #0x3
0x1b715c3e0:  80 73 00 54   b.eq	0x1b715d250

