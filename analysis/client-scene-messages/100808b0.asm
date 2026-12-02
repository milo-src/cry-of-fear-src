
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

100808b0 <.text+0x7f8b0>:
100808b0:	8b 0d bc 40 54 10    	mov    ecx,DWORD PTR ds:0x105440bc
100808b6:	8d 51 01             	lea    edx,[ecx+0x1]
100808b9:	3b 15 b8 40 54 10    	cmp    edx,DWORD PTR ds:0x105440b8
100808bf:	7e 0e                	jle    0x100808cf
100808c1:	c7 05 c0 40 54 10 01 	mov    DWORD PTR ds:0x105440c0,0x1
100808c8:	00 00 00 
100808cb:	83 c8 ff             	or     eax,0xffffffff
100808ce:	c3                   	ret
100808cf:	a1 b4 40 54 10       	mov    eax,ds:0x105440b4
100808d4:	89 15 bc 40 54 10    	mov    DWORD PTR ds:0x105440bc,edx
100808da:	0f b6 04 08          	movzx  eax,BYTE PTR [eax+ecx*1]
100808de:	c3                   	ret
