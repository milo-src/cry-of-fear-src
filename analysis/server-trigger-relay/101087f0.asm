
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

101087f0 <.text+0x1077f0>:
101087f0:	55                   	push   ebp
101087f1:	8b ec                	mov    ebp,esp
101087f3:	56                   	push   esi
101087f4:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
101087f7:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
101087fa:	85 f6                	test   esi,esi
101087fc:	75 13                	jne    0x10108811
101087fe:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10108804:	85 c0                	test   eax,eax
10108806:	74 06                	je     0x1010880e
10108808:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1010880e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10108811:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10108817:	85 c9                	test   ecx,ecx
10108819:	74 07                	je     0x10108822
1010881b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1010881e:	85 c0                	test   eax,eax
10108820:	75 27                	jne    0x10108849
10108822:	68 f8 00 00 00       	push   0xf8
10108827:	51                   	push   ecx
10108828:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1010882e:	83 c4 08             	add    esp,0x8
10108831:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10108834:	85 c0                	test   eax,eax
10108836:	74 0c                	je     0x10108844
10108838:	c7 00 d4 04 1e 10    	mov    DWORD PTR [eax],0x101e04d4
1010883e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10108841:	5e                   	pop    esi
10108842:	5d                   	pop    ebp
10108843:	c3                   	ret
10108844:	33 c0                	xor    eax,eax
10108846:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10108849:	5e                   	pop    esi
1010884a:	5d                   	pop    ebp
1010884b:	c3                   	ret
