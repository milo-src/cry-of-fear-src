
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1009d250 <.text+0x9c250>:
1009d250:	56                   	push   esi
1009d251:	8b f1                	mov    esi,ecx
1009d253:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009d256:	83 c0 08             	add    eax,0x8
1009d259:	50                   	push   eax
1009d25a:	56                   	push   esi
1009d25b:	e8 80 cd 07 00       	call   0x10119fe0
1009d260:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009d263:	83 c4 08             	add    esp,0x8
1009d266:	c7 80 0c 01 00 00 00 	mov    DWORD PTR [eax+0x10c],0x0
1009d26d:	00 00 00 
1009d270:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009d273:	c7 80 18 01 00 00 80 	mov    DWORD PTR [eax+0x118],0x80
1009d27a:	00 00 00 
1009d27d:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1009d280:	f3 0f 7e 05 34 2f 22 	movq   xmm0,QWORD PTR ds:0x10222f34
1009d287:	10 
1009d288:	5e                   	pop    esi
1009d289:	66 0f d6 41 74       	movq   QWORD PTR [ecx+0x74],xmm0
1009d28e:	a1 3c 2f 22 10       	mov    eax,ds:0x10222f3c
1009d293:	89 41 7c             	mov    DWORD PTR [ecx+0x7c],eax
1009d296:	c3                   	ret
