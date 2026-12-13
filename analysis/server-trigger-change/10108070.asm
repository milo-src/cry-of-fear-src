
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10108070 <.text+0x107070>:
10108070:	55                   	push   ebp
10108071:	8b ec                	mov    ebp,esp
10108073:	56                   	push   esi
10108074:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10108077:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1010807a:	85 f6                	test   esi,esi
1010807c:	75 13                	jne    0x10108091
1010807e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10108084:	85 c0                	test   eax,eax
10108086:	74 06                	je     0x1010808e
10108088:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1010808e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10108091:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10108097:	85 c9                	test   ecx,ecx
10108099:	74 07                	je     0x101080a2
1010809b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1010809e:	85 c0                	test   eax,eax
101080a0:	75 27                	jne    0x101080c9
101080a2:	68 f0 00 00 00       	push   0xf0
101080a7:	51                   	push   ecx
101080a8:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
101080ae:	83 c4 08             	add    esp,0x8
101080b1:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
101080b4:	85 c0                	test   eax,eax
101080b6:	74 0c                	je     0x101080c4
101080b8:	c7 00 68 3c 1e 10    	mov    DWORD PTR [eax],0x101e3c68
101080be:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
101080c1:	5e                   	pop    esi
101080c2:	5d                   	pop    ebp
101080c3:	c3                   	ret
101080c4:	33 c0                	xor    eax,eax
101080c6:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
101080c9:	5e                   	pop    esi
101080ca:	5d                   	pop    ebp
101080cb:	c3                   	ret
