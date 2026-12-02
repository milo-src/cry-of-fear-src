
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10045220 <.text+0x44220>:
10045220:	55                   	push   ebp
10045221:	8b ec                	mov    ebp,esp
10045223:	83 ec 0c             	sub    esp,0xc
10045226:	56                   	push   esi
10045227:	6a 00                	push   0x0
10045229:	68 ff 00 00 00       	push   0xff
1004522e:	83 ec 08             	sub    esp,0x8
10045231:	c7 45 f4 00 00 00 43 	mov    DWORD PTR [ebp-0xc],0x43000000
10045238:	8b f1                	mov    esi,ecx
1004523a:	c7 45 f8 00 00 00 43 	mov    DWORD PTR [ebp-0x8],0x43000000
10045241:	8d 45 f4             	lea    eax,[ebp-0xc]
10045244:	c7 45 fc 00 00 00 43 	mov    DWORD PTR [ebp-0x4],0x43000000
1004524b:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
10045252:	00 
10045253:	c7 04 24 00 00 00 3f 	mov    DWORD PTR [esp],0x3f000000
1004525a:	50                   	push   eax
1004525b:	ff b6 60 01 00 00    	push   DWORD PTR [esi+0x160]
10045261:	c7 46 78 00 00 00 00 	mov    DWORD PTR [esi+0x78],0x0
10045268:	c7 86 48 01 00 00 00 	mov    DWORD PTR [esi+0x148],0x0
1004526f:	00 00 00 
10045272:	c7 86 40 01 00 00 00 	mov    DWORD PTR [esi+0x140],0x0
10045279:	00 00 00 
1004527c:	e8 7f 49 0d 00       	call   0x10119c00
10045281:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10045287:	83 c4 18             	add    esp,0x18
1004528a:	8b 48 04             	mov    ecx,DWORD PTR [eax+0x4]
1004528d:	f3 0f 10 81 60 02 00 	movss  xmm0,DWORD PTR [ecx+0x260]
10045294:	00 
10045295:	0f 2e 05 e0 1e 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1ee0
1004529c:	9f                   	lahf
1004529d:	f6 c4 44             	test   ah,0x44
100452a0:	7a 0a                	jp     0x100452ac
100452a2:	c7 81 60 02 00 00 00 	mov    DWORD PTR [ecx+0x260],0x0
100452a9:	00 00 00 
100452ac:	83 be e4 01 00 00 00 	cmp    DWORD PTR [esi+0x1e4],0x0
100452b3:	8b ce                	mov    ecx,esi
100452b5:	8b 06                	mov    eax,DWORD PTR [esi]
100452b7:	6a 00                	push   0x0
100452b9:	6a 01                	push   0x1
100452bb:	74 04                	je     0x100452c1
100452bd:	6a 00                	push   0x0
100452bf:	eb 02                	jmp    0x100452c3
100452c1:	6a 01                	push   0x1
100452c3:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
100452c9:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100452ce:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100452d2:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
100452d9:	10 
100452da:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100452e0:	f3 0f 11 80 08 03 00 	movss  DWORD PTR [eax+0x308],xmm0
100452e7:	00 
100452e8:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100452ed:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100452f1:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
100452f8:	10 
100452f9:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
10045300:	00 
10045301:	f3 0f 11 86 d0 01 00 	movss  DWORD PTR [esi+0x1d0],xmm0
10045308:	00 
10045309:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
10045310:	00 
10045311:	5e                   	pop    esi
10045312:	8b e5                	mov    esp,ebp
10045314:	5d                   	pop    ebp
10045315:	c3                   	ret
