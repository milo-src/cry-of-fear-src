
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1007c440 <.text+0x7b440>:
1007c440:	55                   	push   ebp
1007c441:	8b ec                	mov    ebp,esp
1007c443:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007c448:	83 ec 18             	sub    esp,0x18
1007c44b:	57                   	push   edi
1007c44c:	8b f9                	mov    edi,ecx
1007c44e:	f3 0f 10 87 00 01 00 	movss  xmm0,DWORD PTR [edi+0x100]
1007c455:	00 
1007c456:	0f 2f 00             	comiss xmm0,DWORD PTR [eax]
1007c459:	76 12                	jbe    0x1007c46d
1007c45b:	8b 07                	mov    eax,DWORD PTR [edi]
1007c45d:	51                   	push   ecx
1007c45e:	c7 04 24 cd cc cc 3d 	mov    DWORD PTR [esp],0x3dcccccd
1007c465:	ff 50 08             	call   DWORD PTR [eax+0x8]
1007c468:	5f                   	pop    edi
1007c469:	8b e5                	mov    esp,ebp
1007c46b:	5d                   	pop    ebp
1007c46c:	c3                   	ret
1007c46d:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1007c470:	56                   	push   esi
1007c471:	6a 01                	push   0x1
1007c473:	f3 0f 10 50 10       	movss  xmm2,DWORD PTR [eax+0x10]
1007c478:	f3 0f 10 48 0c       	movss  xmm1,DWORD PTR [eax+0xc]
1007c47d:	f3 0f 10 40 08       	movss  xmm0,DWORD PTR [eax+0x8]
1007c482:	8d 45 f4             	lea    eax,[ebp-0xc]
1007c485:	f3 0f 58 15 b8 1e 1a 	addss  xmm2,DWORD PTR ds:0x101a1eb8
1007c48c:	10 
1007c48d:	50                   	push   eax
1007c48e:	68 8c c3 1b 10       	push   0x101bc38c
1007c493:	f3 0f 11 45 f4       	movss  DWORD PTR [ebp-0xc],xmm0
1007c498:	f3 0f 11 4d f8       	movss  DWORD PTR [ebp-0x8],xmm1
1007c49d:	f3 0f 11 55 fc       	movss  DWORD PTR [ebp-0x4],xmm2
1007c4a2:	e8 59 2f 02 00       	call   0x1009f400
1007c4a7:	8b f0                	mov    esi,eax
1007c4a9:	c7 44 24 08 00 00 00 	mov    DWORD PTR [esp+0x8],0x0
1007c4b0:	00 
1007c4b1:	83 c4 08             	add    esp,0x8
1007c4b4:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1007c4b7:	c7 81 48 01 00 00 cd 	mov    DWORD PTR [ecx+0x148],0x3dcccccd
1007c4be:	cc cc 3d 
1007c4c1:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1007c4c4:	c7 46 78 60 26 09 10 	mov    DWORD PTR [esi+0x78],0x10092660
1007c4cb:	c7 81 3c 01 00 00 00 	mov    DWORD PTR [ecx+0x13c],0x41200000
1007c4d2:	00 20 41 
1007c4d5:	8b ce                	mov    ecx,esi
1007c4d7:	f3 0f 10 86 e0 00 00 	movss  xmm0,DWORD PTR [esi+0xe0]
1007c4de:	00 
1007c4df:	f3 0f 5e 05 e0 1e 1a 	divss  xmm0,DWORD PTR ds:0x101a1ee0
1007c4e6:	10 
1007c4e7:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007c4ec:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
1007c4f0:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007c4f3:	f3 0f 11 80 e8 01 00 	movss  DWORD PTR [eax+0x1e8],xmm0
1007c4fa:	00 
1007c4fb:	8b 06                	mov    eax,DWORD PTR [esi]
1007c4fd:	ff 50 08             	call   DWORD PTR [eax+0x8]
1007c500:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007c503:	c7 80 4c 01 00 00 05 	mov    DWORD PTR [eax+0x14c],0x5
1007c50a:	00 00 00 
1007c50d:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007c510:	c7 80 54 01 00 00 00 	mov    DWORD PTR [eax+0x154],0x43400000
1007c517:	00 40 43 
1007c51a:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007c51d:	c7 80 58 01 00 00 00 	mov    DWORD PTR [eax+0x158],0x0
1007c524:	00 00 00 
1007c527:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007c52a:	c7 80 5c 01 00 00 00 	mov    DWORD PTR [eax+0x15c],0x0
1007c531:	00 00 00 
1007c534:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007c537:	c7 80 50 01 00 00 00 	mov    DWORD PTR [eax+0x150],0x437f0000
1007c53e:	00 7f 43 
1007c541:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007c544:	c7 80 60 01 00 00 00 	mov    DWORD PTR [eax+0x160],0x0
1007c54b:	00 00 00 
1007c54e:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1007c551:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1007c554:	83 c1 08             	add    ecx,0x8
1007c557:	51                   	push   ecx
1007c558:	f3 0f 10 40 10       	movss  xmm0,DWORD PTR [eax+0x10]
1007c55d:	f3 0f 10 50 08       	movss  xmm2,DWORD PTR [eax+0x8]
1007c562:	f3 0f 10 48 0c       	movss  xmm1,DWORD PTR [eax+0xc]
1007c567:	f3 0f 58 05 b8 1e 1a 	addss  xmm0,DWORD PTR ds:0x101a1eb8
1007c56e:	10 
1007c56f:	0f 14 d1             	unpcklps xmm2,xmm1
1007c572:	66 0f d6 11          	movq   QWORD PTR [ecx],xmm2
1007c576:	c7 04 24 cd cc cc 3d 	mov    DWORD PTR [esp],0x3dcccccd
1007c57d:	f3 0f 11 45 f0       	movss  DWORD PTR [ebp-0x10],xmm0
1007c582:	8b 45 f0             	mov    eax,DWORD PTR [ebp-0x10]
1007c585:	89 41 08             	mov    DWORD PTR [ecx+0x8],eax
1007c588:	8b cf                	mov    ecx,edi
1007c58a:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007c58f:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1007c593:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
1007c59a:	10 
1007c59b:	8b 07                	mov    eax,DWORD PTR [edi]
1007c59d:	f3 0f 11 87 00 01 00 	movss  DWORD PTR [edi+0x100],xmm0
1007c5a4:	00 
1007c5a5:	ff 50 08             	call   DWORD PTR [eax+0x8]
1007c5a8:	5e                   	pop    esi
1007c5a9:	5f                   	pop    edi
1007c5aa:	8b e5                	mov    esp,ebp
1007c5ac:	5d                   	pop    ebp
1007c5ad:	c3                   	ret
