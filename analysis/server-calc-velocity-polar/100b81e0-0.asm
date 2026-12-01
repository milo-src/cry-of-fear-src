
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100b81e0 <.text+0xb71e0>:
100b81e0:	55                   	push   ebp
100b81e1:	8b ec                	mov    ebp,esp
100b81e3:	56                   	push   esi
100b81e4:	8b 75 0c             	mov    esi,DWORD PTR [ebp+0xc]
100b81e7:	8a 06                	mov    al,BYTE PTR [esi]
100b81e9:	3c 30                	cmp    al,0x30
100b81eb:	7c 04                	jl     0x100b81f1
100b81ed:	3c 39                	cmp    al,0x39
100b81ef:	7e 04                	jle    0x100b81f5
100b81f1:	3c 2d                	cmp    al,0x2d
100b81f3:	75 12                	jne    0x100b8207
100b81f5:	56                   	push   esi
100b81f6:	e8 f1 73 0b 00       	call   0x1016f5ec
100b81fb:	83 c4 04             	add    esp,0x4
100b81fe:	d9 5d 0c             	fstp   DWORD PTR [ebp+0xc]
100b8201:	d9 45 0c             	fld    DWORD PTR [ebp+0xc]
100b8204:	5e                   	pop    esi
100b8205:	5d                   	pop    ebp
100b8206:	c3                   	ret
100b8207:	ff 75 08             	push   DWORD PTR [ebp+0x8]
100b820a:	56                   	push   esi
100b820b:	6a 00                	push   0x0
100b820d:	e8 ee 02 06 00       	call   0x10118500
100b8212:	8b c8                	mov    ecx,eax
100b8214:	83 c4 0c             	add    esp,0xc
100b8217:	85 c9                	test   ecx,ecx
100b8219:	74 0d                	je     0x100b8228
100b821b:	8b 01                	mov    eax,DWORD PTR [ecx]
100b821d:	ff 75 08             	push   DWORD PTR [ebp+0x8]
100b8220:	8b 40 20             	mov    eax,DWORD PTR [eax+0x20]
100b8223:	ff d0                	call   eax
100b8225:	5e                   	pop    esi
100b8226:	5d                   	pop    ebp
100b8227:	c3                   	ret
100b8228:	56                   	push   esi
100b8229:	68 18 2c 1d 10       	push   0x101d2c18
100b822e:	6a 04                	push   0x4
100b8230:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
100b8236:	d9 ee                	fldz
100b8238:	83 c4 0c             	add    esp,0xc
100b823b:	5e                   	pop    esi
100b823c:	5d                   	pop    ebp
100b823d:	c3                   	ret
