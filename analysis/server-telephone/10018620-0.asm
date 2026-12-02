
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10018620 <.text+0x17620>:
10018620:	55                   	push   ebp
10018621:	8b ec                	mov    ebp,esp
10018623:	56                   	push   esi
10018624:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10018627:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1001862a:	85 f6                	test   esi,esi
1001862c:	75 13                	jne    0x10018641
1001862e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10018634:	85 c0                	test   eax,eax
10018636:	74 06                	je     0x1001863e
10018638:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1001863e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10018641:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10018647:	85 c9                	test   ecx,ecx
10018649:	74 07                	je     0x10018652
1001864b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1001864e:	85 c0                	test   eax,eax
10018650:	75 27                	jne    0x10018679
10018652:	68 e4 00 00 00       	push   0xe4
10018657:	51                   	push   ecx
10018658:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1001865e:	83 c4 08             	add    esp,0x8
10018661:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10018664:	85 c0                	test   eax,eax
10018666:	74 0c                	je     0x10018674
10018668:	c7 00 24 82 1a 10    	mov    DWORD PTR [eax],0x101a8224
1001866e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10018671:	5e                   	pop    esi
10018672:	5d                   	pop    ebp
10018673:	c3                   	ret
10018674:	33 c0                	xor    eax,eax
10018676:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10018679:	5e                   	pop    esi
1001867a:	5d                   	pop    ebp
1001867b:	c3                   	ret
