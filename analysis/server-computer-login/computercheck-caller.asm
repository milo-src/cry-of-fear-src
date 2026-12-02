
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10019efd <.text+0x18efd>:
10019efd:	68 24 86 1a 10       	push   0x101a8624
10019f02:	57                   	push   edi
10019f03:	e8 98 0c ff ff       	call   0x1000aba0
10019f08:	83 c4 08             	add    esp,0x8
10019f0b:	85 c0                	test   eax,eax
10019f0d:	74 68                	je     0x10019f77
10019f0f:	53                   	push   ebx
10019f10:	e8 cb 86 ff ff       	call   0x100125e0
10019f15:	8b f8                	mov    edi,eax
10019f17:	83 c4 04             	add    esp,0x4
10019f1a:	85 ff                	test   edi,edi
10019f1c:	0f 84 1e 2d 00 00    	je     0x1001cc40
10019f22:	68 40 88 1a 10       	push   0x101a8840
10019f27:	6a 00                	push   0x0
10019f29:	e8 32 e5 0f 00       	call   0x10118460
10019f2e:	8b f0                	mov    esi,eax
10019f30:	83 c4 08             	add    esp,0x8
10019f33:	85 f6                	test   esi,esi
10019f35:	0f 84 05 2d 00 00    	je     0x1001cc40
10019f3b:	6a 02                	push   0x2
10019f3d:	ff 15 94 30 22 10    	call   DWORD PTR ds:0x10223094
10019f43:	83 c4 04             	add    esp,0x4
10019f46:	50                   	push   eax
10019f47:	6a 01                	push   0x1
10019f49:	ff 15 94 30 22 10    	call   DWORD PTR ds:0x10223094
10019f4f:	83 c4 04             	add    esp,0x4
10019f52:	50                   	push   eax
10019f53:	57                   	push   edi
10019f54:	ff 76 04             	push   DWORD PTR [esi+0x4]
10019f57:	e8 64 e6 ff ff       	call   0x100185c0
10019f5c:	83 c4 04             	add    esp,0x4
10019f5f:	8b c8                	mov    ecx,eax
10019f61:	e8 3a 95 07 00       	call   0x100934a0
10019f66:	5f                   	pop    edi
10019f67:	5e                   	pop    esi
10019f68:	5b                   	pop    ebx
10019f69:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
10019f6c:	33 cd                	xor    ecx,ebp
10019f6e:	e8 40 3c 12 00       	call   0x1013dbb3
10019f73:	8b e5                	mov    esp,ebp
10019f75:	5d                   	pop    ebp
10019f76:	c3                   	ret
