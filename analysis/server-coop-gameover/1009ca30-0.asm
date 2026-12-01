
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1009ca30 <.text+0x9ba30>:
1009ca30:	56                   	push   esi
1009ca31:	8b f1                	mov    esi,ecx
1009ca33:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009ca36:	83 c0 08             	add    eax,0x8
1009ca39:	50                   	push   eax
1009ca3a:	56                   	push   esi
1009ca3b:	e8 a0 d5 07 00       	call   0x10119fe0
1009ca40:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009ca43:	83 c4 08             	add    esp,0x8
1009ca46:	c7 80 0c 01 00 00 00 	mov    DWORD PTR [eax+0x10c],0x0
1009ca4d:	00 00 00 
1009ca50:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009ca53:	c7 80 18 01 00 00 80 	mov    DWORD PTR [eax+0x118],0x80
1009ca5a:	00 00 00 
1009ca5d:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1009ca60:	f3 0f 7e 05 34 2f 22 	movq   xmm0,QWORD PTR ds:0x10222f34
1009ca67:	10 
1009ca68:	5e                   	pop    esi
1009ca69:	66 0f d6 41 74       	movq   QWORD PTR [ecx+0x74],xmm0
1009ca6e:	a1 3c 2f 22 10       	mov    eax,ds:0x10222f3c
1009ca73:	89 41 7c             	mov    DWORD PTR [ecx+0x7c],eax
1009ca76:	c3                   	ret
