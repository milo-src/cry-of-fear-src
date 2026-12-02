
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

101089d0 <.text+0x1079d0>:
101089d0:	55                   	push   ebp
101089d1:	8b ec                	mov    ebp,esp
101089d3:	56                   	push   esi
101089d4:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
101089d7:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
101089da:	85 f6                	test   esi,esi
101089dc:	75 13                	jne    0x101089f1
101089de:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
101089e4:	85 c0                	test   eax,eax
101089e6:	74 06                	je     0x101089ee
101089e8:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
101089ee:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
101089f1:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
101089f7:	85 c9                	test   ecx,ecx
101089f9:	74 07                	je     0x10108a02
101089fb:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
101089fe:	85 c0                	test   eax,eax
10108a00:	75 27                	jne    0x10108a29
10108a02:	68 80 01 00 00       	push   0x180
10108a07:	51                   	push   ecx
10108a08:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
10108a0e:	83 c4 08             	add    esp,0x8
10108a11:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10108a14:	85 c0                	test   eax,eax
10108a16:	74 0c                	je     0x10108a24
10108a18:	c7 00 a0 30 1e 10    	mov    DWORD PTR [eax],0x101e30a0
10108a1e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10108a21:	5e                   	pop    esi
10108a22:	5d                   	pop    ebp
10108a23:	c3                   	ret
10108a24:	33 c0                	xor    eax,eax
10108a26:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10108a29:	5e                   	pop    esi
10108a2a:	5d                   	pop    ebp
10108a2b:	c3                   	ret
