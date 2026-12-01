
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10012070 <.text+0x11070>:
10012070:	55                   	push   ebp
10012071:	8b ec                	mov    ebp,esp
10012073:	83 e4 f0             	and    esp,0xfffffff0
10012076:	83 ec 38             	sub    esp,0x38
10012079:	56                   	push   esi
1001207a:	57                   	push   edi
1001207b:	8b f9                	mov    edi,ecx
1001207d:	0f 57 c9             	xorps  xmm1,xmm1
10012080:	0f 29 4c 24 30       	movaps XMMWORD PTR [esp+0x30],xmm1
10012085:	8b 57 04             	mov    edx,DWORD PTR [edi+0x4]
10012088:	f3 0f 10 92 e4 01 00 	movss  xmm2,DWORD PTR [edx+0x1e4]
1001208f:	00 
10012090:	0f 2f ca             	comiss xmm1,xmm2
10012093:	0f 83 35 01 00 00    	jae    0x100121ce
10012099:	8b 4d 08             	mov    ecx,DWORD PTR [ebp+0x8]
1001209c:	8b 71 04             	mov    esi,DWORD PTR [ecx+0x4]
1001209f:	f3 0f 10 86 70 01 00 	movss  xmm0,DWORD PTR [esi+0x170]
100120a6:	00 
100120a7:	0f 2e c1             	ucomiss xmm0,xmm1
100120aa:	9f                   	lahf
100120ab:	f6 c4 44             	test   ah,0x44
100120ae:	0f 8b 1a 01 00 00    	jnp    0x100121ce
100120b4:	f3 0f 10 82 fc 01 00 	movss  xmm0,DWORD PTR [edx+0x1fc]
100120bb:	00 
100120bc:	f3 0f 59 c2          	mulss  xmm0,xmm2
100120c0:	0f 5a c0             	cvtps2pd xmm0,xmm0
100120c3:	f2 0f 59 05 f0 46 1a 	mulsd  xmm0,QWORD PTR ds:0x101a46f0
100120ca:	10 
100120cb:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
100120cf:	0f 2f c8             	comiss xmm1,xmm0
100120d2:	f3 0f 11 44 24 14    	movss  DWORD PTR [esp+0x14],xmm0
100120d8:	76 0d                	jbe    0x100120e7
100120da:	0f 57 05 e0 13 1a 10 	xorps  xmm0,XMMWORD PTR ds:0x101a13e0
100120e1:	f3 0f 11 44 24 14    	movss  DWORD PTR [esp+0x14],xmm0
100120e7:	8b 01                	mov    eax,DWORD PTR [ecx]
100120e9:	6a 01                	push   0x1
100120eb:	51                   	push   ecx
100120ec:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100120f1:	52                   	push   edx
100120f2:	52                   	push   edx
100120f3:	ff 50 64             	call   DWORD PTR [eax+0x64]
100120f6:	ff 77 04             	push   DWORD PTR [edi+0x4]
100120f9:	8d 44 24 28          	lea    eax,[esp+0x28]
100120fd:	50                   	push   eax
100120fe:	e8 1d 03 00 00       	call   0x10012420
10012103:	f3 0f 10 46 0c       	movss  xmm0,DWORD PTR [esi+0xc]
10012108:	83 c4 08             	add    esp,0x8
1001210b:	f3 0f 10 56 08       	movss  xmm2,DWORD PTR [esi+0x8]
10012110:	f3 0f 10 5e 10       	movss  xmm3,DWORD PTR [esi+0x10]
10012115:	f3 0f 5c 40 04       	subss  xmm0,DWORD PTR [eax+0x4]
1001211a:	f3 0f 5c 10          	subss  xmm2,DWORD PTR [eax]
1001211e:	f3 0f 5c 58 08       	subss  xmm3,DWORD PTR [eax+0x8]
10012123:	0f 28 c8             	movaps xmm1,xmm0
10012126:	f3 0f 11 44 24 1c    	movss  DWORD PTR [esp+0x1c],xmm0
1001212c:	f3 0f 59 c8          	mulss  xmm1,xmm0
10012130:	0f 28 c2             	movaps xmm0,xmm2
10012133:	f3 0f 59 c2          	mulss  xmm0,xmm2
10012137:	f3 0f 11 54 24 18    	movss  DWORD PTR [esp+0x18],xmm2
1001213d:	f3 0f 11 5c 24 20    	movss  DWORD PTR [esp+0x20],xmm3
10012143:	f3 0f 58 c8          	addss  xmm1,xmm0
10012147:	0f 28 c3             	movaps xmm0,xmm3
1001214a:	f3 0f 59 c3          	mulss  xmm0,xmm3
1001214e:	f3 0f 58 c8          	addss  xmm1,xmm0
10012152:	0f 5a c1             	cvtps2pd xmm0,xmm1
10012155:	0f 57 c9             	xorps  xmm1,xmm1
10012158:	66 0f 2e c8          	ucomisd xmm1,xmm0
1001215c:	77 06                	ja     0x10012164
1001215e:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
10012162:	eb 05                	jmp    0x10012169
10012164:	e8 27 9d 15 00       	call   0x1016be90
10012169:	f3 0f 10 0d 90 13 1a 	movss  xmm1,DWORD PTR ds:0x101a1390
10012170:	10 
10012171:	0f 57 d2             	xorps  xmm2,xmm2
10012174:	f2 0f 5a d0          	cvtsd2ss xmm2,xmm0
10012178:	0f 28 44 24 30       	movaps xmm0,XMMWORD PTR [esp+0x30]
1001217d:	0f 2e d0             	ucomiss xmm2,xmm0
10012180:	9f                   	lahf
10012181:	f6 c4 44             	test   ah,0x44
10012184:	7a 05                	jp     0x1001218b
10012186:	0f 28 d8             	movaps xmm3,xmm0
10012189:	eb 1c                	jmp    0x100121a7
1001218b:	f3 0f 5e ca          	divss  xmm1,xmm2
1001218f:	0f 28 c1             	movaps xmm0,xmm1
10012192:	0f 28 d9             	movaps xmm3,xmm1
10012195:	f3 0f 59 44 24 18    	mulss  xmm0,DWORD PTR [esp+0x18]
1001219b:	f3 0f 59 5c 24 1c    	mulss  xmm3,DWORD PTR [esp+0x1c]
100121a1:	f3 0f 59 4c 24 20    	mulss  xmm1,DWORD PTR [esp+0x20]
100121a7:	f3 0f 10 54 24 14    	movss  xmm2,DWORD PTR [esp+0x14]
100121ad:	f3 0f 59 c2          	mulss  xmm0,xmm2
100121b1:	f3 0f 59 da          	mulss  xmm3,xmm2
100121b5:	f3 0f 59 ca          	mulss  xmm1,xmm2
100121b9:	0f 14 c3             	unpcklps xmm0,xmm3
100121bc:	66 0f d6 46 20       	movq   QWORD PTR [esi+0x20],xmm0
100121c1:	f3 0f 11 4c 24 2c    	movss  DWORD PTR [esp+0x2c],xmm1
100121c7:	8b 44 24 2c          	mov    eax,DWORD PTR [esp+0x2c]
100121cb:	89 46 28             	mov    DWORD PTR [esi+0x28],eax
100121ce:	5f                   	pop    edi
100121cf:	5e                   	pop    esi
100121d0:	8b e5                	mov    esp,ebp
100121d2:	5d                   	pop    ebp
100121d3:	c2 04 00             	ret    0x4
