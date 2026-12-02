
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1007c000 <.text+0x7b000>:
1007c000:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
1007c003:	8b 88 b8 00 00 00    	mov    ecx,DWORD PTR [eax+0xb8]
1007c009:	85 c9                	test   ecx,ecx
1007c00b:	74 0f                	je     0x1007c01c
1007c00d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007c012:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1007c018:	03 c1                	add    eax,ecx
1007c01a:	eb 05                	jmp    0x1007c021
1007c01c:	b8 e8 c1 1b 10       	mov    eax,0x101bc1e8
1007c021:	50                   	push   eax
1007c022:	e8 69 a9 09 00       	call   0x10116990
1007c027:	ff 35 00 2f 21 10    	push   DWORD PTR ds:0x10212f00
1007c02d:	e8 fe a9 09 00       	call   0x10116a30
1007c032:	ff 35 04 2f 21 10    	push   DWORD PTR ds:0x10212f04
1007c038:	e8 f3 a9 09 00       	call   0x10116a30
1007c03d:	ff 35 08 2f 21 10    	push   DWORD PTR ds:0x10212f08
1007c043:	e8 e8 a9 09 00       	call   0x10116a30
1007c048:	ff 35 f4 2e 21 10    	push   DWORD PTR ds:0x10212ef4
1007c04e:	e8 dd a9 09 00       	call   0x10116a30
1007c053:	ff 35 f8 2e 21 10    	push   DWORD PTR ds:0x10212ef8
1007c059:	e8 d2 a9 09 00       	call   0x10116a30
1007c05e:	ff 35 fc 2e 21 10    	push   DWORD PTR ds:0x10212efc
1007c064:	e8 c7 a9 09 00       	call   0x10116a30
1007c069:	ff 35 0c 2f 21 10    	push   DWORD PTR ds:0x10212f0c
1007c06f:	e8 bc a9 09 00       	call   0x10116a30
1007c074:	68 b8 c1 1b 10       	push   0x101bc1b8
1007c079:	e8 b2 a9 09 00       	call   0x10116a30
1007c07e:	68 fc c1 1b 10       	push   0x101bc1fc
1007c083:	e8 a8 a9 09 00       	call   0x10116a30
1007c088:	68 d0 c1 1b 10       	push   0x101bc1d0
1007c08d:	e8 9e a9 09 00       	call   0x10116a30
1007c092:	83 c4 2c             	add    esp,0x2c
1007c095:	c3                   	ret
