
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10109f30 <.text+0x108f30>:
10109f30:	55                   	push   ebp
10109f31:	8b ec                	mov    ebp,esp
10109f33:	6a ff                	push   0xffffffff
10109f35:	68 40 e1 19 10       	push   0x1019e140
10109f3a:	64 a1 00 00 00 00    	mov    eax,fs:0x0
10109f40:	50                   	push   eax
10109f41:	b8 1c 10 00 00       	mov    eax,0x101c
10109f46:	e8 85 3c 03 00       	call   0x1013dbd0
10109f4b:	a1 f4 ba 21 10       	mov    eax,ds:0x1021baf4
10109f50:	33 c5                	xor    eax,ebp
10109f52:	89 45 f0             	mov    DWORD PTR [ebp-0x10],eax
10109f55:	53                   	push   ebx
10109f56:	56                   	push   esi
10109f57:	57                   	push   edi
10109f58:	50                   	push   eax
10109f59:	8d 45 f4             	lea    eax,[ebp-0xc]
10109f5c:	64 a3 00 00 00 00    	mov    fs:0x0,eax
10109f62:	8b 5d 08             	mov    ebx,DWORD PTR [ebp+0x8]
10109f65:	68 e0 28 1e 10       	push   0x101e28e0
10109f6a:	6a 00                	push   0x0
10109f6c:	89 9d ec ef ff ff    	mov    DWORD PTR [ebp-0x1014],ebx
10109f72:	c7 85 e8 ef ff ff 00 	mov    DWORD PTR [ebp-0x1018],0x0
10109f79:	00 00 00 
10109f7c:	e8 df e4 00 00       	call   0x10118460
10109f81:	8b f0                	mov    esi,eax
10109f83:	83 c4 08             	add    esp,0x8
10109f86:	85 f6                	test   esi,esi
10109f88:	0f 84 1e 02 00 00    	je     0x1010a1ac
10109f8e:	66 90                	xchg   ax,ax
10109f90:	ff 76 04             	push   DWORD PTR [esi+0x4]
10109f93:	e8 d8 d7 ff ff       	call   0x10107770
10109f98:	8b f8                	mov    edi,eax
10109f9a:	83 c4 04             	add    esp,0x4
10109f9d:	85 ff                	test   edi,edi
10109f9f:	74 4a                	je     0x10109feb
10109fa1:	8d 9f a0 01 00 00    	lea    ebx,[edi+0x1a0]
10109fa7:	53                   	push   ebx
10109fa8:	e8 f3 0d 00 00       	call   0x1010ada0
10109fad:	83 c4 04             	add    esp,0x4
10109fb0:	85 c0                	test   eax,eax
10109fb2:	74 31                	je     0x10109fe5
10109fb4:	50                   	push   eax
10109fb5:	53                   	push   ebx
10109fb6:	8b 9d ec ef ff ff    	mov    ebx,DWORD PTR [ebp-0x1014]
10109fbc:	8d 87 80 01 00 00    	lea    eax,[edi+0x180]
10109fc2:	8b bd e8 ef ff ff    	mov    edi,DWORD PTR [ebp-0x1018]
10109fc8:	50                   	push   eax
10109fc9:	57                   	push   edi
10109fca:	53                   	push   ebx
10109fcb:	e8 40 ee ff ff       	call   0x10108e10
10109fd0:	83 c4 14             	add    esp,0x14
10109fd3:	85 c0                	test   eax,eax
10109fd5:	74 1a                	je     0x10109ff1
10109fd7:	47                   	inc    edi
10109fd8:	89 bd e8 ef ff ff    	mov    DWORD PTR [ebp-0x1018],edi
10109fde:	3b 7d 0c             	cmp    edi,DWORD PTR [ebp+0xc]
10109fe1:	7d 22                	jge    0x1010a005
10109fe3:	eb 0c                	jmp    0x10109ff1
10109fe5:	8b 9d ec ef ff ff    	mov    ebx,DWORD PTR [ebp-0x1014]
10109feb:	8b bd e8 ef ff ff    	mov    edi,DWORD PTR [ebp-0x1018]
10109ff1:	68 e0 28 1e 10       	push   0x101e28e0
10109ff6:	56                   	push   esi
10109ff7:	e8 64 e4 00 00       	call   0x10118460
10109ffc:	8b f0                	mov    esi,eax
10109ffe:	83 c4 08             	add    esp,0x8
1010a001:	85 f6                	test   esi,esi
1010a003:	75 8b                	jne    0x10109f90
1010a005:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010a00a:	8b 80 9c 00 00 00    	mov    eax,DWORD PTR [eax+0x9c]
1010a010:	85 c0                	test   eax,eax
1010a012:	0f 84 92 01 00 00    	je     0x1010a1aa
1010a018:	83 78 28 00          	cmp    DWORD PTR [eax+0x28],0x0
1010a01c:	0f 84 88 01 00 00    	je     0x1010a1aa
1010a022:	50                   	push   eax
1010a023:	8d 8d d8 ef ff ff    	lea    ecx,[ebp-0x1028]
1010a029:	e8 f2 bf 00 00       	call   0x10116020
1010a02e:	c7 45 fc 00 00 00 00 	mov    DWORD PTR [ebp-0x4],0x0
1010a035:	c7 85 dc ef ff ff 00 	mov    DWORD PTR [ebp-0x1024],0x0
1010a03c:	00 00 00 
1010a03f:	85 ff                	test   edi,edi
1010a041:	0f 8e 58 01 00 00    	jle    0x1010a19f
1010a047:	8d 43 40             	lea    eax,[ebx+0x40]
1010a04a:	89 85 ec ef ff ff    	mov    DWORD PTR [ebp-0x1014],eax
1010a050:	ff 30                	push   DWORD PTR [eax]
1010a052:	33 ff                	xor    edi,edi
1010a054:	89 bd e4 ef ff ff    	mov    DWORD PTR [ebp-0x101c],edi
1010a05a:	ff 15 90 2f 22 10    	call   DWORD PTR ds:0x10222f90
1010a060:	83 c4 04             	add    esp,0x4
1010a063:	8b d8                	mov    ebx,eax
1010a065:	85 db                	test   ebx,ebx
1010a067:	0f 84 ad 00 00 00    	je     0x1010a11a
1010a06d:	53                   	push   ebx
1010a06e:	ff 15 60 30 22 10    	call   DWORD PTR ds:0x10223060
1010a074:	83 c4 04             	add    esp,0x4
1010a077:	85 c0                	test   eax,eax
1010a079:	0f 84 9b 00 00 00    	je     0x1010a11a
1010a07f:	8b 4b 7c             	mov    ecx,DWORD PTR [ebx+0x7c]
1010a082:	89 8d e0 ef ff ff    	mov    DWORD PTR [ebp-0x1020],ecx
1010a088:	85 c9                	test   ecx,ecx
1010a08a:	0f 84 7f 00 00 00    	je     0x1010a10f
1010a090:	8b 01                	mov    eax,DWORD PTR [ecx]
1010a092:	ff 50 40             	call   DWORD PTR [eax+0x40]
1010a095:	8b f8                	mov    edi,eax
1010a097:	85 ff                	test   edi,edi
1010a099:	78 6e                	js     0x1010a109
1010a09b:	8b 8d e0 ef ff ff    	mov    ecx,DWORD PTR [ebp-0x1020]
1010a0a1:	83 e7 02             	and    edi,0x2
1010a0a4:	c1 e7 1c             	shl    edi,0x1c
1010a0a7:	8b f7                	mov    esi,edi
1010a0a9:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
1010a0ac:	83 78 04 00          	cmp    DWORD PTR [eax+0x4],0x0
1010a0b0:	74 15                	je     0x1010a0c7
1010a0b2:	e8 59 dd f0 ff       	call   0x10017e10
1010a0b7:	8b 8d e0 ef ff ff    	mov    ecx,DWORD PTR [ebp-0x1020]
1010a0bd:	85 c0                	test   eax,eax
1010a0bf:	75 06                	jne    0x1010a0c7
1010a0c1:	81 ce 00 00 00 10    	or     esi,0x10000000
1010a0c7:	8b bd e4 ef ff ff    	mov    edi,DWORD PTR [ebp-0x101c]
1010a0cd:	85 f6                	test   esi,esi
1010a0cf:	74 3e                	je     0x1010a10f
1010a0d1:	89 8c bd f0 f7 ff ff 	mov    DWORD PTR [ebp+edi*4-0x810],ecx
1010a0d8:	89 b4 bd f0 ef ff ff 	mov    DWORD PTR [ebp+edi*4-0x1010],esi
1010a0df:	47                   	inc    edi
1010a0e0:	89 bd e4 ef ff ff    	mov    DWORD PTR [ebp-0x101c],edi
1010a0e6:	81 ff 00 02 00 00    	cmp    edi,0x200
1010a0ec:	7e 21                	jle    0x1010a10f
1010a0ee:	68 f4 28 1e 10       	push   0x101e28f4
1010a0f3:	6a 04                	push   0x4
1010a0f5:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
1010a0fb:	8b 9b 0c 02 00 00    	mov    ebx,DWORD PTR [ebx+0x20c]
1010a101:	83 c4 08             	add    esp,0x8
1010a104:	e9 5c ff ff ff       	jmp    0x1010a065
1010a109:	8b bd e4 ef ff ff    	mov    edi,DWORD PTR [ebp-0x101c]
1010a10f:	8b 9b 0c 02 00 00    	mov    ebx,DWORD PTR [ebx+0x20c]
1010a115:	e9 4b ff ff ff       	jmp    0x1010a065
1010a11a:	33 f6                	xor    esi,esi
1010a11c:	85 ff                	test   edi,edi
1010a11e:	7e 55                	jle    0x1010a175
1010a120:	8b 9c b5 f0 ef ff ff 	mov    ebx,DWORD PTR [ebp+esi*4-0x1010]
1010a127:	85 db                	test   ebx,ebx
1010a129:	74 45                	je     0x1010a170
1010a12b:	8b 85 ec ef ff ff    	mov    eax,DWORD PTR [ebp-0x1014]
1010a131:	83 c0 e0             	add    eax,0xffffffe0
1010a134:	50                   	push   eax
1010a135:	ff b4 b5 f0 f7 ff ff 	push   DWORD PTR [ebp+esi*4-0x810]
1010a13c:	e8 7f 18 00 00       	call   0x1010b9c0
1010a141:	83 c4 08             	add    esp,0x8
1010a144:	85 c0                	test   eax,eax
1010a146:	74 28                	je     0x1010a170
1010a148:	ff b4 b5 f0 f7 ff ff 	push   DWORD PTR [ebp+esi*4-0x810]
1010a14f:	8d 8d d8 ef ff ff    	lea    ecx,[ebp-0x1028]
1010a155:	e8 f6 c3 00 00       	call   0x10116550
1010a15a:	8b 8d dc ef ff ff    	mov    ecx,DWORD PTR [ebp-0x1024]
1010a160:	0f ab cb             	bts    ebx,ecx
1010a163:	53                   	push   ebx
1010a164:	50                   	push   eax
1010a165:	8d 8d d8 ef ff ff    	lea    ecx,[ebp-0x1028]
1010a16b:	e8 e0 c2 00 00       	call   0x10116450
1010a170:	46                   	inc    esi
1010a171:	3b f7                	cmp    esi,edi
1010a173:	7c ab                	jl     0x1010a120
1010a175:	8b b5 dc ef ff ff    	mov    esi,DWORD PTR [ebp-0x1024]
1010a17b:	8b 85 ec ef ff ff    	mov    eax,DWORD PTR [ebp-0x1014]
1010a181:	46                   	inc    esi
1010a182:	8b bd e8 ef ff ff    	mov    edi,DWORD PTR [ebp-0x1018]
1010a188:	83 c0 50             	add    eax,0x50
1010a18b:	89 b5 dc ef ff ff    	mov    DWORD PTR [ebp-0x1024],esi
1010a191:	89 85 ec ef ff ff    	mov    DWORD PTR [ebp-0x1014],eax
1010a197:	3b f7                	cmp    esi,edi
1010a199:	0f 8c b1 fe ff ff    	jl     0x1010a050
1010a19f:	8d 8d d8 ef ff ff    	lea    ecx,[ebp-0x1028]
1010a1a5:	e8 d6 be 00 00       	call   0x10116080
1010a1aa:	8b c7                	mov    eax,edi
1010a1ac:	8b 4d f4             	mov    ecx,DWORD PTR [ebp-0xc]
1010a1af:	64 89 0d 00 00 00 00 	mov    DWORD PTR fs:0x0,ecx
1010a1b6:	59                   	pop    ecx
1010a1b7:	5f                   	pop    edi
1010a1b8:	5e                   	pop    esi
1010a1b9:	5b                   	pop    ebx
1010a1ba:	8b 4d f0             	mov    ecx,DWORD PTR [ebp-0x10]
1010a1bd:	33 cd                	xor    ecx,ebp
1010a1bf:	e8 ef 39 03 00       	call   0x1013dbb3
1010a1c4:	8b e5                	mov    esp,ebp
1010a1c6:	5d                   	pop    ebp
1010a1c7:	c3                   	ret
