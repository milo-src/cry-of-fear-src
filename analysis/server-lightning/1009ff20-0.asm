
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1009ff20 <.text+0x9ef20>:
1009ff20:	55                   	push   ebp
1009ff21:	8b ec                	mov    ebp,esp
1009ff23:	83 ec 3c             	sub    esp,0x3c
1009ff26:	0f 57 c0             	xorps  xmm0,xmm0
1009ff29:	56                   	push   esi
1009ff2a:	8b f1                	mov    esi,ecx
1009ff2c:	57                   	push   edi
1009ff2d:	f3 0f 10 8e e8 00 00 	movss  xmm1,DWORD PTR [esi+0xe8]
1009ff34:	00 
1009ff35:	0f 2e c8             	ucomiss xmm1,xmm0
1009ff38:	9f                   	lahf
1009ff39:	f6 c4 44             	test   ah,0x44
1009ff3c:	7b 5d                	jnp    0x1009ff9b
1009ff3e:	f3 0f 10 86 fc 00 00 	movss  xmm0,DWORD PTR [esi+0xfc]
1009ff45:	00 
1009ff46:	0f 2e 05 d0 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a13d0
1009ff4d:	9f                   	lahf
1009ff4e:	f6 c4 44             	test   ah,0x44
1009ff51:	7b 48                	jnp    0x1009ff9b
1009ff53:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009ff56:	8b 3e                	mov    edi,DWORD PTR [esi]
1009ff58:	f6 80 a4 01 00 00 04 	test   BYTE PTR [eax+0x1a4],0x4
1009ff5f:	74 2d                	je     0x1009ff8e
1009ff61:	83 ec 08             	sub    esp,0x8
1009ff64:	f3 0f 11 44 24 04    	movss  DWORD PTR [esp+0x4],xmm0
1009ff6a:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
1009ff71:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
1009ff77:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
1009ff7a:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
1009ff7f:	83 c4 04             	add    esp,0x4
1009ff82:	f3 0f 58 86 e8 00 00 	addss  xmm0,DWORD PTR [esi+0xe8]
1009ff89:	00 
1009ff8a:	8b ce                	mov    ecx,esi
1009ff8c:	eb 05                	jmp    0x1009ff93
1009ff8e:	f3 0f 58 c1          	addss  xmm0,xmm1
1009ff92:	51                   	push   ecx
1009ff93:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1009ff98:	ff 57 08             	call   DWORD PTR [edi+0x8]
1009ff9b:	83 be e4 00 00 00 00 	cmp    DWORD PTR [esi+0xe4],0x0
1009ffa2:	c7 86 dc 00 00 00 01 	mov    DWORD PTR [esi+0xdc],0x1
1009ffa9:	00 00 00 
1009ffac:	75 6c                	jne    0x100a001a
1009ffae:	8b 8e e0 00 00 00    	mov    ecx,DWORD PTR [esi+0xe0]
1009ffb4:	85 c9                	test   ecx,ecx
1009ffb6:	75 0d                	jne    0x1009ffc5
1009ffb8:	8b ce                	mov    ecx,esi
1009ffba:	e8 91 9a ff ff       	call   0x10099a50
1009ffbf:	5f                   	pop    edi
1009ffc0:	5e                   	pop    esi
1009ffc1:	8b e5                	mov    esp,ebp
1009ffc3:	5d                   	pop    ebp
1009ffc4:	c3                   	ret
1009ffc5:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1009ffca:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1009ffd0:	03 c1                	add    eax,ecx
1009ffd2:	8b ce                	mov    ecx,esi
1009ffd4:	50                   	push   eax
1009ffd5:	e8 b6 a0 ff ff       	call   0x1009a090
1009ffda:	85 c0                	test   eax,eax
1009ffdc:	74 14                	je     0x1009fff2
1009ffde:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1009ffe1:	8b ce                	mov    ecx,esi
1009ffe3:	83 c0 08             	add    eax,0x8
1009ffe6:	50                   	push   eax
1009ffe7:	e8 a4 9e ff ff       	call   0x10099e90
1009ffec:	5f                   	pop    edi
1009ffed:	5e                   	pop    esi
1009ffee:	8b e5                	mov    esp,ebp
1009fff0:	5d                   	pop    ebp
1009fff1:	c3                   	ret
1009fff2:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1009fff7:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1009fffd:	03 86 e0 00 00 00    	add    eax,DWORD PTR [esi+0xe0]
100a0003:	50                   	push   eax
100a0004:	68 08 0f 1c 10       	push   0x101c0f08
100a0009:	6a 01                	push   0x1
100a000b:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
100a0011:	83 c4 0c             	add    esp,0xc
100a0014:	5f                   	pop    edi
100a0015:	5e                   	pop    esi
100a0016:	8b e5                	mov    esp,ebp
100a0018:	5d                   	pop    ebp
100a0019:	c3                   	ret
100a001a:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100a001f:	8b ce                	mov    ecx,esi
100a0021:	53                   	push   ebx
100a0022:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100a0028:	03 86 e0 00 00 00    	add    eax,DWORD PTR [esi+0xe0]
100a002e:	50                   	push   eax
100a002f:	e8 5c a0 ff ff       	call   0x1009a090
100a0034:	8b 0d 88 31 22 10    	mov    ecx,DWORD PTR ds:0x10223188
100a003a:	8b d8                	mov    ebx,eax
100a003c:	8b 89 98 00 00 00    	mov    ecx,DWORD PTR [ecx+0x98]
100a0042:	03 8e e4 00 00 00    	add    ecx,DWORD PTR [esi+0xe4]
100a0048:	51                   	push   ecx
100a0049:	8b ce                	mov    ecx,esi
100a004b:	e8 40 a0 ff ff       	call   0x1009a090
100a0050:	8b f8                	mov    edi,eax
100a0052:	85 db                	test   ebx,ebx
100a0054:	0f 84 fc 02 00 00    	je     0x100a0356
100a005a:	85 ff                	test   edi,edi
100a005c:	0f 84 f4 02 00 00    	je     0x100a0356
100a0062:	53                   	push   ebx
100a0063:	e8 28 51 ff ff       	call   0x10095190
100a0068:	83 c4 04             	add    esp,0x4
100a006b:	85 c0                	test   eax,eax
100a006d:	75 0d                	jne    0x100a007c
100a006f:	57                   	push   edi
100a0070:	e8 1b 51 ff ff       	call   0x10095190
100a0075:	83 c4 04             	add    esp,0x4
100a0078:	85 c0                	test   eax,eax
100a007a:	74 10                	je     0x100a008c
100a007c:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a007f:	f6 80 a4 01 00 00 08 	test   BYTE PTR [eax+0x1a4],0x8
100a0086:	0f 85 ca 02 00 00    	jne    0x100a0356
100a008c:	6a 00                	push   0x0
100a008e:	6a 00                	push   0x0
100a0090:	6a 17                	push   0x17
100a0092:	6a 00                	push   0x0
100a0094:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100a009a:	53                   	push   ebx
100a009b:	e8 f0 50 ff ff       	call   0x10095190
100a00a0:	83 c4 14             	add    esp,0x14
100a00a3:	85 c0                	test   eax,eax
100a00a5:	75 5c                	jne    0x100a0103
100a00a7:	57                   	push   edi
100a00a8:	e8 e3 50 ff ff       	call   0x10095190
100a00ad:	83 c4 04             	add    esp,0x4
100a00b0:	85 c0                	test   eax,eax
100a00b2:	75 4f                	jne    0x100a0103
100a00b4:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a00b7:	f6 80 a4 01 00 00 08 	test   BYTE PTR [eax+0x1a4],0x8
100a00be:	74 04                	je     0x100a00c4
100a00c0:	6a 18                	push   0x18
100a00c2:	eb 02                	jmp    0x100a00c6
100a00c4:	6a 08                	push   0x8
100a00c6:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100a00cc:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100a00cf:	83 c4 04             	add    esp,0x4
100a00d2:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100a00d8:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
100a00de:	50                   	push   eax
100a00df:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
100a00e5:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100a00e8:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100a00ee:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
100a00f4:	50                   	push   eax
100a00f5:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
100a00fb:	83 c4 10             	add    esp,0x10
100a00fe:	e9 c0 00 00 00       	jmp    0x100a01c3
100a0103:	57                   	push   edi
100a0104:	e8 87 50 ff ff       	call   0x10095190
100a0109:	83 c4 04             	add    esp,0x4
100a010c:	85 c0                	test   eax,eax
100a010e:	75 06                	jne    0x100a0116
100a0110:	8b c3                	mov    eax,ebx
100a0112:	8b df                	mov    ebx,edi
100a0114:	8b f8                	mov    edi,eax
100a0116:	53                   	push   ebx
100a0117:	e8 74 50 ff ff       	call   0x10095190
100a011c:	83 c4 04             	add    esp,0x4
100a011f:	85 c0                	test   eax,eax
100a0121:	75 23                	jne    0x100a0146
100a0123:	6a 01                	push   0x1
100a0125:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100a012b:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100a012e:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100a0134:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
100a013a:	50                   	push   eax
100a013b:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
100a0141:	83 c4 08             	add    esp,0x8
100a0144:	eb 41                	jmp    0x100a0187
100a0146:	6a 00                	push   0x0
100a0148:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100a014e:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100a0151:	f3 0f 10 40 08       	movss  xmm0,DWORD PTR [eax+0x8]
100a0156:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100a015b:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
100a0161:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100a0164:	f3 0f 10 40 0c       	movss  xmm0,DWORD PTR [eax+0xc]
100a0169:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100a016e:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
100a0174:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100a0177:	f3 0f 10 40 10       	movss  xmm0,DWORD PTR [eax+0x10]
100a017c:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100a0181:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
100a0187:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100a018a:	f3 0f 10 40 08       	movss  xmm0,DWORD PTR [eax+0x8]
100a018f:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100a0194:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
100a019a:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100a019d:	f3 0f 10 40 0c       	movss  xmm0,DWORD PTR [eax+0xc]
100a01a2:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100a01a7:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
100a01ad:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100a01b0:	f3 0f 10 40 10       	movss  xmm0,DWORD PTR [eax+0x10]
100a01b5:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100a01ba:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
100a01c0:	83 c4 04             	add    esp,0x4
100a01c3:	ff b6 00 01 00 00    	push   DWORD PTR [esi+0x100]
100a01c9:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
100a01cf:	ff b6 08 01 00 00    	push   DWORD PTR [esi+0x108]
100a01d5:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100a01db:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a01de:	f3 0f 2c 80 3c 01 00 	cvttss2si eax,DWORD PTR [eax+0x13c]
100a01e5:	00 
100a01e6:	50                   	push   eax
100a01e7:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100a01ed:	f3 0f 10 86 e8 00 00 	movss  xmm0,DWORD PTR [esi+0xe8]
100a01f4:	00 
100a01f5:	0f 5a c0             	cvtps2pd xmm0,xmm0
100a01f8:	f2 0f 59 05 f8 46 1a 	mulsd  xmm0,QWORD PTR ds:0x101a46f8
100a01ff:	10 
100a0200:	f2 0f 2c c0          	cvttsd2si eax,xmm0
100a0204:	50                   	push   eax
100a0205:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100a020b:	ff b6 ec 00 00 00    	push   DWORD PTR [esi+0xec]
100a0211:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100a0217:	ff b6 f0 00 00 00    	push   DWORD PTR [esi+0xf0]
100a021d:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100a0223:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a0226:	f3 0f 2c 80 54 01 00 	cvttss2si eax,DWORD PTR [eax+0x154]
100a022d:	00 
100a022e:	50                   	push   eax
100a022f:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100a0235:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a0238:	f3 0f 2c 80 58 01 00 	cvttss2si eax,DWORD PTR [eax+0x158]
100a023f:	00 
100a0240:	50                   	push   eax
100a0241:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100a0247:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a024a:	f3 0f 2c 80 5c 01 00 	cvttss2si eax,DWORD PTR [eax+0x15c]
100a0251:	00 
100a0252:	50                   	push   eax
100a0253:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100a0259:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a025c:	f3 0f 2c 80 50 01 00 	cvttss2si eax,DWORD PTR [eax+0x150]
100a0263:	00 
100a0264:	50                   	push   eax
100a0265:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100a026b:	ff b6 f8 00 00 00    	push   DWORD PTR [esi+0xf8]
100a0271:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100a0277:	83 c4 2c             	add    esp,0x2c
100a027a:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100a0280:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100a0283:	8b ce                	mov    ecx,esi
100a0285:	83 c0 08             	add    eax,0x8
100a0288:	50                   	push   eax
100a0289:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100a028c:	83 c0 08             	add    eax,0x8
100a028f:	50                   	push   eax
100a0290:	e8 9b 40 ff ff       	call   0x10094330
100a0295:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100a0298:	0f 57 c9             	xorps  xmm1,xmm1
100a029b:	f3 0f 10 81 e4 01 00 	movss  xmm0,DWORD PTR [ecx+0x1e4]
100a02a2:	00 
100a02a3:	0f 2e c1             	ucomiss xmm0,xmm1
100a02a6:	9f                   	lahf
100a02a7:	f6 c4 44             	test   ah,0x44
100a02aa:	7a 0d                	jp     0x100a02b9
100a02ac:	83 b9 cc 01 00 00 00 	cmp    DWORD PTR [ecx+0x1cc],0x0
100a02b3:	0f 84 9d 00 00 00    	je     0x100a0356
100a02b9:	8d 45 c4             	lea    eax,[ebp-0x3c]
100a02bc:	50                   	push   eax
100a02bd:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100a02c0:	6a 00                	push   0x0
100a02c2:	83 c0 08             	add    eax,0x8
100a02c5:	6a 00                	push   0x0
100a02c7:	50                   	push   eax
100a02c8:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100a02cb:	83 c0 08             	add    eax,0x8
100a02ce:	50                   	push   eax
100a02cf:	e8 2c a5 07 00       	call   0x1011a800
100a02d4:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100a02d7:	83 c4 14             	add    esp,0x14
100a02da:	0f 57 c9             	xorps  xmm1,xmm1
100a02dd:	f3 0f 10 81 e4 01 00 	movss  xmm0,DWORD PTR [ecx+0x1e4]
100a02e4:	00 
100a02e5:	0f 2e c1             	ucomiss xmm0,xmm1
100a02e8:	9f                   	lahf
100a02e9:	f6 c4 44             	test   ah,0x44
100a02ec:	7b 27                	jnp    0x100a0315
100a02ee:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100a02f3:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100a02f7:	8d 45 c4             	lea    eax,[ebp-0x3c]
100a02fa:	f3 0f 5c 05 90 13 1a 	subss  xmm0,DWORD PTR ds:0x101a1390
100a0301:	10 
100a0302:	50                   	push   eax
100a0303:	f3 0f 11 81 e8 01 00 	movss  DWORD PTR [ecx+0x1e8],xmm0
100a030a:	00 
100a030b:	8b ce                	mov    ecx,esi
100a030d:	e8 ce 23 ff ff       	call   0x100926e0
100a0312:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100a0315:	83 b9 cc 01 00 00 00 	cmp    DWORD PTR [ecx+0x1cc],0x0
100a031c:	74 38                	je     0x100a0356
100a031e:	8d 45 c4             	lea    eax,[ebp-0x3c]
100a0321:	8b ce                	mov    ecx,esi
100a0323:	50                   	push   eax
100a0324:	e8 47 4a ff ff       	call   0x10094d70
100a0329:	85 c0                	test   eax,eax
100a032b:	74 29                	je     0x100a0356
100a032d:	51                   	push   ecx
100a032e:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100a0331:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100a0338:	6a 03                	push   0x3
100a033a:	56                   	push   esi
100a033b:	50                   	push   eax
100a033c:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100a0341:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100a0347:	03 81 cc 01 00 00    	add    eax,DWORD PTR [ecx+0x1cc]
100a034d:	50                   	push   eax
100a034e:	e8 9d 1c 06 00       	call   0x10101ff0
100a0353:	83 c4 14             	add    esp,0x14
100a0356:	5b                   	pop    ebx
100a0357:	5f                   	pop    edi
100a0358:	5e                   	pop    esi
100a0359:	8b e5                	mov    esp,ebp
100a035b:	5d                   	pop    ebp
100a035c:	c3                   	ret
