
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

101086d0 <.text+0x1076d0>:
101086d0:	55                   	push   ebp
101086d1:	8b ec                	mov    ebp,esp
101086d3:	56                   	push   esi
101086d4:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
101086d7:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
101086da:	85 f6                	test   esi,esi
101086dc:	75 13                	jne    0x101086f1
101086de:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
101086e4:	85 c0                	test   eax,eax
101086e6:	74 06                	je     0x101086ee
101086e8:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
101086ee:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
101086f1:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
101086f7:	85 c9                	test   ecx,ecx
101086f9:	74 07                	je     0x10108702
101086fb:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
101086fe:	85 c0                	test   eax,eax
10108700:	75 27                	jne    0x10108729
10108702:	68 80 01 00 00       	push   0x180
10108707:	51                   	push   ecx
10108708:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1010870e:	83 c4 08             	add    esp,0x8
10108711:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10108714:	85 c0                	test   eax,eax
10108716:	74 0c                	je     0x10108724
10108718:	c7 00 e0 1e 1e 10    	mov    DWORD PTR [eax],0x101e1ee0
1010871e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10108721:	5e                   	pop    esi
10108722:	5d                   	pop    ebp
10108723:	c3                   	ret
10108724:	33 c0                	xor    eax,eax
10108726:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10108729:	5e                   	pop    esi
1010872a:	5d                   	pop    ebp
1010872b:	c3                   	ret
