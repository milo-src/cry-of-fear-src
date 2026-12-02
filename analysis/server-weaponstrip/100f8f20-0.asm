
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100f8f20 <.text+0xf7f20>:
100f8f20:	55                   	push   ebp
100f8f21:	8b ec                	mov    ebp,esp
100f8f23:	56                   	push   esi
100f8f24:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100f8f27:	57                   	push   edi
100f8f28:	8b f9                	mov    edi,ecx
100f8f2a:	85 f6                	test   esi,esi
100f8f2c:	74 0e                	je     0x100f8f3c
100f8f2e:	8b 06                	mov    eax,DWORD PTR [esi]
100f8f30:	8b ce                	mov    ecx,esi
100f8f32:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
100f8f38:	85 c0                	test   eax,eax
100f8f3a:	75 47                	jne    0x100f8f83
100f8f3c:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
100f8f42:	85 c9                	test   ecx,ecx
100f8f44:	0f 84 bb 00 00 00    	je     0x100f9005
100f8f4a:	8b 01                	mov    eax,DWORD PTR [ecx]
100f8f4c:	ff 50 24             	call   DWORD PTR [eax+0x24]
100f8f4f:	85 c0                	test   eax,eax
100f8f51:	0f 85 ae 00 00 00    	jne    0x100f9005
100f8f57:	6a 01                	push   0x1
100f8f59:	ff 15 68 30 22 10    	call   DWORD PTR ds:0x10223068
100f8f5f:	83 c4 04             	add    esp,0x4
100f8f62:	85 c0                	test   eax,eax
100f8f64:	75 12                	jne    0x100f8f78
100f8f66:	50                   	push   eax
100f8f67:	ff 15 5c 30 22 10    	call   DWORD PTR ds:0x1022305c
100f8f6d:	83 c4 04             	add    esp,0x4
100f8f70:	85 c0                	test   eax,eax
100f8f72:	75 04                	jne    0x100f8f78
100f8f74:	33 f6                	xor    esi,esi
100f8f76:	eb 03                	jmp    0x100f8f7b
100f8f78:	8b 70 7c             	mov    esi,DWORD PTR [eax+0x7c]
100f8f7b:	85 f6                	test   esi,esi
100f8f7d:	0f 84 82 00 00 00    	je     0x100f9005
100f8f83:	ff b7 24 01 00 00    	push   DWORD PTR [edi+0x124]
100f8f89:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100f8f8c:	8b ce                	mov    ecx,esi
100f8f8e:	ff b7 20 01 00 00    	push   DWORD PTR [edi+0x120]
100f8f94:	ff b7 1c 01 00 00    	push   DWORD PTR [edi+0x11c]
100f8f9a:	ff b7 18 01 00 00    	push   DWORD PTR [edi+0x118]
100f8fa0:	ff b7 14 01 00 00    	push   DWORD PTR [edi+0x114]
100f8fa6:	ff b7 10 01 00 00    	push   DWORD PTR [edi+0x110]
100f8fac:	ff b7 0c 01 00 00    	push   DWORD PTR [edi+0x10c]
100f8fb2:	ff b7 08 01 00 00    	push   DWORD PTR [edi+0x108]
100f8fb8:	ff b7 04 01 00 00    	push   DWORD PTR [edi+0x104]
100f8fbe:	ff b7 00 01 00 00    	push   DWORD PTR [edi+0x100]
100f8fc4:	ff b7 fc 00 00 00    	push   DWORD PTR [edi+0xfc]
100f8fca:	ff b7 f8 00 00 00    	push   DWORD PTR [edi+0xf8]
100f8fd0:	ff b7 f4 00 00 00    	push   DWORD PTR [edi+0xf4]
100f8fd6:	ff b7 f0 00 00 00    	push   DWORD PTR [edi+0xf0]
100f8fdc:	ff b7 ec 00 00 00    	push   DWORD PTR [edi+0xec]
100f8fe2:	ff b7 e8 00 00 00    	push   DWORD PTR [edi+0xe8]
100f8fe8:	ff b7 e4 00 00 00    	push   DWORD PTR [edi+0xe4]
100f8fee:	ff b7 e0 00 00 00    	push   DWORD PTR [edi+0xe0]
100f8ff4:	ff b7 dc 00 00 00    	push   DWORD PTR [edi+0xdc]
100f8ffa:	ff b0 a4 01 00 00    	push   DWORD PTR [eax+0x1a4]
100f9000:	e8 9b 7f ff ff       	call   0x100f0fa0
100f9005:	5f                   	pop    edi
100f9006:	5e                   	pop    esi
100f9007:	5d                   	pop    ebp
100f9008:	c2 10 00             	ret    0x10
