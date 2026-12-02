
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1010af30 <.text+0x109f30>:
1010af30:	55                   	push   ebp
1010af31:	8b ec                	mov    ebp,esp
1010af33:	83 e4 f0             	and    esp,0xfffffff0
1010af36:	83 ec 28             	sub    esp,0x28
1010af39:	56                   	push   esi
1010af3a:	57                   	push   edi
1010af3b:	8b f9                	mov    edi,ecx
1010af3d:	8d 8f ec 00 00 00    	lea    ecx,[edi+0xec]
1010af43:	e8 38 c8 f0 ff       	call   0x10017780
1010af48:	85 c0                	test   eax,eax
1010af4a:	0f 84 3d 05 00 00    	je     0x1010b48d
1010af50:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
1010af56:	85 c9                	test   ecx,ecx
1010af58:	74 56                	je     0x1010afb0
1010af5a:	8b 01                	mov    eax,DWORD PTR [ecx]
1010af5c:	8b 40 20             	mov    eax,DWORD PTR [eax+0x20]
1010af5f:	ff d0                	call   eax
1010af61:	85 c0                	test   eax,eax
1010af63:	75 4b                	jne    0x1010afb0
1010af65:	6a 0d                	push   0xd
1010af67:	ff 15 9c 11 1a 10    	call   DWORD PTR ds:0x101a119c
1010af6d:	66 0f ba e0 0f       	bt     ax,0xf
1010af72:	73 3c                	jae    0x1010afb0
1010af74:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1010af77:	f7 80 a4 01 00 00 00 	test   DWORD PTR [eax+0x1a4],0x400
1010af7e:	04 00 00 
1010af81:	75 2d                	jne    0x1010afb0
1010af83:	8d 8f ec 00 00 00    	lea    ecx,[edi+0xec]
1010af89:	e8 12 c8 f0 ff       	call   0x100177a0
1010af8e:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1010af91:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1010af97:	6a 00                	push   0x0
1010af99:	ff 35 5c 66 22 10    	push   DWORD PTR ds:0x1022665c
1010af9f:	6a 01                	push   0x1
1010afa1:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1010afa7:	83 c4 10             	add    esp,0x10
1010afaa:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
1010afb0:	8d 8f f4 00 00 00    	lea    ecx,[edi+0xf4]
1010afb6:	e8 c5 c7 f0 ff       	call   0x10017780
1010afbb:	85 c0                	test   eax,eax
1010afbd:	0f 84 a4 02 00 00    	je     0x1010b267
1010afc3:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010afc8:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1010afcc:	0f 2f 87 08 01 00 00 	comiss xmm0,DWORD PTR [edi+0x108]
1010afd3:	76 19                	jbe    0x1010afee
1010afd5:	f3 0f 10 87 04 01 00 	movss  xmm0,DWORD PTR [edi+0x104]
1010afdc:	00 
1010afdd:	0f 2e 05 34 97 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a9734
1010afe4:	9f                   	lahf
1010afe5:	f6 c4 44             	test   ah,0x44
1010afe8:	0f 8a 79 02 00 00    	jp     0x1010b267
1010afee:	8b 77 04             	mov    esi,DWORD PTR [edi+0x4]
1010aff1:	8d 8f f4 00 00 00    	lea    ecx,[edi+0xf4]
1010aff7:	f6 86 a4 01 00 00 40 	test   BYTE PTR [esi+0x1a4],0x40
1010affe:	74 72                	je     0x1010b072
1010b000:	e8 9b c7 f0 ff       	call   0x100177a0
1010b005:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1010b008:	f3 0f 10 50 0c       	movss  xmm2,DWORD PTR [eax+0xc]
1010b00d:	f3 0f 10 48 10       	movss  xmm1,DWORD PTR [eax+0x10]
1010b012:	f3 0f 10 40 08       	movss  xmm0,DWORD PTR [eax+0x8]
1010b017:	8d 44 24 10          	lea    eax,[esp+0x10]
1010b01b:	f3 0f 5c 56 0c       	subss  xmm2,DWORD PTR [esi+0xc]
1010b020:	f3 0f 5c 4e 10       	subss  xmm1,DWORD PTR [esi+0x10]
1010b025:	f3 0f 5c 46 08       	subss  xmm0,DWORD PTR [esi+0x8]
1010b02a:	50                   	push   eax
1010b02b:	8d 44 24 28          	lea    eax,[esp+0x28]
1010b02f:	50                   	push   eax
1010b030:	f3 0f 11 54 24 1c    	movss  DWORD PTR [esp+0x1c],xmm2
1010b036:	f3 0f 11 44 24 18    	movss  DWORD PTR [esp+0x18],xmm0
1010b03c:	f3 0f 11 4c 24 20    	movss  DWORD PTR [esp+0x20],xmm1
1010b042:	e8 89 f8 00 00       	call   0x1011a8d0
1010b047:	f3 0f 10 44 24 2c    	movss  xmm0,DWORD PTR [esp+0x2c]
1010b04d:	83 c4 08             	add    esp,0x8
1010b050:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1010b053:	0f 57 05 e0 13 1a 10 	xorps  xmm0,XMMWORD PTR ds:0x101a13e0
1010b05a:	f3 0f 11 40 50       	movss  DWORD PTR [eax+0x50],xmm0
1010b05f:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1010b062:	f3 0f 10 44 24 28    	movss  xmm0,DWORD PTR [esp+0x28]
1010b068:	f3 0f 11 40 54       	movss  DWORD PTR [eax+0x54],xmm0
1010b06d:	e9 12 01 00 00       	jmp    0x1010b184
1010b072:	e8 29 c7 f0 ff       	call   0x100177a0
1010b077:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1010b07a:	f3 0f 10 50 0c       	movss  xmm2,DWORD PTR [eax+0xc]
1010b07f:	f3 0f 10 48 10       	movss  xmm1,DWORD PTR [eax+0x10]
1010b084:	f3 0f 10 40 08       	movss  xmm0,DWORD PTR [eax+0x8]
1010b089:	8d 44 24 24          	lea    eax,[esp+0x24]
1010b08d:	f3 0f 5c 56 0c       	subss  xmm2,DWORD PTR [esi+0xc]
1010b092:	f3 0f 5c 4e 10       	subss  xmm1,DWORD PTR [esi+0x10]
1010b097:	f3 0f 5c 46 08       	subss  xmm0,DWORD PTR [esi+0x8]
1010b09c:	50                   	push   eax
1010b09d:	8d 44 24 14          	lea    eax,[esp+0x14]
1010b0a1:	50                   	push   eax
1010b0a2:	f3 0f 11 54 24 30    	movss  DWORD PTR [esp+0x30],xmm2
1010b0a8:	f3 0f 11 44 24 2c    	movss  DWORD PTR [esp+0x2c],xmm0
1010b0ae:	f3 0f 11 4c 24 34    	movss  DWORD PTR [esp+0x34],xmm1
1010b0b4:	e8 17 f8 00 00       	call   0x1011a8d0
1010b0b9:	f3 0f 10 44 24 18    	movss  xmm0,DWORD PTR [esp+0x18]
1010b0bf:	83 c4 08             	add    esp,0x8
1010b0c2:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
1010b0c5:	0f 57 05 e0 13 1a 10 	xorps  xmm0,XMMWORD PTR ds:0x101a13e0
1010b0cc:	f3 0f 11 44 24 10    	movss  DWORD PTR [esp+0x10],xmm0
1010b0d2:	f3 0f 10 05 cc 13 1a 	movss  xmm0,DWORD PTR ds:0x101a13cc
1010b0d9:	10 
1010b0da:	f3 0f 10 49 54       	movss  xmm1,DWORD PTR [ecx+0x54]
1010b0df:	0f 2f c8             	comiss xmm1,xmm0
1010b0e2:	76 0c                	jbe    0x1010b0f0
1010b0e4:	f3 0f 5c c8          	subss  xmm1,xmm0
1010b0e8:	f3 0f 11 49 54       	movss  DWORD PTR [ecx+0x54],xmm1
1010b0ed:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
1010b0f0:	f3 0f 10 49 54       	movss  xmm1,DWORD PTR [ecx+0x54]
1010b0f5:	0f 57 d2             	xorps  xmm2,xmm2
1010b0f8:	0f 2f d1             	comiss xmm2,xmm1
1010b0fb:	76 0c                	jbe    0x1010b109
1010b0fd:	f3 0f 58 c8          	addss  xmm1,xmm0
1010b101:	f3 0f 11 49 54       	movss  DWORD PTR [ecx+0x54],xmm1
1010b106:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
1010b109:	f3 0f 10 54 24 10    	movss  xmm2,DWORD PTR [esp+0x10]
1010b10f:	f3 0f 5c 51 50       	subss  xmm2,DWORD PTR [ecx+0x50]
1010b114:	f3 0f 10 25 d4 13 1a 	movss  xmm4,DWORD PTR ds:0x101a13d4
1010b11b:	10 
1010b11c:	f3 0f 10 4c 24 14    	movss  xmm1,DWORD PTR [esp+0x14]
1010b122:	f3 0f 5c 49 54       	subss  xmm1,DWORD PTR [ecx+0x54]
1010b127:	0f 2f e2             	comiss xmm4,xmm2
1010b12a:	76 04                	jbe    0x1010b130
1010b12c:	f3 0f 58 d0          	addss  xmm2,xmm0
1010b130:	f3 0f 10 1d c4 13 1a 	movss  xmm3,DWORD PTR ds:0x101a13c4
1010b137:	10 
1010b138:	0f 2f d3             	comiss xmm2,xmm3
1010b13b:	76 04                	jbe    0x1010b141
1010b13d:	f3 0f 5c d0          	subss  xmm2,xmm0
1010b141:	0f 2f e1             	comiss xmm4,xmm1
1010b144:	76 04                	jbe    0x1010b14a
1010b146:	f3 0f 58 c8          	addss  xmm1,xmm0
1010b14a:	0f 2f cb             	comiss xmm1,xmm3
1010b14d:	76 04                	jbe    0x1010b153
1010b14f:	f3 0f 5c c8          	subss  xmm1,xmm0
1010b153:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010b158:	f3 0f 59 15 70 b6 1a 	mulss  xmm2,DWORD PTR ds:0x101ab670
1010b15f:	10 
1010b160:	f3 0f 59 0d 70 b6 1a 	mulss  xmm1,DWORD PTR ds:0x101ab670
1010b167:	10 
1010b168:	f3 0f 59 50 04       	mulss  xmm2,DWORD PTR [eax+0x4]
1010b16d:	f3 0f 11 51 5c       	movss  DWORD PTR [ecx+0x5c],xmm2
1010b172:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010b177:	f3 0f 59 48 04       	mulss  xmm1,DWORD PTR [eax+0x4]
1010b17c:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1010b17f:	f3 0f 11 48 60       	movss  DWORD PTR [eax+0x60],xmm1
1010b184:	8b 87 44 01 00 00    	mov    eax,DWORD PTR [edi+0x144]
1010b18a:	85 c0                	test   eax,eax
1010b18c:	74 0f                	je     0x1010b19d
1010b18e:	66 0f 6e c0          	movd   xmm0,eax
1010b192:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1010b195:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1010b198:	f3 0f 11 40 58       	movss  DWORD PTR [eax+0x58],xmm0
1010b19d:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
1010b1a0:	f6 81 a4 01 00 00 04 	test   BYTE PTR [ecx+0x1a4],0x4
1010b1a7:	0f 85 9e 00 00 00    	jne    0x1010b24b
1010b1ad:	f3 0f 10 59 20       	movss  xmm3,DWORD PTR [ecx+0x20]
1010b1b2:	f3 0f 10 0d 7c e0 1a 	movss  xmm1,DWORD PTR ds:0x101ae07c
1010b1b9:	10 
1010b1ba:	f3 0f 10 51 24       	movss  xmm2,DWORD PTR [ecx+0x24]
1010b1bf:	f3 0f 10 41 28       	movss  xmm0,DWORD PTR [ecx+0x28]
1010b1c4:	f3 0f 59 d1          	mulss  xmm2,xmm1
1010b1c8:	f3 0f 59 c1          	mulss  xmm0,xmm1
1010b1cc:	f3 0f 59 d9          	mulss  xmm3,xmm1
1010b1d0:	f3 0f 11 44 24 2c    	movss  DWORD PTR [esp+0x2c],xmm0
1010b1d6:	8b 44 24 2c          	mov    eax,DWORD PTR [esp+0x2c]
1010b1da:	0f 14 da             	unpcklps xmm3,xmm2
1010b1dd:	66 0f d6 59 20       	movq   QWORD PTR [ecx+0x20],xmm3
1010b1e2:	89 41 28             	mov    DWORD PTR [ecx+0x28],eax
1010b1e5:	8b 77 04             	mov    esi,DWORD PTR [edi+0x4]
1010b1e8:	f3 0f 10 4e 24       	movss  xmm1,DWORD PTR [esi+0x24]
1010b1ed:	f3 0f 10 56 20       	movss  xmm2,DWORD PTR [esi+0x20]
1010b1f2:	f3 0f 10 46 28       	movss  xmm0,DWORD PTR [esi+0x28]
1010b1f7:	f3 0f 59 d2          	mulss  xmm2,xmm2
1010b1fb:	f3 0f 59 c9          	mulss  xmm1,xmm1
1010b1ff:	f3 0f 59 c0          	mulss  xmm0,xmm0
1010b203:	f3 0f 58 d1          	addss  xmm2,xmm1
1010b207:	0f 57 c9             	xorps  xmm1,xmm1
1010b20a:	f3 0f 58 d0          	addss  xmm2,xmm0
1010b20e:	0f 5a c2             	cvtps2pd xmm0,xmm2
1010b211:	66 0f 2e c8          	ucomisd xmm1,xmm0
1010b215:	77 06                	ja     0x1010b21d
1010b217:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
1010b21b:	eb 05                	jmp    0x1010b222
1010b21d:	e8 6e 0c 06 00       	call   0x1016be90
1010b222:	0f 57 c9             	xorps  xmm1,xmm1
1010b225:	f2 0f 5a c8          	cvtsd2ss xmm1,xmm0
1010b229:	f3 0f 10 05 e0 1e 1a 	movss  xmm0,DWORD PTR ds:0x101a1ee0
1010b230:	10 
1010b231:	0f 2f c1             	comiss xmm0,xmm1
1010b234:	76 15                	jbe    0x1010b24b
1010b236:	f3 0f 7e 05 34 2f 22 	movq   xmm0,QWORD PTR ds:0x10222f34
1010b23d:	10 
1010b23e:	66 0f d6 46 20       	movq   QWORD PTR [esi+0x20],xmm0
1010b243:	a1 3c 2f 22 10       	mov    eax,ds:0x10222f3c
1010b248:	89 46 28             	mov    DWORD PTR [esi+0x28],eax
1010b24b:	8b 07                	mov    eax,DWORD PTR [edi]
1010b24d:	51                   	push   ecx
1010b24e:	8b cf                	mov    ecx,edi
1010b250:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
1010b257:	ff 50 08             	call   DWORD PTR [eax+0x8]
1010b25a:	8b cf                	mov    ecx,edi
1010b25c:	e8 0f 33 00 00       	call   0x1010e570
1010b261:	5f                   	pop    edi
1010b262:	5e                   	pop    esi
1010b263:	8b e5                	mov    esp,ebp
1010b265:	5d                   	pop    ebp
1010b266:	c3                   	ret
1010b267:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1010b26a:	0f 57 c0             	xorps  xmm0,xmm0
1010b26d:	0f 29 44 24 10       	movaps XMMWORD PTR [esp+0x10],xmm0
1010b272:	c7 80 48 02 00 00 00 	mov    DWORD PTR [eax+0x248],0x0
1010b279:	00 00 00 
1010b27c:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1010b27f:	8b 88 d8 01 00 00    	mov    ecx,DWORD PTR [eax+0x1d8]
1010b285:	85 c9                	test   ecx,ecx
1010b287:	74 22                	je     0x1010b2ab
1010b289:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010b28e:	51                   	push   ecx
1010b28f:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
1010b296:	6a 03                	push   0x3
1010b298:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1010b29e:	57                   	push   edi
1010b29f:	03 c1                	add    eax,ecx
1010b2a1:	57                   	push   edi
1010b2a2:	50                   	push   eax
1010b2a3:	e8 48 6d ff ff       	call   0x10101ff0
1010b2a8:	83 c4 14             	add    esp,0x14
1010b2ab:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010b2b0:	b9 01 00 00 00       	mov    ecx,0x1
1010b2b5:	89 4c 24 0c          	mov    DWORD PTR [esp+0xc],ecx
1010b2b9:	39 88 90 00 00 00    	cmp    DWORD PTR [eax+0x90],ecx
1010b2bf:	0f 8c 3c 01 00 00    	jl     0x1010b401
1010b2c5:	51                   	push   ecx
1010b2c6:	e8 b5 e3 00 00       	call   0x10119680
1010b2cb:	8b f0                	mov    esi,eax
1010b2cd:	83 c4 04             	add    esp,0x4
1010b2d0:	85 f6                	test   esi,esi
1010b2d2:	0f 84 0f 01 00 00    	je     0x1010b3e7
1010b2d8:	8b 16                	mov    edx,DWORD PTR [esi]
1010b2da:	8b ce                	mov    ecx,esi
1010b2dc:	8b 92 bc 00 00 00    	mov    edx,DWORD PTR [edx+0xbc]
1010b2e2:	ff d2                	call   edx
1010b2e4:	85 c0                	test   eax,eax
1010b2e6:	74 50                	je     0x1010b338
1010b2e8:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1010b2eb:	8b 80 0c 02 00 00    	mov    eax,DWORD PTR [eax+0x20c]
1010b2f1:	50                   	push   eax
1010b2f2:	50                   	push   eax
1010b2f3:	e8 88 be 00 00       	call   0x10117180
1010b2f8:	83 c4 08             	add    esp,0x8
1010b2fb:	8d 8e 48 23 00 00    	lea    ecx,[esi+0x2348]
1010b301:	6a 00                	push   0x0
1010b303:	e8 38 c4 f0 ff       	call   0x10017740
1010b308:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1010b30b:	8b ce                	mov    ecx,esi
1010b30d:	6a 01                	push   0x1
1010b30f:	c7 80 48 02 00 00 00 	mov    DWORD PTR [eax+0x248],0x0
1010b316:	00 00 00 
1010b319:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1010b31c:	81 a0 a8 01 00 00 7f 	and    DWORD PTR [eax+0x1a8],0xffffff7f
1010b323:	ff ff ff 
1010b326:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1010b329:	c7 80 70 01 00 00 00 	mov    DWORD PTR [eax+0x170],0x40000000
1010b330:	00 00 40 
1010b333:	e8 b8 3c fd ff       	call   0x100deff0
1010b338:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1010b33b:	f6 80 a4 01 00 00 10 	test   BYTE PTR [eax+0x1a4],0x10
1010b342:	74 13                	je     0x1010b357
1010b344:	83 bf 30 01 00 00 00 	cmp    DWORD PTR [edi+0x130],0x0
1010b34b:	75 0a                	jne    0x1010b357
1010b34d:	83 a6 00 25 00 00 f7 	and    DWORD PTR [esi+0x2500],0xfffffff7
1010b354:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1010b357:	f6 80 a4 01 00 00 20 	test   BYTE PTR [eax+0x1a4],0x20
1010b35e:	74 16                	je     0x1010b376
1010b360:	83 bf 2c 01 00 00 00 	cmp    DWORD PTR [edi+0x12c],0x0
1010b367:	75 0d                	jne    0x1010b376
1010b369:	c7 86 b4 1e 00 00 00 	mov    DWORD PTR [esi+0x1eb4],0x0
1010b370:	00 00 00 
1010b373:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1010b376:	83 b8 4c 02 00 00 00 	cmp    DWORD PTR [eax+0x24c],0x0
1010b37d:	74 0a                	je     0x1010b389
1010b37f:	83 a6 00 25 00 00 ef 	and    DWORD PTR [esi+0x2500],0xffffffef
1010b386:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1010b389:	f7 80 a4 01 00 00 00 	test   DWORD PTR [eax+0x1a4],0x100
1010b390:	01 00 00 
1010b393:	74 45                	je     0x1010b3da
1010b395:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1010b398:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1010b39e:	6a 00                	push   0x0
1010b3a0:	ff 35 f4 65 22 10    	push   DWORD PTR ds:0x102265f4
1010b3a6:	6a 01                	push   0x1
1010b3a8:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1010b3ae:	6a 00                	push   0x0
1010b3b0:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1010b3b6:	6a 00                	push   0x0
1010b3b8:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1010b3be:	68 96 24 1a 10       	push   0x101a2496
1010b3c3:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
1010b3c9:	6a 00                	push   0x0
1010b3cb:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1010b3d1:	83 c4 20             	add    esp,0x20
1010b3d4:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
1010b3da:	6a 00                	push   0x0
1010b3dc:	8d 8e 48 23 00 00    	lea    ecx,[esi+0x2348]
1010b3e2:	e8 59 c3 f0 ff       	call   0x10017740
1010b3e7:	8b 4c 24 0c          	mov    ecx,DWORD PTR [esp+0xc]
1010b3eb:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010b3f0:	41                   	inc    ecx
1010b3f1:	89 4c 24 0c          	mov    DWORD PTR [esp+0xc],ecx
1010b3f5:	3b 88 90 00 00 00    	cmp    ecx,DWORD PTR [eax+0x90]
1010b3fb:	0f 8e c4 fe ff ff    	jle    0x1010b2c5
1010b401:	51                   	push   ecx
1010b402:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
1010b409:	8b cf                	mov    ecx,edi
1010b40b:	6a 03                	push   0x3
1010b40d:	57                   	push   edi
1010b40e:	e8 1d 75 ff ff       	call   0x10102930
1010b413:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
1010b416:	0f 28 44 24 10       	movaps xmm0,XMMWORD PTR [esp+0x10]
1010b41b:	0f 14 c0             	unpcklps xmm0,xmm0
1010b41e:	c7 44 24 2c 00 00 00 	mov    DWORD PTR [esp+0x2c],0x0
1010b425:	00 
1010b426:	8b 44 24 2c          	mov    eax,DWORD PTR [esp+0x2c]
1010b42a:	66 0f d6 41 5c       	movq   QWORD PTR [ecx+0x5c],xmm0
1010b42f:	89 41 64             	mov    DWORD PTR [ecx+0x64],eax
1010b432:	8b 8f 48 01 00 00    	mov    ecx,DWORD PTR [edi+0x148]
1010b438:	c7 87 24 01 00 00 00 	mov    DWORD PTR [edi+0x124],0x0
1010b43f:	00 00 00 
1010b442:	85 c9                	test   ecx,ecx
1010b444:	74 47                	je     0x1010b48d
1010b446:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010b44b:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1010b451:	03 c1                	add    eax,ecx
1010b453:	50                   	push   eax
1010b454:	6a 00                	push   0x0
1010b456:	e8 35 d1 00 00       	call   0x10118590
1010b45b:	8b f0                	mov    esi,eax
1010b45d:	83 c4 08             	add    esp,0x8
1010b460:	85 f6                	test   esi,esi
1010b462:	74 29                	je     0x1010b48d
1010b464:	68 30 21 1a 10       	push   0x101a2130
1010b469:	6a 00                	push   0x0
1010b46b:	e8 f0 cf 00 00       	call   0x10118460
1010b470:	83 c4 08             	add    esp,0x8
1010b473:	85 c0                	test   eax,eax
1010b475:	74 16                	je     0x1010b48d
1010b477:	8b 16                	mov    edx,DWORD PTR [esi]
1010b479:	51                   	push   ecx
1010b47a:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
1010b481:	8b ce                	mov    ecx,esi
1010b483:	6a 03                	push   0x3
1010b485:	50                   	push   eax
1010b486:	50                   	push   eax
1010b487:	ff 92 e8 00 00 00    	call   DWORD PTR [edx+0xe8]
1010b48d:	5f                   	pop    edi
1010b48e:	5e                   	pop    esi
1010b48f:	8b e5                	mov    esp,ebp
1010b491:	5d                   	pop    ebp
1010b492:	c3                   	ret
