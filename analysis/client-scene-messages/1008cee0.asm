
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

1008d711 <.text+0x8c711>:
1008d711:	a1 e0 05 19 10       	mov    eax,ds:0x101905e0
1008d716:	83 f8 ff             	cmp    eax,0xffffffff
1008d719:	7e 34                	jle    0x1008d74f
1008d71b:	83 3d e4 05 19 10 ff 	cmp    DWORD PTR ds:0x101905e4,0xffffffff
1008d722:	7e 2b                	jle    0x1008d74f
1008d724:	8b 4f 30             	mov    ecx,DWORD PTR [edi+0x30]
1008d727:	3b 81 e4 02 00 00    	cmp    eax,DWORD PTR [ecx+0x2e4]
1008d72d:	75 20                	jne    0x1008d74f
1008d72f:	8d 04 40             	lea    eax,[eax+eax*2]
1008d732:	f3 0f 7e 84 81 60 0b 	movq   xmm0,QWORD PTR [ecx+eax*4+0xb60]
1008d739:	00 00 
1008d73b:	66 0f d6 05 00 0f 55 	movq   QWORD PTR ds:0x10550f00,xmm0
1008d742:	10 
1008d743:	8b 84 81 68 0b 00 00 	mov    eax,DWORD PTR [ecx+eax*4+0xb68]
1008d74a:	a3 08 0f 55 10       	mov    ds:0x10550f08,eax
