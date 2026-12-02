
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100232e0 <.text+0x222e0>:
100232e0:	56                   	push   esi
100232e1:	8b f1                	mov    esi,ecx
100232e3:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100232e6:	83 c0 08             	add    eax,0x8
100232e9:	50                   	push   eax
100232ea:	56                   	push   esi
100232eb:	e8 f0 6c 0f 00       	call   0x10119fe0
100232f0:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100232f3:	83 c4 08             	add    esp,0x8
100232f6:	c7 80 0c 01 00 00 00 	mov    DWORD PTR [eax+0x10c],0x0
100232fd:	00 00 00 
10023300:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10023303:	c7 80 18 01 00 00 80 	mov    DWORD PTR [eax+0x118],0x80
1002330a:	00 00 00 
1002330d:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10023310:	f3 0f 7e 05 34 2f 22 	movq   xmm0,QWORD PTR ds:0x10222f34
10023317:	10 
10023318:	5e                   	pop    esi
10023319:	66 0f d6 41 74       	movq   QWORD PTR [ecx+0x74],xmm0
1002331e:	a1 3c 2f 22 10       	mov    eax,ds:0x10222f3c
10023323:	89 41 7c             	mov    DWORD PTR [ecx+0x7c],eax
10023326:	c3                   	ret
