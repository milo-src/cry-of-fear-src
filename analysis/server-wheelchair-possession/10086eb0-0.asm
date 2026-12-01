
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10086eb0 <.text+0x85eb0>:
10086eb0:	55                   	push   ebp
10086eb1:	8b ec                	mov    ebp,esp
10086eb3:	f3 0f 10 45 10       	movss  xmm0,DWORD PTR [ebp+0x10]
10086eb8:	56                   	push   esi
10086eb9:	8b f1                	mov    esi,ecx
10086ebb:	0f 28 d8             	movaps xmm3,xmm0
10086ebe:	80 be 68 03 00 00 00 	cmp    BYTE PTR [esi+0x368],0x0
10086ec5:	74 07                	je     0x10086ece
10086ec7:	33 c0                	xor    eax,eax
10086ec9:	5e                   	pop    esi
10086eca:	5d                   	pop    ebp
10086ecb:	c2 10 00             	ret    0x10
10086ece:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10086ed1:	0f 57 c9             	xorps  xmm1,xmm1
10086ed4:	f3 0f 10 90 64 01 00 	movss  xmm2,DWORD PTR [eax+0x164]
10086edb:	00 
10086edc:	0f 2f c2             	comiss xmm0,xmm2
10086edf:	72 08                	jb     0x10086ee9
10086ee1:	0f 57 c0             	xorps  xmm0,xmm0
10086ee4:	f3 0f 11 45 10       	movss  DWORD PTR [ebp+0x10],xmm0
10086ee9:	0f 2f da             	comiss xmm3,xmm2
10086eec:	53                   	push   ebx
10086eed:	57                   	push   edi
10086eee:	0f 93 c3             	setae  bl
10086ef1:	33 ff                	xor    edi,edi
10086ef3:	0f 2e c1             	ucomiss xmm0,xmm1
10086ef6:	9f                   	lahf
10086ef7:	f6 c4 44             	test   ah,0x44
10086efa:	7b 1e                	jnp    0x10086f1a
10086efc:	ff 75 14             	push   DWORD PTR [ebp+0x14]
10086eff:	51                   	push   ecx
10086f00:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10086f05:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
10086f08:	ff 75 08             	push   DWORD PTR [ebp+0x8]
10086f0b:	e8 40 4d 00 00       	call   0x1008bc50
10086f10:	f3 0f 10 45 10       	movss  xmm0,DWORD PTR [ebp+0x10]
10086f15:	8b f8                	mov    edi,eax
10086f17:	0f 57 c9             	xorps  xmm1,xmm1
10086f1a:	8b 8e 84 03 00 00    	mov    ecx,DWORD PTR [esi+0x384]
10086f20:	85 c9                	test   ecx,ecx
10086f22:	74 46                	je     0x10086f6a
10086f24:	84 db                	test   bl,bl
10086f26:	75 33                	jne    0x10086f5b
10086f28:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10086f2b:	8b 49 04             	mov    ecx,DWORD PTR [ecx+0x4]
10086f2e:	8b 80 64 01 00 00    	mov    eax,DWORD PTR [eax+0x164]
10086f34:	89 81 64 01 00 00    	mov    DWORD PTR [ecx+0x164],eax
10086f3a:	8b 8e 84 03 00 00    	mov    ecx,DWORD PTR [esi+0x384]
10086f40:	85 c9                	test   ecx,ecx
10086f42:	74 0e                	je     0x10086f52
10086f44:	0f 2e c1             	ucomiss xmm0,xmm1
10086f47:	9f                   	lahf
10086f48:	f6 c4 44             	test   ah,0x44
10086f4b:	7b 05                	jnp    0x10086f52
10086f4d:	e8 5e 2f 06 00       	call   0x100e9eb0
10086f52:	8b c7                	mov    eax,edi
10086f54:	5f                   	pop    edi
10086f55:	5b                   	pop    ebx
10086f56:	5e                   	pop    esi
10086f57:	5d                   	pop    ebp
10086f58:	c2 10 00             	ret    0x10
10086f5b:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
10086f5e:	c7 80 64 01 00 00 00 	mov    DWORD PTR [eax+0x164],0x3f800000
10086f65:	00 80 3f 
10086f68:	eb 04                	jmp    0x10086f6e
10086f6a:	84 db                	test   bl,bl
10086f6c:	74 cc                	je     0x10086f3a
10086f6e:	8b 86 84 03 00 00    	mov    eax,DWORD PTR [esi+0x384]
10086f74:	85 c0                	test   eax,eax
10086f76:	74 c2                	je     0x10086f3a
10086f78:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10086f7b:	68 50 e9 1b 10       	push   0x101be950
10086f80:	68 94 1d 1a 10       	push   0x101a1d94
10086f85:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10086f8b:	ff 15 28 31 22 10    	call   DWORD PTR ds:0x10223128
10086f91:	8b 8e 84 03 00 00    	mov    ecx,DWORD PTR [esi+0x384]
10086f97:	83 c4 0c             	add    esp,0xc
10086f9a:	8b 01                	mov    eax,DWORD PTR [ecx]
10086f9c:	ff 90 2c 02 00 00    	call   DWORD PTR [eax+0x22c]
10086fa2:	8b 8e 84 03 00 00    	mov    ecx,DWORD PTR [esi+0x384]
10086fa8:	51                   	push   ecx
10086fa9:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
10086fb0:	8b 01                	mov    eax,DWORD PTR [ecx]
10086fb2:	ff 50 08             	call   DWORD PTR [eax+0x8]
10086fb5:	8b 86 84 03 00 00    	mov    eax,DWORD PTR [esi+0x384]
10086fbb:	6a 01                	push   0x1
10086fbd:	6a 01                	push   0x1
10086fbf:	c7 40 78 e0 9a 0f 10 	mov    DWORD PTR [eax+0x78],0x100f9ae0
10086fc6:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10086fcb:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10086fcf:	8b 86 84 03 00 00    	mov    eax,DWORD PTR [esi+0x384]
10086fd5:	f3 0f 58 05 80 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1380
10086fdc:	10 
10086fdd:	f3 0f 11 80 24 1f 00 	movss  DWORD PTR [eax+0x1f24],xmm0
10086fe4:	00 
10086fe5:	8b 86 84 03 00 00    	mov    eax,DWORD PTR [esi+0x384]
10086feb:	c6 80 28 1f 00 00 00 	mov    BYTE PTR [eax+0x1f28],0x0
10086ff2:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10086ff5:	c7 80 4c 02 00 00 01 	mov    DWORD PTR [eax+0x24c],0x1
10086ffc:	00 00 00 
10086fff:	8b 8e 84 03 00 00    	mov    ecx,DWORD PTR [esi+0x384]
10087005:	c6 86 68 03 00 00 01 	mov    BYTE PTR [esi+0x368],0x1
1008700c:	c7 86 50 03 00 00 07 	mov    DWORD PTR [esi+0x350],0x7
10087013:	00 00 00 
10087016:	e8 75 69 05 00       	call   0x100dd990
1008701b:	8b 8e 84 03 00 00    	mov    ecx,DWORD PTR [esi+0x384]
10087021:	6a 00                	push   0x0
10087023:	e8 78 9b 06 00       	call   0x100f0ba0
10087028:	8b 8e 84 03 00 00    	mov    ecx,DWORD PTR [esi+0x384]
1008702e:	6a 00                	push   0x0
10087030:	e8 db bd 06 00       	call   0x100f2e10
10087035:	8b 86 84 03 00 00    	mov    eax,DWORD PTR [esi+0x384]
1008703b:	c7 80 dc 05 00 00 fe 	mov    DWORD PTR [eax+0x5dc],0xfffffffe
10087042:	ff ff ff 
10087045:	8b 86 84 03 00 00    	mov    eax,DWORD PTR [esi+0x384]
1008704b:	c7 80 e0 05 00 00 fe 	mov    DWORD PTR [eax+0x5e0],0xfffffffe
10087052:	ff ff ff 
10087055:	8b 86 84 03 00 00    	mov    eax,DWORD PTR [esi+0x384]
1008705b:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1008705e:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10087064:	6a 00                	push   0x0
10087066:	ff 35 70 66 22 10    	push   DWORD PTR ds:0x10226670
1008706c:	6a 01                	push   0x1
1008706e:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
10087074:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10087077:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1008707d:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
10087083:	50                   	push   eax
10087084:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
1008708a:	6a 01                	push   0x1
1008708c:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10087092:	83 c4 1c             	add    esp,0x1c
10087095:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
1008709b:	8b c7                	mov    eax,edi
1008709d:	5f                   	pop    edi
1008709e:	5b                   	pop    ebx
1008709f:	5e                   	pop    esi
100870a0:	5d                   	pop    ebp
100870a1:	c2 10 00             	ret    0x10
