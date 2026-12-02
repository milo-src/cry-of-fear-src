
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1009cb20 <.text+0x9bb20>:
1009cb20:	56                   	push   esi
1009cb21:	8b f1                	mov    esi,ecx
1009cb23:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009cb26:	83 c0 08             	add    eax,0x8
1009cb29:	50                   	push   eax
1009cb2a:	56                   	push   esi
1009cb2b:	e8 b0 d4 07 00       	call   0x10119fe0
1009cb30:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009cb33:	83 c4 08             	add    esp,0x8
1009cb36:	c7 80 0c 01 00 00 00 	mov    DWORD PTR [eax+0x10c],0x0
1009cb3d:	00 00 00 
1009cb40:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009cb43:	c7 80 18 01 00 00 80 	mov    DWORD PTR [eax+0x118],0x80
1009cb4a:	00 00 00 
1009cb4d:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1009cb50:	f3 0f 7e 05 34 2f 22 	movq   xmm0,QWORD PTR ds:0x10222f34
1009cb57:	10 
1009cb58:	66 0f d6 41 74       	movq   QWORD PTR [ecx+0x74],xmm0
1009cb5d:	a1 3c 2f 22 10       	mov    eax,ds:0x10222f3c
1009cb62:	89 41 7c             	mov    DWORD PTR [ecx+0x7c],eax
1009cb65:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009cb68:	5e                   	pop    esi
1009cb69:	f3 0f 10 80 58 02 00 	movss  xmm0,DWORD PTR [eax+0x258]
1009cb70:	00 
1009cb71:	0f 2f 05 3c 1f 1a 10 	comiss xmm0,DWORD PTR ds:0x101a1f3c
1009cb78:	76 0a                	jbe    0x1009cb84
1009cb7a:	c7 80 58 02 00 00 00 	mov    DWORD PTR [eax+0x258],0x442f0000
1009cb81:	00 2f 44 
1009cb84:	c3                   	ret
