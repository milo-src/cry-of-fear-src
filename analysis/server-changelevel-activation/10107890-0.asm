
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10107890 <.text+0x106890>:
10107890:	55                   	push   ebp
10107891:	8b ec                	mov    ebp,esp
10107893:	56                   	push   esi
10107894:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10107897:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1010789a:	85 f6                	test   esi,esi
1010789c:	75 13                	jne    0x101078b1
1010789e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
101078a4:	85 c0                	test   eax,eax
101078a6:	74 06                	je     0x101078ae
101078a8:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
101078ae:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
101078b1:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
101078b7:	85 c9                	test   ecx,ecx
101078b9:	74 07                	je     0x101078c2
101078bb:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
101078be:	85 c0                	test   eax,eax
101078c0:	75 27                	jne    0x101078e9
101078c2:	68 ec 00 00 00       	push   0xec
101078c7:	51                   	push   ecx
101078c8:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
101078ce:	83 c4 08             	add    esp,0x8
101078d1:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
101078d4:	85 c0                	test   eax,eax
101078d6:	74 0c                	je     0x101078e4
101078d8:	c7 00 38 25 1e 10    	mov    DWORD PTR [eax],0x101e2538
101078de:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
101078e1:	5e                   	pop    esi
101078e2:	5d                   	pop    ebp
101078e3:	c3                   	ret
101078e4:	33 c0                	xor    eax,eax
101078e6:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
101078e9:	5e                   	pop    esi
101078ea:	5d                   	pop    ebp
101078eb:	c3                   	ret
