
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1009ce00 <.text+0x9be00>:
1009ce00:	56                   	push   esi
1009ce01:	8b f1                	mov    esi,ecx
1009ce03:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009ce06:	83 c0 08             	add    eax,0x8
1009ce09:	50                   	push   eax
1009ce0a:	56                   	push   esi
1009ce0b:	e8 d0 d1 07 00       	call   0x10119fe0
1009ce10:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009ce13:	83 c4 08             	add    esp,0x8
1009ce16:	c7 80 0c 01 00 00 00 	mov    DWORD PTR [eax+0x10c],0x0
1009ce1d:	00 00 00 
1009ce20:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009ce23:	c7 80 18 01 00 00 80 	mov    DWORD PTR [eax+0x118],0x80
1009ce2a:	00 00 00 
1009ce2d:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1009ce30:	f3 0f 7e 05 34 2f 22 	movq   xmm0,QWORD PTR ds:0x10222f34
1009ce37:	10 
1009ce38:	5e                   	pop    esi
1009ce39:	66 0f d6 41 74       	movq   QWORD PTR [ecx+0x74],xmm0
1009ce3e:	a1 3c 2f 22 10       	mov    eax,ds:0x10222f3c
1009ce43:	89 41 7c             	mov    DWORD PTR [ecx+0x7c],eax
1009ce46:	c3                   	ret
