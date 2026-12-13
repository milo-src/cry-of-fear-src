
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

101079b0 <.text+0x1069b0>:
101079b0:	55                   	push   ebp
101079b1:	8b ec                	mov    ebp,esp
101079b3:	56                   	push   esi
101079b4:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
101079b7:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
101079ba:	85 f6                	test   esi,esi
101079bc:	75 13                	jne    0x101079d1
101079be:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
101079c4:	85 c0                	test   eax,eax
101079c6:	74 06                	je     0x101079ce
101079c8:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
101079ce:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
101079d1:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
101079d7:	85 c9                	test   ecx,ecx
101079d9:	74 07                	je     0x101079e2
101079db:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
101079de:	85 c0                	test   eax,eax
101079e0:	75 27                	jne    0x10107a09
101079e2:	68 80 01 00 00       	push   0x180
101079e7:	51                   	push   ecx
101079e8:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
101079ee:	83 c4 08             	add    esp,0x8
101079f1:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
101079f4:	85 c0                	test   eax,eax
101079f6:	74 0c                	je     0x10107a04
101079f8:	c7 00 84 4a 1e 10    	mov    DWORD PTR [eax],0x101e4a84
101079fe:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10107a01:	5e                   	pop    esi
10107a02:	5d                   	pop    ebp
10107a03:	c3                   	ret
10107a04:	33 c0                	xor    eax,eax
10107a06:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10107a09:	5e                   	pop    esi
10107a0a:	5d                   	pop    ebp
10107a0b:	c3                   	ret
