
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1010eac0 <.text+0x10dac0>:
1010eac0:	55                   	push   ebp
1010eac1:	8b ec                	mov    ebp,esp
1010eac3:	83 ec 44             	sub    esp,0x44
1010eac6:	a1 f4 ba 21 10       	mov    eax,ds:0x1021baf4
1010eacb:	33 c5                	xor    eax,ebp
1010eacd:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
1010ead0:	56                   	push   esi
1010ead1:	6a 01                	push   0x1
1010ead3:	ff 15 68 30 22 10    	call   DWORD PTR ds:0x10223068
1010ead9:	8b f0                	mov    esi,eax
1010eadb:	83 c4 04             	add    esp,0x4
1010eade:	85 f6                	test   esi,esi
1010eae0:	74 6a                	je     0x1010eb4c
1010eae2:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
1010eae5:	8d 48 01             	lea    ecx,[eax+0x1]
1010eae8:	83 f9 1f             	cmp    ecx,0x1f
1010eaeb:	77 4f                	ja     0x1010eb3c
1010eaed:	83 f8 ff             	cmp    eax,0xffffffff
1010eaf0:	75 1e                	jne    0x1010eb10
1010eaf2:	68 6c 1c 1e 10       	push   0x101e1c6c
1010eaf7:	56                   	push   esi
1010eaf8:	ff 15 ec 2f 22 10    	call   DWORD PTR ds:0x10222fec
1010eafe:	83 c4 08             	add    esp,0x8
1010eb01:	5e                   	pop    esi
1010eb02:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
1010eb05:	33 cd                	xor    ecx,ebp
1010eb07:	e8 a7 f0 02 00       	call   0x1013dbb3
1010eb0c:	8b e5                	mov    esp,ebp
1010eb0e:	5d                   	pop    ebp
1010eb0f:	c3                   	ret
1010eb10:	50                   	push   eax
1010eb11:	8d 45 bc             	lea    eax,[ebp-0x44]
1010eb14:	68 78 1c 1e 10       	push   0x101e1c78
1010eb19:	50                   	push   eax
1010eb1a:	e8 41 06 f1 ff       	call   0x1001f160
1010eb1f:	8d 45 bc             	lea    eax,[ebp-0x44]
1010eb22:	50                   	push   eax
1010eb23:	56                   	push   esi
1010eb24:	ff 15 ec 2f 22 10    	call   DWORD PTR ds:0x10222fec
1010eb2a:	83 c4 14             	add    esp,0x14
1010eb2d:	5e                   	pop    esi
1010eb2e:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
1010eb31:	33 cd                	xor    ecx,ebp
1010eb33:	e8 7b f0 02 00       	call   0x1013dbb3
1010eb38:	8b e5                	mov    esp,ebp
1010eb3a:	5d                   	pop    ebp
1010eb3b:	c3                   	ret
1010eb3c:	68 44 1c 1e 10       	push   0x101e1c44
1010eb41:	6a 01                	push   0x1
1010eb43:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
1010eb49:	83 c4 08             	add    esp,0x8
1010eb4c:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
1010eb4f:	33 cd                	xor    ecx,ebp
1010eb51:	5e                   	pop    esi
1010eb52:	e8 5c f0 02 00       	call   0x1013dbb3
1010eb57:	8b e5                	mov    esp,ebp
1010eb59:	5d                   	pop    ebp
1010eb5a:	c3                   	ret
