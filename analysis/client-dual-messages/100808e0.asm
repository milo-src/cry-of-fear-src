
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

100808e0 <.text+0x7f8e0>:
100808e0:	8b 0d bc 40 54 10    	mov    ecx,DWORD PTR ds:0x105440bc
100808e6:	8d 51 01             	lea    edx,[ecx+0x1]
100808e9:	3b 15 b8 40 54 10    	cmp    edx,DWORD PTR ds:0x105440b8
100808ef:	7e 0e                	jle    0x100808ff
100808f1:	c7 05 c0 40 54 10 01 	mov    DWORD PTR ds:0x105440c0,0x1
100808f8:	00 00 00 
100808fb:	83 c8 ff             	or     eax,0xffffffff
100808fe:	c3                   	ret
100808ff:	a1 b4 40 54 10       	mov    eax,ds:0x105440b4
10080904:	89 15 bc 40 54 10    	mov    DWORD PTR ds:0x105440bc,edx
1008090a:	0f be 04 08          	movsx  eax,BYTE PTR [eax+ecx*1]
1008090e:	c3                   	ret
