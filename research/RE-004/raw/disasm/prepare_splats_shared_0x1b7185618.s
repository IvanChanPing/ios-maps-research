sub_1b7185618:
0x1b7185618:  7f 23 03 d5   pacibsp
0x1b718561c:  fc 6f ba a9   stp	x28, x27, [sp, #-0x60]!
0x1b7185620:  fa 67 01 a9   stp	x26, x25, [sp, #0x10]
0x1b7185624:  f8 5f 02 a9   stp	x24, x23, [sp, #0x20]
0x1b7185628:  f6 57 03 a9   stp	x22, x21, [sp, #0x30]
0x1b718562c:  f4 4f 04 a9   stp	x20, x19, [sp, #0x40]
0x1b7185630:  fd 7b 05 a9   stp	fp, lr, [sp, #0x50]
0x1b7185634:  fd 43 01 91   add	fp, sp, #0x50
0x1b7185638:  ff 43 08 d1   sub	sp, sp, #0x210
0x1b718563c:  f3 03 00 aa   mov	x19, x0
0x1b7185640:  fb 43 03 91   add	x27, sp, #0xd0
0x1b7185644:  08 80 14 b0   adrp	x8, 0x1e0186000
0x1b7185648:  08 11 41 f9   ldr	x8, [x8, #0x220]
0x1b718564c:  08 01 40 f9   ldr	x8, [x8]
0x1b7185650:  a8 83 19 f8   stur	x8, [fp, #-0x68]
0x1b7185654:  34 00 40 f9   ldr	x20, [x1]
0x1b7185658:  1c 20 40 f9   ldr	x28, [x0, #0x40]
0x1b718565c:  08 04 40 f9   ldr	x8, [x0, #0x8]
0x1b7185660:  01 01 40 f9   ldr	x1, [x8]
0x1b7185664:  29 a0 42 a9   ldp	x9, x8, [x1, #0x28]
0x1b7185668:  08 01 09 cb   sub	x8, x8, x9
0x1b718566c:  29 04 40 f9   ldr	x9, [x1, #0x8]
0x1b7185670:  ff 7f 12 a9   stp	xzr, xzr, [sp, #0x120]
0x1b7185674:  08 09 c9 9a   udiv	x8, x8, x9
0x1b7185678:  15 7d 09 9b   mul	x21, x8, x9
0x1b718567c:  80 02 67 9e   fmov	d0, x20
0x1b7185680:  e0 0b 80 3d   str	q0, [sp, #0x20]
0x1b7185684:  20 1c 18 4e   mov	v0.d[1], x1
0x1b7185688:  94 00 00 b4   cbz	x20, 0x1b7185698
0x1b718568c:  28 44 40 39   ldrb	w8, [x1, #0x11]
0x1b7185690:  1f 09 00 71   cmp	w8, #0x2
0x1b7185694:  61 00 00 54   b.ne	0x1b71856a0
0x1b7185698:  20 24 40 f9   ldr	x0, [x1, #0x48]
0x1b718569c:  0f 00 00 14   b	0x1b71856d8
0x1b71856a0:  90 02 40 f9   ldr	x16, [x20]
0x1b71856a4:  f1 03 14 aa   mov	x17, x20
0x1b71856a8:  11 af f1 f2   movk	x17, #0x8d78, lsl #0x30
0x1b71856ac:  30 1a c1 da   autda	x16, x17
0x1b71856b0:  08 8e 43 f8   ldr	x8, [x16, #0x38]!
0x1b71856b4:  e0 03 14 aa   mov	x0, x20
0x1b71856b8:  02 00 80 d2   mov	x2, #0
0x1b71856bc:  e3 03 15 aa   mov	x3, x21
0x1b71856c0:  24 00 80 52   mov	w4, #0x1
0x1b71856c4:  25 00 80 52   mov	w5, #0x1
0x1b71856c8:  e0 07 80 3d   str	q0, [sp, #0x10]
0x1b71856cc:  70 b0 e6 f2   movk	x16, #0x3583, lsl #0x30
0x1b71856d0:  10 09 3f d7   blraa	x8, x16
0x1b71856d4:  e0 07 c0 3d   ldr	q0, [sp, #0x10]
0x1b71856d8:  60 17 80 3d   str	q0, [x27, #0x50]
0x1b71856dc:  ff 57 13 a9   stp	xzr, x21, [sp, #0x130]
0x1b71856e0:  e0 a7 00 f9   str	x0, [sp, #0x148]
0x1b71856e4:  28 20 80 52   mov	w8, #0x101
0x1b71856e8:  e8 83 02 79   strh	w8, [sp, #0x140]
0x1b71856ec:  68 0a 40 f9   ldr	x8, [x19, #0x10]
0x1b71856f0:  00 01 40 bd   ldr	s0, [x8]
0x1b71856f4:  00 00 00 bd   str	s0, [x0]
0x1b71856f8:  00 05 40 bd   ldr	s0, [x8, #0x4]
0x1b71856fc:  00 04 00 bd   str	s0, [x0, #0x4]
0x1b7185700:  00 09 40 bd   ldr	s0, [x8, #0x8]
0x1b7185704:  00 08 00 bd   str	s0, [x0, #0x8]
0x1b7185708:  00 0d 40 bd   ldr	s0, [x8, #0xc]
0x1b718570c:  00 0c 00 bd   str	s0, [x0, #0xc]
0x1b7185710:  00 11 40 bd   ldr	s0, [x8, #0x10]
0x1b7185714:  00 10 00 bd   str	s0, [x0, #0x10]
0x1b7185718:  00 15 40 bd   ldr	s0, [x8, #0x14]
0x1b718571c:  00 14 00 bd   str	s0, [x0, #0x14]
0x1b7185720:  00 19 40 bd   ldr	s0, [x8, #0x18]
0x1b7185724:  00 18 00 bd   str	s0, [x0, #0x18]
0x1b7185728:  00 1d 40 bd   ldr	s0, [x8, #0x1c]
0x1b718572c:  00 1c 00 bd   str	s0, [x0, #0x1c]
0x1b7185730:  00 21 40 bd   ldr	s0, [x8, #0x20]
0x1b7185734:  00 20 00 bd   str	s0, [x0, #0x20]
0x1b7185738:  00 25 40 bd   ldr	s0, [x8, #0x24]
0x1b718573c:  00 24 00 bd   str	s0, [x0, #0x24]
0x1b7185740:  00 29 40 bd   ldr	s0, [x8, #0x28]
0x1b7185744:  00 28 00 bd   str	s0, [x0, #0x28]
0x1b7185748:  00 2d 40 bd   ldr	s0, [x8, #0x2c]
0x1b718574c:  00 2c 00 bd   str	s0, [x0, #0x2c]
0x1b7185750:  00 31 40 bd   ldr	s0, [x8, #0x30]
0x1b7185754:  00 30 00 bd   str	s0, [x0, #0x30]
0x1b7185758:  00 35 40 bd   ldr	s0, [x8, #0x34]
0x1b718575c:  00 34 00 bd   str	s0, [x0, #0x34]
0x1b7185760:  00 39 40 bd   ldr	s0, [x8, #0x38]
0x1b7185764:  00 38 00 bd   str	s0, [x0, #0x38]
0x1b7185768:  00 3d 40 bd   ldr	s0, [x8, #0x3c]
0x1b718576c:  00 3c 00 bd   str	s0, [x0, #0x3c]
0x1b7185770:  76 13 15 90   adrp	x22, 0x1e13f1000
0x1b7185774:  c0 06 46 f9   ldr	x0, [x22, #0xc08]
0x1b7185778:  b6 82 3e 94   bl	0x1b8126250
0x1b718577c:  b7 77 1b f0   adrp	x23, 0x1ee07c000
0x1b7185780:  f7 c2 39 91   add	x23, x23, #0xe70
0x1b7185784:  e8 c2 bf f8   ldapr	x8, [x23]
0x1b7185788:  1f 05 00 b1   cmn	x8, #0x1
0x1b718578c:  a0 01 00 54   b.eq	0x1b71857c0
0x1b7185790:  e8 03 01 91   add	x8, sp, #0x40
0x1b7185794:  e8 6b 00 f9   str	x8, [sp, #0xd0]
0x1b7185798:  e8 43 03 91   add	x8, sp, #0xd0
0x1b718579c:  e8 53 00 f9   str	x8, [sp, #0xa0]
0x1b71857a0:  a0 77 1b f0   adrp	x0, 0x1ee07c000
0x1b71857a4:  00 c0 39 91   add	x0, x0, #0xe70
0x1b71857a8:  90 07 00 90   adrp	x16, 0x1b7275000
0x1b71857ac:  10 d2 16 91   add	x16, x16, #0x5b4
0x1b71857b0:  f0 23 c1 da   paciza	x16
0x1b71857b4:  e2 03 10 aa   mov	x2, x16
0x1b71857b8:  e1 83 02 91   add	x1, sp, #0xa0
0x1b71857bc:  81 bf 3e 94   bl	0x1b81355c0
0x1b71857c0:  38 78 1b b0   adrp	x24, 0x1ee08a000
0x1b71857c4:  08 b7 45 f9   ldr	x8, [x24, #0xb68]
0x1b71857c8:  3e 83 3e 94   bl	0x1b81264c0
0x1b71857cc:  f5 03 00 aa   mov	x21, x0
0x1b71857d0:  b8 e3 3d 94   bl	0x1b80fe6b0
0x1b71857d4:  e8 a7 40 f9   ldr	x8, [sp, #0x148]
0x1b71857d8:  00 41 00 bd   str	s0, [x8, #0x40]
0x1b71857dc:  b5 82 3e 94   bl	0x1b81262b0
0x1b71857e0:  c0 06 46 f9   ldr	x0, [x22, #0xc08]
0x1b71857e4:  9b 82 3e 94   bl	0x1b8126250
0x1b71857e8:  e8 c2 bf f8   ldapr	x8, [x23]
0x1b71857ec:  1f 05 00 b1   cmn	x8, #0x1
0x1b71857f0:  a0 01 00 54   b.eq	0x1b7185824
0x1b71857f4:  e8 03 01 91   add	x8, sp, #0x40
0x1b71857f8:  e8 6b 00 f9   str	x8, [sp, #0xd0]
0x1b71857fc:  e8 43 03 91   add	x8, sp, #0xd0
0x1b7185800:  e8 53 00 f9   str	x8, [sp, #0xa0]
0x1b7185804:  a0 77 1b f0   adrp	x0, 0x1ee07c000
0x1b7185808:  00 c0 39 91   add	x0, x0, #0xe70
0x1b718580c:  90 07 00 90   adrp	x16, 0x1b7275000
0x1b7185810:  10 d2 16 91   add	x16, x16, #0x5b4
0x1b7185814:  f0 23 c1 da   paciza	x16
0x1b7185818:  e2 03 10 aa   mov	x2, x16
0x1b718581c:  e1 83 02 91   add	x1, sp, #0xa0
0x1b7185820:  68 bf 3e 94   bl	0x1b81355c0
0x1b7185824:  08 b7 45 f9   ldr	x8, [x24, #0xb68]
0x1b7185828:  26 83 3e 94   bl	0x1b81264c0
0x1b718582c:  f5 03 00 aa   mov	x21, x0
0x1b7185830:  a4 e3 3d 94   bl	0x1b80fe6c0
0x1b7185834:  e8 a7 40 f9   ldr	x8, [sp, #0x148]
0x1b7185838:  00 45 00 bd   str	s0, [x8, #0x44]
0x1b718583c:  9d 82 3e 94   bl	0x1b81262b0
0x1b7185840:  c0 06 46 f9   ldr	x0, [x22, #0xc08]
0x1b7185844:  83 82 3e 94   bl	0x1b8126250
0x1b7185848:  e8 c2 bf f8   ldapr	x8, [x23]
0x1b718584c:  1f 05 00 b1   cmn	x8, #0x1
0x1b7185850:  a0 01 00 54   b.eq	0x1b7185884
0x1b7185854:  e8 03 01 91   add	x8, sp, #0x40
0x1b7185858:  e8 6b 00 f9   str	x8, [sp, #0xd0]
0x1b718585c:  e8 43 03 91   add	x8, sp, #0xd0
0x1b7185860:  e8 53 00 f9   str	x8, [sp, #0xa0]
0x1b7185864:  a0 77 1b f0   adrp	x0, 0x1ee07c000
0x1b7185868:  00 c0 39 91   add	x0, x0, #0xe70
0x1b718586c:  90 07 00 90   adrp	x16, 0x1b7275000
0x1b7185870:  10 d2 16 91   add	x16, x16, #0x5b4
0x1b7185874:  f0 23 c1 da   paciza	x16
0x1b7185878:  e2 03 10 aa   mov	x2, x16
0x1b718587c:  e1 83 02 91   add	x1, sp, #0xa0
0x1b7185880:  50 bf 3e 94   bl	0x1b81355c0
0x1b7185884:  08 b7 45 f9   ldr	x8, [x24, #0xb68]
0x1b7185888:  0e 83 3e 94   bl	0x1b81264c0
0x1b718588c:  f5 03 00 aa   mov	x21, x0
0x1b7185890:  84 e3 3d 94   bl	0x1b80fe6a0
0x1b7185894:  f8 a7 40 f9   ldr	x24, [sp, #0x148]
0x1b7185898:  00 4b 00 bd   str	s0, [x24, #0x48]
0x1b718589c:  85 82 3e 94   bl	0x1b81262b0
0x1b71858a0:  f7 5b 53 a9   ldp	x23, x22, [sp, #0x130]
0x1b71858a4:  df 02 17 eb   cmp	x22, x23
0x1b71858a8:  e0 0b c0 3d   ldr	q0, [sp, #0x20]
0x1b71858ac:  e0 04 00 54   b.eq	0x1b7185948
0x1b71858b0:  e0 57 52 a9   ldp	x0, x21, [sp, #0x120]
0x1b71858b4:  fa 03 45 39   ldrb	w26, [sp, #0x140]
0x1b71858b8:  f9 07 45 39   ldrb	w25, [sp, #0x141]
0x1b71858bc:  40 02 00 b4   cbz	x0, 0x1b7185904
0x1b71858c0:  a8 46 40 39   ldrb	w8, [x21, #0x11]
0x1b71858c4:  1f 09 00 71   cmp	w8, #0x2
0x1b71858c8:  e0 01 00 54   b.eq	0x1b7185904
0x1b71858cc:  10 00 40 f9   ldr	x16, [x0]
0x1b71858d0:  f1 03 00 aa   mov	x17, x0
0x1b71858d4:  11 af f1 f2   movk	x17, #0x8d78, lsl #0x30
0x1b71858d8:  30 1a c1 da   autda	x16, x17
0x1b71858dc:  08 0e 44 f8   ldr	x8, [x16, #0x40]!
0x1b71858e0:  e1 03 18 aa   mov	x1, x24
0x1b71858e4:  e2 03 15 aa   mov	x2, x21
0x1b71858e8:  e3 03 17 aa   mov	x3, x23
0x1b71858ec:  e4 03 16 aa   mov	x4, x22
0x1b71858f0:  e5 03 1a aa   mov	x5, x26
0x1b71858f4:  e6 03 19 aa   mov	x6, x25
0x1b71858f8:  f0 f1 f9 f2   movk	x16, #0xcf8f, lsl #0x30
0x1b71858fc:  10 09 3f d7   blraa	x8, x16
0x1b7185900:  e0 0b c0 3d   ldr	q0, [sp, #0x20]
0x1b7185904:  3a 02 00 34   cbz	w26, 0x1b7185948
0x1b7185908:  19 02 00 35   cbnz	w25, 0x1b7185948
0x1b718590c:  a8 a6 43 a9   ldp	x8, x9, [x21, #0x38]
0x1b7185910:  3f 01 08 eb   cmp	x9, x8
0x1b7185914:  61 00 00 54   b.ne	0x1b7185920
0x1b7185918:  aa a2 44 a9   ldp	x10, x8, [x21, #0x48]
0x1b718591c:  08 01 0a cb   sub	x8, x8, x10
0x1b7185920:  ff 02 08 eb   cmp	x23, x8
0x1b7185924:  e8 32 88 9a   csel	x8, x23, x8, cc
0x1b7185928:  3f 01 16 eb   cmp	x9, x22
0x1b718592c:  29 81 96 9a   csel	x9, x9, x22, hi
0x1b7185930:  3f 01 08 eb   cmp	x9, x8
0x1b7185934:  81 00 00 54   b.ne	0x1b7185944
0x1b7185938:  aa a6 44 a9   ldp	x10, x9, [x21, #0x48]
0x1b718593c:  09 01 09 8b   add	x9, x8, x9
0x1b7185940:  29 01 0a cb   sub	x9, x9, x10
0x1b7185944:  a8 a6 03 a9   stp	x8, x9, [x21, #0x38]
0x1b7185948:  68 a6 41 a9   ldp	x8, x9, [x19, #0x18]
0x1b718594c:  01 01 40 f9   ldr	x1, [x8]
0x1b7185950:  28 01 40 f9   ldr	x8, [x9]
0x1b7185954:  ff 37 00 f9   str	xzr, [sp, #0x68]
0x1b7185958:  ff 7f 04 a9   stp	xzr, xzr, [sp, #0x40]
0x1b718595c:  29 04 40 f9   ldr	x9, [x1, #0x8]
0x1b7185960:  35 7d 08 9b   mul	x21, x9, x8
0x1b7185964:  20 1c 18 4e   mov	v0.d[1], x1
0x1b7185968:  f5 00 00 b4   cbz	x21, 0x1b7185984
0x1b718596c:  94 00 00 b4   cbz	x20, 0x1b718597c
0x1b7185970:  28 44 40 39   ldrb	w8, [x1, #0x11]
0x1b7185974:  1f 09 00 71   cmp	w8, #0x2
0x1b7185978:  01 28 00 54   b.ne	0x1b7185e78
0x1b718597c:  20 24 40 f9   ldr	x0, [x1, #0x48]
0x1b7185980:  02 00 00 14   b	0x1b7185988
0x1b7185984:  00 00 80 d2   mov	x0, #0
0x1b7185988:  e0 13 80 3d   str	q0, [sp, #0x40]
0x1b718598c:  ff 57 05 a9   stp	xzr, x21, [sp, #0x50]
0x1b7185990:  e0 37 00 f9   str	x0, [sp, #0x68]
0x1b7185994:  28 20 80 52   mov	w8, #0x101
0x1b7185998:  e8 c3 00 79   strh	w8, [sp, #0x60]
0x1b718599c:  ff 1f 00 f9   str	xzr, [sp, #0x38]
0x1b71859a0:  68 16 40 f9   ldr	x8, [x19, #0x28]
0x1b71859a4:  14 01 40 f9   ldr	x20, [x8]
0x1b71859a8:  60 0e c0 3d   ldr	q0, [x19, #0x30]
0x1b71859ac:  e0 1f 80 3d   str	q0, [sp, #0x70]
0x1b71859b0:  e8 03 01 91   add	x8, sp, #0x40
0x1b71859b4:  e9 e3 00 91   add	x9, sp, #0x38
0x1b71859b8:  e8 27 08 a9   stp	x8, x9, [sp, #0x80]
0x1b71859bc:  fc 4b 00 f9   str	x28, [sp, #0x90]
0x1b71859c0:  c0 28 1c b0   adrp	x0, 0x1ef69e000
0x1b71859c4:  00 e0 31 91   add	x0, x0, #0xc78
0x1b71859c8:  08 00 40 f9   ldr	x8, [x0]
0x1b71859cc:  1f 09 3f d6   blraaz	x8
0x1b71859d0:  08 00 40 39   ldrb	w8, [x0]
0x1b71859d4:  1f 15 00 f1   cmp	x8, #0x5
0x1b71859d8:  e2 24 00 54   b.hs	0x1b7185e74
0x1b71859dc:  fa 03 00 aa   mov	x26, x0
0x1b71859e0:  c0 28 1c b0   adrp	x0, 0x1ef69e000
0x1b71859e4:  00 80 31 91   add	x0, x0, #0xc60
0x1b71859e8:  09 00 40 f9   ldr	x9, [x0]
0x1b71859ec:  3f 09 3f d6   blraaz	x9
0x1b71859f0:  f3 03 00 aa   mov	x19, x0
0x1b71859f4:  09 e1 79 d3   lsl	x9, x8, #0x7
0x1b71859f8:  28 11 08 cb   sub	x8, x9, x8, lsl #0x4
0x1b71859fc:  09 00 08 8b   add	x9, x0, x8
0x1b7185a00:  28 a1 41 39   ldrb	w8, [x9, #0x68]
0x1b7185a04:  1f 05 00 71   cmp	w8, #0x1
0x1b7185a08:  01 12 00 54   b.ne	0x1b7185c48
0x1b7185a0c:  96 02 40 f9   ldr	x22, [x20]
0x1b7185a10:  e0 03 16 aa   mov	x0, x22
0x1b7185a14:  62 02 d3 97   bl	0x1b664639c
0x1b7185a18:  f5 03 00 aa   mov	x21, x0
0x1b7185a1c:  e0 03 16 aa   mov	x0, x22
0x1b7185a20:  92 b8 ce 97   bl	0x1b6533c68
0x1b7185a24:  f7 03 00 aa   mov	x23, x0

