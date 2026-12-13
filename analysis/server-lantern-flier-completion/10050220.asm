
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10050220 <.text+0x4f220>:
10050220:	56                   	push   esi
10050221:	8b f1                	mov    esi,ecx
10050223:	6a 00                	push   0x0
10050225:	6a 01                	push   0x1
10050227:	6a 04                	push   0x4
10050229:	8b 06                	mov    eax,DWORD PTR [esi]
1005022b:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10050231:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10050236:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1005023a:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
10050241:	10 
10050242:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10050248:	5e                   	pop    esi
10050249:	f3 0f 11 80 08 03 00 	movss  DWORD PTR [eax+0x308],xmm0
10050250:	00 
10050251:	c3                   	ret
