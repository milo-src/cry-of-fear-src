
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1007c230 <.text+0x7b230>:
1007c230:	53                   	push   ebx
1007c231:	8b dc                	mov    ebx,esp
1007c233:	83 ec 08             	sub    esp,0x8
1007c236:	83 e4 f0             	and    esp,0xfffffff0
1007c239:	83 c4 04             	add    esp,0x4
1007c23c:	55                   	push   ebp
1007c23d:	8b 6b 04             	mov    ebp,DWORD PTR [ebx+0x4]
1007c240:	89 6c 24 04          	mov    DWORD PTR [esp+0x4],ebp
1007c244:	8b ec                	mov    ebp,esp
1007c246:	83 ec 3c             	sub    esp,0x3c
1007c249:	56                   	push   esi
1007c24a:	8b f1                	mov    esi,ecx
1007c24c:	8b 06                	mov    eax,DWORD PTR [esi]
1007c24e:	ff 50 30             	call   DWORD PTR [eax+0x30]
1007c251:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1007c254:	8b 91 b8 00 00 00    	mov    edx,DWORD PTR [ecx+0xb8]
1007c25a:	85 d2                	test   edx,edx
1007c25c:	74 10                	je     0x1007c26e
1007c25e:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007c263:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1007c269:	03 c2                	add    eax,edx
1007c26b:	50                   	push   eax
1007c26c:	eb 05                	jmp    0x1007c273
1007c26e:	68 e8 c1 1b 10       	push   0x101bc1e8
1007c273:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
1007c279:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
1007c27f:	83 c4 08             	add    esp,0x8
1007c282:	68 80 af 1a 10       	push   0x101aaf80
1007c287:	ff 15 2c 30 22 10    	call   DWORD PTR ds:0x1022302c
1007c28d:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
1007c290:	f3 0f 2c 45 fc       	cvttss2si eax,DWORD PTR [ebp-0x4]
1007c295:	c7 45 f8 00 00 28 43 	mov    DWORD PTR [ebp-0x8],0x43280000
1007c29c:	c7 45 ec 00 00 00 00 	mov    DWORD PTR [ebp-0x14],0x0
1007c2a3:	03 c0                	add    eax,eax
1007c2a5:	66 0f 6e c0          	movd   xmm0,eax
1007c2a9:	f7 d8                	neg    eax
1007c2ab:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1007c2ae:	f3 0f 11 45 f0       	movss  DWORD PTR [ebp-0x10],xmm0
1007c2b3:	f3 0f 11 45 f4       	movss  DWORD PTR [ebp-0xc],xmm0
1007c2b8:	66 0f 6e c0          	movd   xmm0,eax
1007c2bc:	8d 45 f0             	lea    eax,[ebp-0x10]
1007c2bf:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1007c2c2:	50                   	push   eax
1007c2c3:	8d 45 e4             	lea    eax,[ebp-0x1c]
1007c2c6:	50                   	push   eax
1007c2c7:	ff 76 04             	push   DWORD PTR [esi+0x4]
1007c2ca:	f3 0f 11 45 e4       	movss  DWORD PTR [ebp-0x1c],xmm0
1007c2cf:	f3 0f 11 45 e8       	movss  DWORD PTR [ebp-0x18],xmm0
1007c2d4:	0f 57 c0             	xorps  xmm0,xmm0
1007c2d7:	0f 29 45 d0          	movaps XMMWORD PTR [ebp-0x30],xmm0
1007c2db:	e8 50 dd 09 00       	call   0x1011a030
1007c2e0:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007c2e3:	83 c4 10             	add    esp,0x10
1007c2e6:	0f 28 4d d0          	movaps xmm1,XMMWORD PTR [ebp-0x30]
1007c2ea:	c7 80 0c 01 00 00 03 	mov    DWORD PTR [eax+0x10c],0x3
1007c2f1:	00 00 00 
1007c2f4:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007c2f7:	c7 80 08 01 00 00 04 	mov    DWORD PTR [eax+0x108],0x4
1007c2fe:	00 00 00 
1007c301:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1007c304:	c7 86 1c 03 00 00 f7 	mov    DWORD PTR [esi+0x31c],0xf7
1007c30b:	00 00 00 
1007c30e:	f3 0f 10 81 64 01 00 	movss  xmm0,DWORD PTR [ecx+0x164]
1007c315:	00 
1007c316:	0f 2e c1             	ucomiss xmm0,xmm1
1007c319:	9f                   	lahf
1007c31a:	f6 c4 44             	test   ah,0x44
1007c31d:	7a 13                	jp     0x1007c332
1007c31f:	f3 0f 10 05 bc 67 22 	movss  xmm0,DWORD PTR ds:0x102267bc
1007c326:	10 
1007c327:	f3 0f 11 81 64 01 00 	movss  DWORD PTR [ecx+0x164],xmm0
1007c32e:	00 
1007c32f:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1007c332:	0f 14 c9             	unpcklps xmm1,xmm1
1007c335:	66 0f d6 89 78 01 00 	movq   QWORD PTR [ecx+0x178],xmm1
1007c33c:	00 
1007c33d:	c7 45 ec 00 00 e0 41 	mov    DWORD PTR [ebp-0x14],0x41e00000
1007c344:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
1007c347:	89 81 80 01 00 00    	mov    DWORD PTR [ecx+0x180],eax
1007c34d:	8b ce                	mov    ecx,esi
1007c34f:	8b 06                	mov    eax,DWORD PTR [esi]
1007c351:	c7 86 08 02 00 00 00 	mov    DWORD PTR [esi+0x208],0x3f000000
1007c358:	00 00 3f 
1007c35b:	c7 86 24 02 00 00 00 	mov    DWORD PTR [esi+0x224],0x0
1007c362:	00 00 00 
1007c365:	c7 86 04 03 00 00 40 	mov    DWORD PTR [esi+0x304],0x340
1007c36c:	03 00 00 
1007c36f:	ff 90 3c 01 00 00    	call   DWORD PTR [eax+0x13c]
1007c375:	5e                   	pop    esi
1007c376:	8b e5                	mov    esp,ebp
1007c378:	5d                   	pop    ebp
1007c379:	8b e3                	mov    esp,ebx
1007c37b:	5b                   	pop    ebx
1007c37c:	c3                   	ret
