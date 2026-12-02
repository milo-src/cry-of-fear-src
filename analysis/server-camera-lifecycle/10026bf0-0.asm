
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10026bf0 <.text+0x25bf0>:
10026bf0:	8b 91 68 01 00 00    	mov    edx,DWORD PTR [ecx+0x168]
10026bf6:	8b 81 60 01 00 00    	mov    eax,DWORD PTR [ecx+0x160]
10026bfc:	6a 00                	push   0x0
10026bfe:	c7 81 28 01 00 00 00 	mov    DWORD PTR [ecx+0x128],0x0
10026c05:	00 00 00 
10026c08:	6a 00                	push   0x0
10026c0a:	80 bc 02 f4 03 00 00 	cmp    BYTE PTR [edx+eax*1+0x3f4],0x0
10026c11:	00 
10026c12:	68 48 9b 1a 10       	push   0x101a9b48
10026c17:	75 1a                	jne    0x10026c33
10026c19:	6a 01                	push   0x1
10026c1b:	68 f4 9a 1a 10       	push   0x101a9af4
10026c20:	68 b4 b8 1a 10       	push   0x101ab8b4
10026c25:	c6 84 02 f4 03 00 00 	mov    BYTE PTR [edx+eax*1+0x3f4],0x1
10026c2c:	01 
10026c2d:	e8 6e 55 0f 00       	call   0x1011c1a0
10026c32:	c3                   	ret
10026c33:	6a 07                	push   0x7
10026c35:	68 f4 9a 1a 10       	push   0x101a9af4
10026c3a:	68 b4 b8 1a 10       	push   0x101ab8b4
10026c3f:	e8 5c 55 0f 00       	call   0x1011c1a0
10026c44:	c3                   	ret
