
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10086e10 <.text+0x85e10>:
10086e10:	56                   	push   esi
10086e11:	8b f1                	mov    esi,ecx
10086e13:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10086e16:	83 c0 08             	add    eax,0x8
10086e19:	50                   	push   eax
10086e1a:	56                   	push   esi
10086e1b:	e8 c0 31 09 00       	call   0x10119fe0
10086e20:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10086e23:	83 c4 08             	add    esp,0x8
10086e26:	c7 80 0c 01 00 00 00 	mov    DWORD PTR [eax+0x10c],0x0
10086e2d:	00 00 00 
10086e30:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10086e33:	c7 80 18 01 00 00 80 	mov    DWORD PTR [eax+0x118],0x80
10086e3a:	00 00 00 
10086e3d:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10086e40:	f3 0f 7e 05 34 2f 22 	movq   xmm0,QWORD PTR ds:0x10222f34
10086e47:	10 
10086e48:	5e                   	pop    esi
10086e49:	66 0f d6 41 74       	movq   QWORD PTR [ecx+0x74],xmm0
10086e4e:	a1 3c 2f 22 10       	mov    eax,ds:0x10222f3c
10086e53:	89 41 7c             	mov    DWORD PTR [ecx+0x7c],eax
10086e56:	c3                   	ret
