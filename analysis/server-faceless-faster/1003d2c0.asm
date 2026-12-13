
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1003d2c0 <.text+0x3c2c0>:
1003d2c0:	53                   	push   ebx
1003d2c1:	8b dc                	mov    ebx,esp
1003d2c3:	83 ec 08             	sub    esp,0x8
1003d2c6:	83 e4 f0             	and    esp,0xfffffff0
1003d2c9:	83 c4 04             	add    esp,0x4
1003d2cc:	55                   	push   ebp
1003d2cd:	8b 6b 04             	mov    ebp,DWORD PTR [ebx+0x4]
1003d2d0:	89 6c 24 04          	mov    DWORD PTR [esp+0x4],ebp
1003d2d4:	8b ec                	mov    ebp,esp
1003d2d6:	83 ec 3c             	sub    esp,0x3c
1003d2d9:	56                   	push   esi
1003d2da:	8b f1                	mov    esi,ecx
1003d2dc:	8b 06                	mov    eax,DWORD PTR [esi]
1003d2de:	ff 50 30             	call   DWORD PTR [eax+0x30]
1003d2e1:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1003d2e4:	8b 91 b8 00 00 00    	mov    edx,DWORD PTR [ecx+0xb8]
1003d2ea:	85 d2                	test   edx,edx
1003d2ec:	74 10                	je     0x1003d2fe
1003d2ee:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003d2f3:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1003d2f9:	03 c2                	add    eax,edx
1003d2fb:	50                   	push   eax
1003d2fc:	eb 05                	jmp    0x1003d303
1003d2fe:	68 4c f0 1a 10       	push   0x101af04c
1003d303:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
1003d309:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
1003d30f:	83 c4 08             	add    esp,0x8
1003d312:	68 80 af 1a 10       	push   0x101aaf80
1003d317:	ff 15 2c 30 22 10    	call   DWORD PTR ds:0x1022302c
1003d31d:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
1003d320:	f3 0f 2c 45 fc       	cvttss2si eax,DWORD PTR [ebp-0x4]
1003d325:	c7 45 f8 00 00 90 42 	mov    DWORD PTR [ebp-0x8],0x42900000
1003d32c:	c7 45 ec 00 00 00 00 	mov    DWORD PTR [ebp-0x14],0x0
1003d333:	66 0f 6e c0          	movd   xmm0,eax
1003d337:	f7 d8                	neg    eax
1003d339:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1003d33c:	f3 0f 11 45 f0       	movss  DWORD PTR [ebp-0x10],xmm0
1003d341:	f3 0f 11 45 f4       	movss  DWORD PTR [ebp-0xc],xmm0
1003d346:	66 0f 6e c0          	movd   xmm0,eax
1003d34a:	8d 45 f0             	lea    eax,[ebp-0x10]
1003d34d:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1003d350:	50                   	push   eax
1003d351:	8d 45 e4             	lea    eax,[ebp-0x1c]
1003d354:	50                   	push   eax
1003d355:	ff 76 04             	push   DWORD PTR [esi+0x4]
1003d358:	f3 0f 11 45 e4       	movss  DWORD PTR [ebp-0x1c],xmm0
1003d35d:	f3 0f 11 45 e8       	movss  DWORD PTR [ebp-0x18],xmm0
1003d362:	0f 57 c0             	xorps  xmm0,xmm0
1003d365:	0f 29 45 d0          	movaps XMMWORD PTR [ebp-0x30],xmm0
1003d369:	e8 c2 cc 0d 00       	call   0x1011a030
1003d36e:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003d371:	83 c4 10             	add    esp,0x10
1003d374:	0f 28 4d d0          	movaps xmm1,XMMWORD PTR [ebp-0x30]
1003d378:	c7 80 0c 01 00 00 03 	mov    DWORD PTR [eax+0x10c],0x3
1003d37f:	00 00 00 
1003d382:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003d385:	c7 80 08 01 00 00 04 	mov    DWORD PTR [eax+0x108],0x4
1003d38c:	00 00 00 
1003d38f:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1003d392:	c7 86 1c 03 00 00 f7 	mov    DWORD PTR [esi+0x31c],0xf7
1003d399:	00 00 00 
1003d39c:	f3 0f 10 81 64 01 00 	movss  xmm0,DWORD PTR [ecx+0x164]
1003d3a3:	00 
1003d3a4:	0f 2e c1             	ucomiss xmm0,xmm1
1003d3a7:	9f                   	lahf
1003d3a8:	f6 c4 44             	test   ah,0x44
1003d3ab:	7a 13                	jp     0x1003d3c0
1003d3ad:	f3 0f 10 05 0c 68 22 	movss  xmm0,DWORD PTR ds:0x1022680c
1003d3b4:	10 
1003d3b5:	f3 0f 11 81 64 01 00 	movss  DWORD PTR [ecx+0x164],xmm0
1003d3bc:	00 
1003d3bd:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1003d3c0:	0f 14 c9             	unpcklps xmm1,xmm1
1003d3c3:	66 0f d6 89 78 01 00 	movq   QWORD PTR [ecx+0x178],xmm1
1003d3ca:	00 
1003d3cb:	c7 45 ec 00 00 e0 41 	mov    DWORD PTR [ebp-0x14],0x41e00000
1003d3d2:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
1003d3d5:	89 81 80 01 00 00    	mov    DWORD PTR [ecx+0x180],eax
1003d3db:	8b ce                	mov    ecx,esi
1003d3dd:	8b 06                	mov    eax,DWORD PTR [esi]
1003d3df:	c7 86 08 02 00 00 00 	mov    DWORD PTR [esi+0x208],0x3f000000
1003d3e6:	00 00 3f 
1003d3e9:	c7 86 24 02 00 00 00 	mov    DWORD PTR [esi+0x224],0x0
1003d3f0:	00 00 00 
1003d3f3:	c7 86 04 03 00 00 40 	mov    DWORD PTR [esi+0x304],0x340
1003d3fa:	03 00 00 
1003d3fd:	ff 90 3c 01 00 00    	call   DWORD PTR [eax+0x13c]
1003d403:	5e                   	pop    esi
1003d404:	8b e5                	mov    esp,ebp
1003d406:	5d                   	pop    ebp
1003d407:	8b e3                	mov    esp,ebx
1003d409:	5b                   	pop    ebx
1003d40a:	c3                   	ret
