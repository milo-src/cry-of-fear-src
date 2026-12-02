
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1005a510 <.text+0x59510>:
1005a510:	56                   	push   esi
1005a511:	8b f1                	mov    esi,ecx
1005a513:	6a 00                	push   0x0
1005a515:	6a 01                	push   0x1
1005a517:	6a 13                	push   0x13
1005a519:	8b 06                	mov    eax,DWORD PTR [esi]
1005a51b:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1005a521:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005a526:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1005a52a:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
1005a531:	10 
1005a532:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1005a538:	5e                   	pop    esi
1005a539:	f3 0f 11 80 08 03 00 	movss  DWORD PTR [eax+0x308],xmm0
1005a540:	00 
1005a541:	c3                   	ret
