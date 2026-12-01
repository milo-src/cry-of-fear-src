
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100411a0 <.text+0x401a0>:
100411a0:	55                   	push   ebp
100411a1:	8b ec                	mov    ebp,esp
100411a3:	83 e4 f8             	and    esp,0xfffffff8
100411a6:	83 ec 3c             	sub    esp,0x3c
100411a9:	53                   	push   ebx
100411aa:	56                   	push   esi
100411ab:	57                   	push   edi
100411ac:	8b f1                	mov    esi,ecx
100411ae:	e8 7d cd 07 00       	call   0x100bdf30
100411b3:	85 c0                	test   eax,eax
100411b5:	74 23                	je     0x100411da
100411b7:	68 70 fe 1a 10       	push   0x101afe70
100411bc:	6a 02                	push   0x2
100411be:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
100411c4:	83 c4 08             	add    esp,0x8
100411c7:	81 8e 80 01 00 00 00 	or     DWORD PTR [esi+0x180],0x40000000
100411ce:	00 00 40 
100411d1:	5f                   	pop    edi
100411d2:	5e                   	pop    esi
100411d3:	5b                   	pop    ebx
100411d4:	8b e5                	mov    esp,ebp
100411d6:	5d                   	pop    ebp
100411d7:	c2 04 00             	ret    0x4
100411da:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100411df:	f3 0f 10 86 10 02 00 	movss  xmm0,DWORD PTR [esi+0x210]
100411e6:	00 
100411e7:	0f 2f 00             	comiss xmm0,DWORD PTR [eax]
100411ea:	0f 87 12 05 00 00    	ja     0x10041702
100411f0:	f3 0f 10 86 f0 00 00 	movss  xmm0,DWORD PTR [esi+0xf0]
100411f7:	00 
100411f8:	33 db                	xor    ebx,ebx
100411fa:	0f 57 c9             	xorps  xmm1,xmm1
100411fd:	0f 2e c1             	ucomiss xmm0,xmm1
10041200:	9f                   	lahf
10041201:	f6 c4 44             	test   ah,0x44
10041204:	7a 12                	jp     0x10041218
10041206:	f3 0f 10 05 28 1f 1a 	movss  xmm0,DWORD PTR ds:0x101a1f28
1004120d:	10 
1004120e:	c7 86 f0 00 00 00 00 	mov    DWORD PTR [esi+0xf0],0x43480000
10041215:	00 48 43 
10041218:	f3 0f 59 45 08       	mulss  xmm0,DWORD PTR [ebp+0x8]
1004121d:	8b be bc 02 00 00    	mov    edi,DWORD PTR [esi+0x2bc]
10041223:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10041226:	03 ff                	add    edi,edi
10041228:	f3 0f 11 44 24 1c    	movss  DWORD PTR [esp+0x1c],xmm0
1004122e:	f3 0f 10 84 fe 3c 02 	movss  xmm0,DWORD PTR [esi+edi*8+0x23c]
10041235:	00 00 
10041237:	f3 0f 5c 40 0c       	subss  xmm0,DWORD PTR [eax+0xc]
1004123c:	f3 0f 10 94 fe 38 02 	movss  xmm2,DWORD PTR [esi+edi*8+0x238]
10041243:	00 00 
10041245:	f3 0f 5c 50 08       	subss  xmm2,DWORD PTR [eax+0x8]
1004124a:	f3 0f 10 9c fe 40 02 	movss  xmm3,DWORD PTR [esi+edi*8+0x240]
10041251:	00 00 
10041253:	f3 0f 5c 58 10       	subss  xmm3,DWORD PTR [eax+0x10]
10041258:	0f 28 c8             	movaps xmm1,xmm0
1004125b:	f3 0f 11 44 24 10    	movss  DWORD PTR [esp+0x10],xmm0
10041261:	f3 0f 59 c8          	mulss  xmm1,xmm0
10041265:	0f 28 c2             	movaps xmm0,xmm2
10041268:	f3 0f 11 54 24 18    	movss  DWORD PTR [esp+0x18],xmm2
1004126e:	f3 0f 59 c2          	mulss  xmm0,xmm2
10041272:	f3 0f 11 5c 24 20    	movss  DWORD PTR [esp+0x20],xmm3
10041278:	f3 0f 58 c8          	addss  xmm1,xmm0
1004127c:	0f 28 c3             	movaps xmm0,xmm3
1004127f:	f3 0f 59 c3          	mulss  xmm0,xmm3
10041283:	f3 0f 58 c8          	addss  xmm1,xmm0
10041287:	0f 5a c1             	cvtps2pd xmm0,xmm1
1004128a:	0f 57 c9             	xorps  xmm1,xmm1
1004128d:	66 0f 2e c8          	ucomisd xmm1,xmm0
10041291:	77 06                	ja     0x10041299
10041293:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
10041297:	eb 05                	jmp    0x1004129e
10041299:	e8 f2 ab 12 00       	call   0x1016be90
1004129e:	0f 57 c9             	xorps  xmm1,xmm1
100412a1:	f2 0f 5a c8          	cvtsd2ss xmm1,xmm0
100412a5:	0f 57 c0             	xorps  xmm0,xmm0
100412a8:	0f 2e c8             	ucomiss xmm1,xmm0
100412ab:	9f                   	lahf
100412ac:	f6 c4 44             	test   ah,0x44
100412af:	7a 12                	jp     0x100412c3
100412b1:	89 5c 24 30          	mov    DWORD PTR [esp+0x30],ebx
100412b5:	89 5c 24 34          	mov    DWORD PTR [esp+0x34],ebx
100412b9:	c7 44 24 38 00 00 80 	mov    DWORD PTR [esp+0x38],0x3f800000
100412c0:	3f 
100412c1:	eb 36                	jmp    0x100412f9
100412c3:	f3 0f 10 15 90 13 1a 	movss  xmm2,DWORD PTR ds:0x101a1390
100412ca:	10 
100412cb:	f3 0f 5e d1          	divss  xmm2,xmm1
100412cf:	0f 28 ca             	movaps xmm1,xmm2
100412d2:	0f 28 c2             	movaps xmm0,xmm2
100412d5:	f3 0f 59 4c 24 18    	mulss  xmm1,DWORD PTR [esp+0x18]
100412db:	f3 0f 59 44 24 10    	mulss  xmm0,DWORD PTR [esp+0x10]
100412e1:	f3 0f 59 54 24 20    	mulss  xmm2,DWORD PTR [esp+0x20]
100412e7:	f3 0f 11 4c 24 30    	movss  DWORD PTR [esp+0x30],xmm1
100412ed:	f3 0f 11 44 24 34    	movss  DWORD PTR [esp+0x34],xmm0
100412f3:	f3 0f 11 54 24 38    	movss  DWORD PTR [esp+0x38],xmm2
100412f9:	8b 44 24 38          	mov    eax,DWORD PTR [esp+0x38]
100412fd:	f3 0f 7e 44 24 30    	movq   xmm0,QWORD PTR [esp+0x30]
10041303:	89 44 24 2c          	mov    DWORD PTR [esp+0x2c],eax
10041307:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1004130a:	66 0f d6 44 24 24    	movq   QWORD PTR [esp+0x24],xmm0
10041310:	f3 0f 10 8c fe 38 02 	movss  xmm1,DWORD PTR [esi+edi*8+0x238]
10041317:	00 00 
10041319:	f3 0f 10 94 fe 3c 02 	movss  xmm2,DWORD PTR [esi+edi*8+0x23c]
10041320:	00 00 
10041322:	f3 0f 5c 50 0c       	subss  xmm2,DWORD PTR [eax+0xc]
10041327:	f3 0f 5c 48 08       	subss  xmm1,DWORD PTR [eax+0x8]
1004132c:	f3 0f 10 84 fe 40 02 	movss  xmm0,DWORD PTR [esi+edi*8+0x240]
10041333:	00 00 
10041335:	f3 0f 5c 40 10       	subss  xmm0,DWORD PTR [eax+0x10]
1004133a:	f3 0f 59 d2          	mulss  xmm2,xmm2
1004133e:	f3 0f 59 c9          	mulss  xmm1,xmm1
10041342:	f3 0f 59 c0          	mulss  xmm0,xmm0
10041346:	f3 0f 58 d1          	addss  xmm2,xmm1
1004134a:	0f 57 c9             	xorps  xmm1,xmm1
1004134d:	f3 0f 58 d0          	addss  xmm2,xmm0
10041351:	0f 5a c2             	cvtps2pd xmm0,xmm2
10041354:	66 0f 2e c8          	ucomisd xmm1,xmm0
10041358:	77 06                	ja     0x10041360
1004135a:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
1004135e:	eb 05                	jmp    0x10041365
10041360:	e8 2b ab 12 00       	call   0x1016be90
10041365:	8b 84 fe 44 02 00 00 	mov    eax,DWORD PTR [esi+edi*8+0x244]
1004136c:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
10041370:	25 7f fe ff ff       	and    eax,0xfffffe7f
10041375:	f3 0f 11 44 24 10    	movss  DWORD PTR [esp+0x10],xmm0
1004137b:	0f 28 c8             	movaps xmm1,xmm0
1004137e:	f3 0f 5d 0d 28 1f 1a 	minss  xmm1,DWORD PTR ds:0x101a1f28
10041385:	10 
10041386:	f3 0f 11 4c 24 18    	movss  DWORD PTR [esp+0x18],xmm1
1004138c:	83 f8 02             	cmp    eax,0x2
1004138f:	75 08                	jne    0x10041399
10041391:	8d 8e 84 01 00 00    	lea    ecx,[esi+0x184]
10041397:	eb 0b                	jmp    0x100413a4
10041399:	83 f8 01             	cmp    eax,0x1
1004139c:	75 13                	jne    0x100413b1
1004139e:	8d 8e 8c 01 00 00    	lea    ecx,[esi+0x18c]
100413a4:	e8 e7 63 fd ff       	call   0x10017790
100413a9:	f3 0f 10 4c 24 18    	movss  xmm1,DWORD PTR [esp+0x18]
100413af:	8b d8                	mov    ebx,eax
100413b1:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100413b4:	8d 54 24 14          	lea    edx,[esp+0x14]
100413b8:	f3 0f 10 44 24 24    	movss  xmm0,DWORD PTR [esp+0x24]
100413be:	83 c1 08             	add    ecx,0x8
100413c1:	f3 0f 10 5c 24 28    	movss  xmm3,DWORD PTR [esp+0x28]
100413c7:	f3 0f 10 64 24 2c    	movss  xmm4,DWORD PTR [esp+0x2c]
100413cd:	8b 06                	mov    eax,DWORD PTR [esi]
100413cf:	f3 0f 59 c1          	mulss  xmm0,xmm1
100413d3:	c7 44 24 14 00 00 00 	mov    DWORD PTR [esp+0x14],0x0
100413da:	00 
100413db:	f3 0f 10 11          	movss  xmm2,DWORD PTR [ecx]
100413df:	f3 0f 59 e1          	mulss  xmm4,xmm1
100413e3:	52                   	push   edx
100413e4:	f3 0f 59 d9          	mulss  xmm3,xmm1
100413e8:	f3 0f 58 d0          	addss  xmm2,xmm0
100413ec:	8d 54 24 34          	lea    edx,[esp+0x34]
100413f0:	f3 0f 10 49 04       	movss  xmm1,DWORD PTR [ecx+0x4]
100413f5:	f3 0f 10 41 08       	movss  xmm0,DWORD PTR [ecx+0x8]
100413fa:	53                   	push   ebx
100413fb:	f3 0f 58 cb          	addss  xmm1,xmm3
100413ff:	f3 0f 11 54 24 38    	movss  DWORD PTR [esp+0x38],xmm2
10041405:	f3 0f 58 c4          	addss  xmm0,xmm4
10041409:	52                   	push   edx
1004140a:	51                   	push   ecx
1004140b:	8b ce                	mov    ecx,esi
1004140d:	f3 0f 11 4c 24 44    	movss  DWORD PTR [esp+0x44],xmm1
10041413:	f3 0f 11 44 24 48    	movss  DWORD PTR [esp+0x48],xmm0
10041419:	ff 90 58 01 00 00    	call   DWORD PTR [eax+0x158]
1004141f:	83 f8 02             	cmp    eax,0x2
10041422:	0f 84 30 01 00 00    	je     0x10041558
10041428:	8b 06                	mov    eax,DWORD PTR [esi]
1004142a:	8b ce                	mov    ecx,esi
1004142c:	ff 90 6c 01 00 00    	call   DWORD PTR [eax+0x16c]
10041432:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10041437:	8b 40 74             	mov    eax,DWORD PTR [eax+0x74]
1004143a:	85 c0                	test   eax,eax
1004143c:	75 12                	jne    0x10041450
1004143e:	50                   	push   eax
1004143f:	ff 15 5c 30 22 10    	call   DWORD PTR ds:0x1022305c
10041445:	83 c4 04             	add    esp,0x4
10041448:	85 c0                	test   eax,eax
1004144a:	0f 84 9a 00 00 00    	je     0x100414ea
10041450:	8b 78 7c             	mov    edi,DWORD PTR [eax+0x7c]
10041453:	85 ff                	test   edi,edi
10041455:	0f 84 8f 00 00 00    	je     0x100414ea
1004145b:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1004145e:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10041464:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10041467:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1004146d:	e8 0e 56 fd ff       	call   0x10016a80
10041472:	f3 0f 10 86 c0 02 00 	movss  xmm0,DWORD PTR [esi+0x2c0]
10041479:	00 
1004147a:	0f 57 c9             	xorps  xmm1,xmm1
1004147d:	83 c4 08             	add    esp,0x8
10041480:	0f 2f c1             	comiss xmm0,xmm1
10041483:	76 65                	jbe    0x100414ea
10041485:	8b 07                	mov    eax,DWORD PTR [edi]
10041487:	8b cf                	mov    ecx,edi
10041489:	ff 90 9c 00 00 00    	call   DWORD PTR [eax+0x9c]
1004148f:	85 c0                	test   eax,eax
10041491:	74 57                	je     0x100414ea
10041493:	8b 07                	mov    eax,DWORD PTR [edi]
10041495:	8b cf                	mov    ecx,edi
10041497:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
1004149d:	85 c0                	test   eax,eax
1004149f:	75 49                	jne    0x100414ea
100414a1:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100414a6:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
100414aa:	0f 28 c1             	movaps xmm0,xmm1
100414ad:	f3 0f 5c 86 10 02 00 	subss  xmm0,DWORD PTR [esi+0x210]
100414b4:	00 
100414b5:	0f 2f 05 a0 1e 1a 10 	comiss xmm0,DWORD PTR ds:0x101a1ea0
100414bc:	76 2c                	jbe    0x100414ea
100414be:	f3 0f 10 86 f0 00 00 	movss  xmm0,DWORD PTR [esi+0xf0]
100414c5:	00 
100414c6:	0f 2f 44 24 14       	comiss xmm0,DWORD PTR [esp+0x14]
100414cb:	0f 86 87 00 00 00    	jbe    0x10041558
100414d1:	f3 0f 58 8e c0 02 00 	addss  xmm1,DWORD PTR [esi+0x2c0]
100414d8:	00 
100414d9:	f3 0f 11 8e 10 02 00 	movss  DWORD PTR [esi+0x210],xmm1
100414e0:	00 
100414e1:	5f                   	pop    edi
100414e2:	5e                   	pop    esi
100414e3:	5b                   	pop    ebx
100414e4:	8b e5                	mov    esp,ebp
100414e6:	5d                   	pop    ebp
100414e7:	c2 04 00             	ret    0x4
100414ea:	f3 0f 10 44 24 14    	movss  xmm0,DWORD PTR [esp+0x14]
100414f0:	8d 44 24 3c          	lea    eax,[esp+0x3c]
100414f4:	8b 16                	mov    edx,DWORD PTR [esi]
100414f6:	50                   	push   eax
100414f7:	8b 86 bc 02 00 00    	mov    eax,DWORD PTR [esi+0x2bc]
100414fd:	c1 e0 04             	shl    eax,0x4
10041500:	53                   	push   ebx
10041501:	51                   	push   ecx
10041502:	05 38 02 00 00       	add    eax,0x238
10041507:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1004150c:	03 c6                	add    eax,esi
1004150e:	8b ce                	mov    ecx,esi
10041510:	50                   	push   eax
10041511:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10041514:	83 c0 08             	add    eax,0x8
10041517:	50                   	push   eax
10041518:	ff 92 bc 01 00 00    	call   DWORD PTR [edx+0x1bc]
1004151e:	85 c0                	test   eax,eax
10041520:	74 74                	je     0x10041596
10041522:	f3 0f 10 44 24 3c    	movss  xmm0,DWORD PTR [esp+0x3c]
10041528:	8b ce                	mov    ecx,esi
1004152a:	6a 08                	push   0x8
1004152c:	83 ec 0c             	sub    esp,0xc
1004152f:	8b c4                	mov    eax,esp
10041531:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
10041535:	f3 0f 10 44 24 50    	movss  xmm0,DWORD PTR [esp+0x50]
1004153b:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
10041540:	f3 0f 10 44 24 54    	movss  xmm0,DWORD PTR [esp+0x54]
10041546:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
1004154b:	e8 70 e3 07 00       	call   0x100bf8c0
10041550:	53                   	push   ebx
10041551:	8b ce                	mov    ecx,esi
10041553:	e8 78 05 08 00       	call   0x100c1ad0
10041558:	8b 06                	mov    eax,DWORD PTR [esi]
1004155a:	f3 0f 10 44 24 1c    	movss  xmm0,DWORD PTR [esp+0x1c]
10041560:	f3 0f 10 4c 24 18    	movss  xmm1,DWORD PTR [esp+0x18]
10041566:	0f 2f c1             	comiss xmm0,xmm1
10041569:	8b 80 60 01 00 00    	mov    eax,DWORD PTR [eax+0x160]
1004156f:	51                   	push   ecx
10041570:	8d 4c 24 28          	lea    ecx,[esp+0x28]
10041574:	f3 0f 10 96 f0 00 00 	movss  xmm2,DWORD PTR [esi+0xf0]
1004157b:	00 
1004157c:	0f 86 a0 00 00 00    	jbe    0x10041622
10041582:	f3 0f 5e ca          	divss  xmm1,xmm2
10041586:	f3 0f 11 0c 24       	movss  DWORD PTR [esp],xmm1
1004158b:	51                   	push   ecx
1004158c:	53                   	push   ebx
1004158d:	8b ce                	mov    ecx,esi
1004158f:	ff d0                	call   eax
10041591:	e9 bb 00 00 00       	jmp    0x10041651
10041596:	68 90 fe 1a 10       	push   0x101afe90
1004159b:	6a 02                	push   0x2
1004159d:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
100415a3:	8b 06                	mov    eax,DWORD PTR [esi]
100415a5:	83 c4 08             	add    esp,0x8
100415a8:	8b ce                	mov    ecx,esi
100415aa:	ff 90 6c 01 00 00    	call   DWORD PTR [eax+0x16c]
100415b0:	f3 0f 10 86 c0 02 00 	movss  xmm0,DWORD PTR [esi+0x2c0]
100415b7:	00 
100415b8:	0f 57 c9             	xorps  xmm1,xmm1
100415bb:	0f 2f c1             	comiss xmm0,xmm1
100415be:	76 3f                	jbe    0x100415ff
100415c0:	8b ce                	mov    ecx,esi
100415c2:	e8 e9 c7 07 00       	call   0x100bddb0
100415c7:	f3 0f 10 8e c0 02 00 	movss  xmm1,DWORD PTR [esi+0x2c0]
100415ce:	00 
100415cf:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100415d4:	0f 5a c9             	cvtps2pd xmm1,xmm1
100415d7:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100415db:	f2 0f 59 0d 48 1e 1a 	mulsd  xmm1,QWORD PTR ds:0x101a1e48
100415e2:	10 
100415e3:	0f 5a c0             	cvtps2pd xmm0,xmm0
100415e6:	f2 0f 58 c8          	addsd  xmm1,xmm0
100415ea:	66 0f 5a c1          	cvtpd2ps xmm0,xmm1
100415ee:	f3 0f 11 86 10 02 00 	movss  DWORD PTR [esi+0x210],xmm0
100415f5:	00 
100415f6:	5f                   	pop    edi
100415f7:	5e                   	pop    esi
100415f8:	5b                   	pop    ebx
100415f9:	8b e5                	mov    esp,ebp
100415fb:	5d                   	pop    ebp
100415fc:	c2 04 00             	ret    0x4
100415ff:	81 8e 80 01 00 00 00 	or     DWORD PTR [esi+0x180],0x40000000
10041606:	00 00 40 
10041609:	68 a8 fe 1a 10       	push   0x101afea8
1004160e:	6a 02                	push   0x2
10041610:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
10041616:	83 c4 08             	add    esp,0x8
10041619:	5f                   	pop    edi
1004161a:	5e                   	pop    esi
1004161b:	5b                   	pop    ebx
1004161c:	8b e5                	mov    esp,ebp
1004161e:	5d                   	pop    ebp
1004161f:	c2 04 00             	ret    0x4
10041622:	f3 0f 5e c2          	divss  xmm0,xmm2
10041626:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1004162b:	51                   	push   ecx
1004162c:	53                   	push   ebx
1004162d:	8b ce                	mov    ecx,esi
1004162f:	ff d0                	call   eax
10041631:	f3 0f 10 44 24 10    	movss  xmm0,DWORD PTR [esp+0x10]
10041637:	f3 0f 5c 44 24 1c    	subss  xmm0,DWORD PTR [esp+0x1c]
1004163d:	8b 06                	mov    eax,DWORD PTR [esi]
1004163f:	51                   	push   ecx
10041640:	8b ce                	mov    ecx,esi
10041642:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10041647:	ff 90 64 01 00 00    	call   DWORD PTR [eax+0x164]
1004164d:	85 c0                	test   eax,eax
1004164f:	74 13                	je     0x10041664
10041651:	f3 0f 10 44 24 10    	movss  xmm0,DWORD PTR [esp+0x10]
10041657:	51                   	push   ecx
10041658:	8b ce                	mov    ecx,esi
1004165a:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1004165f:	e8 2c ac 07 00       	call   0x100bc290
10041664:	83 be b8 02 00 00 00 	cmp    DWORD PTR [esi+0x2b8],0x0
1004166b:	75 11                	jne    0x1004167e
1004166d:	8b 06                	mov    eax,DWORD PTR [esi]
1004166f:	8b ce                	mov    ecx,esi
10041671:	ff 90 6c 01 00 00    	call   DWORD PTR [eax+0x16c]
10041677:	8b ce                	mov    ecx,esi
10041679:	e8 f2 03 08 00       	call   0x100c1a70
1004167e:	f3 0f 10 05 c4 fe 1a 	movss  xmm0,DWORD PTR ds:0x101afec4
10041685:	10 
10041686:	0f 2f 44 24 10       	comiss xmm0,DWORD PTR [esp+0x10]
1004168b:	76 29                	jbe    0x100416b6
1004168d:	33 c9                	xor    ecx,ecx
1004168f:	83 be b8 02 00 00 02 	cmp    DWORD PTR [esi+0x2b8],0x2
10041696:	0f 95 c1             	setne  cl
10041699:	8d 0c cd 84 01 00 00 	lea    ecx,[ecx*8+0x184]
100416a0:	03 ce                	add    ecx,esi
100416a2:	e8 e9 60 fd ff       	call   0x10017790
100416a7:	50                   	push   eax
100416a8:	8b ce                	mov    ecx,esi
100416aa:	e8 21 04 08 00       	call   0x100c1ad0
100416af:	8b ce                	mov    ecx,esi
100416b1:	e8 fa c6 07 00       	call   0x100bddb0
100416b6:	f3 0f 10 86 f0 00 00 	movss  xmm0,DWORD PTR [esi+0xf0]
100416bd:	00 
100416be:	8d 44 24 24          	lea    eax,[esp+0x24]
100416c2:	50                   	push   eax
100416c3:	50                   	push   eax
100416c4:	f3 0f 11 44 24 28    	movss  DWORD PTR [esp+0x28],xmm0
100416ca:	f3 0f 10 44 24 18    	movss  xmm0,DWORD PTR [esp+0x18]
100416d0:	51                   	push   ecx
100416d1:	8b ce                	mov    ecx,esi
100416d3:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100416d8:	e8 93 f1 ff ff       	call   0x10040870
100416dd:	f3 0f 10 86 f0 00 00 	movss  xmm0,DWORD PTR [esi+0xf0]
100416e4:	00 
100416e5:	83 ec 08             	sub    esp,0x8
100416e8:	8b ce                	mov    ecx,esi
100416ea:	d9 5c 24 04          	fstp   DWORD PTR [esp+0x4]
100416ee:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100416f3:	e8 d8 f0 ff ff       	call   0x100407d0
100416f8:	d8 44 24 20          	fadd   DWORD PTR [esp+0x20]
100416fc:	d9 9e f0 00 00 00    	fstp   DWORD PTR [esi+0xf0]
10041702:	5f                   	pop    edi
10041703:	5e                   	pop    esi
10041704:	5b                   	pop    ebx
10041705:	8b e5                	mov    esp,ebp
10041707:	5d                   	pop    ebp
10041708:	c2 04 00             	ret    0x4
