
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100c2ae0 <.text+0xc1ae0>:
100c2ae0:	55                   	push   ebp
100c2ae1:	8b ec                	mov    ebp,esp
100c2ae3:	56                   	push   esi
100c2ae4:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100c2ae7:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
100c2aea:	85 f6                	test   esi,esi
100c2aec:	75 13                	jne    0x100c2b01
100c2aee:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
100c2af4:	85 c0                	test   eax,eax
100c2af6:	74 06                	je     0x100c2afe
100c2af8:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
100c2afe:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
100c2b01:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
100c2b07:	85 c9                	test   ecx,ecx
100c2b09:	74 07                	je     0x100c2b12
100c2b0b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
100c2b0e:	85 c0                	test   eax,eax
100c2b10:	75 27                	jne    0x100c2b39
100c2b12:	68 68 03 00 00       	push   0x368
100c2b17:	51                   	push   ecx
100c2b18:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
100c2b1e:	83 c4 08             	add    esp,0x8
100c2b21:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
100c2b24:	85 c0                	test   eax,eax
100c2b26:	74 0c                	je     0x100c2b34
100c2b28:	c7 00 44 56 1d 10    	mov    DWORD PTR [eax],0x101d5644
100c2b2e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
100c2b31:	5e                   	pop    esi
100c2b32:	5d                   	pop    ebp
100c2b33:	c3                   	ret
100c2b34:	33 c0                	xor    eax,eax
100c2b36:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
100c2b39:	5e                   	pop    esi
100c2b3a:	5d                   	pop    ebp
100c2b3b:	c3                   	ret
