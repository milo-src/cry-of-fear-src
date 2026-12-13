
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10108670 <.text+0x107670>:
10108670:	55                   	push   ebp
10108671:	8b ec                	mov    ebp,esp
10108673:	56                   	push   esi
10108674:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10108677:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1010867a:	85 f6                	test   esi,esi
1010867c:	75 13                	jne    0x10108691
1010867e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10108684:	85 c0                	test   eax,eax
10108686:	74 06                	je     0x1010868e
10108688:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1010868e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10108691:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10108697:	85 c9                	test   ecx,ecx
10108699:	74 07                	je     0x101086a2
1010869b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1010869e:	85 c0                	test   eax,eax
101086a0:	75 27                	jne    0x101086c9
101086a2:	68 ec 00 00 00       	push   0xec
101086a7:	51                   	push   ecx
101086a8:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
101086ae:	83 c4 08             	add    esp,0x8
101086b1:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
101086b4:	85 c0                	test   eax,eax
101086b6:	74 0c                	je     0x101086c4
101086b8:	c7 00 58 2f 1e 10    	mov    DWORD PTR [eax],0x101e2f58
101086be:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
101086c1:	5e                   	pop    esi
101086c2:	5d                   	pop    ebp
101086c3:	c3                   	ret
101086c4:	33 c0                	xor    eax,eax
101086c6:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
101086c9:	5e                   	pop    esi
101086ca:	5d                   	pop    ebp
101086cb:	c3                   	ret
