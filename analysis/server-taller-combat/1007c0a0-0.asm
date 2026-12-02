
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1007c0a0 <.text+0x7b0a0>:
1007c0a0:	55                   	push   ebp
1007c0a1:	8b ec                	mov    ebp,esp
1007c0a3:	53                   	push   ebx
1007c0a4:	56                   	push   esi
1007c0a5:	8b f1                	mov    esi,ecx
1007c0a7:	57                   	push   edi
1007c0a8:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007c0ab:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1007c0b1:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
1007c0b7:	8b 5d 08             	mov    ebx,DWORD PTR [ebp+0x8]
1007c0ba:	83 c4 04             	add    esp,0x4
1007c0bd:	8b c3                	mov    eax,ebx
1007c0bf:	83 e8 1e             	sub    eax,0x1e
1007c0c2:	74 0c                	je     0x1007c0d0
1007c0c4:	83 e8 01             	sub    eax,0x1
1007c0c7:	74 07                	je     0x1007c0d0
1007c0c9:	8b c3                	mov    eax,ebx
1007c0cb:	e9 8e 00 00 00       	jmp    0x1007c15e
1007c0d0:	8d 8e 84 01 00 00    	lea    ecx,[esi+0x184]
1007c0d6:	e8 a5 b6 f9 ff       	call   0x10017780
1007c0db:	85 c0                	test   eax,eax
1007c0dd:	74 7a                	je     0x1007c159
1007c0df:	8d 8e 84 01 00 00    	lea    ecx,[esi+0x184]
1007c0e5:	e8 b6 b6 f9 ff       	call   0x100177a0
1007c0ea:	8b c8                	mov    ecx,eax
1007c0ec:	8b 10                	mov    edx,DWORD PTR [eax]
1007c0ee:	ff 92 d0 00 00 00    	call   DWORD PTR [edx+0xd0]
1007c0f4:	85 c0                	test   eax,eax
1007c0f6:	74 61                	je     0x1007c159
1007c0f8:	8d 8e 84 01 00 00    	lea    ecx,[esi+0x184]
1007c0fe:	e8 9d b6 f9 ff       	call   0x100177a0
1007c103:	0f 57 c9             	xorps  xmm1,xmm1
1007c106:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1007c109:	f3 0f 10 80 60 02 00 	movss  xmm0,DWORD PTR [eax+0x260]
1007c110:	00 
1007c111:	0f 2e c1             	ucomiss xmm0,xmm1
1007c114:	9f                   	lahf
1007c115:	f6 c4 44             	test   ah,0x44
1007c118:	7a 1a                	jp     0x1007c134
1007c11a:	8d 8e 84 01 00 00    	lea    ecx,[esi+0x184]
1007c120:	e8 7b b6 f9 ff       	call   0x100177a0
1007c125:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1007c128:	f7 80 a8 01 00 00 00 	test   DWORD PTR [eax+0x1a8],0x4000
1007c12f:	40 00 00 
1007c132:	74 25                	je     0x1007c159
1007c134:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
1007c13a:	85 c9                	test   ecx,ecx
1007c13c:	74 14                	je     0x1007c152
1007c13e:	8b 01                	mov    eax,DWORD PTR [ecx]
1007c140:	ff 50 20             	call   DWORD PTR [eax+0x20]
1007c143:	85 c0                	test   eax,eax
1007c145:	74 0b                	je     0x1007c152
1007c147:	8d 8e 84 01 00 00    	lea    ecx,[esi+0x184]
1007c14d:	e8 4e b6 f9 ff       	call   0x100177a0
1007c152:	b8 1f 00 00 00       	mov    eax,0x1f
1007c157:	eb 05                	jmp    0x1007c15e
1007c159:	b8 1e 00 00 00       	mov    eax,0x1e
1007c15e:	50                   	push   eax
1007c15f:	8b ce                	mov    ecx,esi
1007c161:	e8 ea 27 f9 ff       	call   0x1000e950
1007c166:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1007c169:	89 9e 14 02 00 00    	mov    DWORD PTR [esi+0x214],ebx
1007c16f:	83 f8 ff             	cmp    eax,0xffffffff
1007c172:	7e 3c                	jle    0x1007c1b0
1007c174:	39 81 2c 01 00 00    	cmp    DWORD PTR [ecx+0x12c],eax
1007c17a:	75 09                	jne    0x1007c185
1007c17c:	83 be fc 00 00 00 00 	cmp    DWORD PTR [esi+0xfc],0x0
1007c183:	75 0d                	jne    0x1007c192
1007c185:	c7 81 34 01 00 00 00 	mov    DWORD PTR [ecx+0x134],0x0
1007c18c:	00 00 00 
1007c18f:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1007c192:	89 81 2c 01 00 00    	mov    DWORD PTR [ecx+0x12c],eax
1007c198:	8b ce                	mov    ecx,esi
1007c19a:	e8 41 28 f9 ff       	call   0x1000e9e0
1007c19f:	8b 06                	mov    eax,DWORD PTR [esi]
1007c1a1:	8b ce                	mov    ecx,esi
1007c1a3:	ff 90 c0 01 00 00    	call   DWORD PTR [eax+0x1c0]
1007c1a9:	5f                   	pop    edi
1007c1aa:	5e                   	pop    esi
1007c1ab:	5b                   	pop    ebx
1007c1ac:	5d                   	pop    ebp
1007c1ad:	c2 04 00             	ret    0x4
1007c1b0:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007c1b5:	53                   	push   ebx
1007c1b6:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1007c1bc:	03 01                	add    eax,DWORD PTR [ecx]
1007c1be:	50                   	push   eax
1007c1bf:	68 fc ae 1a 10       	push   0x101aaefc
1007c1c4:	6a 01                	push   0x1
1007c1c6:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
1007c1cc:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007c1cf:	83 c4 10             	add    esp,0x10
1007c1d2:	5f                   	pop    edi
1007c1d3:	5e                   	pop    esi
1007c1d4:	c7 80 2c 01 00 00 00 	mov    DWORD PTR [eax+0x12c],0x0
1007c1db:	00 00 00 
1007c1de:	5b                   	pop    ebx
1007c1df:	5d                   	pop    ebp
1007c1e0:	c2 04 00             	ret    0x4
