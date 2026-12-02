
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10108370 <.text+0x107370>:
10108370:	55                   	push   ebp
10108371:	8b ec                	mov    ebp,esp
10108373:	56                   	push   esi
10108374:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10108377:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1010837a:	85 f6                	test   esi,esi
1010837c:	75 13                	jne    0x10108391
1010837e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10108384:	85 c0                	test   eax,eax
10108386:	74 06                	je     0x1010838e
10108388:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1010838e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10108391:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10108397:	85 c9                	test   ecx,ecx
10108399:	74 07                	je     0x101083a2
1010839b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1010839e:	85 c0                	test   eax,eax
101083a0:	75 27                	jne    0x101083c9
101083a2:	68 80 01 00 00       	push   0x180
101083a7:	51                   	push   ecx
101083a8:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
101083ae:	83 c4 08             	add    esp,0x8
101083b1:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
101083b4:	85 c0                	test   eax,eax
101083b6:	74 0c                	je     0x101083c4
101083b8:	c7 00 14 34 1e 10    	mov    DWORD PTR [eax],0x101e3414
101083be:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
101083c1:	5e                   	pop    esi
101083c2:	5d                   	pop    ebp
101083c3:	c3                   	ret
101083c4:	33 c0                	xor    eax,eax
101083c6:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
101083c9:	5e                   	pop    esi
101083ca:	5d                   	pop    ebp
101083cb:	c3                   	ret
