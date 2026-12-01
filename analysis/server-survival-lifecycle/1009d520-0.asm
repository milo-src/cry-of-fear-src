
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1009d520 <.text+0x9c520>:
1009d520:	56                   	push   esi
1009d521:	8b f1                	mov    esi,ecx
1009d523:	8b 06                	mov    eax,DWORD PTR [esi]
1009d525:	ff 50 30             	call   DWORD PTR [eax+0x30]
1009d528:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009d52b:	83 c0 08             	add    eax,0x8
1009d52e:	50                   	push   eax
1009d52f:	56                   	push   esi
1009d530:	e8 ab ca 07 00       	call   0x10119fe0
1009d535:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009d538:	83 c4 08             	add    esp,0x8
1009d53b:	c7 80 0c 01 00 00 00 	mov    DWORD PTR [eax+0x10c],0x0
1009d542:	00 00 00 
1009d545:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009d548:	c7 80 18 01 00 00 80 	mov    DWORD PTR [eax+0x118],0x80
1009d54f:	00 00 00 
1009d552:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1009d555:	f3 0f 7e 05 34 2f 22 	movq   xmm0,QWORD PTR ds:0x10222f34
1009d55c:	10 
1009d55d:	5e                   	pop    esi
1009d55e:	66 0f d6 41 74       	movq   QWORD PTR [ecx+0x74],xmm0
1009d563:	a1 3c 2f 22 10       	mov    eax,ds:0x10222f3c
1009d568:	89 41 7c             	mov    DWORD PTR [ecx+0x7c],eax
1009d56b:	c3                   	ret
