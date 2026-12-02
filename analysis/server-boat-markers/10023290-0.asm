
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10023290 <.text+0x22290>:
10023290:	56                   	push   esi
10023291:	8b f1                	mov    esi,ecx
10023293:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10023296:	83 c0 08             	add    eax,0x8
10023299:	50                   	push   eax
1002329a:	56                   	push   esi
1002329b:	e8 40 6d 0f 00       	call   0x10119fe0
100232a0:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100232a3:	83 c4 08             	add    esp,0x8
100232a6:	c7 80 0c 01 00 00 00 	mov    DWORD PTR [eax+0x10c],0x0
100232ad:	00 00 00 
100232b0:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100232b3:	c7 80 18 01 00 00 80 	mov    DWORD PTR [eax+0x118],0x80
100232ba:	00 00 00 
100232bd:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100232c0:	f3 0f 7e 05 34 2f 22 	movq   xmm0,QWORD PTR ds:0x10222f34
100232c7:	10 
100232c8:	5e                   	pop    esi
100232c9:	66 0f d6 41 74       	movq   QWORD PTR [ecx+0x74],xmm0
100232ce:	a1 3c 2f 22 10       	mov    eax,ds:0x10222f3c
100232d3:	89 41 7c             	mov    DWORD PTR [ecx+0x7c],eax
100232d6:	c3                   	ret
