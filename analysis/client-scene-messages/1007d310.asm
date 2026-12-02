
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

1007d310 <.text+0x7c310>:
1007d310:	83 3d fc 36 54 10 00 	cmp    DWORD PTR ds:0x105436fc,0x0
1007d317:	75 1c                	jne    0x1007d335
1007d319:	83 3d b8 93 55 10 00 	cmp    DWORD PTR ds:0x105593b8,0x0
1007d320:	74 10                	je     0x1007d332
1007d322:	ff 15 d4 26 1b 10    	call   DWORD PTR ds:0x101b26d4
1007d328:	8b 0d bc 93 55 10    	mov    ecx,DWORD PTR ds:0x105593bc
1007d32e:	3b 08                	cmp    ecx,DWORD PTR [eax]
1007d330:	74 03                	je     0x1007d335
1007d332:	33 c0                	xor    eax,eax
1007d334:	c3                   	ret
1007d335:	b8 01 00 00 00       	mov    eax,0x1
1007d33a:	c3                   	ret
