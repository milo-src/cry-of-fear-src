
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10110ae0 <.text+0x10fae0>:
10110ae0:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
10110ae3:	c7 80 0c 01 00 00 00 	mov    DWORD PTR [eax+0x10c],0x0
10110aea:	00 00 00 
10110aed:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
10110af0:	c7 80 08 01 00 00 00 	mov    DWORD PTR [eax+0x108],0x0
10110af7:	00 00 00 
10110afa:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
10110afd:	f3 0f 10 80 48 01 00 	movss  xmm0,DWORD PTR [eax+0x148]
10110b04:	00 
10110b05:	0f 2f 05 70 13 1a 10 	comiss xmm0,DWORD PTR ds:0x101a1370
10110b0c:	76 0d                	jbe    0x10110b1b
10110b0e:	8b 01                	mov    eax,DWORD PTR [ecx]
10110b10:	51                   	push   ecx
10110b11:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10110b18:	ff 50 08             	call   DWORD PTR [eax+0x8]
10110b1b:	c3                   	ret
