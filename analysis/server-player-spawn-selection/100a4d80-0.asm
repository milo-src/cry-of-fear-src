
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100a4d80 <.text+0xa3d80>:
100a4d80:	56                   	push   esi
100a4d81:	8b f1                	mov    esi,ecx
100a4d83:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a4d86:	8b 88 d8 01 00 00    	mov    ecx,DWORD PTR [eax+0x1d8]
100a4d8c:	85 c9                	test   ecx,ecx
100a4d8e:	0f 84 ca 02 00 00    	je     0x100a505e
100a4d94:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100a4d99:	57                   	push   edi
100a4d9a:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100a4da0:	03 c1                	add    eax,ecx
100a4da2:	50                   	push   eax
100a4da3:	6a 00                	push   0x0
100a4da5:	e8 e6 37 07 00       	call   0x10118590
100a4daa:	8b f8                	mov    edi,eax
100a4dac:	83 c4 08             	add    esp,0x8
100a4daf:	85 ff                	test   edi,edi
100a4db1:	0f 84 a6 02 00 00    	je     0x100a505d
100a4db7:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100a4dba:	8b 57 04             	mov    edx,DWORD PTR [edi+0x4]
100a4dbd:	8b 89 48 02 00 00    	mov    ecx,DWORD PTR [ecx+0x248]
100a4dc3:	89 8a 48 02 00 00    	mov    DWORD PTR [edx+0x248],ecx
100a4dc9:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100a4dcc:	f6 81 a4 01 00 00 01 	test   BYTE PTR [ecx+0x1a4],0x1
100a4dd3:	0f 84 84 02 00 00    	je     0x100a505d
100a4dd9:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100a4ddc:	ba e4 9c 1c 10       	mov    edx,0x101c9ce4
100a4de1:	8b 88 0c 02 00 00    	mov    ecx,DWORD PTR [eax+0x20c]
100a4de7:	8d 81 80 00 00 00    	lea    eax,[ecx+0x80]
100a4ded:	f7 d9                	neg    ecx
100a4def:	1b c9                	sbb    ecx,ecx
100a4df1:	23 c8                	and    ecx,eax
100a4df3:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100a4df8:	8b 09                	mov    ecx,DWORD PTR [ecx]
100a4dfa:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
100a4e00:	8a 01                	mov    al,BYTE PTR [ecx]
100a4e02:	3a 02                	cmp    al,BYTE PTR [edx]
100a4e04:	75 1a                	jne    0x100a4e20
100a4e06:	84 c0                	test   al,al
100a4e08:	74 12                	je     0x100a4e1c
100a4e0a:	8a 41 01             	mov    al,BYTE PTR [ecx+0x1]
100a4e0d:	3a 42 01             	cmp    al,BYTE PTR [edx+0x1]
100a4e10:	75 0e                	jne    0x100a4e20
100a4e12:	83 c1 02             	add    ecx,0x2
100a4e15:	83 c2 02             	add    edx,0x2
100a4e18:	84 c0                	test   al,al
100a4e1a:	75 e4                	jne    0x100a4e00
100a4e1c:	33 c0                	xor    eax,eax
100a4e1e:	eb 05                	jmp    0x100a4e25
100a4e20:	1b c0                	sbb    eax,eax
100a4e22:	83 c8 01             	or     eax,0x1
100a4e25:	85 c0                	test   eax,eax
100a4e27:	75 51                	jne    0x100a4e7a
100a4e29:	6a 01                	push   0x1
100a4e2b:	e8 50 48 07 00       	call   0x10119680
100a4e30:	8b f0                	mov    esi,eax
100a4e32:	83 c4 04             	add    esp,0x4
100a4e35:	85 f6                	test   esi,esi
100a4e37:	74 41                	je     0x100a4e7a
100a4e39:	8b 16                	mov    edx,DWORD PTR [esi]
100a4e3b:	8b ce                	mov    ecx,esi
100a4e3d:	ff 92 d0 00 00 00    	call   DWORD PTR [edx+0xd0]
100a4e43:	85 c0                	test   eax,eax
100a4e45:	74 33                	je     0x100a4e7a
100a4e47:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100a4e4a:	83 c0 08             	add    eax,0x8
100a4e4d:	50                   	push   eax
100a4e4e:	56                   	push   esi
100a4e4f:	e8 8c 51 07 00       	call   0x10119fe0
100a4e54:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100a4e57:	83 c4 08             	add    esp,0x8
100a4e5a:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100a4e5d:	f3 0f 7e 40 50       	movq   xmm0,QWORD PTR [eax+0x50]
100a4e62:	66 0f d6 41 50       	movq   QWORD PTR [ecx+0x50],xmm0
100a4e67:	8b 40 58             	mov    eax,DWORD PTR [eax+0x58]
100a4e6a:	89 41 58             	mov    DWORD PTR [ecx+0x58],eax
100a4e6d:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a4e70:	c7 80 a0 00 00 00 01 	mov    DWORD PTR [eax+0xa0],0x1
100a4e77:	00 00 00 
100a4e7a:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100a4e7d:	ba f4 9c 1c 10       	mov    edx,0x101c9cf4
100a4e82:	8b 88 0c 02 00 00    	mov    ecx,DWORD PTR [eax+0x20c]
100a4e88:	8d 81 80 00 00 00    	lea    eax,[ecx+0x80]
100a4e8e:	f7 d9                	neg    ecx
100a4e90:	1b c9                	sbb    ecx,ecx
100a4e92:	23 c8                	and    ecx,eax
100a4e94:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100a4e99:	8b 09                	mov    ecx,DWORD PTR [ecx]
100a4e9b:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
100a4ea1:	8a 01                	mov    al,BYTE PTR [ecx]
100a4ea3:	3a 02                	cmp    al,BYTE PTR [edx]
100a4ea5:	75 1a                	jne    0x100a4ec1
100a4ea7:	84 c0                	test   al,al
100a4ea9:	74 12                	je     0x100a4ebd
100a4eab:	8a 41 01             	mov    al,BYTE PTR [ecx+0x1]
100a4eae:	3a 42 01             	cmp    al,BYTE PTR [edx+0x1]
100a4eb1:	75 0e                	jne    0x100a4ec1
100a4eb3:	83 c1 02             	add    ecx,0x2
100a4eb6:	83 c2 02             	add    edx,0x2
100a4eb9:	84 c0                	test   al,al
100a4ebb:	75 e4                	jne    0x100a4ea1
100a4ebd:	33 c0                	xor    eax,eax
100a4ebf:	eb 05                	jmp    0x100a4ec6
100a4ec1:	1b c0                	sbb    eax,eax
100a4ec3:	83 c8 01             	or     eax,0x1
100a4ec6:	85 c0                	test   eax,eax
100a4ec8:	75 51                	jne    0x100a4f1b
100a4eca:	6a 02                	push   0x2
100a4ecc:	e8 af 47 07 00       	call   0x10119680
100a4ed1:	8b f0                	mov    esi,eax
100a4ed3:	83 c4 04             	add    esp,0x4
100a4ed6:	85 f6                	test   esi,esi
100a4ed8:	74 41                	je     0x100a4f1b
100a4eda:	8b 16                	mov    edx,DWORD PTR [esi]
100a4edc:	8b ce                	mov    ecx,esi
100a4ede:	ff 92 d0 00 00 00    	call   DWORD PTR [edx+0xd0]
100a4ee4:	85 c0                	test   eax,eax
100a4ee6:	74 33                	je     0x100a4f1b
100a4ee8:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100a4eeb:	83 c0 08             	add    eax,0x8
100a4eee:	50                   	push   eax
100a4eef:	56                   	push   esi
100a4ef0:	e8 eb 50 07 00       	call   0x10119fe0
100a4ef5:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100a4ef8:	83 c4 08             	add    esp,0x8
100a4efb:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100a4efe:	f3 0f 7e 40 50       	movq   xmm0,QWORD PTR [eax+0x50]
100a4f03:	66 0f d6 41 50       	movq   QWORD PTR [ecx+0x50],xmm0
100a4f08:	8b 40 58             	mov    eax,DWORD PTR [eax+0x58]
100a4f0b:	89 41 58             	mov    DWORD PTR [ecx+0x58],eax
100a4f0e:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a4f11:	c7 80 a0 00 00 00 01 	mov    DWORD PTR [eax+0xa0],0x1
100a4f18:	00 00 00 
100a4f1b:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100a4f1e:	ba 04 9d 1c 10       	mov    edx,0x101c9d04
100a4f23:	8b 88 0c 02 00 00    	mov    ecx,DWORD PTR [eax+0x20c]
100a4f29:	8d 81 80 00 00 00    	lea    eax,[ecx+0x80]
100a4f2f:	f7 d9                	neg    ecx
100a4f31:	1b c9                	sbb    ecx,ecx
100a4f33:	23 c8                	and    ecx,eax
100a4f35:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100a4f3a:	8b 09                	mov    ecx,DWORD PTR [ecx]
100a4f3c:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
100a4f42:	8a 01                	mov    al,BYTE PTR [ecx]
100a4f44:	3a 02                	cmp    al,BYTE PTR [edx]
100a4f46:	75 1a                	jne    0x100a4f62
100a4f48:	84 c0                	test   al,al
100a4f4a:	74 12                	je     0x100a4f5e
100a4f4c:	8a 41 01             	mov    al,BYTE PTR [ecx+0x1]
100a4f4f:	3a 42 01             	cmp    al,BYTE PTR [edx+0x1]
100a4f52:	75 0e                	jne    0x100a4f62
100a4f54:	83 c1 02             	add    ecx,0x2
100a4f57:	83 c2 02             	add    edx,0x2
100a4f5a:	84 c0                	test   al,al
100a4f5c:	75 e4                	jne    0x100a4f42
100a4f5e:	33 c0                	xor    eax,eax
100a4f60:	eb 05                	jmp    0x100a4f67
100a4f62:	1b c0                	sbb    eax,eax
100a4f64:	83 c8 01             	or     eax,0x1
100a4f67:	85 c0                	test   eax,eax
100a4f69:	75 51                	jne    0x100a4fbc
100a4f6b:	6a 03                	push   0x3
100a4f6d:	e8 0e 47 07 00       	call   0x10119680
100a4f72:	8b f0                	mov    esi,eax
100a4f74:	83 c4 04             	add    esp,0x4
100a4f77:	85 f6                	test   esi,esi
100a4f79:	74 41                	je     0x100a4fbc
100a4f7b:	8b 16                	mov    edx,DWORD PTR [esi]
100a4f7d:	8b ce                	mov    ecx,esi
100a4f7f:	ff 92 d0 00 00 00    	call   DWORD PTR [edx+0xd0]
100a4f85:	85 c0                	test   eax,eax
100a4f87:	74 33                	je     0x100a4fbc
100a4f89:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100a4f8c:	83 c0 08             	add    eax,0x8
100a4f8f:	50                   	push   eax
100a4f90:	56                   	push   esi
100a4f91:	e8 4a 50 07 00       	call   0x10119fe0
100a4f96:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100a4f99:	83 c4 08             	add    esp,0x8
100a4f9c:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100a4f9f:	f3 0f 7e 40 50       	movq   xmm0,QWORD PTR [eax+0x50]
100a4fa4:	66 0f d6 41 50       	movq   QWORD PTR [ecx+0x50],xmm0
100a4fa9:	8b 40 58             	mov    eax,DWORD PTR [eax+0x58]
100a4fac:	89 41 58             	mov    DWORD PTR [ecx+0x58],eax
100a4faf:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a4fb2:	c7 80 a0 00 00 00 01 	mov    DWORD PTR [eax+0xa0],0x1
100a4fb9:	00 00 00 
100a4fbc:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100a4fbf:	ba 14 9d 1c 10       	mov    edx,0x101c9d14
100a4fc4:	8b 88 0c 02 00 00    	mov    ecx,DWORD PTR [eax+0x20c]
100a4fca:	8d 81 80 00 00 00    	lea    eax,[ecx+0x80]
100a4fd0:	f7 d9                	neg    ecx
100a4fd2:	1b c9                	sbb    ecx,ecx
100a4fd4:	23 c8                	and    ecx,eax
100a4fd6:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100a4fdb:	8b 09                	mov    ecx,DWORD PTR [ecx]
100a4fdd:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
100a4fe3:	8a 01                	mov    al,BYTE PTR [ecx]
100a4fe5:	3a 02                	cmp    al,BYTE PTR [edx]
100a4fe7:	75 1a                	jne    0x100a5003
100a4fe9:	84 c0                	test   al,al
100a4feb:	74 12                	je     0x100a4fff
100a4fed:	8a 41 01             	mov    al,BYTE PTR [ecx+0x1]
100a4ff0:	3a 42 01             	cmp    al,BYTE PTR [edx+0x1]
100a4ff3:	75 0e                	jne    0x100a5003
100a4ff5:	83 c1 02             	add    ecx,0x2
100a4ff8:	83 c2 02             	add    edx,0x2
100a4ffb:	84 c0                	test   al,al
100a4ffd:	75 e4                	jne    0x100a4fe3
100a4fff:	33 c0                	xor    eax,eax
100a5001:	eb 05                	jmp    0x100a5008
100a5003:	1b c0                	sbb    eax,eax
100a5005:	83 c8 01             	or     eax,0x1
100a5008:	85 c0                	test   eax,eax
100a500a:	75 51                	jne    0x100a505d
100a500c:	6a 04                	push   0x4
100a500e:	e8 6d 46 07 00       	call   0x10119680
100a5013:	8b f0                	mov    esi,eax
100a5015:	83 c4 04             	add    esp,0x4
100a5018:	85 f6                	test   esi,esi
100a501a:	74 41                	je     0x100a505d
100a501c:	8b 16                	mov    edx,DWORD PTR [esi]
100a501e:	8b ce                	mov    ecx,esi
100a5020:	ff 92 d0 00 00 00    	call   DWORD PTR [edx+0xd0]
100a5026:	85 c0                	test   eax,eax
100a5028:	74 33                	je     0x100a505d
100a502a:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100a502d:	83 c0 08             	add    eax,0x8
100a5030:	50                   	push   eax
100a5031:	56                   	push   esi
100a5032:	e8 a9 4f 07 00       	call   0x10119fe0
100a5037:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100a503a:	83 c4 08             	add    esp,0x8
100a503d:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100a5040:	f3 0f 7e 40 50       	movq   xmm0,QWORD PTR [eax+0x50]
100a5045:	66 0f d6 41 50       	movq   QWORD PTR [ecx+0x50],xmm0
100a504a:	8b 40 58             	mov    eax,DWORD PTR [eax+0x58]
100a504d:	89 41 58             	mov    DWORD PTR [ecx+0x58],eax
100a5050:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a5053:	c7 80 a0 00 00 00 01 	mov    DWORD PTR [eax+0xa0],0x1
100a505a:	00 00 00 
100a505d:	5f                   	pop    edi
100a505e:	5e                   	pop    esi
100a505f:	c2 10 00             	ret    0x10
