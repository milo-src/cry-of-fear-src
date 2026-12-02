
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1005c5a0 <.text+0x5b5a0>:
1005c5a0:	56                   	push   esi
1005c5a1:	8b f1                	mov    esi,ecx
1005c5a3:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1005c5a6:	83 c0 08             	add    eax,0x8
1005c5a9:	50                   	push   eax
1005c5aa:	56                   	push   esi
1005c5ab:	e8 30 da 0b 00       	call   0x10119fe0
1005c5b0:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1005c5b3:	83 c4 08             	add    esp,0x8
1005c5b6:	c7 80 0c 01 00 00 00 	mov    DWORD PTR [eax+0x10c],0x0
1005c5bd:	00 00 00 
1005c5c0:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1005c5c3:	c7 80 18 01 00 00 80 	mov    DWORD PTR [eax+0x118],0x80
1005c5ca:	00 00 00 
1005c5cd:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1005c5d0:	f3 0f 7e 05 34 2f 22 	movq   xmm0,QWORD PTR ds:0x10222f34
1005c5d7:	10 
1005c5d8:	5e                   	pop    esi
1005c5d9:	66 0f d6 41 74       	movq   QWORD PTR [ecx+0x74],xmm0
1005c5de:	a1 3c 2f 22 10       	mov    eax,ds:0x10222f3c
1005c5e3:	89 41 7c             	mov    DWORD PTR [ecx+0x7c],eax
1005c5e6:	c3                   	ret
