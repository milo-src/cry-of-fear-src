
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1001a01c <.text+0x1901c>:
1001a01c:	68 8c 88 1a 10       	push   0x101a888c
1001a021:	57                   	push   edi
1001a022:	e8 79 0b ff ff       	call   0x1000aba0
1001a027:	83 c4 08             	add    esp,0x8
1001a02a:	85 c0                	test   eax,eax
1001a02c:	74 33                	je     0x1001a061
1001a02e:	6a 01                	push   0x1
1001a030:	ff 15 94 30 22 10    	call   DWORD PTR ds:0x10223094
1001a036:	50                   	push   eax
1001a037:	e8 22 15 15 00       	call   0x1016b55e
1001a03c:	83 c4 08             	add    esp,0x8
1001a03f:	50                   	push   eax
1001a040:	53                   	push   ebx
1001a041:	e8 9a 85 ff ff       	call   0x100125e0
1001a046:	83 c4 04             	add    esp,0x4
1001a049:	8b c8                	mov    ecx,eax
1001a04b:	e8 50 6a 0d 00       	call   0x100f0aa0
1001a050:	5f                   	pop    edi
1001a051:	5e                   	pop    esi
1001a052:	5b                   	pop    ebx
1001a053:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
1001a056:	33 cd                	xor    ecx,ebp
1001a058:	e8 56 3b 12 00       	call   0x1013dbb3
1001a05d:	8b e5                	mov    esp,ebp
1001a05f:	5d                   	pop    ebp
1001a060:	c3                   	ret
1001a061:	68 9c 88 1a 10       	push   0x101a889c
1001a066:	57                   	push   edi
1001a067:	e8 34 0b ff ff       	call   0x1000aba0
1001a06c:	83 c4 08             	add    esp,0x8
1001a06f:	85 c0                	test   eax,eax
1001a071:	74 63                	je     0x1001a0d6
1001a073:	53                   	push   ebx
1001a074:	e8 67 85 ff ff       	call   0x100125e0
1001a079:	8b f0                	mov    esi,eax
1001a07b:	83 c4 04             	add    esp,0x4
1001a07e:	85 f6                	test   esi,esi
1001a080:	0f 84 ba 2b 00 00    	je     0x1001cc40
1001a086:	8d 8e 30 06 00 00    	lea    ecx,[esi+0x630]
1001a08c:	e8 ef d6 ff ff       	call   0x10017780
1001a091:	85 c0                	test   eax,eax
1001a093:	0f 84 a7 2b 00 00    	je     0x1001cc40
1001a099:	8d 8e 30 06 00 00    	lea    ecx,[esi+0x630]
1001a09f:	e8 fc d6 ff ff       	call   0x100177a0
1001a0a4:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1001a0a7:	50                   	push   eax
1001a0a8:	e8 b3 e4 ff ff       	call   0x10018560
1001a0ad:	83 c4 04             	add    esp,0x4
1001a0b0:	8b ce                	mov    ecx,esi
1001a0b2:	50                   	push   eax
1001a0b3:	e8 18 06 0c 00       	call   0x100da6d0
1001a0b8:	6a 00                	push   0x0
1001a0ba:	8d 8e 30 06 00 00    	lea    ecx,[esi+0x630]
1001a0c0:	e8 7b d6 ff ff       	call   0x10017740
1001a0c5:	5f                   	pop    edi
1001a0c6:	5e                   	pop    esi
1001a0c7:	5b                   	pop    ebx
1001a0c8:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
1001a0cb:	33 cd                	xor    ecx,ebp
1001a0cd:	e8 e1 3a 12 00       	call   0x1013dbb3
1001a0d2:	8b e5                	mov    esp,ebp
1001a0d4:	5d                   	pop    ebp
1001a0d5:	c3                   	ret
