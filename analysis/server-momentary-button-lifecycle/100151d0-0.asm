
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100151d0 <.text+0x141d0>:
100151d0:	55                   	push   ebp
100151d1:	8b ec                	mov    ebp,esp
100151d3:	83 ec 0c             	sub    esp,0xc
100151d6:	56                   	push   esi
100151d7:	57                   	push   edi
100151d8:	8b f9                	mov    edi,ecx
100151da:	ff 77 04             	push   DWORD PTR [edi+0x4]
100151dd:	e8 1e cc 0e 00       	call   0x10101e00
100151e2:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
100151e5:	83 c4 04             	add    esp,0x4
100151e8:	0f 57 c9             	xorps  xmm1,xmm1
100151eb:	f3 0f 10 81 fc 01 00 	movss  xmm0,DWORD PTR [ecx+0x1fc]
100151f2:	00 
100151f3:	0f 2e c1             	ucomiss xmm0,xmm1
100151f6:	9f                   	lahf
100151f7:	f6 c4 44             	test   ah,0x44
100151fa:	7a 0d                	jp     0x10015209
100151fc:	c7 81 fc 01 00 00 00 	mov    DWORD PTR [ecx+0x1fc],0x42c80000
10015203:	00 c8 42 
10015206:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
10015209:	f3 0f 10 9f 08 01 00 	movss  xmm3,DWORD PTR [edi+0x108]
10015210:	00 
10015211:	0f 2f cb             	comiss xmm1,xmm3
10015214:	76 6f                	jbe    0x10015285
10015216:	f3 0f 10 51 44       	movss  xmm2,DWORD PTR [ecx+0x44]
1001521b:	f3 0f 10 49 48       	movss  xmm1,DWORD PTR [ecx+0x48]
10015220:	f3 0f 10 41 4c       	movss  xmm0,DWORD PTR [ecx+0x4c]
10015225:	f3 0f 59 d3          	mulss  xmm2,xmm3
10015229:	f3 0f 59 cb          	mulss  xmm1,xmm3
1001522d:	f3 0f 58 51 50       	addss  xmm2,DWORD PTR [ecx+0x50]
10015232:	f3 0f 59 c3          	mulss  xmm0,xmm3
10015236:	f3 0f 58 49 54       	addss  xmm1,DWORD PTR [ecx+0x54]
1001523b:	0f 57 1d e0 13 1a 10 	xorps  xmm3,XMMWORD PTR ds:0x101a13e0
10015242:	f3 0f 58 41 58       	addss  xmm0,DWORD PTR [ecx+0x58]
10015247:	0f 14 d1             	unpcklps xmm2,xmm1
1001524a:	66 0f d6 97 8c 01 00 	movq   QWORD PTR [edi+0x18c],xmm2
10015251:	00 
10015252:	f3 0f 11 45 fc       	movss  DWORD PTR [ebp-0x4],xmm0
10015257:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
1001525a:	89 87 94 01 00 00    	mov    DWORD PTR [edi+0x194],eax
10015260:	f3 0f 7e 41 50       	movq   xmm0,QWORD PTR [ecx+0x50]
10015265:	66 0f d6 87 98 01 00 	movq   QWORD PTR [edi+0x198],xmm0
1001526c:	00 
1001526d:	8b 41 58             	mov    eax,DWORD PTR [ecx+0x58]
10015270:	89 87 a0 01 00 00    	mov    DWORD PTR [edi+0x1a0],eax
10015276:	b8 01 00 00 00       	mov    eax,0x1
1001527b:	f3 0f 11 9f 08 01 00 	movss  DWORD PTR [edi+0x108],xmm3
10015282:	00 
10015283:	eb 5c                	jmp    0x100152e1
10015285:	f3 0f 7e 41 50       	movq   xmm0,QWORD PTR [ecx+0x50]
1001528a:	66 0f d6 87 8c 01 00 	movq   QWORD PTR [edi+0x18c],xmm0
10015291:	00 
10015292:	8b 41 58             	mov    eax,DWORD PTR [ecx+0x58]
10015295:	89 87 94 01 00 00    	mov    DWORD PTR [edi+0x194],eax
1001529b:	f3 0f 10 51 44       	movss  xmm2,DWORD PTR [ecx+0x44]
100152a0:	f3 0f 10 49 48       	movss  xmm1,DWORD PTR [ecx+0x48]
100152a5:	f3 0f 10 41 4c       	movss  xmm0,DWORD PTR [ecx+0x4c]
100152aa:	f3 0f 59 d3          	mulss  xmm2,xmm3
100152ae:	f3 0f 59 cb          	mulss  xmm1,xmm3
100152b2:	f3 0f 58 51 50       	addss  xmm2,DWORD PTR [ecx+0x50]
100152b7:	f3 0f 59 c3          	mulss  xmm0,xmm3
100152bb:	f3 0f 58 49 54       	addss  xmm1,DWORD PTR [ecx+0x54]
100152c0:	f3 0f 58 41 58       	addss  xmm0,DWORD PTR [ecx+0x58]
100152c5:	0f 14 d1             	unpcklps xmm2,xmm1
100152c8:	66 0f d6 97 98 01 00 	movq   QWORD PTR [edi+0x198],xmm2
100152cf:	00 
100152d0:	f3 0f 11 45 fc       	movss  DWORD PTR [ebp-0x4],xmm0
100152d5:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
100152d8:	89 87 a0 01 00 00    	mov    DWORD PTR [edi+0x1a0],eax
100152de:	83 c8 ff             	or     eax,0xffffffff
100152e1:	89 87 84 01 00 00    	mov    DWORD PTR [edi+0x184],eax
100152e7:	8b 81 a4 01 00 00    	mov    eax,DWORD PTR [ecx+0x1a4]
100152ed:	83 e0 01             	and    eax,0x1
100152f0:	c1 e0 02             	shl    eax,0x2
100152f3:	89 81 0c 01 00 00    	mov    DWORD PTR [ecx+0x10c],eax
100152f9:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100152fc:	c7 80 08 01 00 00 07 	mov    DWORD PTR [eax+0x108],0x7
10015303:	00 00 00 
10015306:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10015309:	83 c0 08             	add    eax,0x8
1001530c:	50                   	push   eax
1001530d:	57                   	push   edi
1001530e:	e8 cd 4c 10 00       	call   0x10119fe0
10015313:	8b 57 04             	mov    edx,DWORD PTR [edi+0x4]
10015316:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1001531b:	8b 8a b8 00 00 00    	mov    ecx,DWORD PTR [edx+0xb8]
10015321:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
10015327:	51                   	push   ecx
10015328:	ff b2 0c 02 00 00    	push   DWORD PTR [edx+0x20c]
1001532e:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
10015334:	ff b7 a4 01 00 00    	push   DWORD PTR [edi+0x1a4]
1001533a:	e8 b1 da ff ff       	call   0x10012df0
1001533f:	8b f0                	mov    esi,eax
10015341:	56                   	push   esi
10015342:	e8 e9 16 10 00       	call   0x10116a30
10015347:	56                   	push   esi
10015348:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1001534e:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
10015351:	83 c4 1c             	add    esp,0x1c
10015354:	89 81 ec 01 00 00    	mov    DWORD PTR [ecx+0x1ec],eax
1001535a:	c7 87 80 01 00 00 00 	mov    DWORD PTR [edi+0x180],0x0
10015361:	00 00 00 
10015364:	5f                   	pop    edi
10015365:	5e                   	pop    esi
10015366:	8b e5                	mov    esp,ebp
10015368:	5d                   	pop    ebp
10015369:	c3                   	ret
