
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10086180 <.text+0x85180>:
10086180:	55                   	push   ebp
10086181:	8b ec                	mov    ebp,esp
10086183:	56                   	push   esi
10086184:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10086187:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1008618a:	85 f6                	test   esi,esi
1008618c:	75 13                	jne    0x100861a1
1008618e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10086194:	85 c0                	test   eax,eax
10086196:	74 06                	je     0x1008619e
10086198:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1008619e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
100861a1:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
100861a7:	85 c9                	test   ecx,ecx
100861a9:	74 07                	je     0x100861b2
100861ab:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
100861ae:	85 c0                	test   eax,eax
100861b0:	75 27                	jne    0x100861d9
100861b2:	68 dc 00 00 00       	push   0xdc
100861b7:	51                   	push   ecx
100861b8:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
100861be:	83 c4 08             	add    esp,0x8
100861c1:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
100861c4:	85 c0                	test   eax,eax
100861c6:	74 0c                	je     0x100861d4
100861c8:	c7 00 fc e9 1b 10    	mov    DWORD PTR [eax],0x101be9fc
100861ce:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
100861d1:	5e                   	pop    esi
100861d2:	5d                   	pop    ebp
100861d3:	c3                   	ret
100861d4:	33 c0                	xor    eax,eax
100861d6:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
100861d9:	5e                   	pop    esi
100861da:	5d                   	pop    ebp
100861db:	c3                   	ret
