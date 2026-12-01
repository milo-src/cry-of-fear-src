
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10074d80 <.text+0x73d80>:
10074d80:	56                   	push   esi
10074d81:	8b f1                	mov    esi,ecx
10074d83:	8b 86 00 01 00 00    	mov    eax,DWORD PTR [esi+0x100]
10074d89:	83 f8 01             	cmp    eax,0x1
10074d8c:	0f 84 af 00 00 00    	je     0x10074e41
10074d92:	83 f8 02             	cmp    eax,0x2
10074d95:	0f 84 a6 00 00 00    	je     0x10074e41
10074d9b:	83 f8 03             	cmp    eax,0x3
10074d9e:	0f 84 9d 00 00 00    	je     0x10074e41
10074da4:	85 c0                	test   eax,eax
10074da6:	74 51                	je     0x10074df9
10074da8:	83 f8 04             	cmp    eax,0x4
10074dab:	0f 85 8a 00 00 00    	jne    0x10074e3b
10074db1:	68 90 a9 1b 10       	push   0x101ba990
10074db6:	e8 f5 05 00 00       	call   0x100753b0
10074dbb:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10074dbe:	6a 64                	push   0x64
10074dc0:	6a 00                	push   0x0
10074dc2:	83 ec 08             	sub    esp,0x8
10074dc5:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10074dcc:	3f 
10074dcd:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10074dd4:	68 10 a9 1b 10       	push   0x101ba910
10074dd9:	6a 04                	push   0x4
10074ddb:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10074de1:	e8 0a 7c 08 00       	call   0x100fc9f0
10074de6:	83 c4 1c             	add    esp,0x1c
10074de9:	c7 86 00 01 00 00 00 	mov    DWORD PTR [esi+0x100],0x0
10074df0:	00 00 00 
10074df3:	5e                   	pop    esi
10074df4:	e9 37 f2 ff ff       	jmp    0x10074030
10074df9:	68 40 a9 1b 10       	push   0x101ba940
10074dfe:	e8 ad 05 00 00       	call   0x100753b0
10074e03:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10074e06:	6a 64                	push   0x64
10074e08:	6a 00                	push   0x0
10074e0a:	83 ec 08             	sub    esp,0x8
10074e0d:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10074e14:	3f 
10074e15:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10074e1c:	68 10 a9 1b 10       	push   0x101ba910
10074e21:	6a 04                	push   0x4
10074e23:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10074e29:	e8 c2 7b 08 00       	call   0x100fc9f0
10074e2e:	c7 86 00 01 00 00 02 	mov    DWORD PTR [esi+0x100],0x2
10074e35:	00 00 00 
10074e38:	83 c4 1c             	add    esp,0x1c
10074e3b:	5e                   	pop    esi
10074e3c:	e9 ef f1 ff ff       	jmp    0x10074030
10074e41:	5e                   	pop    esi
10074e42:	c3                   	ret
