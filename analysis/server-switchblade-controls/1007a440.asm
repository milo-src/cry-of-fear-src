
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1007a440 <.text+0x79440>:
1007a440:	55                   	push   ebp
1007a441:	8b ec                	mov    ebp,esp
1007a443:	51                   	push   ecx
1007a444:	56                   	push   esi
1007a445:	8b f1                	mov    esi,ecx
1007a447:	e8 d4 06 0a 00       	call   0x1011ab20
1007a44c:	f3 0f 10 86 d8 01 00 	movss  xmm0,DWORD PTR [esi+0x1d8]
1007a453:	00 
1007a454:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
1007a457:	0f 2f 45 fc          	comiss xmm0,DWORD PTR [ebp-0x4]
1007a45b:	77 5a                	ja     0x1007a4b7
1007a45d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007a462:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
1007a469:	00 
1007a46a:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
1007a46e:	0f 2f c1             	comiss xmm0,xmm1
1007a471:	77 44                	ja     0x1007a4b7
1007a473:	f3 0f 10 86 d0 01 00 	movss  xmm0,DWORD PTR [esi+0x1d0]
1007a47a:	00 
1007a47b:	0f 2f c1             	comiss xmm0,xmm1
1007a47e:	77 37                	ja     0x1007a4b7
1007a480:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
1007a487:	75 2e                	jne    0x1007a4b7
1007a489:	80 be 04 02 00 00 00 	cmp    BYTE PTR [esi+0x204],0x0
1007a490:	8b ce                	mov    ecx,esi
1007a492:	8b 06                	mov    eax,DWORD PTR [esi]
1007a494:	6a 00                	push   0x0
1007a496:	6a 01                	push   0x1
1007a498:	74 04                	je     0x1007a49e
1007a49a:	6a 05                	push   0x5
1007a49c:	eb 02                	jmp    0x1007a4a0
1007a49e:	6a 00                	push   0x0
1007a4a0:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1007a4a6:	e8 75 06 0a 00       	call   0x1011ab20
1007a4ab:	d8 05 24 97 1a 10    	fadd   DWORD PTR ds:0x101a9724
1007a4b1:	d9 9e d8 01 00 00    	fstp   DWORD PTR [esi+0x1d8]
1007a4b7:	5e                   	pop    esi
1007a4b8:	8b e5                	mov    esp,ebp
1007a4ba:	5d                   	pop    ebp
1007a4bb:	c3                   	ret
