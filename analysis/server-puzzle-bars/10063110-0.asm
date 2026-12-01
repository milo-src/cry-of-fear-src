
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10063110 <.text+0x62110>:
10063110:	56                   	push   esi
10063111:	8b f1                	mov    esi,ecx
10063113:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10063116:	83 b8 48 02 00 00 00 	cmp    DWORD PTR [eax+0x248],0x0
1006311d:	75 26                	jne    0x10063145
1006311f:	68 00 64 1b 10       	push   0x101b6400
10063124:	e8 97 ef 05 00       	call   0x100c20c0
10063129:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1006312c:	c7 80 48 02 00 00 01 	mov    DWORD PTR [eax+0x248],0x1
10063133:	00 00 00 
10063136:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10063139:	c7 80 4c 02 00 00 01 	mov    DWORD PTR [eax+0x24c],0x1
10063140:	00 00 00 
10063143:	eb 17                	jmp    0x1006315c
10063145:	68 08 64 1b 10       	push   0x101b6408
1006314a:	e8 71 ef 05 00       	call   0x100c20c0
1006314f:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10063152:	c7 80 48 02 00 00 00 	mov    DWORD PTR [eax+0x248],0x0
10063159:	00 00 00 
1006315c:	8b 06                	mov    eax,DWORD PTR [esi]
1006315e:	51                   	push   ecx
1006315f:	8b ce                	mov    ecx,esi
10063161:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10063168:	ff 50 08             	call   DWORD PTR [eax+0x8]
1006316b:	c7 46 78 a0 28 06 10 	mov    DWORD PTR [esi+0x78],0x100628a0
10063172:	5e                   	pop    esi
10063173:	c2 10 00             	ret    0x10
