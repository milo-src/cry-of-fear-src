
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

100b0dad <.text+0xafdad>:
100b0dad:	83 3d e0 05 19 10 ff 	cmp    DWORD PTR ds:0x101905e0,0xffffffff
100b0db4:	74 31                	je     0x100b0de7
100b0db6:	83 3d e4 05 19 10 ff 	cmp    DWORD PTR ds:0x101905e4,0xffffffff
100b0dbd:	74 28                	je     0x100b0de7
100b0dbf:	f3 0f 10 05 00 0f 55 	movss  xmm0,DWORD PTR ds:0x10550f00
100b0dc6:	10 
100b0dc7:	f3 0f 11 06          	movss  DWORD PTR [esi],xmm0
100b0dcb:	f3 0f 10 05 04 0f 55 	movss  xmm0,DWORD PTR ds:0x10550f04
100b0dd2:	10 
100b0dd3:	f3 0f 11 46 04       	movss  DWORD PTR [esi+0x4],xmm0
100b0dd8:	f3 0f 10 05 08 0f 55 	movss  xmm0,DWORD PTR ds:0x10550f08
100b0ddf:	10 
100b0de0:	f3 0f 11 46 08       	movss  DWORD PTR [esi+0x8],xmm0
100b0de5:	eb 59                	jmp    0x100b0e40
