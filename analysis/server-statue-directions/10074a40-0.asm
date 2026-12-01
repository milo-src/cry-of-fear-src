
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10074a40 <.text+0x73a40>:
10074a40:	56                   	push   esi
10074a41:	8b f1                	mov    esi,ecx
10074a43:	8b 86 00 01 00 00    	mov    eax,DWORD PTR [esi+0x100]
10074a49:	83 f8 02             	cmp    eax,0x2
10074a4c:	0f 84 b0 00 00 00    	je     0x10074b02
10074a52:	83 f8 03             	cmp    eax,0x3
10074a55:	0f 84 a7 00 00 00    	je     0x10074b02
10074a5b:	83 f8 04             	cmp    eax,0x4
10074a5e:	0f 84 9e 00 00 00    	je     0x10074b02
10074a64:	83 e8 00             	sub    eax,0x0
10074a67:	74 51                	je     0x10074aba
10074a69:	83 e8 01             	sub    eax,0x1
10074a6c:	0f 85 8a 00 00 00    	jne    0x10074afc
10074a72:	68 80 a9 1b 10       	push   0x101ba980
10074a77:	e8 34 09 00 00       	call   0x100753b0
10074a7c:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10074a7f:	6a 64                	push   0x64
10074a81:	6a 00                	push   0x0
10074a83:	83 ec 08             	sub    esp,0x8
10074a86:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10074a8d:	3f 
10074a8e:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10074a95:	68 10 a9 1b 10       	push   0x101ba910
10074a9a:	6a 04                	push   0x4
10074a9c:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10074aa2:	e8 49 7f 08 00       	call   0x100fc9f0
10074aa7:	83 c4 1c             	add    esp,0x1c
10074aaa:	c7 86 00 01 00 00 00 	mov    DWORD PTR [esi+0x100],0x0
10074ab1:	00 00 00 
10074ab4:	5e                   	pop    esi
10074ab5:	e9 76 f5 ff ff       	jmp    0x10074030
10074aba:	68 50 a9 1b 10       	push   0x101ba950
10074abf:	e8 ec 08 00 00       	call   0x100753b0
10074ac4:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10074ac7:	6a 64                	push   0x64
10074ac9:	6a 00                	push   0x0
10074acb:	83 ec 08             	sub    esp,0x8
10074ace:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10074ad5:	3f 
10074ad6:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10074add:	68 10 a9 1b 10       	push   0x101ba910
10074ae2:	6a 04                	push   0x4
10074ae4:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10074aea:	e8 01 7f 08 00       	call   0x100fc9f0
10074aef:	c7 86 00 01 00 00 03 	mov    DWORD PTR [esi+0x100],0x3
10074af6:	00 00 00 
10074af9:	83 c4 1c             	add    esp,0x1c
10074afc:	5e                   	pop    esi
10074afd:	e9 2e f5 ff ff       	jmp    0x10074030
10074b02:	5e                   	pop    esi
10074b03:	c3                   	ret
