
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

10069410 <.text+0x68410>:
10069410:	55                   	push   ebp
10069411:	8b ec                	mov    ebp,esp
10069413:	81 ec 18 01 00 00    	sub    esp,0x118
10069419:	a1 00 06 19 10       	mov    eax,ds:0x10190600
1006941e:	33 c5                	xor    eax,ebp
10069420:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
10069423:	53                   	push   ebx
10069424:	e8 f7 0f 00 00       	call   0x1006a420
10069429:	6a 00                	push   0x0
1006942b:	ff 15 dc 26 1b 10    	call   DWORD PTR ds:0x101b26dc
10069431:	83 c4 04             	add    esp,0x4
10069434:	8b 98 94 0b 00 00    	mov    ebx,DWORD PTR [eax+0xb94]
1006943a:	85 db                	test   ebx,ebx
1006943c:	0f 84 dc 01 00 00    	je     0x1006961e
10069442:	57                   	push   edi
10069443:	68 34 e2 14 10       	push   0x1014e234
10069448:	e8 83 40 01 00       	call   0x1007d4d0
1006944d:	8b 8b 74 01 00 00    	mov    ecx,DWORD PTR [ebx+0x174]
10069453:	33 ff                	xor    edi,edi
10069455:	83 c4 04             	add    esp,0x4
10069458:	89 8d f8 fe ff ff    	mov    DWORD PTR [ebp-0x108],ecx
1006945e:	39 bb 70 01 00 00    	cmp    DWORD PTR [ebx+0x170],edi
10069464:	0f 8e a1 01 00 00    	jle    0x1006960b
1006946a:	56                   	push   esi
1006946b:	0f 1f 44 00 00       	nop    DWORD PTR [eax+eax*1+0x0]
10069470:	8b 0c b9             	mov    ecx,DWORD PTR [ecx+edi*4]
10069473:	83 79 20 00          	cmp    DWORD PTR [ecx+0x20],0x0
10069477:	0f 85 7a 01 00 00    	jne    0x100695f7
1006947d:	8a 01                	mov    al,BYTE PTR [ecx]
1006947f:	84 c0                	test   al,al
10069481:	0f 84 70 01 00 00    	je     0x100695f7
10069487:	3c 2b                	cmp    al,0x2b
10069489:	0f 84 68 01 00 00    	je     0x100695f7
1006948f:	3c 2d                	cmp    al,0x2d
10069491:	0f 84 60 01 00 00    	je     0x100695f7
10069497:	8d 85 ec fe ff ff    	lea    eax,[ebp-0x114]
1006949d:	c7 85 f4 fe ff ff 00 	mov    DWORD PTR [ebp-0x10c],0x0
100694a4:	00 00 00 
100694a7:	50                   	push   eax
100694a8:	8d 85 f0 fe ff ff    	lea    eax,[ebp-0x110]
100694ae:	c7 85 f0 fe ff ff 00 	mov    DWORD PTR [ebp-0x110],0x0
100694b5:	00 00 00 
100694b8:	50                   	push   eax
100694b9:	8d 85 f4 fe ff ff    	lea    eax,[ebp-0x10c]
100694bf:	c7 85 ec fe ff ff 00 	mov    DWORD PTR [ebp-0x114],0x0
100694c6:	00 00 00 
100694c9:	50                   	push   eax
100694ca:	51                   	push   ecx
100694cb:	e8 60 0b 00 00       	call   0x1006a030
100694d0:	8b 85 f8 fe ff ff    	mov    eax,DWORD PTR [ebp-0x108]
100694d6:	ff 34 b8             	push   DWORD PTR [eax+edi*4]
100694d9:	e8 12 0a 00 00       	call   0x10069ef0
100694de:	8b f0                	mov    esi,eax
100694e0:	83 c4 14             	add    esp,0x14
100694e3:	85 f6                	test   esi,esi
100694e5:	0f 85 d9 00 00 00    	jne    0x100695c4
100694eb:	6a 2c                	push   0x2c
100694ed:	e8 d9 af 04 00       	call   0x100b44cb
100694f2:	83 c4 04             	add    esp,0x4
100694f5:	89 85 e8 fe ff ff    	mov    DWORD PTR [ebp-0x118],eax
100694fb:	85 c0                	test   eax,eax
100694fd:	74 14                	je     0x10069513
100694ff:	8b 8d f8 fe ff ff    	mov    ecx,DWORD PTR [ebp-0x108]
10069505:	ff 34 b9             	push   DWORD PTR [ecx+edi*4]
10069508:	8b c8                	mov    ecx,eax
1006950a:	e8 41 fd ff ff       	call   0x10069250
1006950f:	8b f0                	mov    esi,eax
10069511:	eb 02                	jmp    0x10069515
10069513:	33 f6                	xor    esi,esi
10069515:	8b 85 f8 fe ff ff    	mov    eax,DWORD PTR [ebp-0x108]
1006951b:	ff 34 b8             	push   DWORD PTR [eax+edi*4]
1006951e:	68 58 e2 14 10       	push   0x1014e258
10069523:	e8 a8 3f 01 00       	call   0x1007d4d0
10069528:	8b 85 f8 fe ff ff    	mov    eax,DWORD PTR [ebp-0x108]
1006952e:	ff 34 b8             	push   DWORD PTR [eax+edi*4]
10069531:	8d 85 fc fe ff ff    	lea    eax,[ebp-0x104]
10069537:	68 74 e2 14 10       	push   0x1014e274
1006953c:	50                   	push   eax
1006953d:	e8 be 33 fa ff       	call   0x1000c900
10069542:	6a 00                	push   0x0
10069544:	8d 85 fc fe ff ff    	lea    eax,[ebp-0x104]
1006954a:	6a 02                	push   0x2
1006954c:	50                   	push   eax
1006954d:	e8 de 00 00 00       	call   0x10069630
10069552:	89 46 10             	mov    DWORD PTR [esi+0x10],eax
10069555:	8b 85 f8 fe ff ff    	mov    eax,DWORD PTR [ebp-0x108]
1006955b:	ff 34 b8             	push   DWORD PTR [eax+edi*4]
1006955e:	8d 85 fc fe ff ff    	lea    eax,[ebp-0x104]
10069564:	68 88 e2 14 10       	push   0x1014e288
10069569:	50                   	push   eax
1006956a:	e8 91 33 fa ff       	call   0x1000c900
1006956f:	6a 00                	push   0x0
10069571:	8d 85 fc fe ff ff    	lea    eax,[ebp-0x104]
10069577:	6a 01                	push   0x1
10069579:	50                   	push   eax
1006957a:	e8 b1 00 00 00       	call   0x10069630
1006957f:	83 c4 38             	add    esp,0x38
10069582:	89 46 18             	mov    DWORD PTR [esi+0x18],eax
10069585:	83 7e 10 00          	cmp    DWORD PTR [esi+0x10],0x0
10069589:	74 32                	je     0x100695bd
1006958b:	8b 85 f8 fe ff ff    	mov    eax,DWORD PTR [ebp-0x108]
10069591:	ff 34 b8             	push   DWORD PTR [eax+edi*4]
10069594:	8d 85 fc fe ff ff    	lea    eax,[ebp-0x104]
1006959a:	68 a4 e2 14 10       	push   0x1014e2a4
1006959f:	50                   	push   eax
100695a0:	e8 5b 33 fa ff       	call   0x1000c900
100695a5:	6a 00                	push   0x0
100695a7:	8d 85 fc fe ff ff    	lea    eax,[ebp-0x104]
100695ad:	6a 01                	push   0x1
100695af:	50                   	push   eax
100695b0:	e8 7b 00 00 00       	call   0x10069630
100695b5:	83 c4 18             	add    esp,0x18
100695b8:	89 46 1c             	mov    DWORD PTR [esi+0x1c],eax
100695bb:	eb 07                	jmp    0x100695c4
100695bd:	c7 46 1c 00 00 00 00 	mov    DWORD PTR [esi+0x1c],0x0
100695c4:	8b 85 f4 fe ff ff    	mov    eax,DWORD PTR [ebp-0x10c]
100695ca:	8b 8d f8 fe ff ff    	mov    ecx,DWORD PTR [ebp-0x108]
100695d0:	89 46 14             	mov    DWORD PTR [esi+0x14],eax
100695d3:	8b 85 f0 fe ff ff    	mov    eax,DWORD PTR [ebp-0x110]
100695d9:	89 46 20             	mov    DWORD PTR [esi+0x20],eax
100695dc:	8b 85 ec fe ff ff    	mov    eax,DWORD PTR [ebp-0x114]
100695e2:	89 46 24             	mov    DWORD PTR [esi+0x24],eax
100695e5:	8b 04 b9             	mov    eax,DWORD PTR [ecx+edi*4]
100695e8:	89 70 2c             	mov    DWORD PTR [eax+0x2c],esi
100695eb:	8b 04 b9             	mov    eax,DWORD PTR [ecx+edi*4]
100695ee:	c7 40 24 66 fd ff ff 	mov    DWORD PTR [eax+0x24],0xfffffd66
100695f5:	eb 06                	jmp    0x100695fd
100695f7:	8b 8d f8 fe ff ff    	mov    ecx,DWORD PTR [ebp-0x108]
100695fd:	47                   	inc    edi
100695fe:	3b bb 70 01 00 00    	cmp    edi,DWORD PTR [ebx+0x170]
10069604:	0f 8c 66 fe ff ff    	jl     0x10069470
1006960a:	5e                   	pop    esi
1006960b:	68 c0 e2 14 10       	push   0x1014e2c0
10069610:	e8 bb 3e 01 00       	call   0x1007d4d0
10069615:	83 c4 04             	add    esp,0x4
10069618:	e8 d3 10 00 00       	call   0x1006a6f0
1006961d:	5f                   	pop    edi
1006961e:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
10069621:	33 cd                	xor    ecx,ebp
10069623:	5b                   	pop    ebx
10069624:	e8 97 ac 04 00       	call   0x100b42c0
10069629:	8b e5                	mov    esp,ebp
1006962b:	5d                   	pop    ebp
1006962c:	c3                   	ret
