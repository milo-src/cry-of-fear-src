
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10050c20 <.text+0x4fc20>:
10050c20:	56                   	push   esi
10050c21:	8b f1                	mov    esi,ecx
10050c23:	81 be e4 01 00 00 66 	cmp    DWORD PTR [esi+0x1e4],0xfffffd66
10050c2a:	fd ff ff 
10050c2d:	c7 86 28 01 00 00 00 	mov    DWORD PTR [esi+0x128],0x0
10050c34:	00 00 00 
10050c37:	c7 86 f8 01 00 00 00 	mov    DWORD PTR [esi+0x1f8],0x0
10050c3e:	00 00 00 
10050c41:	75 0a                	jne    0x10050c4d
10050c43:	c7 86 e4 01 00 00 00 	mov    DWORD PTR [esi+0x1e4],0x0
10050c4a:	00 00 00 
10050c4d:	33 c0                	xor    eax,eax
10050c4f:	b9 70 25 1b 10       	mov    ecx,0x101b2570
10050c54:	81 be 40 01 00 00 9a 	cmp    DWORD PTR [esi+0x140],0x29a
10050c5b:	02 00 00 
10050c5e:	6a 00                	push   0x0
10050c60:	0f 94 c0             	sete   al
10050c63:	89 86 40 01 00 00    	mov    DWORD PTR [esi+0x140],eax
10050c69:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10050c6e:	2b 88 98 00 00 00    	sub    ecx,DWORD PTR [eax+0x98]
10050c74:	51                   	push   ecx
10050c75:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10050c7b:	e8 10 31 0a 00       	call   0x100f3d90
10050c80:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
10050c86:	85 c9                	test   ecx,ecx
10050c88:	74 43                	je     0x10050ccd
10050c8a:	8b 01                	mov    eax,DWORD PTR [ecx]
10050c8c:	ff 50 20             	call   DWORD PTR [eax+0x20]
10050c8f:	85 c0                	test   eax,eax
10050c91:	74 3a                	je     0x10050ccd
10050c93:	80 be 00 02 00 00 00 	cmp    BYTE PTR [esi+0x200],0x0
10050c9a:	8b ce                	mov    ecx,esi
10050c9c:	6a 00                	push   0x0
10050c9e:	6a 00                	push   0x0
10050ca0:	68 30 f5 1a 10       	push   0x101af530
10050ca5:	74 13                	je     0x10050cba
10050ca7:	6a 07                	push   0x7
10050ca9:	68 2c 25 1b 10       	push   0x101b252c
10050cae:	68 a4 24 1b 10       	push   0x101b24a4
10050cb3:	e8 e8 b4 0c 00       	call   0x1011c1a0
10050cb8:	5e                   	pop    esi
10050cb9:	c3                   	ret
10050cba:	6a 00                	push   0x0
10050cbc:	68 2c 25 1b 10       	push   0x101b252c
10050cc1:	68 a4 24 1b 10       	push   0x101b24a4
10050cc6:	e8 d5 b4 0c 00       	call   0x1011c1a0
10050ccb:	5e                   	pop    esi
10050ccc:	c3                   	ret
10050ccd:	80 be 00 02 00 00 00 	cmp    BYTE PTR [esi+0x200],0x0
10050cd4:	8b ce                	mov    ecx,esi
10050cd6:	6a 00                	push   0x0
10050cd8:	6a 00                	push   0x0
10050cda:	68 30 f5 1a 10       	push   0x101af530
10050cdf:	74 13                	je     0x10050cf4
10050ce1:	6a 07                	push   0x7
10050ce3:	68 f4 9a 1a 10       	push   0x101a9af4
10050ce8:	68 a4 24 1b 10       	push   0x101b24a4
10050ced:	e8 ae b4 0c 00       	call   0x1011c1a0
10050cf2:	5e                   	pop    esi
10050cf3:	c3                   	ret
10050cf4:	6a 00                	push   0x0
10050cf6:	68 f4 9a 1a 10       	push   0x101a9af4
10050cfb:	68 a4 24 1b 10       	push   0x101b24a4
10050d00:	e8 9b b4 0c 00       	call   0x1011c1a0
10050d05:	5e                   	pop    esi
10050d06:	c3                   	ret
