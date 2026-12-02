
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1009cce0 <.text+0x9bce0>:
1009cce0:	56                   	push   esi
1009cce1:	8b f1                	mov    esi,ecx
1009cce3:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009cce6:	83 c0 08             	add    eax,0x8
1009cce9:	50                   	push   eax
1009ccea:	56                   	push   esi
1009cceb:	e8 f0 d2 07 00       	call   0x10119fe0
1009ccf0:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009ccf3:	83 c4 08             	add    esp,0x8
1009ccf6:	c7 80 0c 01 00 00 00 	mov    DWORD PTR [eax+0x10c],0x0
1009ccfd:	00 00 00 
1009cd00:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009cd03:	c7 80 18 01 00 00 80 	mov    DWORD PTR [eax+0x118],0x80
1009cd0a:	00 00 00 
1009cd0d:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1009cd10:	f3 0f 7e 05 34 2f 22 	movq   xmm0,QWORD PTR ds:0x10222f34
1009cd17:	10 
1009cd18:	5e                   	pop    esi
1009cd19:	66 0f d6 41 74       	movq   QWORD PTR [ecx+0x74],xmm0
1009cd1e:	a1 3c 2f 22 10       	mov    eax,ds:0x10222f3c
1009cd23:	89 41 7c             	mov    DWORD PTR [ecx+0x7c],eax
1009cd26:	c3                   	ret
