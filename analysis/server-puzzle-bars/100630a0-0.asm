
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100630a0 <.text+0x620a0>:
100630a0:	56                   	push   esi
100630a1:	8b f1                	mov    esi,ecx
100630a3:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100630a6:	83 b8 48 02 00 00 00 	cmp    DWORD PTR [eax+0x248],0x0
100630ad:	75 26                	jne    0x100630d5
100630af:	68 00 64 1b 10       	push   0x101b6400
100630b4:	e8 07 f0 05 00       	call   0x100c20c0
100630b9:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100630bc:	c7 80 48 02 00 00 01 	mov    DWORD PTR [eax+0x248],0x1
100630c3:	00 00 00 
100630c6:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100630c9:	c7 80 4c 02 00 00 01 	mov    DWORD PTR [eax+0x24c],0x1
100630d0:	00 00 00 
100630d3:	eb 17                	jmp    0x100630ec
100630d5:	68 08 64 1b 10       	push   0x101b6408
100630da:	e8 e1 ef 05 00       	call   0x100c20c0
100630df:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100630e2:	c7 80 48 02 00 00 00 	mov    DWORD PTR [eax+0x248],0x0
100630e9:	00 00 00 
100630ec:	8b 06                	mov    eax,DWORD PTR [esi]
100630ee:	51                   	push   ecx
100630ef:	8b ce                	mov    ecx,esi
100630f1:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100630f8:	ff 50 08             	call   DWORD PTR [eax+0x8]
100630fb:	c7 46 78 a0 28 06 10 	mov    DWORD PTR [esi+0x78],0x100628a0
10063102:	5e                   	pop    esi
10063103:	c2 10 00             	ret    0x10
