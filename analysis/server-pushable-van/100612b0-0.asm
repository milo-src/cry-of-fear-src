
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100612b0 <.text+0x602b0>:
100612b0:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
100612b3:	8b 88 b8 00 00 00    	mov    ecx,DWORD PTR [eax+0xb8]
100612b9:	85 c9                	test   ecx,ecx
100612bb:	74 14                	je     0x100612d1
100612bd:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100612c2:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100612c8:	03 c1                	add    eax,ecx
100612ca:	50                   	push   eax
100612cb:	e8 c0 56 0b 00       	call   0x10116990
100612d0:	59                   	pop    ecx
100612d1:	c3                   	ret
