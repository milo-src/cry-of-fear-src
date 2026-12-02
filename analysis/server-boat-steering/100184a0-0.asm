
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100184a0 <.text+0x174a0>:
100184a0:	55                   	push   ebp
100184a1:	8b ec                	mov    ebp,esp
100184a3:	56                   	push   esi
100184a4:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100184a7:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
100184aa:	85 f6                	test   esi,esi
100184ac:	75 13                	jne    0x100184c1
100184ae:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
100184b4:	85 c0                	test   eax,eax
100184b6:	74 06                	je     0x100184be
100184b8:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
100184be:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
100184c1:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
100184c7:	85 c9                	test   ecx,ecx
100184c9:	74 07                	je     0x100184d2
100184cb:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
100184ce:	85 c0                	test   eax,eax
100184d0:	75 27                	jne    0x100184f9
100184d2:	68 1c 01 00 00       	push   0x11c
100184d7:	51                   	push   ecx
100184d8:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
100184de:	83 c4 08             	add    esp,0x8
100184e1:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
100184e4:	85 c0                	test   eax,eax
100184e6:	74 0c                	je     0x100184f4
100184e8:	c7 00 b8 7e 1a 10    	mov    DWORD PTR [eax],0x101a7eb8
100184ee:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
100184f1:	5e                   	pop    esi
100184f2:	5d                   	pop    ebp
100184f3:	c3                   	ret
100184f4:	33 c0                	xor    eax,eax
100184f6:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
100184f9:	5e                   	pop    esi
100184fa:	5d                   	pop    ebp
100184fb:	c3                   	ret
