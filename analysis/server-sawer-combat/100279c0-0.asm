
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100279c0 <.text+0x269c0>:
100279c0:	55                   	push   ebp
100279c1:	8b ec                	mov    ebp,esp
100279c3:	56                   	push   esi
100279c4:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100279c7:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
100279ca:	85 f6                	test   esi,esi
100279cc:	75 13                	jne    0x100279e1
100279ce:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
100279d4:	85 c0                	test   eax,eax
100279d6:	74 06                	je     0x100279de
100279d8:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
100279de:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
100279e1:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
100279e7:	85 c9                	test   ecx,ecx
100279e9:	74 07                	je     0x100279f2
100279eb:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
100279ee:	85 c0                	test   eax,eax
100279f0:	75 27                	jne    0x10027a19
100279f2:	68 80 03 00 00       	push   0x380
100279f7:	51                   	push   ecx
100279f8:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
100279fe:	83 c4 08             	add    esp,0x8
10027a01:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10027a04:	85 c0                	test   eax,eax
10027a06:	74 0c                	je     0x10027a14
10027a08:	c7 00 74 ba 1a 10    	mov    DWORD PTR [eax],0x101aba74
10027a0e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10027a11:	5e                   	pop    esi
10027a12:	5d                   	pop    ebp
10027a13:	c3                   	ret
10027a14:	33 c0                	xor    eax,eax
10027a16:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10027a19:	5e                   	pop    esi
10027a1a:	5d                   	pop    ebp
10027a1b:	c3                   	ret
