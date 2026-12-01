
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100c2150 <.text+0xc1150>:
100c2150:	55                   	push   ebp
100c2151:	8b ec                	mov    ebp,esp
100c2153:	83 e4 f8             	and    esp,0xfffffff8
100c2156:	83 ec 1c             	sub    esp,0x1c
100c2159:	53                   	push   ebx
100c215a:	8b d9                	mov    ebx,ecx
100c215c:	56                   	push   esi
100c215d:	57                   	push   edi
100c215e:	89 5c 24 10          	mov    DWORD PTR [esp+0x10],ebx
100c2162:	83 bb 4c 03 00 00 00 	cmp    DWORD PTR [ebx+0x34c],0x0
100c2169:	0f 84 c1 00 00 00    	je     0x100c2230
100c216f:	8d 8b 8c 01 00 00    	lea    ecx,[ebx+0x18c]
100c2175:	e8 06 56 f5 ff       	call   0x10017780
100c217a:	85 c0                	test   eax,eax
100c217c:	0f 84 ae 00 00 00    	je     0x100c2230
100c2182:	8b 83 4c 03 00 00    	mov    eax,DWORD PTR [ebx+0x34c]
100c2188:	83 b8 88 03 00 00 01 	cmp    DWORD PTR [eax+0x388],0x1
100c218f:	0f 85 9b 00 00 00    	jne    0x100c2230
100c2195:	8d 8b 8c 01 00 00    	lea    ecx,[ebx+0x18c]
100c219b:	e8 00 56 f5 ff       	call   0x100177a0
100c21a0:	8d 8b 8c 01 00 00    	lea    ecx,[ebx+0x18c]
100c21a6:	8b 70 04             	mov    esi,DWORD PTR [eax+0x4]
100c21a9:	e8 f2 55 f5 ff       	call   0x100177a0
100c21ae:	f3 0f 10 86 d0 00 00 	movss  xmm0,DWORD PTR [esi+0xd0]
100c21b5:	00 
100c21b6:	f3 0f 10 0d d8 1d 1a 	movss  xmm1,DWORD PTR ds:0x101a1dd8
100c21bd:	10 
100c21be:	8b 48 04             	mov    ecx,DWORD PTR [eax+0x4]
100c21c1:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
100c21c4:	f3 0f 58 81 c4 00 00 	addss  xmm0,DWORD PTR [ecx+0xc4]
100c21cb:	00 
100c21cc:	f3 0f 59 c1          	mulss  xmm0,xmm1
100c21d0:	f3 0f 5c 00          	subss  xmm0,DWORD PTR [eax]
100c21d4:	f3 0f 11 44 24 1c    	movss  DWORD PTR [esp+0x1c],xmm0
100c21da:	f3 0f 10 86 d4 00 00 	movss  xmm0,DWORD PTR [esi+0xd4]
100c21e1:	00 
100c21e2:	f3 0f 58 81 c8 00 00 	addss  xmm0,DWORD PTR [ecx+0xc8]
100c21e9:	00 
100c21ea:	f3 0f 59 c1          	mulss  xmm0,xmm1
100c21ee:	f3 0f 5c 40 04       	subss  xmm0,DWORD PTR [eax+0x4]
100c21f3:	f3 0f 11 44 24 20    	movss  DWORD PTR [esp+0x20],xmm0
100c21f9:	f3 0f 10 86 d8 00 00 	movss  xmm0,DWORD PTR [esi+0xd8]
100c2200:	00 
100c2201:	f3 0f 58 81 cc 00 00 	addss  xmm0,DWORD PTR [ecx+0xcc]
100c2208:	00 
100c2209:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100c220c:	8d 4c 24 1c          	lea    ecx,[esp+0x1c]
100c2210:	56                   	push   esi
100c2211:	f3 0f 59 c1          	mulss  xmm0,xmm1
100c2215:	f3 0f 5c 40 08       	subss  xmm0,DWORD PTR [eax+0x8]
100c221a:	f3 0f 11 44 24 28    	movss  DWORD PTR [esp+0x28],xmm0
100c2220:	e8 4b 5c f5 ff       	call   0x10017e70
100c2225:	8b c6                	mov    eax,esi
100c2227:	5f                   	pop    edi
100c2228:	5e                   	pop    esi
100c2229:	5b                   	pop    ebx
100c222a:	8b e5                	mov    esp,ebp
100c222c:	5d                   	pop    ebp
100c222d:	c2 08 00             	ret    0x8
100c2230:	81 c3 84 01 00 00    	add    ebx,0x184
100c2236:	8b cb                	mov    ecx,ebx
100c2238:	e8 43 55 f5 ff       	call   0x10017780
100c223d:	85 c0                	test   eax,eax
100c223f:	0f 84 19 01 00 00    	je     0x100c235e
100c2245:	8b cb                	mov    ecx,ebx
100c2247:	e8 54 55 f5 ff       	call   0x100177a0
100c224c:	8b cb                	mov    ecx,ebx
100c224e:	8b f0                	mov    esi,eax
100c2250:	e8 4b 55 f5 ff       	call   0x100177a0
100c2255:	8b 16                	mov    edx,DWORD PTR [esi]
100c2257:	8b ce                	mov    ecx,esi
100c2259:	8b 7d 0c             	mov    edi,DWORD PTR [ebp+0xc]
100c225c:	57                   	push   edi
100c225d:	8b 58 04             	mov    ebx,DWORD PTR [eax+0x4]
100c2260:	8d 44 24 20          	lea    eax,[esp+0x20]
100c2264:	50                   	push   eax
100c2265:	ff 92 08 01 00 00    	call   DWORD PTR [edx+0x108]
100c226b:	8b 4c 24 10          	mov    ecx,DWORD PTR [esp+0x10]
100c226f:	f3 0f 10 40 04       	movss  xmm0,DWORD PTR [eax+0x4]
100c2274:	f3 0f 5c 43 0c       	subss  xmm0,DWORD PTR [ebx+0xc]
100c2279:	f3 0f 10 18          	movss  xmm3,DWORD PTR [eax]
100c227d:	f3 0f 5c 5b 08       	subss  xmm3,DWORD PTR [ebx+0x8]
100c2282:	f3 0f 10 50 08       	movss  xmm2,DWORD PTR [eax+0x8]
100c2287:	f3 0f 5c 53 10       	subss  xmm2,DWORD PTR [ebx+0x10]
100c228c:	f3 0f 58 81 f8 02 00 	addss  xmm0,DWORD PTR [ecx+0x2f8]
100c2293:	00 
100c2294:	f3 0f 58 99 f4 02 00 	addss  xmm3,DWORD PTR [ecx+0x2f4]
100c229b:	00 
100c229c:	f3 0f 58 91 fc 02 00 	addss  xmm2,DWORD PTR [ecx+0x2fc]
100c22a3:	00 
100c22a4:	f3 0f 5c 47 04       	subss  xmm0,DWORD PTR [edi+0x4]
100c22a9:	f3 0f 5c 1f          	subss  xmm3,DWORD PTR [edi]
100c22ad:	f3 0f 5c 57 08       	subss  xmm2,DWORD PTR [edi+0x8]
100c22b2:	0f 28 c8             	movaps xmm1,xmm0
100c22b5:	f3 0f 11 44 24 14    	movss  DWORD PTR [esp+0x14],xmm0
100c22bb:	f3 0f 59 c8          	mulss  xmm1,xmm0
100c22bf:	0f 28 c3             	movaps xmm0,xmm3
100c22c2:	f3 0f 11 5c 24 18    	movss  DWORD PTR [esp+0x18],xmm3
100c22c8:	f3 0f 59 c3          	mulss  xmm0,xmm3
100c22cc:	f3 0f 11 54 24 10    	movss  DWORD PTR [esp+0x10],xmm2
100c22d2:	f3 0f 58 c8          	addss  xmm1,xmm0
100c22d6:	0f 28 c2             	movaps xmm0,xmm2
100c22d9:	f3 0f 59 c2          	mulss  xmm0,xmm2
100c22dd:	f3 0f 58 c8          	addss  xmm1,xmm0
100c22e1:	0f 5a c1             	cvtps2pd xmm0,xmm1
100c22e4:	0f 57 c9             	xorps  xmm1,xmm1
100c22e7:	66 0f 2e c8          	ucomisd xmm1,xmm0
100c22eb:	77 06                	ja     0x100c22f3
100c22ed:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
100c22f1:	eb 05                	jmp    0x100c22f8
100c22f3:	e8 98 9b 0a 00       	call   0x1016be90
100c22f8:	8b 4d 08             	mov    ecx,DWORD PTR [ebp+0x8]
100c22fb:	0f 57 d2             	xorps  xmm2,xmm2
100c22fe:	f2 0f 5a d0          	cvtsd2ss xmm2,xmm0
100c2302:	0f 57 c9             	xorps  xmm1,xmm1
100c2305:	0f 2e d1             	ucomiss xmm2,xmm1
100c2308:	9f                   	lahf
100c2309:	f6 c4 44             	test   ah,0x44
100c230c:	7a 0d                	jp     0x100c231b
100c230e:	f3 0f 10 15 90 13 1a 	movss  xmm2,DWORD PTR ds:0x101a1390
100c2315:	10 
100c2316:	0f 57 db             	xorps  xmm3,xmm3
100c2319:	eb 2a                	jmp    0x100c2345
100c231b:	f3 0f 10 05 90 13 1a 	movss  xmm0,DWORD PTR ds:0x101a1390
100c2322:	10 
100c2323:	f3 0f 5e c2          	divss  xmm0,xmm2
100c2327:	f3 0f 10 54 24 10    	movss  xmm2,DWORD PTR [esp+0x10]
100c232d:	f3 0f 10 4c 24 14    	movss  xmm1,DWORD PTR [esp+0x14]
100c2333:	f3 0f 10 5c 24 18    	movss  xmm3,DWORD PTR [esp+0x18]
100c2339:	f3 0f 59 d0          	mulss  xmm2,xmm0
100c233d:	f3 0f 59 c8          	mulss  xmm1,xmm0
100c2341:	f3 0f 59 d8          	mulss  xmm3,xmm0
100c2345:	f3 0f 11 19          	movss  DWORD PTR [ecx],xmm3
100c2349:	8b c1                	mov    eax,ecx
100c234b:	f3 0f 11 49 04       	movss  DWORD PTR [ecx+0x4],xmm1
100c2350:	f3 0f 11 51 08       	movss  DWORD PTR [ecx+0x8],xmm2
100c2355:	5f                   	pop    edi
100c2356:	5e                   	pop    esi
100c2357:	5b                   	pop    ebx
100c2358:	8b e5                	mov    esp,ebp
100c235a:	5d                   	pop    ebp
100c235b:	c2 08 00             	ret    0x8
100c235e:	8b 15 88 31 22 10    	mov    edx,DWORD PTR ds:0x10223188
100c2364:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
100c2367:	5f                   	pop    edi
100c2368:	5e                   	pop    esi
100c2369:	8b 4a 28             	mov    ecx,DWORD PTR [edx+0x28]
100c236c:	89 08                	mov    DWORD PTR [eax],ecx
100c236e:	8b 4a 2c             	mov    ecx,DWORD PTR [edx+0x2c]
100c2371:	89 48 04             	mov    DWORD PTR [eax+0x4],ecx
100c2374:	8b 4a 30             	mov    ecx,DWORD PTR [edx+0x30]
100c2377:	89 48 08             	mov    DWORD PTR [eax+0x8],ecx
100c237a:	5b                   	pop    ebx
100c237b:	8b e5                	mov    esp,ebp
100c237d:	5d                   	pop    ebp
100c237e:	c2 08 00             	ret    0x8
