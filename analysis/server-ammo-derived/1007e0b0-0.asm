
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1007e0b0 <.text+0x7d0b0>:
1007e0b0:	55                   	push   ebp
1007e0b1:	8b ec                	mov    ebp,esp
1007e0b3:	56                   	push   esi
1007e0b4:	8b f1                	mov    esi,ecx
1007e0b6:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
1007e0bc:	85 c9                	test   ecx,ecx
1007e0be:	74 5c                	je     0x1007e11c
1007e0c0:	8b 01                	mov    eax,DWORD PTR [ecx]
1007e0c2:	ff 50 20             	call   DWORD PTR [eax+0x20]
1007e0c5:	85 c0                	test   eax,eax
1007e0c7:	74 53                	je     0x1007e11c
1007e0c9:	6a 00                	push   0x0
1007e0cb:	6a 5a                	push   0x5a
1007e0cd:	8b 4d 08             	mov    ecx,DWORD PTR [ebp+0x8]
1007e0d0:	68 94 ce 1b 10       	push   0x101bce94
1007e0d5:	6a 1e                	push   0x1e
1007e0d7:	8b 01                	mov    eax,DWORD PTR [ecx]
1007e0d9:	ff 90 94 00 00 00    	call   DWORD PTR [eax+0x94]
1007e0df:	83 f8 ff             	cmp    eax,0xffffffff
1007e0e2:	74 41                	je     0x1007e125
1007e0e4:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007e0e7:	6a 64                	push   0x64
1007e0e9:	6a 00                	push   0x0
1007e0eb:	83 ec 08             	sub    esp,0x8
1007e0ee:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1007e0f5:	3f 
1007e0f6:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1007e0fd:	68 3c b5 1a 10       	push   0x101ab53c
1007e102:	6a 03                	push   0x3
1007e104:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1007e10a:	e8 e1 e8 07 00       	call   0x100fc9f0
1007e10f:	83 c4 1c             	add    esp,0x1c
1007e112:	b8 01 00 00 00       	mov    eax,0x1
1007e117:	5e                   	pop    esi
1007e118:	5d                   	pop    ebp
1007e119:	c2 04 00             	ret    0x4
1007e11c:	6a 00                	push   0x0
1007e11e:	68 2c 01 00 00       	push   0x12c
1007e123:	eb a8                	jmp    0x1007e0cd
1007e125:	33 c0                	xor    eax,eax
1007e127:	5e                   	pop    esi
1007e128:	5d                   	pop    ebp
1007e129:	c2 04 00             	ret    0x4
