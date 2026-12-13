
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1003fc70 <.text+0x3ec70>:
1003fc70:	56                   	push   esi
1003fc71:	68 d8 dd 1a 10       	push   0x101addd8
1003fc76:	8b f1                	mov    esi,ecx
1003fc78:	e8 13 6d 0d 00       	call   0x10116990
1003fc7d:	68 a8 f4 1a 10       	push   0x101af4a8
1003fc82:	e8 09 6d 0d 00       	call   0x10116990
1003fc87:	68 04 f5 1a 10       	push   0x101af504
1003fc8c:	e8 ff 6c 0d 00       	call   0x10116990
1003fc91:	8b 86 6c 01 00 00    	mov    eax,DWORD PTR [esi+0x16c]
1003fc97:	83 c4 0c             	add    esp,0xc
1003fc9a:	85 c0                	test   eax,eax
1003fc9c:	74 09                	je     0x1003fca7
1003fc9e:	50                   	push   eax
1003fc9f:	e8 9c 6c 0d 00       	call   0x10116940
1003fca4:	83 c4 04             	add    esp,0x4
1003fca7:	8b 86 70 01 00 00    	mov    eax,DWORD PTR [esi+0x170]
1003fcad:	5e                   	pop    esi
1003fcae:	85 c0                	test   eax,eax
1003fcb0:	74 07                	je     0x1003fcb9
1003fcb2:	50                   	push   eax
1003fcb3:	e8 88 6c 0d 00       	call   0x10116940
1003fcb8:	59                   	pop    ecx
1003fcb9:	c3                   	ret
