
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1009cad0 <.text+0x9bad0>:
1009cad0:	56                   	push   esi
1009cad1:	8b f1                	mov    esi,ecx
1009cad3:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009cad6:	83 c0 08             	add    eax,0x8
1009cad9:	50                   	push   eax
1009cada:	56                   	push   esi
1009cadb:	e8 00 d5 07 00       	call   0x10119fe0
1009cae0:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009cae3:	83 c4 08             	add    esp,0x8
1009cae6:	c7 80 0c 01 00 00 00 	mov    DWORD PTR [eax+0x10c],0x0
1009caed:	00 00 00 
1009caf0:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009caf3:	c7 80 18 01 00 00 80 	mov    DWORD PTR [eax+0x118],0x80
1009cafa:	00 00 00 
1009cafd:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1009cb00:	f3 0f 7e 05 34 2f 22 	movq   xmm0,QWORD PTR ds:0x10222f34
1009cb07:	10 
1009cb08:	5e                   	pop    esi
1009cb09:	66 0f d6 41 74       	movq   QWORD PTR [ecx+0x74],xmm0
1009cb0e:	a1 3c 2f 22 10       	mov    eax,ds:0x10222f3c
1009cb13:	89 41 7c             	mov    DWORD PTR [ecx+0x7c],eax
1009cb16:	c3                   	ret
