
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10108790 <.text+0x107790>:
10108790:	55                   	push   ebp
10108791:	8b ec                	mov    ebp,esp
10108793:	56                   	push   esi
10108794:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10108797:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1010879a:	85 f6                	test   esi,esi
1010879c:	75 13                	jne    0x101087b1
1010879e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
101087a4:	85 c0                	test   eax,eax
101087a6:	74 06                	je     0x101087ae
101087a8:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
101087ae:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
101087b1:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
101087b7:	85 c9                	test   ecx,ecx
101087b9:	74 07                	je     0x101087c2
101087bb:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
101087be:	85 c0                	test   eax,eax
101087c0:	75 27                	jne    0x101087e9
101087c2:	68 88 01 00 00       	push   0x188
101087c7:	51                   	push   ecx
101087c8:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
101087ce:	83 c4 08             	add    esp,0x8
101087d1:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
101087d4:	85 c0                	test   eax,eax
101087d6:	74 0c                	je     0x101087e4
101087d8:	c7 00 00 2d 1e 10    	mov    DWORD PTR [eax],0x101e2d00
101087de:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
101087e1:	5e                   	pop    esi
101087e2:	5d                   	pop    ebp
101087e3:	c3                   	ret
101087e4:	33 c0                	xor    eax,eax
101087e6:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
101087e9:	5e                   	pop    esi
101087ea:	5d                   	pop    ebp
101087eb:	c3                   	ret
