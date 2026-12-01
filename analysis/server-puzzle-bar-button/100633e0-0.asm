
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100633e0 <.text+0x623e0>:
100633e0:	56                   	push   esi
100633e1:	8b f1                	mov    esi,ecx
100633e3:	8b 06                	mov    eax,DWORD PTR [esi]
100633e5:	ff 50 30             	call   DWORD PTR [eax+0x30]
100633e8:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100633eb:	c7 80 0c 01 00 00 04 	mov    DWORD PTR [eax+0x10c],0x4
100633f2:	00 00 00 
100633f5:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100633f8:	c7 80 08 01 00 00 07 	mov    DWORD PTR [eax+0x108],0x7
100633ff:	00 00 00 
10063402:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10063405:	83 c0 08             	add    eax,0x8
10063408:	50                   	push   eax
10063409:	56                   	push   esi
1006340a:	e8 d1 6b 0b 00       	call   0x10119fe0
1006340f:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10063412:	8d 81 e8 00 00 00    	lea    eax,[ecx+0xe8]
10063418:	50                   	push   eax
10063419:	8d 81 dc 00 00 00    	lea    eax,[ecx+0xdc]
1006341f:	50                   	push   eax
10063420:	51                   	push   ecx
10063421:	e8 0a 6c 0b 00       	call   0x1011a030
10063426:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
10063429:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1006342e:	8b 8a b8 00 00 00    	mov    ecx,DWORD PTR [edx+0xb8]
10063434:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
1006343a:	51                   	push   ecx
1006343b:	ff b2 0c 02 00 00    	push   DWORD PTR [edx+0x20c]
10063441:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
10063447:	83 c4 1c             	add    esp,0x1c
1006344a:	c7 86 80 01 00 00 00 	mov    DWORD PTR [esi+0x180],0x0
10063451:	00 00 00 
10063454:	c7 86 84 01 00 00 00 	mov    DWORD PTR [esi+0x184],0x40000000
1006345b:	00 00 40 
1006345e:	5e                   	pop    esi
1006345f:	c3                   	ret
