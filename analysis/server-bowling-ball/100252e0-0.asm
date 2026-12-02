
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100252e0 <.text+0x242e0>:
100252e0:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
100252e3:	8b 88 b8 00 00 00    	mov    ecx,DWORD PTR [eax+0xb8]
100252e9:	85 c9                	test   ecx,ecx
100252eb:	74 15                	je     0x10025302
100252ed:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100252f2:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100252f8:	03 c1                	add    eax,ecx
100252fa:	50                   	push   eax
100252fb:	e8 90 16 0f 00       	call   0x10116990
10025300:	59                   	pop    ecx
10025301:	c3                   	ret
10025302:	b8 48 b1 1a 10       	mov    eax,0x101ab148
10025307:	50                   	push   eax
10025308:	e8 83 16 0f 00       	call   0x10116990
1002530d:	59                   	pop    ecx
1002530e:	c3                   	ret
