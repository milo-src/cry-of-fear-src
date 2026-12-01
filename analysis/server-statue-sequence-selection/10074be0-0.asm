
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10074be0 <.text+0x73be0>:
10074be0:	56                   	push   esi
10074be1:	8b f1                	mov    esi,ecx
10074be3:	8b 86 00 01 00 00    	mov    eax,DWORD PTR [esi+0x100]
10074be9:	83 f8 02             	cmp    eax,0x2
10074bec:	0f 84 b0 00 00 00    	je     0x10074ca2
10074bf2:	83 f8 03             	cmp    eax,0x3
10074bf5:	0f 84 a7 00 00 00    	je     0x10074ca2
10074bfb:	83 f8 04             	cmp    eax,0x4
10074bfe:	0f 84 9e 00 00 00    	je     0x10074ca2
10074c04:	83 e8 00             	sub    eax,0x0
10074c07:	74 51                	je     0x10074c5a
10074c09:	83 e8 01             	sub    eax,0x1
10074c0c:	0f 85 8a 00 00 00    	jne    0x10074c9c
10074c12:	68 80 a9 1b 10       	push   0x101ba980
10074c17:	e8 94 08 00 00       	call   0x100754b0
10074c1c:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10074c1f:	6a 64                	push   0x64
10074c21:	6a 00                	push   0x0
10074c23:	83 ec 08             	sub    esp,0x8
10074c26:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10074c2d:	3f 
10074c2e:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10074c35:	68 10 a9 1b 10       	push   0x101ba910
10074c3a:	6a 04                	push   0x4
10074c3c:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10074c42:	e8 a9 7d 08 00       	call   0x100fc9f0
10074c47:	83 c4 1c             	add    esp,0x1c
10074c4a:	c7 86 00 01 00 00 00 	mov    DWORD PTR [esi+0x100],0x0
10074c51:	00 00 00 
10074c54:	5e                   	pop    esi
10074c55:	e9 d6 f3 ff ff       	jmp    0x10074030
10074c5a:	68 50 a9 1b 10       	push   0x101ba950
10074c5f:	e8 4c 08 00 00       	call   0x100754b0
10074c64:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10074c67:	6a 64                	push   0x64
10074c69:	6a 00                	push   0x0
10074c6b:	83 ec 08             	sub    esp,0x8
10074c6e:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10074c75:	3f 
10074c76:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10074c7d:	68 10 a9 1b 10       	push   0x101ba910
10074c82:	6a 04                	push   0x4
10074c84:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10074c8a:	e8 61 7d 08 00       	call   0x100fc9f0
10074c8f:	c7 86 00 01 00 00 03 	mov    DWORD PTR [esi+0x100],0x3
10074c96:	00 00 00 
10074c99:	83 c4 1c             	add    esp,0x1c
10074c9c:	5e                   	pop    esi
10074c9d:	e9 8e f3 ff ff       	jmp    0x10074030
10074ca2:	5e                   	pop    esi
10074ca3:	c3                   	ret
