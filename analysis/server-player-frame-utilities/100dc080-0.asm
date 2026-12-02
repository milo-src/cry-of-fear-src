
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100dc080 <.text+0xdb080>:
100dc080:	55                   	push   ebp
100dc081:	8b ec                	mov    ebp,esp
100dc083:	83 7d 08 1b          	cmp    DWORD PTR [ebp+0x8],0x1b
100dc087:	56                   	push   esi
100dc088:	8b f1                	mov    esi,ecx
100dc08a:	75 32                	jne    0x100dc0be
100dc08c:	68 0a ae 46 00       	push   0x46ae0a
100dc091:	e8 ba 8d 00 00       	call   0x100e4e50
100dc096:	84 c0                	test   al,al
100dc098:	75 24                	jne    0x100dc0be
100dc09a:	68 96 aa 0b 00       	push   0xbaa96
100dc09f:	8b ce                	mov    ecx,esi
100dc0a1:	e8 aa 8d 00 00       	call   0x100e4e50
100dc0a6:	84 c0                	test   al,al
100dc0a8:	75 14                	jne    0x100dc0be
100dc0aa:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
100dc0b0:	e8 2b 37 fd ff       	call   0x100af7e0
100dc0b5:	84 c0                	test   al,al
100dc0b7:	75 05                	jne    0x100dc0be
100dc0b9:	5e                   	pop    esi
100dc0ba:	5d                   	pop    ebp
100dc0bb:	c2 04 00             	ret    0x4
100dc0be:	b0 01                	mov    al,0x1
100dc0c0:	5e                   	pop    esi
100dc0c1:	5d                   	pop    ebp
100dc0c2:	c2 04 00             	ret    0x4
