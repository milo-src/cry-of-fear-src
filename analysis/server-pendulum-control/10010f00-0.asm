
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10010f00 <.text+0xff00>:
10010f00:	55                   	push   ebp
10010f01:	8b ec                	mov    ebp,esp
10010f03:	53                   	push   ebx
10010f04:	56                   	push   esi
10010f05:	57                   	push   edi
10010f06:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
10010f09:	8b d9                	mov    ebx,ecx
10010f0b:	8b cf                	mov    ecx,edi
10010f0d:	8b 07                	mov    eax,DWORD PTR [edi]
10010f0f:	8b 77 04             	mov    esi,DWORD PTR [edi+0x4]
10010f12:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
10010f18:	85 c0                	test   eax,eax
10010f1a:	75 17                	jne    0x10010f33
10010f1c:	68 d8 41 1a 10       	push   0x101a41d8
10010f21:	6a 01                	push   0x1
10010f23:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
10010f29:	83 c4 08             	add    esp,0x8
10010f2c:	5f                   	pop    edi
10010f2d:	5e                   	pop    esi
10010f2e:	5b                   	pop    ebx
10010f2f:	5d                   	pop    ebp
10010f30:	c2 04 00             	ret    0x4
10010f33:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
10010f36:	8b 86 0c 02 00 00    	mov    eax,DWORD PTR [esi+0x20c]
10010f3c:	3b 81 94 01 00 00    	cmp    eax,DWORD PTR [ecx+0x194]
10010f42:	74 2e                	je     0x10010f72
10010f44:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10010f47:	8b 80 0c 02 00 00    	mov    eax,DWORD PTR [eax+0x20c]
10010f4d:	89 81 94 01 00 00    	mov    DWORD PTR [ecx+0x194],eax
10010f53:	f3 0f 7e 05 34 2f 22 	movq   xmm0,QWORD PTR ds:0x10222f34
10010f5a:	10 
10010f5b:	66 0f d6 46 20       	movq   QWORD PTR [esi+0x20],xmm0
10010f60:	a1 3c 2f 22 10       	mov    eax,ds:0x10222f3c
10010f65:	89 46 28             	mov    DWORD PTR [esi+0x28],eax
10010f68:	c7 86 08 01 00 00 00 	mov    DWORD PTR [esi+0x108],0x0
10010f6f:	00 00 00 
10010f72:	5f                   	pop    edi
10010f73:	5e                   	pop    esi
10010f74:	5b                   	pop    ebx
10010f75:	5d                   	pop    ebp
10010f76:	c2 04 00             	ret    0x4
