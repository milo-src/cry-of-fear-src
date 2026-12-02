
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10108430 <.text+0x107430>:
10108430:	55                   	push   ebp
10108431:	8b ec                	mov    ebp,esp
10108433:	56                   	push   esi
10108434:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10108437:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1010843a:	85 f6                	test   esi,esi
1010843c:	75 13                	jne    0x10108451
1010843e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10108444:	85 c0                	test   eax,eax
10108446:	74 06                	je     0x1010844e
10108448:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1010844e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10108451:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10108457:	85 c9                	test   ecx,ecx
10108459:	74 07                	je     0x10108462
1010845b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1010845e:	85 c0                	test   eax,eax
10108460:	75 27                	jne    0x10108489
10108462:	68 80 01 00 00       	push   0x180
10108467:	51                   	push   ecx
10108468:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1010846e:	83 c4 08             	add    esp,0x8
10108471:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10108474:	85 c0                	test   eax,eax
10108476:	74 0c                	je     0x10108484
10108478:	c7 00 74 17 1e 10    	mov    DWORD PTR [eax],0x101e1774
1010847e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10108481:	5e                   	pop    esi
10108482:	5d                   	pop    ebp
10108483:	c3                   	ret
10108484:	33 c0                	xor    eax,eax
10108486:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10108489:	5e                   	pop    esi
1010848a:	5d                   	pop    ebp
1010848b:	c3                   	ret
