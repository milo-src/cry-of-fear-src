
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100ef068 <.text+0xee068>:
100ef068:	8b 87 3c 20 00 00    	mov    eax,DWORD PTR [edi+0x203c]
100ef06e:	3b 87 38 20 00 00    	cmp    eax,DWORD PTR [edi+0x2038]
100ef074:	74 3a                	je     0x100ef0b0
100ef076:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100ef079:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100ef07f:	6a 00                	push   0x0
100ef081:	ff 35 a8 65 22 10    	push   DWORD PTR ds:0x102265a8
100ef087:	6a 01                	push   0x1
100ef089:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100ef08f:	ff b7 38 20 00 00    	push   DWORD PTR [edi+0x2038]
100ef095:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
100ef09b:	83 c4 14             	add    esp,0x14
100ef09e:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100ef0a4:	8b 87 38 20 00 00    	mov    eax,DWORD PTR [edi+0x2038]
100ef0aa:	89 87 3c 20 00 00    	mov    DWORD PTR [edi+0x203c],eax
