
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1009cdb0 <.text+0x9bdb0>:
1009cdb0:	56                   	push   esi
1009cdb1:	8b f1                	mov    esi,ecx
1009cdb3:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009cdb6:	83 c0 08             	add    eax,0x8
1009cdb9:	50                   	push   eax
1009cdba:	56                   	push   esi
1009cdbb:	e8 20 d2 07 00       	call   0x10119fe0
1009cdc0:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009cdc3:	83 c4 08             	add    esp,0x8
1009cdc6:	c7 80 0c 01 00 00 00 	mov    DWORD PTR [eax+0x10c],0x0
1009cdcd:	00 00 00 
1009cdd0:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009cdd3:	c7 80 18 01 00 00 80 	mov    DWORD PTR [eax+0x118],0x80
1009cdda:	00 00 00 
1009cddd:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1009cde0:	f3 0f 7e 05 34 2f 22 	movq   xmm0,QWORD PTR ds:0x10222f34
1009cde7:	10 
1009cde8:	5e                   	pop    esi
1009cde9:	66 0f d6 41 74       	movq   QWORD PTR [ecx+0x74],xmm0
1009cdee:	a1 3c 2f 22 10       	mov    eax,ds:0x10222f3c
1009cdf3:	89 41 7c             	mov    DWORD PTR [ecx+0x7c],eax
1009cdf6:	c3                   	ret
