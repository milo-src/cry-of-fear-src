
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10115480 <.text+0x114480>:
10115480:	55                   	push   ebp
10115481:	8b ec                	mov    ebp,esp
10115483:	81 ec 8c 00 00 00    	sub    esp,0x8c
10115489:	a1 f4 ba 21 10       	mov    eax,ds:0x1021baf4
1011548e:	33 c5                	xor    eax,ebp
10115490:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
10115493:	53                   	push   ebx
10115494:	56                   	push   esi
10115495:	57                   	push   edi
10115496:	8b f9                	mov    edi,ecx
10115498:	0f 57 c0             	xorps  xmm0,xmm0
1011549b:	6a 08                	push   0x8
1011549d:	0f 11 85 7c ff ff ff 	movups XMMWORD PTR [ebp-0x84],xmm0
101154a4:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
101154a7:	0f 11 45 8c          	movups XMMWORD PTR [ebp-0x74],xmm0
101154ab:	0f 11 45 9c          	movups XMMWORD PTR [ebp-0x64],xmm0
101154af:	8d 81 e8 00 00 00    	lea    eax,[ecx+0xe8]
101154b5:	50                   	push   eax
101154b6:	8d 81 dc 00 00 00    	lea    eax,[ecx+0xdc]
101154bc:	50                   	push   eax
101154bd:	8d 85 7c ff ff ff    	lea    eax,[ebp-0x84]
101154c3:	6a 20                	push   0x20
101154c5:	50                   	push   eax
101154c6:	0f 11 45 ac          	movups XMMWORD PTR [ebp-0x54],xmm0
101154ca:	0f 11 45 bc          	movups XMMWORD PTR [ebp-0x44],xmm0
101154ce:	0f 11 45 cc          	movups XMMWORD PTR [ebp-0x34],xmm0
101154d2:	0f 11 45 dc          	movups XMMWORD PTR [ebp-0x24],xmm0
101154d6:	0f 11 45 ec          	movups XMMWORD PTR [ebp-0x14],xmm0
101154da:	e8 b1 2e 00 00       	call   0x10118390
101154df:	83 c4 14             	add    esp,0x14
101154e2:	89 85 74 ff ff ff    	mov    DWORD PTR [ebp-0x8c],eax
101154e8:	33 db                	xor    ebx,ebx
101154ea:	c7 85 78 ff ff ff 00 	mov    DWORD PTR [ebp-0x88],0x0
101154f1:	00 00 00 
101154f4:	85 c0                	test   eax,eax
101154f6:	74 7c                	je     0x10115574
101154f8:	33 f6                	xor    esi,esi
101154fa:	85 c0                	test   eax,eax
101154fc:	7e 76                	jle    0x10115574
101154fe:	66 90                	xchg   ax,ax
10115500:	8b 84 b5 7c ff ff ff 	mov    eax,DWORD PTR [ebp+esi*4-0x84]
10115507:	85 c0                	test   eax,eax
10115509:	74 5c                	je     0x10115567
1011550b:	50                   	push   eax
1011550c:	8b cf                	mov    ecx,edi
1011550e:	e8 6d 28 f0 ff       	call   0x10017d80
10115513:	85 c0                	test   eax,eax
10115515:	74 50                	je     0x10115567
10115517:	85 db                	test   ebx,ebx
10115519:	75 27                	jne    0x10115542
1011551b:	8b 8c b5 7c ff ff ff 	mov    ecx,DWORD PTR [ebp+esi*4-0x84]
10115522:	8b 01                	mov    eax,DWORD PTR [ecx]
10115524:	ff 90 bc 00 00 00    	call   DWORD PTR [eax+0xbc]
1011552a:	85 c0                	test   eax,eax
1011552c:	74 14                	je     0x10115542
1011552e:	8b 84 b5 7c ff ff ff 	mov    eax,DWORD PTR [ebp+esi*4-0x84]
10115535:	ff 70 04             	push   DWORD PTR [eax+0x4]
10115538:	e8 a3 d0 ef ff       	call   0x100125e0
1011553d:	83 c4 04             	add    esp,0x4
10115540:	8b d8                	mov    ebx,eax
10115542:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
10115545:	83 b9 48 02 00 00 00 	cmp    DWORD PTR [ecx+0x248],0x0
1011554c:	74 13                	je     0x10115561
1011554e:	8b 8c b5 7c ff ff ff 	mov    ecx,DWORD PTR [ebp+esi*4-0x84]
10115555:	8b 11                	mov    edx,DWORD PTR [ecx]
10115557:	ff 92 bc 00 00 00    	call   DWORD PTR [edx+0xbc]
1011555d:	85 c0                	test   eax,eax
1011555f:	74 06                	je     0x10115567
10115561:	ff 85 78 ff ff ff    	inc    DWORD PTR [ebp-0x88]
10115567:	46                   	inc    esi
10115568:	3b b5 74 ff ff ff    	cmp    esi,DWORD PTR [ebp-0x8c]
1011556e:	7c 90                	jl     0x10115500
10115570:	85 db                	test   ebx,ebx
10115572:	75 20                	jne    0x10115594
10115574:	68 30 21 1a 10       	push   0x101a2130
10115579:	6a 00                	push   0x0
1011557b:	e8 e0 2e 00 00       	call   0x10118460
10115580:	83 c4 08             	add    esp,0x8
10115583:	85 c0                	test   eax,eax
10115585:	74 0d                	je     0x10115594
10115587:	ff 70 04             	push   DWORD PTR [eax+0x4]
1011558a:	e8 51 d0 ef ff       	call   0x100125e0
1011558f:	83 c4 04             	add    esp,0x4
10115592:	8b d8                	mov    ebx,eax
10115594:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10115597:	83 b8 cc 01 00 00 00 	cmp    DWORD PTR [eax+0x1cc],0x0
1011559e:	74 07                	je     0x101155a7
101155a0:	e8 5b 4e ff ff       	call   0x1010a400
101155a5:	eb 05                	jmp    0x101155ac
101155a7:	e8 c4 4e ff ff       	call   0x1010a470
101155ac:	8b c8                	mov    ecx,eax
101155ae:	85 db                	test   ebx,ebx
101155b0:	74 7e                	je     0x10115630
101155b2:	8b 57 04             	mov    edx,DWORD PTR [edi+0x4]
101155b5:	8b 85 78 ff ff ff    	mov    eax,DWORD PTR [ebp-0x88]
101155bb:	8b b2 cc 01 00 00    	mov    esi,DWORD PTR [edx+0x1cc]
101155c1:	85 f6                	test   esi,esi
101155c3:	74 13                	je     0x101155d8
101155c5:	3b c8                	cmp    ecx,eax
101155c7:	75 0f                	jne    0x101155d8
101155c9:	a1 88 31 22 10       	mov    eax,ds:0x10223188
101155ce:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
101155d4:	03 c6                	add    eax,esi
101155d6:	eb 43                	jmp    0x1011561b
101155d8:	83 f8 04             	cmp    eax,0x4
101155db:	77 53                	ja     0x10115630
101155dd:	ff 24 85 60 56 11 10 	jmp    DWORD PTR [eax*4+0x10115660]
101155e4:	8b 8a d8 01 00 00    	mov    ecx,DWORD PTR [edx+0x1d8]
101155ea:	eb 1e                	jmp    0x1011560a
101155ec:	8b 8f 80 01 00 00    	mov    ecx,DWORD PTR [edi+0x180]
101155f2:	eb 16                	jmp    0x1011560a
101155f4:	8b 8f 84 01 00 00    	mov    ecx,DWORD PTR [edi+0x184]
101155fa:	eb 0e                	jmp    0x1011560a
101155fc:	8b 8f 88 01 00 00    	mov    ecx,DWORD PTR [edi+0x188]
10115602:	eb 06                	jmp    0x1011560a
10115604:	8b 8f 8c 01 00 00    	mov    ecx,DWORD PTR [edi+0x18c]
1011560a:	85 c9                	test   ecx,ecx
1011560c:	74 22                	je     0x10115630
1011560e:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10115613:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10115619:	03 c1                	add    eax,ecx
1011561b:	51                   	push   ecx
1011561c:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
10115623:	6a 03                	push   0x3
10115625:	53                   	push   ebx
10115626:	53                   	push   ebx
10115627:	50                   	push   eax
10115628:	e8 c3 c9 fe ff       	call   0x10101ff0
1011562d:	83 c4 14             	add    esp,0x14
10115630:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10115633:	83 b8 50 02 00 00 00 	cmp    DWORD PTR [eax+0x250],0x0
1011563a:	75 10                	jne    0x1011564c
1011563c:	57                   	push   edi
1011563d:	c7 47 7c 00 00 00 00 	mov    DWORD PTR [edi+0x7c],0x0
10115644:	e8 b7 42 00 00       	call   0x10119900
10115649:	83 c4 04             	add    esp,0x4
1011564c:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
1011564f:	5f                   	pop    edi
10115650:	5e                   	pop    esi
10115651:	33 cd                	xor    ecx,ebp
10115653:	5b                   	pop    ebx
10115654:	e8 5a 85 02 00       	call   0x1013dbb3
10115659:	8b e5                	mov    esp,ebp
1011565b:	5d                   	pop    ebp
1011565c:	c2 10 00             	ret    0x10
