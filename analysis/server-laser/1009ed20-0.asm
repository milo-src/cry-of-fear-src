
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1009ed20 <.text+0x9dd20>:
1009ed20:	56                   	push   esi
1009ed21:	8b f1                	mov    esi,ecx
1009ed23:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009ed26:	83 b8 b8 00 00 00 00 	cmp    DWORD PTR [eax+0xb8],0x0
1009ed2d:	75 09                	jne    0x1009ed38
1009ed2f:	c7 46 78 e0 28 10 10 	mov    DWORD PTR [esi+0x78],0x101028e0
1009ed36:	5e                   	pop    esi
1009ed37:	c3                   	ret
1009ed38:	c7 80 0c 01 00 00 00 	mov    DWORD PTR [eax+0x10c],0x0
1009ed3f:	00 00 00 
1009ed42:	8b 06                	mov    eax,DWORD PTR [esi]
1009ed44:	ff 50 30             	call   DWORD PTR [eax+0x30]
1009ed47:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009ed4a:	c7 46 78 f0 fb 09 10 	mov    DWORD PTR [esi+0x78],0x1009fbf0
1009ed51:	5e                   	pop    esi
1009ed52:	81 88 a8 01 00 00 00 	or     DWORD PTR [eax+0x1a8],0x20000000
1009ed59:	00 00 20 
1009ed5c:	c3                   	ret
