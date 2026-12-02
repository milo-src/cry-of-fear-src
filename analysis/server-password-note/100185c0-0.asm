
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100185c0 <.text+0x175c0>:
100185c0:	55                   	push   ebp
100185c1:	8b ec                	mov    ebp,esp
100185c3:	56                   	push   esi
100185c4:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100185c7:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
100185ca:	85 f6                	test   esi,esi
100185cc:	75 13                	jne    0x100185e1
100185ce:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
100185d4:	85 c0                	test   eax,eax
100185d6:	74 06                	je     0x100185de
100185d8:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
100185de:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
100185e1:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
100185e7:	85 c9                	test   ecx,ecx
100185e9:	74 07                	je     0x100185f2
100185eb:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
100185ee:	85 c0                	test   eax,eax
100185f0:	75 27                	jne    0x10018619
100185f2:	68 5c 01 00 00       	push   0x15c
100185f7:	51                   	push   ecx
100185f8:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
100185fe:	83 c4 08             	add    esp,0x8
10018601:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10018604:	85 c0                	test   eax,eax
10018606:	74 0c                	je     0x10018614
10018608:	c7 00 5c 75 1a 10    	mov    DWORD PTR [eax],0x101a755c
1001860e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10018611:	5e                   	pop    esi
10018612:	5d                   	pop    ebp
10018613:	c3                   	ret
10018614:	33 c0                	xor    eax,eax
10018616:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10018619:	5e                   	pop    esi
1001861a:	5d                   	pop    ebp
1001861b:	c3                   	ret
