
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100b7ed0 <.text+0xb6ed0>:
100b7ed0:	55                   	push   ebp
100b7ed1:	8b ec                	mov    ebp,esp
100b7ed3:	56                   	push   esi
100b7ed4:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100b7ed7:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
100b7eda:	85 f6                	test   esi,esi
100b7edc:	75 13                	jne    0x100b7ef1
100b7ede:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
100b7ee4:	85 c0                	test   eax,eax
100b7ee6:	74 06                	je     0x100b7eee
100b7ee8:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
100b7eee:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
100b7ef1:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
100b7ef7:	85 c9                	test   ecx,ecx
100b7ef9:	74 07                	je     0x100b7f02
100b7efb:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
100b7efe:	85 c0                	test   eax,eax
100b7f00:	75 27                	jne    0x100b7f29
100b7f02:	68 dc 00 00 00       	push   0xdc
100b7f07:	51                   	push   ecx
100b7f08:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
100b7f0e:	83 c4 08             	add    esp,0x8
100b7f11:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
100b7f14:	85 c0                	test   eax,eax
100b7f16:	74 0c                	je     0x100b7f24
100b7f18:	c7 00 0c 32 1d 10    	mov    DWORD PTR [eax],0x101d320c
100b7f1e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
100b7f21:	5e                   	pop    esi
100b7f22:	5d                   	pop    ebp
100b7f23:	c3                   	ret
100b7f24:	33 c0                	xor    eax,eax
100b7f26:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
100b7f29:	5e                   	pop    esi
100b7f2a:	5d                   	pop    ebp
100b7f2b:	c3                   	ret
