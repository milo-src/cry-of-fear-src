
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10065ef0 <.text+0x64ef0>:
10065ef0:	56                   	push   esi
10065ef1:	8b f1                	mov    esi,ecx
10065ef3:	81 be e4 01 00 00 66 	cmp    DWORD PTR [esi+0x1e4],0xfffffd66
10065efa:	fd ff ff 
10065efd:	75 0a                	jne    0x10065f09
10065eff:	c7 86 e4 01 00 00 00 	mov    DWORD PTR [esi+0x1e4],0x0
10065f06:	00 00 00 
10065f09:	33 c0                	xor    eax,eax
10065f0b:	c6 86 08 02 00 00 00 	mov    BYTE PTR [esi+0x208],0x0
10065f12:	81 be 40 01 00 00 9a 	cmp    DWORD PTR [esi+0x140],0x29a
10065f19:	02 00 00 
10065f1c:	b9 04 78 1b 10       	mov    ecx,0x101b7804
10065f21:	c7 86 28 01 00 00 00 	mov    DWORD PTR [esi+0x128],0x0
10065f28:	00 00 00 
10065f2b:	0f 94 c0             	sete   al
10065f2e:	c6 86 05 01 00 00 00 	mov    BYTE PTR [esi+0x105],0x0
10065f35:	89 86 40 01 00 00    	mov    DWORD PTR [esi+0x140],eax
10065f3b:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10065f40:	6a 00                	push   0x0
10065f42:	2b 88 98 00 00 00    	sub    ecx,DWORD PTR [eax+0x98]
10065f48:	51                   	push   ecx
10065f49:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10065f4f:	e8 3c de 08 00       	call   0x100f3d90
10065f54:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
10065f5a:	85 c9                	test   ecx,ecx
10065f5c:	74 27                	je     0x10065f85
10065f5e:	8b 01                	mov    eax,DWORD PTR [ecx]
10065f60:	ff 50 20             	call   DWORD PTR [eax+0x20]
10065f63:	85 c0                	test   eax,eax
10065f65:	74 1e                	je     0x10065f85
10065f67:	6a 00                	push   0x0
10065f69:	6a 00                	push   0x0
10065f6b:	68 20 78 1b 10       	push   0x101b7820
10065f70:	6a 01                	push   0x1
10065f72:	68 40 77 1b 10       	push   0x101b7740
10065f77:	68 c8 76 1b 10       	push   0x101b76c8
10065f7c:	8b ce                	mov    ecx,esi
10065f7e:	e8 1d 62 0b 00       	call   0x1011c1a0
10065f83:	5e                   	pop    esi
10065f84:	c3                   	ret
10065f85:	8b 8e 68 01 00 00    	mov    ecx,DWORD PTR [esi+0x168]
10065f8b:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10065f91:	6a 00                	push   0x0
10065f93:	6a 00                	push   0x0
10065f95:	68 20 78 1b 10       	push   0x101b7820
10065f9a:	80 bc 01 f4 03 00 00 	cmp    BYTE PTR [ecx+eax*1+0x3f4],0x0
10065fa1:	00 
10065fa2:	75 1d                	jne    0x10065fc1
10065fa4:	6a 13                	push   0x13
10065fa6:	68 f4 9a 1a 10       	push   0x101a9af4
10065fab:	c6 84 01 f4 03 00 00 	mov    BYTE PTR [ecx+eax*1+0x3f4],0x1
10065fb2:	01 
10065fb3:	8b ce                	mov    ecx,esi
10065fb5:	68 c8 76 1b 10       	push   0x101b76c8
10065fba:	e8 e1 61 0b 00       	call   0x1011c1a0
10065fbf:	5e                   	pop    esi
10065fc0:	c3                   	ret
10065fc1:	6a 01                	push   0x1
10065fc3:	68 f4 9a 1a 10       	push   0x101a9af4
10065fc8:	68 c8 76 1b 10       	push   0x101b76c8
10065fcd:	8b ce                	mov    ecx,esi
10065fcf:	e8 cc 61 0b 00       	call   0x1011c1a0
10065fd4:	5e                   	pop    esi
10065fd5:	c3                   	ret
