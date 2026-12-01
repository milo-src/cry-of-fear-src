
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100c23b0 <.text+0xc13b0>:
100c23b0:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
100c23b3:	f7 80 a4 01 00 00 00 	test   DWORD PTR [eax+0x1a4],0x200
100c23ba:	02 00 00 
100c23bd:	75 1b                	jne    0x100c23da
100c23bf:	8b 80 9c 01 00 00    	mov    eax,DWORD PTR [eax+0x19c]
100c23c5:	85 c0                	test   eax,eax
100c23c7:	74 0e                	je     0x100c23d7
100c23c9:	50                   	push   eax
100c23ca:	ff 15 60 30 22 10    	call   DWORD PTR ds:0x10223060
100c23d0:	83 c4 04             	add    esp,0x4
100c23d3:	85 c0                	test   eax,eax
100c23d5:	75 03                	jne    0x100c23da
100c23d7:	33 c0                	xor    eax,eax
100c23d9:	c3                   	ret
100c23da:	b8 01 00 00 00       	mov    eax,0x1
100c23df:	c3                   	ret
