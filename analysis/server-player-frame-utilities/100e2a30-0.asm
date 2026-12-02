
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100e2a30 <.text+0xe1a30>:
100e2a30:	56                   	push   esi
100e2a31:	8b f1                	mov    esi,ecx
100e2a33:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e2a36:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100e2a3c:	ff 15 84 2f 22 10    	call   DWORD PTR ds:0x10222f84
100e2a42:	03 86 9c 22 00 00    	add    eax,DWORD PTR [esi+0x229c]
100e2a48:	83 c4 04             	add    esp,0x4
100e2a4b:	b9 ff 00 00 00       	mov    ecx,0xff
100e2a50:	3b c1                	cmp    eax,ecx
100e2a52:	0f 4f c1             	cmovg  eax,ecx
100e2a55:	5e                   	pop    esi
100e2a56:	c3                   	ret
