
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10031ca0 <.text+0x30ca0>:
10031ca0:	55                   	push   ebp
10031ca1:	8b ec                	mov    ebp,esp
10031ca3:	56                   	push   esi
10031ca4:	8b f1                	mov    esi,ecx
10031ca6:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10031cac:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10031caf:	8b 80 a8 01 00 00    	mov    eax,DWORD PTR [eax+0x1a8]
10031cb5:	a9 00 00 04 00       	test   eax,0x40000
10031cba:	0f 85 00 01 00 00    	jne    0x10031dc0
10031cc0:	a9 00 02 00 00       	test   eax,0x200
10031cc5:	0f 84 f5 00 00 00    	je     0x10031dc0
10031ccb:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10031cd0:	53                   	push   ebx
10031cd1:	8a 5d 08             	mov    bl,BYTE PTR [ebp+0x8]
10031cd4:	84 db                	test   bl,bl
10031cd6:	74 0a                	je     0x10031ce2
10031cd8:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
10031cdf:	00 
10031ce0:	eb 08                	jmp    0x10031cea
10031ce2:	f3 0f 10 86 d0 01 00 	movss  xmm0,DWORD PTR [esi+0x1d0]
10031ce9:	00 
10031cea:	0f 2f 00             	comiss xmm0,DWORD PTR [eax]
10031ced:	0f 87 cc 00 00 00    	ja     0x10031dbf
10031cf3:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10031cf6:	6a 64                	push   0x64
10031cf8:	6a 00                	push   0x0
10031cfa:	83 ec 08             	sub    esp,0x8
10031cfd:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10031d04:	3f 
10031d05:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10031d0c:	68 bc 8c 1a 10       	push   0x101a8cbc
10031d11:	6a 01                	push   0x1
10031d13:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10031d19:	e8 d2 ac 0c 00       	call   0x100fc9f0
10031d1e:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10031d24:	33 c0                	xor    eax,eax
10031d26:	83 c4 1c             	add    esp,0x1c
10031d29:	39 81 a8 1e 00 00    	cmp    DWORD PTR [ecx+0x1ea8],eax
10031d2f:	0f 94 c0             	sete   al
10031d32:	89 81 a8 1e 00 00    	mov    DWORD PTR [ecx+0x1ea8],eax
10031d38:	84 db                	test   bl,bl
10031d3a:	74 14                	je     0x10031d50
10031d3c:	6a 03                	push   0x3
10031d3e:	ff b6 60 01 00 00    	push   DWORD PTR [esi+0x160]
10031d44:	b9 c0 18 21 10       	mov    ecx,0x102118c0
10031d49:	e8 c2 71 00 00       	call   0x10038f10
10031d4e:	eb 10                	jmp    0x10031d60
10031d50:	8b 06                	mov    eax,DWORD PTR [esi]
10031d52:	8b ce                	mov    ecx,esi
10031d54:	6a 00                	push   0x0
10031d56:	6a 01                	push   0x1
10031d58:	6a 03                	push   0x3
10031d5a:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10031d60:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10031d66:	83 b8 a8 1e 00 00 00 	cmp    DWORD PTR [eax+0x1ea8],0x0
10031d6d:	8b 88 d0 05 00 00    	mov    ecx,DWORD PTR [eax+0x5d0]
10031d73:	74 0a                	je     0x10031d7f
10031d75:	f6 c1 08             	test   cl,0x8
10031d78:	75 13                	jne    0x10031d8d
10031d7a:	83 c9 08             	or     ecx,0x8
10031d7d:	eb 08                	jmp    0x10031d87
10031d7f:	f6 c1 08             	test   cl,0x8
10031d82:	74 09                	je     0x10031d8d
10031d84:	83 e1 f7             	and    ecx,0xfffffff7
10031d87:	89 88 d0 05 00 00    	mov    DWORD PTR [eax+0x5d0],ecx
10031d8d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10031d92:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10031d96:	0f 5a c0             	cvtps2pd xmm0,xmm0
10031d99:	f2 0f 58 05 48 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e48
10031da0:	10 
10031da1:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10031da5:	84 db                	test   bl,bl
10031da7:	74 0e                	je     0x10031db7
10031da9:	5b                   	pop    ebx
10031daa:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
10031db1:	00 
10031db2:	5e                   	pop    esi
10031db3:	5d                   	pop    ebp
10031db4:	c2 04 00             	ret    0x4
10031db7:	f3 0f 11 86 d0 01 00 	movss  DWORD PTR [esi+0x1d0],xmm0
10031dbe:	00 
10031dbf:	5b                   	pop    ebx
10031dc0:	5e                   	pop    esi
10031dc1:	5d                   	pop    ebp
10031dc2:	c2 04 00             	ret    0x4
