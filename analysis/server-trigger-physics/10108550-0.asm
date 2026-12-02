
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10108550 <.text+0x107550>:
10108550:	55                   	push   ebp
10108551:	8b ec                	mov    ebp,esp
10108553:	56                   	push   esi
10108554:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10108557:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1010855a:	85 f6                	test   esi,esi
1010855c:	75 13                	jne    0x10108571
1010855e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10108564:	85 c0                	test   eax,eax
10108566:	74 06                	je     0x1010856e
10108568:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1010856e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10108571:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10108577:	85 c9                	test   ecx,ecx
10108579:	74 07                	je     0x10108582
1010857b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1010857e:	85 c0                	test   eax,eax
10108580:	75 27                	jne    0x101085a9
10108582:	68 80 01 00 00       	push   0x180
10108587:	51                   	push   ecx
10108588:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1010858e:	83 c4 08             	add    esp,0x8
10108591:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10108594:	85 c0                	test   eax,eax
10108596:	74 0c                	je     0x101085a4
10108598:	c7 00 00 1a 1e 10    	mov    DWORD PTR [eax],0x101e1a00
1010859e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
101085a1:	5e                   	pop    esi
101085a2:	5d                   	pop    ebp
101085a3:	c3                   	ret
101085a4:	33 c0                	xor    eax,eax
101085a6:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
101085a9:	5e                   	pop    esi
101085aa:	5d                   	pop    ebp
101085ab:	c3                   	ret
