
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10024ca0 <.text+0x23ca0>:
10024ca0:	55                   	push   ebp
10024ca1:	8b ec                	mov    ebp,esp
10024ca3:	56                   	push   esi
10024ca4:	8b f1                	mov    esi,ecx
10024ca6:	0f 57 c0             	xorps  xmm0,xmm0
10024ca9:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10024cac:	f3 0f 10 88 68 01 00 	movss  xmm1,DWORD PTR [eax+0x168]
10024cb3:	00 
10024cb4:	0f 2e c8             	ucomiss xmm1,xmm0
10024cb7:	9f                   	lahf
10024cb8:	f6 c4 44             	test   ah,0x44
10024cbb:	0f 8a c0 00 00 00    	jp     0x10024d81
10024cc1:	83 be 18 02 00 00 01 	cmp    DWORD PTR [esi+0x218],0x1
10024cc8:	75 0a                	jne    0x10024cd4
10024cca:	c7 86 18 02 00 00 16 	mov    DWORD PTR [esi+0x218],0x16
10024cd1:	00 00 00 
10024cd4:	57                   	push   edi
10024cd5:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
10024cd8:	8d 47 ff             	lea    eax,[edi-0x1]
10024cdb:	83 f8 1d             	cmp    eax,0x1d
10024cde:	77 23                	ja     0x10024d03
10024ce0:	0f b6 80 98 4d 02 10 	movzx  eax,BYTE PTR [eax+0x10024d98]
10024ce7:	ff 24 85 88 4d 02 10 	jmp    DWORD PTR [eax*4+0x10024d88]
10024cee:	b8 30 00 00 00       	mov    eax,0x30
10024cf3:	eb 10                	jmp    0x10024d05
10024cf5:	b8 1f 00 00 00       	mov    eax,0x1f
10024cfa:	eb 09                	jmp    0x10024d05
10024cfc:	b8 16 00 00 00       	mov    eax,0x16
10024d01:	eb 02                	jmp    0x10024d05
10024d03:	8b c7                	mov    eax,edi
10024d05:	50                   	push   eax
10024d06:	e8 45 9c fe ff       	call   0x1000e950
10024d0b:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10024d0e:	89 be 14 02 00 00    	mov    DWORD PTR [esi+0x214],edi
10024d14:	83 f8 ff             	cmp    eax,0xffffffff
10024d17:	7e 3b                	jle    0x10024d54
10024d19:	39 81 2c 01 00 00    	cmp    DWORD PTR [ecx+0x12c],eax
10024d1f:	75 09                	jne    0x10024d2a
10024d21:	83 be fc 00 00 00 00 	cmp    DWORD PTR [esi+0xfc],0x0
10024d28:	75 0d                	jne    0x10024d37
10024d2a:	c7 81 34 01 00 00 00 	mov    DWORD PTR [ecx+0x134],0x0
10024d31:	00 00 00 
10024d34:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10024d37:	89 81 2c 01 00 00    	mov    DWORD PTR [ecx+0x12c],eax
10024d3d:	8b ce                	mov    ecx,esi
10024d3f:	e8 9c 9c fe ff       	call   0x1000e9e0
10024d44:	8b 06                	mov    eax,DWORD PTR [esi]
10024d46:	8b ce                	mov    ecx,esi
10024d48:	ff 90 c0 01 00 00    	call   DWORD PTR [eax+0x1c0]
10024d4e:	5f                   	pop    edi
10024d4f:	5e                   	pop    esi
10024d50:	5d                   	pop    ebp
10024d51:	c2 04 00             	ret    0x4
10024d54:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10024d59:	57                   	push   edi
10024d5a:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10024d60:	03 01                	add    eax,DWORD PTR [ecx]
10024d62:	50                   	push   eax
10024d63:	68 fc ae 1a 10       	push   0x101aaefc
10024d68:	6a 01                	push   0x1
10024d6a:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
10024d70:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10024d73:	83 c4 10             	add    esp,0x10
10024d76:	c7 80 2c 01 00 00 00 	mov    DWORD PTR [eax+0x12c],0x0
10024d7d:	00 00 00 
10024d80:	5f                   	pop    edi
10024d81:	5e                   	pop    esi
10024d82:	5d                   	pop    ebp
10024d83:	c2 04 00             	ret    0x4
