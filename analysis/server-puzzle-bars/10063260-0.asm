
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10063260 <.text+0x62260>:
10063260:	56                   	push   esi
10063261:	8b f1                	mov    esi,ecx
10063263:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10063266:	83 b8 48 02 00 00 00 	cmp    DWORD PTR [eax+0x248],0x0
1006326d:	75 26                	jne    0x10063295
1006326f:	68 00 64 1b 10       	push   0x101b6400
10063274:	e8 47 ee 05 00       	call   0x100c20c0
10063279:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1006327c:	c7 80 48 02 00 00 01 	mov    DWORD PTR [eax+0x248],0x1
10063283:	00 00 00 
10063286:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10063289:	c7 80 4c 02 00 00 01 	mov    DWORD PTR [eax+0x24c],0x1
10063290:	00 00 00 
10063293:	eb 17                	jmp    0x100632ac
10063295:	68 08 64 1b 10       	push   0x101b6408
1006329a:	e8 21 ee 05 00       	call   0x100c20c0
1006329f:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100632a2:	c7 80 48 02 00 00 00 	mov    DWORD PTR [eax+0x248],0x0
100632a9:	00 00 00 
100632ac:	8b 06                	mov    eax,DWORD PTR [esi]
100632ae:	51                   	push   ecx
100632af:	8b ce                	mov    ecx,esi
100632b1:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100632b8:	ff 50 08             	call   DWORD PTR [eax+0x8]
100632bb:	c7 46 78 a0 28 06 10 	mov    DWORD PTR [esi+0x78],0x100628a0
100632c2:	5e                   	pop    esi
100632c3:	c2 10 00             	ret    0x10
