
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10063bc0 <.text+0x62bc0>:
10063bc0:	56                   	push   esi
10063bc1:	8b f1                	mov    esi,ecx
10063bc3:	33 c0                	xor    eax,eax
10063bc5:	81 be 40 01 00 00 9a 	cmp    DWORD PTR [esi+0x140],0x29a
10063bcc:	02 00 00 
10063bcf:	c7 86 28 01 00 00 00 	mov    DWORD PTR [esi+0x128],0x0
10063bd6:	00 00 00 
10063bd9:	0f 94 c0             	sete   al
10063bdc:	66 c7 86 fc 01 00 00 	mov    WORD PTR [esi+0x1fc],0x0
10063be3:	00 00 
10063be5:	81 be e4 01 00 00 66 	cmp    DWORD PTR [esi+0x1e4],0xfffffd66
10063bec:	fd ff ff 
10063bef:	89 86 40 01 00 00    	mov    DWORD PTR [esi+0x140],eax
10063bf5:	75 0a                	jne    0x10063c01
10063bf7:	c7 86 e4 01 00 00 00 	mov    DWORD PTR [esi+0x1e4],0x0
10063bfe:	00 00 00 
10063c01:	8b 8e 68 01 00 00    	mov    ecx,DWORD PTR [esi+0x168]
10063c07:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10063c0d:	80 bc 01 f4 03 00 00 	cmp    BYTE PTR [ecx+eax*1+0x3f4],0x0
10063c14:	00 
10063c15:	75 17                	jne    0x10063c2e
10063c17:	c6 84 01 f4 03 00 00 	mov    BYTE PTR [ecx+eax*1+0x3f4],0x1
10063c1e:	01 
10063c1f:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10063c22:	8b 86 e4 01 00 00    	mov    eax,DWORD PTR [esi+0x1e4]
10063c28:	89 81 14 01 00 00    	mov    DWORD PTR [ecx+0x114],eax
10063c2e:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
10063c34:	85 c9                	test   ecx,ecx
10063c36:	74 27                	je     0x10063c5f
10063c38:	8b 01                	mov    eax,DWORD PTR [ecx]
10063c3a:	ff 50 20             	call   DWORD PTR [eax+0x20]
10063c3d:	85 c0                	test   eax,eax
10063c3f:	74 1e                	je     0x10063c5f
10063c41:	6a 00                	push   0x0
10063c43:	6a 00                	push   0x0
10063c45:	68 d8 b5 1a 10       	push   0x101ab5d8
10063c4a:	6a 01                	push   0x1
10063c4c:	68 a8 72 1b 10       	push   0x101b72a8
10063c51:	68 64 dd 1a 10       	push   0x101add64
10063c56:	8b ce                	mov    ecx,esi
10063c58:	e8 43 85 0b 00       	call   0x1011c1a0
10063c5d:	5e                   	pop    esi
10063c5e:	c3                   	ret
10063c5f:	83 3d 10 2f 22 10 00 	cmp    DWORD PTR ds:0x10222f10,0x0
10063c66:	6a 00                	push   0x0
10063c68:	6a 00                	push   0x0
10063c6a:	68 d8 b5 1a 10       	push   0x101ab5d8
10063c6f:	6a 01                	push   0x1
10063c71:	68 f4 9a 1a 10       	push   0x101a9af4
10063c76:	74 d9                	je     0x10063c51
10063c78:	68 78 72 1b 10       	push   0x101b7278
10063c7d:	8b ce                	mov    ecx,esi
10063c7f:	e8 1c 85 0b 00       	call   0x1011c1a0
10063c84:	5e                   	pop    esi
10063c85:	c3                   	ret
