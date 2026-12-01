
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100e9eb0 <.text+0xe8eb0>:
100e9eb0:	56                   	push   esi
100e9eb1:	8b f1                	mov    esi,ecx
100e9eb3:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e9eb6:	83 b8 c4 01 00 00 03 	cmp    DWORD PTR [eax+0x1c4],0x3
100e9ebd:	0f 8d 92 00 00 00    	jge    0x100e9f55
100e9ec3:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
100e9ec9:	85 c9                	test   ecx,ecx
100e9ecb:	74 1c                	je     0x100e9ee9
100e9ecd:	8b 01                	mov    eax,DWORD PTR [ecx]
100e9ecf:	ff 50 20             	call   DWORD PTR [eax+0x20]
100e9ed2:	85 c0                	test   eax,eax
100e9ed4:	74 13                	je     0x100e9ee9
100e9ed6:	6a 09                	push   0x9
100e9ed8:	6a 00                	push   0x0
100e9eda:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100e9ee0:	8b 0c 85 08 7f 21 10 	mov    ecx,DWORD PTR [eax*4+0x10217f08]
100e9ee7:	eb 3c                	jmp    0x100e9f25
100e9ee9:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e9eec:	f3 0f 10 80 68 02 00 	movss  xmm0,DWORD PTR [eax+0x268]
100e9ef3:	00 
100e9ef4:	0f 2e 05 70 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1370
100e9efb:	9f                   	lahf
100e9efc:	f6 c4 44             	test   ah,0x44
100e9eff:	7b 13                	jnp    0x100e9f14
100e9f01:	6a 07                	push   0x7
100e9f03:	6a 00                	push   0x0
100e9f05:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100e9f0b:	8b 0c 85 6c 7f 21 10 	mov    ecx,DWORD PTR [eax*4+0x10217f6c]
100e9f12:	eb 11                	jmp    0x100e9f25
100e9f14:	6a 0f                	push   0xf
100e9f16:	6a 00                	push   0x0
100e9f18:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100e9f1e:	8b 0c 85 78 7e 21 10 	mov    ecx,DWORD PTR [eax*4+0x10217e78]
100e9f25:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e9f28:	83 c4 08             	add    esp,0x8
100e9f2b:	8b 80 0c 02 00 00    	mov    eax,DWORD PTR [eax+0x20c]
100e9f31:	6a 64                	push   0x64
100e9f33:	6a 00                	push   0x0
100e9f35:	83 ec 08             	sub    esp,0x8
100e9f38:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100e9f3f:	3f 
100e9f40:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100e9f47:	51                   	push   ecx
100e9f48:	6a 02                	push   0x2
100e9f4a:	50                   	push   eax
100e9f4b:	e8 a0 2a 01 00       	call   0x100fc9f0
100e9f50:	83 c4 1c             	add    esp,0x1c
100e9f53:	5e                   	pop    esi
100e9f54:	c3                   	ret
100e9f55:	80 be a8 05 00 00 00 	cmp    BYTE PTR [esi+0x5a8],0x0
100e9f5c:	0f 85 8a 00 00 00    	jne    0x100e9fec
100e9f62:	6a 02                	push   0x2
100e9f64:	6a 00                	push   0x0
100e9f66:	c6 86 a8 05 00 00 01 	mov    BYTE PTR [esi+0x5a8],0x1
100e9f6d:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100e9f73:	83 c4 08             	add    esp,0x8
100e9f76:	83 e8 00             	sub    eax,0x0
100e9f79:	74 43                	je     0x100e9fbe
100e9f7b:	83 e8 01             	sub    eax,0x1
100e9f7e:	74 21                	je     0x100e9fa1
100e9f80:	83 e8 01             	sub    eax,0x1
100e9f83:	75 67                	jne    0x100e9fec
100e9f85:	6a 64                	push   0x64
100e9f87:	50                   	push   eax
100e9f88:	83 ec 08             	sub    esp,0x8
100e9f8b:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100e9f92:	3f 
100e9f93:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100e9f9a:	68 08 8f 1a 10       	push   0x101a8f08
100e9f9f:	eb 38                	jmp    0x100e9fd9
100e9fa1:	6a 64                	push   0x64
100e9fa3:	6a 00                	push   0x0
100e9fa5:	83 ec 08             	sub    esp,0x8
100e9fa8:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100e9faf:	3f 
100e9fb0:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100e9fb7:	68 e4 8e 1a 10       	push   0x101a8ee4
100e9fbc:	eb 1b                	jmp    0x100e9fd9
100e9fbe:	6a 64                	push   0x64
100e9fc0:	6a 00                	push   0x0
100e9fc2:	83 ec 08             	sub    esp,0x8
100e9fc5:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100e9fcc:	3f 
100e9fcd:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100e9fd4:	68 c0 8e 1a 10       	push   0x101a8ec0
100e9fd9:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e9fdc:	6a 02                	push   0x2
100e9fde:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100e9fe4:	e8 07 2a 01 00       	call   0x100fc9f0
100e9fe9:	83 c4 1c             	add    esp,0x1c
100e9fec:	5e                   	pop    esi
100e9fed:	c3                   	ret
