
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10031f00 <.text+0x30f00>:
10031f00:	55                   	push   ebp
10031f01:	8b ec                	mov    ebp,esp
10031f03:	8b 89 60 01 00 00    	mov    ecx,DWORD PTR [ecx+0x160]
10031f09:	53                   	push   ebx
10031f0a:	8a 5d 0c             	mov    bl,BYTE PTR [ebp+0xc]
10031f0d:	56                   	push   esi
10031f0e:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10031f11:	56                   	push   esi
10031f12:	e8 f9 e3 0a 00       	call   0x100e0310
10031f17:	85 c0                	test   eax,eax
10031f19:	74 1d                	je     0x10031f38
10031f1b:	8b 88 6c 01 00 00    	mov    ecx,DWORD PTR [eax+0x16c]
10031f21:	85 c9                	test   ecx,ecx
10031f23:	74 13                	je     0x10031f38
10031f25:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10031f2a:	5e                   	pop    esi
10031f2b:	5b                   	pop    ebx
10031f2c:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10031f32:	03 c1                	add    eax,ecx
10031f34:	5d                   	pop    ebp
10031f35:	c2 08 00             	ret    0x8
10031f38:	8d 46 ff             	lea    eax,[esi-0x1]
10031f3b:	83 f8 14             	cmp    eax,0x14
10031f3e:	0f 87 99 00 00 00    	ja     0x10031fdd
10031f44:	84 db                	test   bl,bl
10031f46:	74 0e                	je     0x10031f56
10031f48:	0f b6 80 0c 20 03 10 	movzx  eax,BYTE PTR [eax+0x1003200c]
10031f4f:	ff 24 85 e8 1f 03 10 	jmp    DWORD PTR [eax*4+0x10031fe8]
10031f56:	0f b6 80 58 20 03 10 	movzx  eax,BYTE PTR [eax+0x10032058]
10031f5d:	ff 24 85 24 20 03 10 	jmp    DWORD PTR [eax*4+0x10032024]
10031f64:	5e                   	pop    esi
10031f65:	b8 d8 dd 1a 10       	mov    eax,0x101addd8
10031f6a:	5b                   	pop    ebx
10031f6b:	5d                   	pop    ebp
10031f6c:	c2 08 00             	ret    0x8
10031f6f:	5e                   	pop    esi
10031f70:	b8 04 de 1a 10       	mov    eax,0x101ade04
10031f75:	5b                   	pop    ebx
10031f76:	5d                   	pop    ebp
10031f77:	c2 08 00             	ret    0x8
10031f7a:	5e                   	pop    esi
10031f7b:	b8 20 dd 1a 10       	mov    eax,0x101add20
10031f80:	5b                   	pop    ebx
10031f81:	5d                   	pop    ebp
10031f82:	c2 08 00             	ret    0x8
10031f85:	5e                   	pop    esi
10031f86:	b8 44 dd 1a 10       	mov    eax,0x101add44
10031f8b:	5b                   	pop    ebx
10031f8c:	5d                   	pop    ebp
10031f8d:	c2 08 00             	ret    0x8
10031f90:	5e                   	pop    esi
10031f91:	b8 64 dd 1a 10       	mov    eax,0x101add64
10031f96:	5b                   	pop    ebx
10031f97:	5d                   	pop    ebp
10031f98:	c2 08 00             	ret    0x8
10031f9b:	5e                   	pop    esi
10031f9c:	b8 8c dd 1a 10       	mov    eax,0x101add8c
10031fa1:	5b                   	pop    ebx
10031fa2:	5d                   	pop    ebp
10031fa3:	c2 08 00             	ret    0x8
10031fa6:	5e                   	pop    esi
10031fa7:	b8 f0 dc 1a 10       	mov    eax,0x101adcf0
10031fac:	5b                   	pop    ebx
10031fad:	5d                   	pop    ebp
10031fae:	c2 08 00             	ret    0x8
10031fb1:	5e                   	pop    esi
10031fb2:	b8 28 de 1a 10       	mov    eax,0x101ade28
10031fb7:	5b                   	pop    ebx
10031fb8:	5d                   	pop    ebp
10031fb9:	c2 08 00             	ret    0x8
10031fbc:	5e                   	pop    esi
10031fbd:	b8 ac dd 1a 10       	mov    eax,0x101addac
10031fc2:	5b                   	pop    ebx
10031fc3:	5d                   	pop    ebp
10031fc4:	c2 08 00             	ret    0x8
10031fc7:	5e                   	pop    esi
10031fc8:	b8 ac b3 1a 10       	mov    eax,0x101ab3ac
10031fcd:	5b                   	pop    ebx
10031fce:	5d                   	pop    ebp
10031fcf:	c2 08 00             	ret    0x8
10031fd2:	5e                   	pop    esi
10031fd3:	b8 cc dc 1a 10       	mov    eax,0x101adccc
10031fd8:	5b                   	pop    ebx
10031fd9:	5d                   	pop    ebp
10031fda:	c2 08 00             	ret    0x8
10031fdd:	5e                   	pop    esi
10031fde:	b8 f4 9a 1a 10       	mov    eax,0x101a9af4
10031fe3:	5b                   	pop    ebx
10031fe4:	5d                   	pop    ebp
10031fe5:	c2 08 00             	ret    0x8
