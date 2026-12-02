
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100e5000 <.text+0xe4000>:
100e5000:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100e5005:	f3 0f 10 81 08 03 00 	movss  xmm0,DWORD PTR [ecx+0x308]
100e500c:	00 
100e500d:	0f 2f 00             	comiss xmm0,DWORD PTR [eax]
100e5010:	77 12                	ja     0x100e5024
100e5012:	8b 89 2c 25 00 00    	mov    ecx,DWORD PTR [ecx+0x252c]
100e5018:	85 c9                	test   ecx,ecx
100e501a:	74 08                	je     0x100e5024
100e501c:	8b 01                	mov    eax,DWORD PTR [ecx]
100e501e:	ff a0 54 01 00 00    	jmp    DWORD PTR [eax+0x154]
100e5024:	c3                   	ret
