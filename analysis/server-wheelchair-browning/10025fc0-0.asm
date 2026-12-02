
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10025fc0 <.text+0x24fc0>:
10025fc0:	56                   	push   esi
10025fc1:	8b f1                	mov    esi,ecx
10025fc3:	6a 00                	push   0x0
10025fc5:	6a 01                	push   0x1
10025fc7:	6a 03                	push   0x3
10025fc9:	8b 06                	mov    eax,DWORD PTR [esi]
10025fcb:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10025fd1:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10025fd6:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10025fda:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
10025fe1:	10 
10025fe2:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10025fe8:	5e                   	pop    esi
10025fe9:	f3 0f 11 80 08 03 00 	movss  DWORD PTR [eax+0x308],xmm0
10025ff0:	00 
10025ff1:	c3                   	ret
