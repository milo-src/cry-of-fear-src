
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1005d8b0 <.text+0x5c8b0>:
1005d8b0:	55                   	push   ebp
1005d8b1:	8b ec                	mov    ebp,esp
1005d8b3:	56                   	push   esi
1005d8b4:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1005d8b7:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1005d8ba:	85 f6                	test   esi,esi
1005d8bc:	75 13                	jne    0x1005d8d1
1005d8be:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
1005d8c4:	85 c0                	test   eax,eax
1005d8c6:	74 06                	je     0x1005d8ce
1005d8c8:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1005d8ce:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1005d8d1:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
1005d8d7:	85 c9                	test   ecx,ecx
1005d8d9:	74 07                	je     0x1005d8e2
1005d8db:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1005d8de:	85 c0                	test   eax,eax
1005d8e0:	75 27                	jne    0x1005d909
1005d8e2:	68 e0 00 00 00       	push   0xe0
1005d8e7:	51                   	push   ecx
1005d8e8:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1005d8ee:	83 c4 08             	add    esp,0x8
1005d8f1:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
1005d8f4:	85 c0                	test   eax,eax
1005d8f6:	74 0c                	je     0x1005d904
1005d8f8:	c7 00 54 57 1b 10    	mov    DWORD PTR [eax],0x101b5754
1005d8fe:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1005d901:	5e                   	pop    esi
1005d902:	5d                   	pop    ebp
1005d903:	c3                   	ret
1005d904:	33 c0                	xor    eax,eax
1005d906:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1005d909:	5e                   	pop    esi
1005d90a:	5d                   	pop    ebp
1005d90b:	c3                   	ret
