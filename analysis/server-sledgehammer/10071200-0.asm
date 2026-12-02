
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10071200 <.text+0x70200>:
10071200:	56                   	push   esi
10071201:	8b f1                	mov    esi,ecx
10071203:	6a 00                	push   0x0
10071205:	6a 01                	push   0x1
10071207:	6a 03                	push   0x3
10071209:	8b 06                	mov    eax,DWORD PTR [esi]
1007120b:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10071211:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10071216:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1007121a:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
10071221:	10 
10071222:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10071228:	5e                   	pop    esi
10071229:	f3 0f 11 80 08 03 00 	movss  DWORD PTR [eax+0x308],xmm0
10071230:	00 
10071231:	c3                   	ret
