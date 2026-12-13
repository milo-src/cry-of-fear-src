
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1003f530 <.text+0x3e530>:
1003f530:	55                   	push   ebp
1003f531:	8b ec                	mov    ebp,esp
1003f533:	56                   	push   esi
1003f534:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1003f537:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1003f53a:	85 f6                	test   esi,esi
1003f53c:	75 13                	jne    0x1003f551
1003f53e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
1003f544:	85 c0                	test   eax,eax
1003f546:	74 06                	je     0x1003f54e
1003f548:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1003f54e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1003f551:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
1003f557:	85 c9                	test   ecx,ecx
1003f559:	74 07                	je     0x1003f562
1003f55b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1003f55e:	85 c0                	test   eax,eax
1003f560:	75 27                	jne    0x1003f589
1003f562:	68 f8 01 00 00       	push   0x1f8
1003f567:	51                   	push   ecx
1003f568:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1003f56e:	83 c4 08             	add    esp,0x8
1003f571:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
1003f574:	85 c0                	test   eax,eax
1003f576:	74 0c                	je     0x1003f584
1003f578:	c7 00 bc f2 1a 10    	mov    DWORD PTR [eax],0x101af2bc
1003f57e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1003f581:	5e                   	pop    esi
1003f582:	5d                   	pop    ebp
1003f583:	c3                   	ret
1003f584:	33 c0                	xor    eax,eax
1003f586:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1003f589:	5e                   	pop    esi
1003f58a:	5d                   	pop    ebp
1003f58b:	c3                   	ret
