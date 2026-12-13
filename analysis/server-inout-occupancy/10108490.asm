
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10108490 <.text+0x107490>:
10108490:	55                   	push   ebp
10108491:	8b ec                	mov    ebp,esp
10108493:	56                   	push   esi
10108494:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10108497:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1010849a:	85 f6                	test   esi,esi
1010849c:	75 13                	jne    0x101084b1
1010849e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
101084a4:	85 c0                	test   eax,eax
101084a6:	74 06                	je     0x101084ae
101084a8:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
101084ae:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
101084b1:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
101084b7:	85 c9                	test   ecx,ecx
101084b9:	74 07                	je     0x101084c2
101084bb:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
101084be:	85 c0                	test   eax,eax
101084c0:	75 27                	jne    0x101084e9
101084c2:	68 8c 01 00 00       	push   0x18c
101084c7:	51                   	push   ecx
101084c8:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
101084ce:	83 c4 08             	add    esp,0x8
101084d1:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
101084d4:	85 c0                	test   eax,eax
101084d6:	74 0c                	je     0x101084e4
101084d8:	c7 00 24 21 1e 10    	mov    DWORD PTR [eax],0x101e2124
101084de:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
101084e1:	5e                   	pop    esi
101084e2:	5d                   	pop    ebp
101084e3:	c3                   	ret
101084e4:	33 c0                	xor    eax,eax
101084e6:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
101084e9:	5e                   	pop    esi
101084ea:	5d                   	pop    ebp
101084eb:	c3                   	ret
