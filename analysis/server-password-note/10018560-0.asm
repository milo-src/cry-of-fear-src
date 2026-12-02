
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10018560 <.text+0x17560>:
10018560:	55                   	push   ebp
10018561:	8b ec                	mov    ebp,esp
10018563:	56                   	push   esi
10018564:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10018567:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1001856a:	85 f6                	test   esi,esi
1001856c:	75 13                	jne    0x10018581
1001856e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10018574:	85 c0                	test   eax,eax
10018576:	74 06                	je     0x1001857e
10018578:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1001857e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10018581:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10018587:	85 c9                	test   ecx,ecx
10018589:	74 07                	je     0x10018592
1001858b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1001858e:	85 c0                	test   eax,eax
10018590:	75 27                	jne    0x100185b9
10018592:	68 10 02 00 00       	push   0x210
10018597:	51                   	push   ecx
10018598:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1001859e:	83 c4 08             	add    esp,0x8
100185a1:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
100185a4:	85 c0                	test   eax,eax
100185a6:	74 0c                	je     0x100185b4
100185a8:	c7 00 98 7d 1a 10    	mov    DWORD PTR [eax],0x101a7d98
100185ae:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
100185b1:	5e                   	pop    esi
100185b2:	5d                   	pop    ebp
100185b3:	c3                   	ret
100185b4:	33 c0                	xor    eax,eax
100185b6:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
100185b9:	5e                   	pop    esi
100185ba:	5d                   	pop    ebp
100185bb:	c3                   	ret
