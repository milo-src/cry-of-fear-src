
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1003c580 <.text+0x3b580>:
1003c580:	55                   	push   ebp
1003c581:	8b ec                	mov    ebp,esp
1003c583:	83 ec 0c             	sub    esp,0xc
1003c586:	56                   	push   esi
1003c587:	8b f1                	mov    esi,ecx
1003c589:	51                   	push   ecx
1003c58a:	c7 04 24 00 00 80 40 	mov    DWORD PTR [esp],0x40800000
1003c591:	8b 06                	mov    eax,DWORD PTR [esi]
1003c593:	ff 50 08             	call   DWORD PTR [eax+0x8]
1003c596:	8b 06                	mov    eax,DWORD PTR [esi]
1003c598:	8b ce                	mov    ecx,esi
1003c59a:	6a 00                	push   0x0
1003c59c:	6a 01                	push   0x1
1003c59e:	6a 13                	push   0x13
1003c5a0:	c7 46 78 f0 c7 03 10 	mov    DWORD PTR [esi+0x78],0x1003c7f0
1003c5a7:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1003c5ad:	6a 0f                	push   0xf
1003c5af:	6a 0a                	push   0xa
1003c5b1:	c7 86 48 01 00 00 00 	mov    DWORD PTR [esi+0x148],0x0
1003c5b8:	00 00 00 
1003c5bb:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1003c5c1:	89 86 44 01 00 00    	mov    DWORD PTR [esi+0x144],eax
1003c5c7:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003c5cd:	c7 44 24 04 00 00 7a 	mov    DWORD PTR [esp+0x4],0x447a0000
1003c5d4:	44 
1003c5d5:	c7 04 24 00 00 00 40 	mov    DWORD PTR [esp],0x40000000
1003c5dc:	83 ec 08             	sub    esp,0x8
1003c5df:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1003c5e2:	83 c0 08             	add    eax,0x8
1003c5e5:	c7 44 24 04 00 00 c8 	mov    DWORD PTR [esp+0x4],0x42c80000
1003c5ec:	42 
1003c5ed:	c7 04 24 00 00 40 41 	mov    DWORD PTR [esp],0x41400000
1003c5f4:	50                   	push   eax
1003c5f5:	e8 e6 d7 0d 00       	call   0x10119de0
1003c5fa:	83 c4 14             	add    esp,0x14
1003c5fd:	c7 45 f4 00 00 7f 43 	mov    DWORD PTR [ebp-0xc],0x437f0000
1003c604:	8d 45 f4             	lea    eax,[ebp-0xc]
1003c607:	c7 45 f8 00 00 00 00 	mov    DWORD PTR [ebp-0x8],0x0
1003c60e:	c7 45 fc 00 00 00 00 	mov    DWORD PTR [ebp-0x4],0x0
1003c615:	6a 00                	push   0x0
1003c617:	6a 7d                	push   0x7d
1003c619:	83 ec 08             	sub    esp,0x8
1003c61c:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
1003c623:	00 
1003c624:	c7 04 24 00 00 00 40 	mov    DWORD PTR [esp],0x40000000
1003c62b:	50                   	push   eax
1003c62c:	ff b6 60 01 00 00    	push   DWORD PTR [esi+0x160]
1003c632:	e8 c9 d5 0d 00       	call   0x10119c00
1003c637:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003c63d:	83 c4 18             	add    esp,0x18
1003c640:	b9 b4 ea 1a 10       	mov    ecx,0x101aeab4
1003c645:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1003c648:	6a 00                	push   0x0
1003c64a:	c7 80 60 02 00 00 00 	mov    DWORD PTR [eax+0x260],0x41200000
1003c651:	00 20 41 
1003c654:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003c659:	2b 88 98 00 00 00    	sub    ecx,DWORD PTR [eax+0x98]
1003c65f:	51                   	push   ecx
1003c660:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1003c666:	e8 25 77 0b 00       	call   0x100f3d90
1003c66b:	6a 02                	push   0x2
1003c66d:	6a 00                	push   0x0
1003c66f:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1003c675:	83 c4 08             	add    esp,0x8
1003c678:	83 e8 00             	sub    eax,0x0
1003c67b:	74 43                	je     0x1003c6c0
1003c67d:	83 e8 01             	sub    eax,0x1
1003c680:	74 21                	je     0x1003c6a3
1003c682:	83 e8 01             	sub    eax,0x1
1003c685:	75 6d                	jne    0x1003c6f4
1003c687:	6a 64                	push   0x64
1003c689:	50                   	push   eax
1003c68a:	83 ec 08             	sub    esp,0x8
1003c68d:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1003c694:	3f 
1003c695:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1003c69c:	68 0c eb 1a 10       	push   0x101aeb0c
1003c6a1:	eb 38                	jmp    0x1003c6db
1003c6a3:	6a 64                	push   0x64
1003c6a5:	6a 00                	push   0x0
1003c6a7:	83 ec 08             	sub    esp,0x8
1003c6aa:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1003c6b1:	3f 
1003c6b2:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1003c6b9:	68 e4 ea 1a 10       	push   0x101aeae4
1003c6be:	eb 1b                	jmp    0x1003c6db
1003c6c0:	6a 64                	push   0x64
1003c6c2:	6a 00                	push   0x0
1003c6c4:	83 ec 08             	sub    esp,0x8
1003c6c7:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1003c6ce:	3f 
1003c6cf:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1003c6d6:	68 bc ea 1a 10       	push   0x101aeabc
1003c6db:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003c6e1:	6a 02                	push   0x2
1003c6e3:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1003c6e6:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003c6ec:	e8 ff 02 0c 00       	call   0x100fc9f0
1003c6f1:	83 c4 1c             	add    esp,0x1c
1003c6f4:	5e                   	pop    esi
1003c6f5:	8b e5                	mov    esp,ebp
1003c6f7:	5d                   	pop    ebp
1003c6f8:	c3                   	ret
