
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1007a110 <.text+0x79110>:
1007a110:	56                   	push   esi
1007a111:	8b f1                	mov    esi,ecx
1007a113:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1007a119:	81 c1 0c 1f 00 00    	add    ecx,0x1f0c
1007a11f:	e8 5c d6 f9 ff       	call   0x10017780
1007a124:	85 c0                	test   eax,eax
1007a126:	0f 84 85 00 00 00    	je     0x1007a1b1
1007a12c:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1007a132:	81 c1 0c 1f 00 00    	add    ecx,0x1f0c
1007a138:	e8 63 d6 f9 ff       	call   0x100177a0
1007a13d:	8b c8                	mov    ecx,eax
1007a13f:	8b 10                	mov    edx,DWORD PTR [eax]
1007a141:	ff 92 bc 00 00 00    	call   DWORD PTR [edx+0xbc]
1007a147:	85 c0                	test   eax,eax
1007a149:	74 66                	je     0x1007a1b1
1007a14b:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1007a151:	81 c1 0c 1f 00 00    	add    ecx,0x1f0c
1007a157:	e8 44 d6 f9 ff       	call   0x100177a0
1007a15c:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1007a15f:	f3 0f 10 40 54       	movss  xmm0,DWORD PTR [eax+0x54]
1007a164:	f3 0f 58 05 c4 13 1a 	addss  xmm0,DWORD PTR ds:0x101a13c4
1007a16b:	10 
1007a16c:	f3 0f 2c c0          	cvttss2si eax,xmm0
1007a170:	3d 68 01 00 00       	cmp    eax,0x168
1007a175:	8d 88 98 fe ff ff    	lea    ecx,[eax-0x168]
1007a17b:	0f 4e c8             	cmovle ecx,eax
1007a17e:	33 c0                	xor    eax,eax
1007a180:	81 f9 68 01 00 00    	cmp    ecx,0x168
1007a186:	0f 45 c1             	cmovne eax,ecx
1007a189:	66 0f 6e c0          	movd   xmm0,eax
1007a18d:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1007a193:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1007a196:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1007a199:	f3 0f 11 40 54       	movss  DWORD PTR [eax+0x54],xmm0
1007a19e:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1007a1a4:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1007a1a7:	c7 80 a0 00 00 00 01 	mov    DWORD PTR [eax+0xa0],0x1
1007a1ae:	00 00 00 
1007a1b1:	80 be 04 02 00 00 00 	cmp    BYTE PTR [esi+0x204],0x0
1007a1b8:	6a 02                	push   0x2
1007a1ba:	6a 00                	push   0x0
1007a1bc:	74 79                	je     0x1007a237
1007a1be:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1007a1c4:	83 c4 08             	add    esp,0x8
1007a1c7:	83 e8 00             	sub    eax,0x0
1007a1ca:	74 19                	je     0x1007a1e5
1007a1cc:	83 e8 01             	sub    eax,0x1
1007a1cf:	74 0c                	je     0x1007a1dd
1007a1d1:	83 e8 01             	sub    eax,0x1
1007a1d4:	75 1f                	jne    0x1007a1f5
1007a1d6:	50                   	push   eax
1007a1d7:	6a 01                	push   0x1
1007a1d9:	6a 13                	push   0x13
1007a1db:	eb 0e                	jmp    0x1007a1eb
1007a1dd:	6a 00                	push   0x0
1007a1df:	6a 01                	push   0x1
1007a1e1:	6a 12                	push   0x12
1007a1e3:	eb 06                	jmp    0x1007a1eb
1007a1e5:	6a 00                	push   0x0
1007a1e7:	6a 01                	push   0x1
1007a1e9:	6a 08                	push   0x8
1007a1eb:	8b 06                	mov    eax,DWORD PTR [esi]
1007a1ed:	8b ce                	mov    ecx,esi
1007a1ef:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1007a1f5:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1007a1fb:	51                   	push   ecx
1007a1fc:	c7 04 24 0a d7 23 3e 	mov    DWORD PTR [esp],0x3e23d70a
1007a203:	8b 01                	mov    eax,DWORD PTR [ecx]
1007a205:	ff 50 08             	call   DWORD PTR [eax+0x8]
1007a208:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1007a20e:	c7 40 78 40 84 0e 10 	mov    DWORD PTR [eax+0x78],0x100e8440
1007a215:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007a21a:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1007a21e:	0f 5a c0             	cvtps2pd xmm0,xmm0
1007a221:	f2 0f 58 05 70 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e70
1007a228:	10 
1007a229:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1007a22d:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
1007a234:	00 
1007a235:	5e                   	pop    esi
1007a236:	c3                   	ret
1007a237:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1007a23d:	83 c4 08             	add    esp,0x8
1007a240:	83 e8 00             	sub    eax,0x0
1007a243:	74 12                	je     0x1007a257
1007a245:	83 e8 01             	sub    eax,0x1
1007a248:	74 05                	je     0x1007a24f
1007a24a:	83 e8 01             	sub    eax,0x1
1007a24d:	75 18                	jne    0x1007a267
1007a24f:	6a 00                	push   0x0
1007a251:	6a 01                	push   0x1
1007a253:	6a 10                	push   0x10
1007a255:	eb 06                	jmp    0x1007a25d
1007a257:	6a 00                	push   0x0
1007a259:	6a 01                	push   0x1
1007a25b:	6a 03                	push   0x3
1007a25d:	8b 06                	mov    eax,DWORD PTR [esi]
1007a25f:	8b ce                	mov    ecx,esi
1007a261:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1007a267:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1007a26d:	51                   	push   ecx
1007a26e:	c7 04 24 0a d7 23 3e 	mov    DWORD PTR [esp],0x3e23d70a
1007a275:	8b 01                	mov    eax,DWORD PTR [ecx]
1007a277:	ff 50 08             	call   DWORD PTR [eax+0x8]
1007a27a:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1007a280:	c7 40 78 40 84 0e 10 	mov    DWORD PTR [eax+0x78],0x100e8440
1007a287:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007a28c:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1007a290:	0f 5a c0             	cvtps2pd xmm0,xmm0
1007a293:	f2 0f 58 05 48 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e48
1007a29a:	10 
1007a29b:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1007a29f:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
1007a2a6:	00 
1007a2a7:	5e                   	pop    esi
1007a2a8:	c3                   	ret
