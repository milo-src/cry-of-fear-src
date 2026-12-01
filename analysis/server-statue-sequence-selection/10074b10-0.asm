
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10074b10 <.text+0x73b10>:
10074b10:	56                   	push   esi
10074b11:	8b f1                	mov    esi,ecx
10074b13:	8b 86 00 01 00 00    	mov    eax,DWORD PTR [esi+0x100]
10074b19:	83 f8 02             	cmp    eax,0x2
10074b1c:	0f 84 b0 00 00 00    	je     0x10074bd2
10074b22:	83 f8 03             	cmp    eax,0x3
10074b25:	0f 84 a7 00 00 00    	je     0x10074bd2
10074b2b:	83 f8 04             	cmp    eax,0x4
10074b2e:	0f 84 9e 00 00 00    	je     0x10074bd2
10074b34:	83 e8 00             	sub    eax,0x0
10074b37:	74 51                	je     0x10074b8a
10074b39:	83 e8 01             	sub    eax,0x1
10074b3c:	0f 85 8a 00 00 00    	jne    0x10074bcc
10074b42:	68 80 a9 1b 10       	push   0x101ba980
10074b47:	e8 e4 08 00 00       	call   0x10075430
10074b4c:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10074b4f:	6a 64                	push   0x64
10074b51:	6a 00                	push   0x0
10074b53:	83 ec 08             	sub    esp,0x8
10074b56:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10074b5d:	3f 
10074b5e:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10074b65:	68 10 a9 1b 10       	push   0x101ba910
10074b6a:	6a 04                	push   0x4
10074b6c:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10074b72:	e8 79 7e 08 00       	call   0x100fc9f0
10074b77:	83 c4 1c             	add    esp,0x1c
10074b7a:	c7 86 00 01 00 00 00 	mov    DWORD PTR [esi+0x100],0x0
10074b81:	00 00 00 
10074b84:	5e                   	pop    esi
10074b85:	e9 a6 f4 ff ff       	jmp    0x10074030
10074b8a:	68 50 a9 1b 10       	push   0x101ba950
10074b8f:	e8 9c 08 00 00       	call   0x10075430
10074b94:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10074b97:	6a 64                	push   0x64
10074b99:	6a 00                	push   0x0
10074b9b:	83 ec 08             	sub    esp,0x8
10074b9e:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10074ba5:	3f 
10074ba6:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10074bad:	68 10 a9 1b 10       	push   0x101ba910
10074bb2:	6a 04                	push   0x4
10074bb4:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10074bba:	e8 31 7e 08 00       	call   0x100fc9f0
10074bbf:	c7 86 00 01 00 00 03 	mov    DWORD PTR [esi+0x100],0x3
10074bc6:	00 00 00 
10074bc9:	83 c4 1c             	add    esp,0x1c
10074bcc:	5e                   	pop    esi
10074bcd:	e9 5e f4 ff ff       	jmp    0x10074030
10074bd2:	5e                   	pop    esi
10074bd3:	c3                   	ret
