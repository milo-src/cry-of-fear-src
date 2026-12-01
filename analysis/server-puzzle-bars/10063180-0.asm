
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10063180 <.text+0x62180>:
10063180:	56                   	push   esi
10063181:	8b f1                	mov    esi,ecx
10063183:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10063186:	83 b8 48 02 00 00 00 	cmp    DWORD PTR [eax+0x248],0x0
1006318d:	75 26                	jne    0x100631b5
1006318f:	68 00 64 1b 10       	push   0x101b6400
10063194:	e8 27 ef 05 00       	call   0x100c20c0
10063199:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1006319c:	c7 80 48 02 00 00 01 	mov    DWORD PTR [eax+0x248],0x1
100631a3:	00 00 00 
100631a6:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100631a9:	c7 80 4c 02 00 00 01 	mov    DWORD PTR [eax+0x24c],0x1
100631b0:	00 00 00 
100631b3:	eb 17                	jmp    0x100631cc
100631b5:	68 08 64 1b 10       	push   0x101b6408
100631ba:	e8 01 ef 05 00       	call   0x100c20c0
100631bf:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100631c2:	c7 80 48 02 00 00 00 	mov    DWORD PTR [eax+0x248],0x0
100631c9:	00 00 00 
100631cc:	8b 06                	mov    eax,DWORD PTR [esi]
100631ce:	51                   	push   ecx
100631cf:	8b ce                	mov    ecx,esi
100631d1:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100631d8:	ff 50 08             	call   DWORD PTR [eax+0x8]
100631db:	c7 46 78 a0 28 06 10 	mov    DWORD PTR [esi+0x78],0x100628a0
100631e2:	5e                   	pop    esi
100631e3:	c2 10 00             	ret    0x10
