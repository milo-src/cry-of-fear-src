
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1008b0e0 <.text+0x8a0e0>:
1008b0e0:	55                   	push   ebp
1008b0e1:	8b ec                	mov    ebp,esp
1008b0e3:	83 ec 18             	sub    esp,0x18
1008b0e6:	53                   	push   ebx
1008b0e7:	57                   	push   edi
1008b0e8:	6a 00                	push   0x0
1008b0ea:	e8 f1 f7 f9 ff       	call   0x1002a8e0
1008b0ef:	83 c4 04             	add    esp,0x4
1008b0f2:	8b f8                	mov    edi,eax
1008b0f4:	8b cf                	mov    ecx,edi
1008b0f6:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
1008b0f9:	e8 82 fb ff ff       	call   0x1008ac80
1008b0fe:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
1008b101:	8b 5d 08             	mov    ebx,DWORD PTR [ebp+0x8]
1008b104:	c7 81 14 01 00 00 00 	mov    DWORD PTR [ecx+0x114],0x0
1008b10b:	00 00 00 
1008b10e:	85 db                	test   ebx,ebx
1008b110:	0f 84 64 02 00 00    	je     0x1008b37a
1008b116:	f3 0f 10 53 08       	movss  xmm2,DWORD PTR [ebx+0x8]
1008b11b:	f3 0f 10 8b 7c 01 00 	movss  xmm1,DWORD PTR [ebx+0x17c]
1008b122:	00 
1008b123:	f3 0f 10 83 80 01 00 	movss  xmm0,DWORD PTR [ebx+0x180]
1008b12a:	00 
1008b12b:	f3 0f 58 93 78 01 00 	addss  xmm2,DWORD PTR [ebx+0x178]
1008b132:	00 
1008b133:	f3 0f 58 4b 0c       	addss  xmm1,DWORD PTR [ebx+0xc]
1008b138:	f3 0f 58 43 10       	addss  xmm0,DWORD PTR [ebx+0x10]
1008b13d:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
1008b140:	0f 14 d1             	unpcklps xmm2,xmm1
1008b143:	66 0f d6 51 08       	movq   QWORD PTR [ecx+0x8],xmm2
1008b148:	f3 0f 11 45 fc       	movss  DWORD PTR [ebp-0x4],xmm0
1008b14d:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
1008b150:	89 41 10             	mov    DWORD PTR [ecx+0x10],eax
1008b153:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1008b156:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1008b15c:	ff 15 8c 2f 22 10    	call   DWORD PTR ds:0x10222f8c
1008b162:	6a 64                	push   0x64
1008b164:	6a 00                	push   0x0
1008b166:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
1008b169:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1008b16f:	83 c4 0c             	add    esp,0xc
1008b172:	83 f8 05             	cmp    eax,0x5
1008b175:	0f 8f b6 00 00 00    	jg     0x1008b231
1008b17b:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
1008b17e:	85 c0                	test   eax,eax
1008b180:	0f 84 ab 00 00 00    	je     0x1008b231
1008b186:	f3 0f 10 80 f8 01 00 	movss  xmm0,DWORD PTR [eax+0x1f8]
1008b18d:	00 
1008b18e:	8d 4d f4             	lea    ecx,[ebp-0xc]
1008b191:	f3 0f 58 80 88 00 00 	addss  xmm0,DWORD PTR [eax+0x88]
1008b198:	00 
1008b199:	56                   	push   esi
1008b19a:	8b 77 04             	mov    esi,DWORD PTR [edi+0x4]
1008b19d:	f3 0f 5c 46 08       	subss  xmm0,DWORD PTR [esi+0x8]
1008b1a2:	f3 0f 11 45 f4       	movss  DWORD PTR [ebp-0xc],xmm0
1008b1a7:	f3 0f 10 80 fc 01 00 	movss  xmm0,DWORD PTR [eax+0x1fc]
1008b1ae:	00 
1008b1af:	f3 0f 58 80 8c 00 00 	addss  xmm0,DWORD PTR [eax+0x8c]
1008b1b6:	00 
1008b1b7:	f3 0f 5c 46 0c       	subss  xmm0,DWORD PTR [esi+0xc]
1008b1bc:	f3 0f 11 45 f8       	movss  DWORD PTR [ebp-0x8],xmm0
1008b1c1:	f3 0f 10 80 00 02 00 	movss  xmm0,DWORD PTR [eax+0x200]
1008b1c8:	00 
1008b1c9:	f3 0f 58 80 90 00 00 	addss  xmm0,DWORD PTR [eax+0x90]
1008b1d0:	00 
1008b1d1:	8d 45 e8             	lea    eax,[ebp-0x18]
1008b1d4:	50                   	push   eax
1008b1d5:	f3 0f 5c 46 10       	subss  xmm0,DWORD PTR [esi+0x10]
1008b1da:	f3 0f 11 45 fc       	movss  DWORD PTR [ebp-0x4],xmm0
1008b1df:	e8 8c cc f8 ff       	call   0x10017e70
1008b1e4:	f3 0f 10 1d 30 97 1a 	movss  xmm3,DWORD PTR ds:0x101a9730
1008b1eb:	10 
1008b1ec:	f3 0f 10 10          	movss  xmm2,DWORD PTR [eax]
1008b1f0:	f3 0f 10 48 04       	movss  xmm1,DWORD PTR [eax+0x4]
1008b1f5:	f3 0f 10 40 08       	movss  xmm0,DWORD PTR [eax+0x8]
1008b1fa:	f3 0f 59 c3          	mulss  xmm0,xmm3
1008b1fe:	f3 0f 59 d3          	mulss  xmm2,xmm3
1008b202:	f3 0f 59 cb          	mulss  xmm1,xmm3
1008b206:	f3 0f 11 45 fc       	movss  DWORD PTR [ebp-0x4],xmm0
1008b20b:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
1008b20e:	0f 14 d1             	unpcklps xmm2,xmm1
1008b211:	66 0f d6 56 20       	movq   QWORD PTR [esi+0x20],xmm2
1008b216:	89 46 28             	mov    DWORD PTR [esi+0x28],eax
1008b219:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1008b21c:	5e                   	pop    esi
1008b21d:	f3 0f 10 40 28       	movss  xmm0,DWORD PTR [eax+0x28]
1008b222:	f3 0f 58 05 1c 1f 1a 	addss  xmm0,DWORD PTR ds:0x101a1f1c
1008b229:	10 
1008b22a:	f3 0f 11 40 28       	movss  DWORD PTR [eax+0x28],xmm0
1008b22f:	eb 61                	jmp    0x1008b292
1008b231:	83 ec 08             	sub    esp,0x8
1008b234:	c7 44 24 04 00 00 c8 	mov    DWORD PTR [esp+0x4],0x42c80000
1008b23b:	42 
1008b23c:	c7 04 24 00 00 c8 c2 	mov    DWORD PTR [esp],0xc2c80000
1008b243:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
1008b249:	d9 5d f4             	fstp   DWORD PTR [ebp-0xc]
1008b24c:	c7 44 24 04 00 00 c8 	mov    DWORD PTR [esp+0x4],0x42c80000
1008b253:	42 
1008b254:	c7 04 24 00 00 c8 c2 	mov    DWORD PTR [esp],0xc2c80000
1008b25b:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
1008b261:	d9 5d f8             	fstp   DWORD PTR [ebp-0x8]
1008b264:	c7 44 24 04 00 00 96 	mov    DWORD PTR [esp+0x4],0x43960000
1008b26b:	43 
1008b26c:	c7 04 24 00 00 48 43 	mov    DWORD PTR [esp],0x43480000
1008b273:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
1008b279:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
1008b27c:	83 c4 08             	add    esp,0x8
1008b27f:	f3 0f 7e 45 f4       	movq   xmm0,QWORD PTR [ebp-0xc]
1008b284:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
1008b287:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
1008b28a:	66 0f d6 41 20       	movq   QWORD PTR [ecx+0x20],xmm0
1008b28f:	89 41 28             	mov    DWORD PTR [ecx+0x28],eax
1008b292:	83 ec 08             	sub    esp,0x8
1008b295:	c7 44 24 04 00 00 48 	mov    DWORD PTR [esp+0x4],0x43480000
1008b29c:	43 
1008b29d:	c7 04 24 00 00 c8 42 	mov    DWORD PTR [esp],0x42c80000
1008b2a4:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
1008b2aa:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1008b2ad:	c7 44 24 04 00 00 96 	mov    DWORD PTR [esp+0x4],0x43960000
1008b2b4:	43 
1008b2b5:	c7 04 24 00 00 c8 42 	mov    DWORD PTR [esp],0x42c80000
1008b2bc:	d9 58 5c             	fstp   DWORD PTR [eax+0x5c]
1008b2bf:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
1008b2c5:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1008b2c8:	83 c4 08             	add    esp,0x8
1008b2cb:	d9 58 60             	fstp   DWORD PTR [eax+0x60]
1008b2ce:	8b 83 0c 02 00 00    	mov    eax,DWORD PTR [ebx+0x20c]
1008b2d4:	85 c0                	test   eax,eax
1008b2d6:	75 12                	jne    0x1008b2ea
1008b2d8:	50                   	push   eax
1008b2d9:	ff 15 5c 30 22 10    	call   DWORD PTR ds:0x1022305c
1008b2df:	83 c4 04             	add    esp,0x4
1008b2e2:	85 c0                	test   eax,eax
1008b2e4:	75 04                	jne    0x1008b2ea
1008b2e6:	33 c9                	xor    ecx,ecx
1008b2e8:	eb 03                	jmp    0x1008b2ed
1008b2ea:	8b 48 7c             	mov    ecx,DWORD PTR [eax+0x7c]
1008b2ed:	8b 01                	mov    eax,DWORD PTR [ecx]
1008b2ef:	ff 50 70             	call   DWORD PTR [eax+0x70]
1008b2f2:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
1008b2f5:	89 87 dc 00 00 00    	mov    DWORD PTR [edi+0xdc],eax
1008b2fb:	f3 0f 10 83 64 01 00 	movss  xmm0,DWORD PTR [ebx+0x164]
1008b302:	00 
1008b303:	0f 2f 05 2c c8 1a 10 	comiss xmm0,DWORD PTR ds:0x101ac82c
1008b30a:	76 0a                	jbe    0x1008b316
1008b30c:	f3 0f 10 0d 3c ef 1b 	movss  xmm1,DWORD PTR ds:0x101bef3c
1008b313:	10 
1008b314:	eb 36                	jmp    0x1008b34c
1008b316:	0f 2f 05 6c ef 1b 10 	comiss xmm0,DWORD PTR ds:0x101bef6c
1008b31d:	76 25                	jbe    0x1008b344
1008b31f:	f3 0f 10 51 20       	movss  xmm2,DWORD PTR [ecx+0x20]
1008b324:	f3 0f 10 49 24       	movss  xmm1,DWORD PTR [ecx+0x24]
1008b329:	f3 0f 58 d2          	addss  xmm2,xmm2
1008b32d:	f3 0f 10 41 28       	movss  xmm0,DWORD PTR [ecx+0x28]
1008b332:	f3 0f 58 c9          	addss  xmm1,xmm1
1008b336:	f3 0f 58 c0          	addss  xmm0,xmm0
1008b33a:	0f 14 d1             	unpcklps xmm2,xmm1
1008b33d:	66 0f d6 51 20       	movq   QWORD PTR [ecx+0x20],xmm2
1008b342:	eb 2b                	jmp    0x1008b36f
1008b344:	f3 0f 10 0d b8 1e 1a 	movss  xmm1,DWORD PTR ds:0x101a1eb8
1008b34b:	10 
1008b34c:	f3 0f 10 59 20       	movss  xmm3,DWORD PTR [ecx+0x20]
1008b351:	f3 0f 10 51 24       	movss  xmm2,DWORD PTR [ecx+0x24]
1008b356:	f3 0f 10 41 28       	movss  xmm0,DWORD PTR [ecx+0x28]
1008b35b:	f3 0f 59 d1          	mulss  xmm2,xmm1
1008b35f:	f3 0f 59 d9          	mulss  xmm3,xmm1
1008b363:	f3 0f 59 c1          	mulss  xmm0,xmm1
1008b367:	0f 14 da             	unpcklps xmm3,xmm2
1008b36a:	66 0f d6 59 20       	movq   QWORD PTR [ecx+0x20],xmm3
1008b36f:	f3 0f 11 45 fc       	movss  DWORD PTR [ebp-0x4],xmm0
1008b374:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
1008b377:	89 41 28             	mov    DWORD PTR [ecx+0x28],eax
1008b37a:	8b cf                	mov    ecx,edi
1008b37c:	e8 bf f0 ff ff       	call   0x1008a440
1008b381:	5f                   	pop    edi
1008b382:	5b                   	pop    ebx
1008b383:	8b e5                	mov    esp,ebp
1008b385:	5d                   	pop    ebp
1008b386:	c3                   	ret
