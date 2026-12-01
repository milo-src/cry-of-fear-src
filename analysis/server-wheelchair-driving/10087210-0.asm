
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10087210 <.text+0x86210>:
10087210:	55                   	push   ebp
10087211:	8b ec                	mov    ebp,esp
10087213:	83 e4 f8             	and    esp,0xfffffff8
10087216:	83 ec 10             	sub    esp,0x10
10087219:	56                   	push   esi
1008721a:	8b f1                	mov    esi,ecx
1008721c:	57                   	push   edi
1008721d:	80 be 68 03 00 00 00 	cmp    BYTE PTR [esi+0x368],0x0
10087224:	0f 85 3f 01 00 00    	jne    0x10087369
1008722a:	8b 86 84 03 00 00    	mov    eax,DWORD PTR [esi+0x384]
10087230:	85 c0                	test   eax,eax
10087232:	74 22                	je     0x10087256
10087234:	8b 80 2c 25 00 00    	mov    eax,DWORD PTR [eax+0x252c]
1008723a:	85 c0                	test   eax,eax
1008723c:	74 18                	je     0x10087256
1008723e:	ff 70 04             	push   DWORD PTR [eax+0x4]
10087241:	e8 fa 11 f9 ff       	call   0x10018440
10087246:	83 c4 04             	add    esp,0x4
10087249:	83 b8 f0 01 00 00 00 	cmp    DWORD PTR [eax+0x1f0],0x0
10087250:	0f 85 13 01 00 00    	jne    0x10087369
10087256:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10087259:	83 c0 50             	add    eax,0x50
1008725c:	50                   	push   eax
1008725d:	e8 be 20 09 00       	call   0x10119320
10087262:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10087265:	83 c4 04             	add    esp,0x4
10087268:	f3 0f 10 40 60       	movss  xmm0,DWORD PTR [eax+0x60]
1008726d:	f3 0f 5c 80 64 02 00 	subss  xmm0,DWORD PTR [eax+0x264]
10087274:	00 
10087275:	f3 0f 11 40 60       	movss  DWORD PTR [eax+0x60],xmm0
1008727a:	8b 7e 04             	mov    edi,DWORD PTR [esi+0x4]
1008727d:	f3 0f 10 4f 5c       	movss  xmm1,DWORD PTR [edi+0x5c]
10087282:	f3 0f 10 47 60       	movss  xmm0,DWORD PTR [edi+0x60]
10087287:	f3 0f 59 c0          	mulss  xmm0,xmm0
1008728b:	f3 0f 59 c9          	mulss  xmm1,xmm1
1008728f:	f3 0f 58 c8          	addss  xmm1,xmm0
10087293:	f3 0f 10 47 64       	movss  xmm0,DWORD PTR [edi+0x64]
10087298:	f3 0f 59 c0          	mulss  xmm0,xmm0
1008729c:	f3 0f 58 c8          	addss  xmm1,xmm0
100872a0:	0f 5a c1             	cvtps2pd xmm0,xmm1
100872a3:	0f 57 c9             	xorps  xmm1,xmm1
100872a6:	66 0f 2e c8          	ucomisd xmm1,xmm0
100872aa:	77 06                	ja     0x100872b2
100872ac:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
100872b0:	eb 05                	jmp    0x100872b7
100872b2:	e8 d9 4b 0e 00       	call   0x1016be90
100872b7:	f3 0f 10 a7 5c 02 00 	movss  xmm4,DWORD PTR [edi+0x25c]
100872be:	00 
100872bf:	0f 57 d2             	xorps  xmm2,xmm2
100872c2:	f2 0f 5a d0          	cvtsd2ss xmm2,xmm0
100872c6:	0f 2f d4             	comiss xmm2,xmm4
100872c9:	76 64                	jbe    0x1008732f
100872cb:	0f 57 c9             	xorps  xmm1,xmm1
100872ce:	0f 2e d1             	ucomiss xmm2,xmm1
100872d1:	9f                   	lahf
100872d2:	f6 c4 44             	test   ah,0x44
100872d5:	7a 0d                	jp     0x100872e4
100872d7:	f3 0f 10 15 90 13 1a 	movss  xmm2,DWORD PTR ds:0x101a1390
100872de:	10 
100872df:	0f 57 db             	xorps  xmm3,xmm3
100872e2:	eb 27                	jmp    0x1008730b
100872e4:	f3 0f 10 05 90 13 1a 	movss  xmm0,DWORD PTR ds:0x101a1390
100872eb:	10 
100872ec:	f3 0f 5e c2          	divss  xmm0,xmm2
100872f0:	f3 0f 10 4f 5c       	movss  xmm1,DWORD PTR [edi+0x5c]
100872f5:	f3 0f 10 5f 60       	movss  xmm3,DWORD PTR [edi+0x60]
100872fa:	f3 0f 10 57 64       	movss  xmm2,DWORD PTR [edi+0x64]
100872ff:	f3 0f 59 c8          	mulss  xmm1,xmm0
10087303:	f3 0f 59 d8          	mulss  xmm3,xmm0
10087307:	f3 0f 59 d0          	mulss  xmm2,xmm0
1008730b:	f3 0f 59 cc          	mulss  xmm1,xmm4
1008730f:	f3 0f 59 dc          	mulss  xmm3,xmm4
10087313:	f3 0f 59 d4          	mulss  xmm2,xmm4
10087317:	0f 14 cb             	unpcklps xmm1,xmm3
1008731a:	66 0f d6 4f 5c       	movq   QWORD PTR [edi+0x5c],xmm1
1008731f:	f3 0f 11 54 24 14    	movss  DWORD PTR [esp+0x14],xmm2
10087325:	8b 44 24 14          	mov    eax,DWORD PTR [esp+0x14]
10087329:	89 47 64             	mov    DWORD PTR [edi+0x64],eax
1008732c:	8b 7e 04             	mov    edi,DWORD PTR [esi+0x4]
1008732f:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10087334:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10087338:	0f 5a c0             	cvtps2pd xmm0,xmm0
1008733b:	f2 0f 58 05 10 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e10
10087342:	10 
10087343:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10087347:	f3 0f 11 86 78 03 00 	movss  DWORD PTR [esi+0x378],xmm0
1008734e:	00 
1008734f:	8b 87 4c 02 00 00    	mov    eax,DWORD PTR [edi+0x24c]
10087355:	83 f8 02             	cmp    eax,0x2
10087358:	74 0f                	je     0x10087369
1008735a:	83 f8 05             	cmp    eax,0x5
1008735d:	74 0a                	je     0x10087369
1008735f:	c7 87 4c 02 00 00 02 	mov    DWORD PTR [edi+0x24c],0x2
10087366:	00 00 00 
10087369:	5f                   	pop    edi
1008736a:	5e                   	pop    esi
1008736b:	8b e5                	mov    esp,ebp
1008736d:	5d                   	pop    ebp
1008736e:	c3                   	ret
