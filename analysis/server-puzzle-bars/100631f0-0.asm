
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100631f0 <.text+0x621f0>:
100631f0:	56                   	push   esi
100631f1:	8b f1                	mov    esi,ecx
100631f3:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100631f6:	83 b8 48 02 00 00 00 	cmp    DWORD PTR [eax+0x248],0x0
100631fd:	75 26                	jne    0x10063225
100631ff:	68 00 64 1b 10       	push   0x101b6400
10063204:	e8 b7 ee 05 00       	call   0x100c20c0
10063209:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1006320c:	c7 80 48 02 00 00 01 	mov    DWORD PTR [eax+0x248],0x1
10063213:	00 00 00 
10063216:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10063219:	c7 80 4c 02 00 00 01 	mov    DWORD PTR [eax+0x24c],0x1
10063220:	00 00 00 
10063223:	eb 17                	jmp    0x1006323c
10063225:	68 08 64 1b 10       	push   0x101b6408
1006322a:	e8 91 ee 05 00       	call   0x100c20c0
1006322f:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10063232:	c7 80 48 02 00 00 00 	mov    DWORD PTR [eax+0x248],0x0
10063239:	00 00 00 
1006323c:	8b 06                	mov    eax,DWORD PTR [esi]
1006323e:	51                   	push   ecx
1006323f:	8b ce                	mov    ecx,esi
10063241:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10063248:	ff 50 08             	call   DWORD PTR [eax+0x8]
1006324b:	c7 46 78 a0 28 06 10 	mov    DWORD PTR [esi+0x78],0x100628a0
10063252:	5e                   	pop    esi
10063253:	c2 10 00             	ret    0x10
