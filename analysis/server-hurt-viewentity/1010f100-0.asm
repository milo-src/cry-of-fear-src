
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1010f100 <.text+0x10e100>:
1010f100:	55                   	push   ebp
1010f101:	8b ec                	mov    ebp,esp
1010f103:	83 e4 f8             	and    esp,0xfffffff8
1010f106:	83 ec 24             	sub    esp,0x24
1010f109:	f3 0f 10 1d d8 1d 1a 	movss  xmm3,DWORD PTR ds:0x101a1dd8
1010f110:	10 
1010f111:	53                   	push   ebx
1010f112:	8b d9                	mov    ebx,ecx
1010f114:	56                   	push   esi
1010f115:	57                   	push   edi
1010f116:	89 5c 24 0c          	mov    DWORD PTR [esp+0xc],ebx
1010f11a:	8b 53 04             	mov    edx,DWORD PTR [ebx+0x4]
1010f11d:	f3 0f 7e 42 08       	movq   xmm0,QWORD PTR [edx+0x8]
1010f122:	f3 0f 10 92 d0 00 00 	movss  xmm2,DWORD PTR [edx+0xd0]
1010f129:	00 
1010f12a:	f3 0f 58 92 c4 00 00 	addss  xmm2,DWORD PTR [edx+0xc4]
1010f131:	00 
1010f132:	f3 0f 10 8a d4 00 00 	movss  xmm1,DWORD PTR [edx+0xd4]
1010f139:	00 
1010f13a:	f3 0f 58 8a c8 00 00 	addss  xmm1,DWORD PTR [edx+0xc8]
1010f141:	00 
1010f142:	8b 72 10             	mov    esi,DWORD PTR [edx+0x10]
1010f145:	8b ba 80 01 00 00    	mov    edi,DWORD PTR [edx+0x180]
1010f14b:	66 0f d6 44 24 10    	movq   QWORD PTR [esp+0x10],xmm0
1010f151:	f3 0f 7e 82 78 01 00 	movq   xmm0,QWORD PTR [edx+0x178]
1010f158:	00 
1010f159:	66 0f d6 44 24 18    	movq   QWORD PTR [esp+0x18],xmm0
1010f15f:	f3 0f 10 82 d8 00 00 	movss  xmm0,DWORD PTR [edx+0xd8]
1010f166:	00 
1010f167:	f3 0f 58 82 cc 00 00 	addss  xmm0,DWORD PTR [edx+0xcc]
1010f16e:	00 
1010f16f:	f3 0f 59 d3          	mulss  xmm2,xmm3
1010f173:	f3 0f 59 cb          	mulss  xmm1,xmm3
1010f177:	f3 0f 59 c3          	mulss  xmm0,xmm3
1010f17b:	0f 14 d1             	unpcklps xmm2,xmm1
1010f17e:	0f 57 c9             	xorps  xmm1,xmm1
1010f181:	66 0f d6 52 08       	movq   QWORD PTR [edx+0x8],xmm2
1010f186:	f3 0f 11 44 24 2c    	movss  DWORD PTR [esp+0x2c],xmm0
1010f18c:	8b 44 24 2c          	mov    eax,DWORD PTR [esp+0x2c]
1010f190:	89 42 10             	mov    DWORD PTR [edx+0x10],eax
1010f193:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
1010f196:	f3 0f 10 99 78 01 00 	movss  xmm3,DWORD PTR [ecx+0x178]
1010f19d:	00 
1010f19e:	f3 0f 10 91 7c 01 00 	movss  xmm2,DWORD PTR [ecx+0x17c]
1010f1a5:	00 
1010f1a6:	f3 0f 10 81 80 01 00 	movss  xmm0,DWORD PTR [ecx+0x180]
1010f1ad:	00 
1010f1ae:	f3 0f 59 d9          	mulss  xmm3,xmm1
1010f1b2:	f3 0f 59 d1          	mulss  xmm2,xmm1
1010f1b6:	f3 0f 59 c1          	mulss  xmm0,xmm1
1010f1ba:	0f 14 da             	unpcklps xmm3,xmm2
1010f1bd:	66 0f d6 99 78 01 00 	movq   QWORD PTR [ecx+0x178],xmm3
1010f1c4:	00 
1010f1c5:	f3 0f 11 44 24 2c    	movss  DWORD PTR [esp+0x2c],xmm0
1010f1cb:	8b 44 24 2c          	mov    eax,DWORD PTR [esp+0x2c]
1010f1cf:	89 81 80 01 00 00    	mov    DWORD PTR [ecx+0x180],eax
1010f1d5:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
1010f1d8:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1010f1de:	ff 15 8c 2f 22 10    	call   DWORD PTR ds:0x10222f8c
1010f1e4:	8b 4c 24 10          	mov    ecx,DWORD PTR [esp+0x10]
1010f1e8:	8b d8                	mov    ebx,eax
1010f1ea:	f3 0f 7e 44 24 14    	movq   xmm0,QWORD PTR [esp+0x14]
1010f1f0:	83 c4 04             	add    esp,0x4
1010f1f3:	8b 49 04             	mov    ecx,DWORD PTR [ecx+0x4]
1010f1f6:	66 0f d6 41 08       	movq   QWORD PTR [ecx+0x8],xmm0
1010f1fb:	f3 0f 7e 44 24 18    	movq   xmm0,QWORD PTR [esp+0x18]
1010f201:	89 71 10             	mov    DWORD PTR [ecx+0x10],esi
1010f204:	8b 74 24 0c          	mov    esi,DWORD PTR [esp+0xc]
1010f208:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1010f20b:	81 c1 78 01 00 00    	add    ecx,0x178
1010f211:	66 0f d6 01          	movq   QWORD PTR [ecx],xmm0
1010f215:	89 79 08             	mov    DWORD PTR [ecx+0x8],edi
1010f218:	85 db                	test   ebx,ebx
1010f21a:	0f 84 f9 00 00 00    	je     0x1010f319
1010f220:	53                   	push   ebx
1010f221:	ff 15 60 30 22 10    	call   DWORD PTR ds:0x10223060
1010f227:	83 c4 04             	add    esp,0x4
1010f22a:	85 c0                	test   eax,eax
1010f22c:	0f 84 e7 00 00 00    	je     0x1010f319
1010f232:	8d 83 80 00 00 00    	lea    eax,[ebx+0x80]
1010f238:	50                   	push   eax
1010f239:	e8 a2 33 f0 ff       	call   0x100125e0
1010f23e:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1010f241:	83 c4 04             	add    esp,0x4
1010f244:	f3 0f 10 83 44 01 00 	movss  xmm0,DWORD PTR [ebx+0x144]
1010f24b:	00 
1010f24c:	8b f8                	mov    edi,eax
1010f24e:	f3 0f 58 83 50 01 00 	addss  xmm0,DWORD PTR [ebx+0x150]
1010f255:	00 
1010f256:	f3 0f 10 25 d8 1d 1a 	movss  xmm4,DWORD PTR ds:0x101a1dd8
1010f25d:	10 
1010f25e:	f3 0f 10 99 d0 00 00 	movss  xmm3,DWORD PTR [ecx+0xd0]
1010f265:	00 
1010f266:	f3 0f 58 99 c4 00 00 	addss  xmm3,DWORD PTR [ecx+0xc4]
1010f26d:	00 
1010f26e:	f3 0f 10 91 d4 00 00 	movss  xmm2,DWORD PTR [ecx+0xd4]
1010f275:	00 
1010f276:	f3 0f 58 91 c8 00 00 	addss  xmm2,DWORD PTR [ecx+0xc8]
1010f27d:	00 
1010f27e:	f3 0f 10 89 d8 00 00 	movss  xmm1,DWORD PTR [ecx+0xd8]
1010f285:	00 
1010f286:	f3 0f 58 89 cc 00 00 	addss  xmm1,DWORD PTR [ecx+0xcc]
1010f28d:	00 
1010f28e:	f3 0f 59 c4          	mulss  xmm0,xmm4
1010f292:	f3 0f 59 dc          	mulss  xmm3,xmm4
1010f296:	f3 0f 59 d4          	mulss  xmm2,xmm4
1010f29a:	f3 0f 5c d8          	subss  xmm3,xmm0
1010f29e:	f3 0f 59 cc          	mulss  xmm1,xmm4
1010f2a2:	f3 0f 10 83 48 01 00 	movss  xmm0,DWORD PTR [ebx+0x148]
1010f2a9:	00 
1010f2aa:	f3 0f 58 83 54 01 00 	addss  xmm0,DWORD PTR [ebx+0x154]
1010f2b1:	00 
1010f2b2:	f3 0f 59 db          	mulss  xmm3,xmm3
1010f2b6:	f3 0f 59 c4          	mulss  xmm0,xmm4
1010f2ba:	f3 0f 5c d0          	subss  xmm2,xmm0
1010f2be:	f3 0f 10 83 4c 01 00 	movss  xmm0,DWORD PTR [ebx+0x14c]
1010f2c5:	00 
1010f2c6:	f3 0f 58 83 58 01 00 	addss  xmm0,DWORD PTR [ebx+0x158]
1010f2cd:	00 
1010f2ce:	f3 0f 59 d2          	mulss  xmm2,xmm2
1010f2d2:	f3 0f 59 c4          	mulss  xmm0,xmm4
1010f2d6:	f3 0f 58 d3          	addss  xmm2,xmm3
1010f2da:	f3 0f 5c c8          	subss  xmm1,xmm0
1010f2de:	f3 0f 59 c9          	mulss  xmm1,xmm1
1010f2e2:	f3 0f 58 d1          	addss  xmm2,xmm1
1010f2e6:	0f 57 c9             	xorps  xmm1,xmm1
1010f2e9:	0f 5a c2             	cvtps2pd xmm0,xmm2
1010f2ec:	66 0f 2e c8          	ucomisd xmm1,xmm0
1010f2f0:	77 06                	ja     0x1010f2f8
1010f2f2:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
1010f2f6:	eb 05                	jmp    0x1010f2fd
1010f2f8:	e8 93 cb 05 00       	call   0x1016be90
1010f2fd:	0f 57 c9             	xorps  xmm1,xmm1
1010f300:	f2 0f 5a c8          	cvtsd2ss xmm1,xmm0
1010f304:	f3 0f 10 87 a0 24 00 	movss  xmm0,DWORD PTR [edi+0x24a0]
1010f30b:	00 
1010f30c:	0f 2f c1             	comiss xmm0,xmm1
1010f30f:	72 08                	jb     0x1010f319
1010f311:	f3 0f 11 8f a0 24 00 	movss  DWORD PTR [edi+0x24a0],xmm1
1010f318:	00 
1010f319:	8b 06                	mov    eax,DWORD PTR [esi]
1010f31b:	51                   	push   ecx
1010f31c:	8b ce                	mov    ecx,esi
1010f31e:	c7 04 24 00 00 80 3e 	mov    DWORD PTR [esp],0x3e800000
1010f325:	ff 50 08             	call   DWORD PTR [eax+0x8]
1010f328:	5f                   	pop    edi
1010f329:	5e                   	pop    esi
1010f32a:	5b                   	pop    ebx
1010f32b:	8b e5                	mov    esp,ebp
1010f32d:	5d                   	pop    ebp
1010f32e:	c3                   	ret
