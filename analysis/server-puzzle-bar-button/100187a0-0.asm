
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100187a0 <.text+0x177a0>:
100187a0:	55                   	push   ebp
100187a1:	8b ec                	mov    ebp,esp
100187a3:	56                   	push   esi
100187a4:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100187a7:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
100187aa:	85 f6                	test   esi,esi
100187ac:	75 13                	jne    0x100187c1
100187ae:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
100187b4:	85 c0                	test   eax,eax
100187b6:	74 06                	je     0x100187be
100187b8:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
100187be:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
100187c1:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
100187c7:	85 c9                	test   ecx,ecx
100187c9:	74 07                	je     0x100187d2
100187cb:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
100187ce:	85 c0                	test   eax,eax
100187d0:	75 27                	jne    0x100187f9
100187d2:	68 88 01 00 00       	push   0x188
100187d7:	51                   	push   ecx
100187d8:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
100187de:	83 c4 08             	add    esp,0x8
100187e1:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
100187e4:	85 c0                	test   eax,eax
100187e6:	74 0c                	je     0x100187f4
100187e8:	c7 00 44 83 1a 10    	mov    DWORD PTR [eax],0x101a8344
100187ee:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
100187f1:	5e                   	pop    esi
100187f2:	5d                   	pop    ebp
100187f3:	c3                   	ret
100187f4:	33 c0                	xor    eax,eax
100187f6:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
100187f9:	5e                   	pop    esi
100187fa:	5d                   	pop    ebp
100187fb:	c3                   	ret
