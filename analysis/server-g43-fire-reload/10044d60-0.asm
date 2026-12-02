
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10044d60 <.text+0x43d60>:
10044d60:	56                   	push   esi
10044d61:	8b f1                	mov    esi,ecx
10044d63:	8b 96 dc 01 00 00    	mov    edx,DWORD PTR [esi+0x1dc]
10044d69:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10044d6f:	8b 94 90 40 25 00 00 	mov    edx,DWORD PTR [eax+edx*4+0x2540]
10044d76:	85 d2                	test   edx,edx
10044d78:	0f 8e d4 00 00 00    	jle    0x10044e52
10044d7e:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10044d83:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
10044d8a:	00 
10044d8b:	0f 2f 00             	comiss xmm0,DWORD PTR [eax]
10044d8e:	0f 87 be 00 00 00    	ja     0x10044e52
10044d94:	8b 86 28 01 00 00    	mov    eax,DWORD PTR [esi+0x128]
10044d9a:	83 f8 01             	cmp    eax,0x1
10044d9d:	0f 84 af 00 00 00    	je     0x10044e52
10044da3:	83 f8 02             	cmp    eax,0x2
10044da6:	0f 8f a6 00 00 00    	jg     0x10044e52
10044dac:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
10044db3:	0f 85 99 00 00 00    	jne    0x10044e52
10044db9:	80 be a4 01 00 00 00 	cmp    BYTE PTR [esi+0x1a4],0x0
10044dc0:	0f 85 8c 00 00 00    	jne    0x10044e52
10044dc6:	80 be 78 01 00 00 00 	cmp    BYTE PTR [esi+0x178],0x0
10044dcd:	74 09                	je     0x10044dd8
10044dcf:	c6 86 a4 01 00 00 01 	mov    BYTE PTR [esi+0x1a4],0x1
10044dd6:	5e                   	pop    esi
10044dd7:	c3                   	ret
10044dd8:	8b 8e e4 01 00 00    	mov    ecx,DWORD PTR [esi+0x1e4]
10044dde:	b8 0a 00 00 00       	mov    eax,0xa
10044de3:	2b c1                	sub    eax,ecx
10044de5:	3b c2                	cmp    eax,edx
10044de7:	7d 04                	jge    0x10044ded
10044de9:	85 c0                	test   eax,eax
10044deb:	74 65                	je     0x10044e52
10044ded:	6a 00                	push   0x0
10044def:	6a 00                	push   0x0
10044df1:	51                   	push   ecx
10044df2:	85 c9                	test   ecx,ecx
10044df4:	c7 86 28 01 00 00 02 	mov    DWORD PTR [esi+0x128],0x2
10044dfb:	00 00 00 
10044dfe:	c7 86 e4 01 00 00 00 	mov    DWORD PTR [esi+0x1e4],0x0
10044e05:	00 00 00 
10044e08:	8b ce                	mov    ecx,esi
10044e0a:	74 24                	je     0x10044e30
10044e0c:	c7 04 24 52 b8 2e 40 	mov    DWORD PTR [esp],0x402eb852
10044e13:	6a 1d                	push   0x1d
10044e15:	6a 0a                	push   0xa
10044e17:	e8 44 77 0d 00       	call   0x1011c560
10044e1c:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10044e22:	6a 00                	push   0x0
10044e24:	68 b0 03 1b 10       	push   0x101b03b0
10044e29:	e8 12 54 0a 00       	call   0x100ea240
10044e2e:	5e                   	pop    esi
10044e2f:	c3                   	ret
10044e30:	c7 04 24 71 3d 4a 40 	mov    DWORD PTR [esp],0x404a3d71
10044e37:	6a 1c                	push   0x1c
10044e39:	6a 0a                	push   0xa
10044e3b:	e8 20 77 0d 00       	call   0x1011c560
10044e40:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10044e46:	6a 00                	push   0x0
10044e48:	68 bc 03 1b 10       	push   0x101b03bc
10044e4d:	e8 ee 53 0a 00       	call   0x100ea240
10044e52:	5e                   	pop    esi
10044e53:	c3                   	ret
