
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10088180 <.text+0x87180>:
10088180:	55                   	push   ebp
10088181:	8b ec                	mov    ebp,esp
10088183:	83 e4 f8             	and    esp,0xfffffff8
10088186:	83 ec 0c             	sub    esp,0xc
10088189:	56                   	push   esi
1008818a:	8b f1                	mov    esi,ecx
1008818c:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1008818f:	83 c0 50             	add    eax,0x50
10088192:	50                   	push   eax
10088193:	e8 88 11 09 00       	call   0x10119320
10088198:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
1008819b:	83 c4 04             	add    esp,0x4
1008819e:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
100881a1:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100881a5:	f3 0f 5c 42 08       	subss  xmm0,DWORD PTR [edx+0x8]
100881aa:	f3 0f 10 50 04       	movss  xmm2,DWORD PTR [eax+0x4]
100881af:	f3 0f 5c 52 0c       	subss  xmm2,DWORD PTR [edx+0xc]
100881b4:	0f 28 c8             	movaps xmm1,xmm0
100881b7:	f3 0f 11 44 24 08    	movss  DWORD PTR [esp+0x8],xmm0
100881bd:	f3 0f 59 c8          	mulss  xmm1,xmm0
100881c1:	0f 28 c2             	movaps xmm0,xmm2
100881c4:	f3 0f 11 54 24 0c    	movss  DWORD PTR [esp+0xc],xmm2
100881ca:	f3 0f 59 c2          	mulss  xmm0,xmm2
100881ce:	f3 0f 58 c8          	addss  xmm1,xmm0
100881d2:	0f 5a c1             	cvtps2pd xmm0,xmm1
100881d5:	0f 57 c9             	xorps  xmm1,xmm1
100881d8:	66 0f 2e c8          	ucomisd xmm1,xmm0
100881dc:	77 06                	ja     0x100881e4
100881de:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
100881e2:	eb 05                	jmp    0x100881e9
100881e4:	e8 a7 3c 0e 00       	call   0x1016be90
100881e9:	0f 57 c9             	xorps  xmm1,xmm1
100881ec:	0f 57 d2             	xorps  xmm2,xmm2
100881ef:	f2 0f 5a c8          	cvtsd2ss xmm1,xmm0
100881f3:	0f 2e ca             	ucomiss xmm1,xmm2
100881f6:	9f                   	lahf
100881f7:	f6 c4 44             	test   ah,0x44
100881fa:	7a 05                	jp     0x10088201
100881fc:	0f 57 db             	xorps  xmm3,xmm3
100881ff:	eb 20                	jmp    0x10088221
10088201:	f3 0f 10 05 90 13 1a 	movss  xmm0,DWORD PTR ds:0x101a1390
10088208:	10 
10088209:	f3 0f 5e c1          	divss  xmm0,xmm1
1008820d:	f3 0f 10 54 24 08    	movss  xmm2,DWORD PTR [esp+0x8]
10088213:	f3 0f 10 5c 24 0c    	movss  xmm3,DWORD PTR [esp+0xc]
10088219:	f3 0f 59 d0          	mulss  xmm2,xmm0
1008821d:	f3 0f 59 d8          	mulss  xmm3,xmm0
10088221:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10088226:	f3 0f 10 48 28       	movss  xmm1,DWORD PTR [eax+0x28]
1008822b:	f3 0f 10 40 2c       	movss  xmm0,DWORD PTR [eax+0x2c]
10088230:	33 c0                	xor    eax,eax
10088232:	f3 0f 59 ca          	mulss  xmm1,xmm2
10088236:	f3 0f 59 c3          	mulss  xmm0,xmm3
1008823a:	f3 0f 58 c8          	addss  xmm1,xmm0
1008823e:	0f 2f 8e 08 02 00 00 	comiss xmm1,DWORD PTR [esi+0x208]
10088245:	5e                   	pop    esi
10088246:	0f 97 c0             	seta   al
10088249:	8b e5                	mov    esp,ebp
1008824b:	5d                   	pop    ebp
1008824c:	c2 04 00             	ret    0x4
