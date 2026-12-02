
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10018740 <.text+0x17740>:
10018740:	55                   	push   ebp
10018741:	8b ec                	mov    ebp,esp
10018743:	56                   	push   esi
10018744:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10018747:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1001874a:	85 f6                	test   esi,esi
1001874c:	75 13                	jne    0x10018761
1001874e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10018754:	85 c0                	test   eax,eax
10018756:	74 06                	je     0x1001875e
10018758:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1001875e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10018761:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10018767:	85 c9                	test   ecx,ecx
10018769:	74 07                	je     0x10018772
1001876b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1001876e:	85 c0                	test   eax,eax
10018770:	75 27                	jne    0x10018799
10018772:	68 00 01 00 00       	push   0x100
10018777:	51                   	push   ecx
10018778:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1001877e:	83 c4 08             	add    esp,0x8
10018781:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10018784:	85 c0                	test   eax,eax
10018786:	74 0c                	je     0x10018794
10018788:	c7 00 18 73 1a 10    	mov    DWORD PTR [eax],0x101a7318
1001878e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10018791:	5e                   	pop    esi
10018792:	5d                   	pop    ebp
10018793:	c3                   	ret
10018794:	33 c0                	xor    eax,eax
10018796:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10018799:	5e                   	pop    esi
1001879a:	5d                   	pop    ebp
1001879b:	c3                   	ret
