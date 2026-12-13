
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10052d20 <.text+0x51d20>:
10052d20:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10052d25:	56                   	push   esi
10052d26:	8b f1                	mov    esi,ecx
10052d28:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
10052d2c:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
10052d33:	00 
10052d34:	0f 2f c1             	comiss xmm0,xmm1
10052d37:	0f 87 af 00 00 00    	ja     0x10052dec
10052d3d:	f3 0f 10 86 d0 01 00 	movss  xmm0,DWORD PTR [esi+0x1d0]
10052d44:	00 
10052d45:	0f 2f c1             	comiss xmm0,xmm1
10052d48:	0f 87 9e 00 00 00    	ja     0x10052dec
10052d4e:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
10052d55:	0f 85 91 00 00 00    	jne    0x10052dec
10052d5b:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
10052d62:	0f 85 84 00 00 00    	jne    0x10052dec
10052d68:	8b 06                	mov    eax,DWORD PTR [esi]
10052d6a:	8a 8e 00 02 00 00    	mov    cl,BYTE PTR [esi+0x200]
10052d70:	05 98 01 00 00       	add    eax,0x198
10052d75:	80 be 78 01 00 00 00 	cmp    BYTE PTR [esi+0x178],0x0
10052d7c:	6a 00                	push   0x0
10052d7e:	6a 01                	push   0x1
10052d80:	74 16                	je     0x10052d98
10052d82:	8b 00                	mov    eax,DWORD PTR [eax]
10052d84:	84 c9                	test   cl,cl
10052d86:	8b ce                	mov    ecx,esi
10052d88:	74 08                	je     0x10052d92
10052d8a:	6a 21                	push   0x21
10052d8c:	ff d0                	call   eax
10052d8e:	32 c0                	xor    al,al
10052d90:	eb 1a                	jmp    0x10052dac
10052d92:	6a 20                	push   0x20
10052d94:	ff d0                	call   eax
10052d96:	eb 12                	jmp    0x10052daa
10052d98:	84 c9                	test   cl,cl
10052d9a:	8b ce                	mov    ecx,esi
10052d9c:	74 08                	je     0x10052da6
10052d9e:	6a 0d                	push   0xd
10052da0:	ff 10                	call   DWORD PTR [eax]
10052da2:	32 c0                	xor    al,al
10052da4:	eb 06                	jmp    0x10052dac
10052da6:	6a 06                	push   0x6
10052da8:	ff 10                	call   DWORD PTR [eax]
10052daa:	b0 01                	mov    al,0x1
10052dac:	88 86 00 02 00 00    	mov    BYTE PTR [esi+0x200],al
10052db2:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10052db7:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10052dbb:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
10052dc2:	10 
10052dc3:	f3 0f 11 86 d0 01 00 	movss  DWORD PTR [esi+0x1d0],xmm0
10052dca:	00 
10052dcb:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
10052dd2:	00 
10052dd3:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10052dd8:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10052ddc:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
10052de3:	10 
10052de4:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
10052deb:	00 
10052dec:	5e                   	pop    esi
10052ded:	c3                   	ret
