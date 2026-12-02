
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1009d020 <.text+0x9c020>:
1009d020:	56                   	push   esi
1009d021:	8b f1                	mov    esi,ecx
1009d023:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009d026:	83 c0 08             	add    eax,0x8
1009d029:	50                   	push   eax
1009d02a:	56                   	push   esi
1009d02b:	e8 b0 cf 07 00       	call   0x10119fe0
1009d030:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009d033:	83 c4 08             	add    esp,0x8
1009d036:	c7 80 0c 01 00 00 00 	mov    DWORD PTR [eax+0x10c],0x0
1009d03d:	00 00 00 
1009d040:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009d043:	c7 80 18 01 00 00 80 	mov    DWORD PTR [eax+0x118],0x80
1009d04a:	00 00 00 
1009d04d:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1009d050:	f3 0f 7e 05 34 2f 22 	movq   xmm0,QWORD PTR ds:0x10222f34
1009d057:	10 
1009d058:	5e                   	pop    esi
1009d059:	66 0f d6 41 74       	movq   QWORD PTR [ecx+0x74],xmm0
1009d05e:	a1 3c 2f 22 10       	mov    eax,ds:0x10222f3c
1009d063:	89 41 7c             	mov    DWORD PTR [ecx+0x7c],eax
1009d066:	c3                   	ret
