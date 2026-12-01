
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10094b10 <.text+0x93b10>:
10094b10:	8b 49 04             	mov    ecx,DWORD PTR [ecx+0x4]
10094b13:	8b 81 4c 01 00 00    	mov    eax,DWORD PTR [ecx+0x14c]
10094b19:	24 0f                	and    al,0xf
10094b1b:	3c 02                	cmp    al,0x2
10094b1d:	75 1b                	jne    0x10094b3a
10094b1f:	8b 81 2c 01 00 00    	mov    eax,DWORD PTR [ecx+0x12c]
10094b25:	25 ff 0f 00 00       	and    eax,0xfff
10094b2a:	50                   	push   eax
10094b2b:	ff 15 68 30 22 10    	call   DWORD PTR ds:0x10223068
10094b31:	83 c4 04             	add    esp,0x4
10094b34:	05 88 00 00 00       	add    eax,0x88
10094b39:	c3                   	ret
10094b3a:	8d 41 08             	lea    eax,[ecx+0x8]
10094b3d:	c3                   	ret
