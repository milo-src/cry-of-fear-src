
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100752d0 <.text+0x742d0>:
100752d0:	55                   	push   ebp
100752d1:	8b ec                	mov    ebp,esp
100752d3:	56                   	push   esi
100752d4:	57                   	push   edi
100752d5:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
100752d8:	8b f1                	mov    esi,ecx
100752da:	57                   	push   edi
100752db:	e8 c0 97 f9 ff       	call   0x1000eaa0
100752e0:	85 c0                	test   eax,eax
100752e2:	75 06                	jne    0x100752ea
100752e4:	5f                   	pop    edi
100752e5:	5e                   	pop    esi
100752e6:	5d                   	pop    ebp
100752e7:	c2 04 00             	ret    0x4
100752ea:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100752ed:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100752f2:	6a 01                	push   0x1
100752f4:	68 80 2d 21 10       	push   0x10212d80
100752f9:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
100752ff:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10075305:	56                   	push   esi
10075306:	68 d0 a8 1b 10       	push   0x101ba8d0
1007530b:	85 d2                	test   edx,edx
1007530d:	74 10                	je     0x1007531f
1007530f:	03 c2                	add    eax,edx
10075311:	8b cf                	mov    ecx,edi
10075313:	50                   	push   eax
10075314:	e8 a7 5a 0a 00       	call   0x1011adc0
10075319:	5f                   	pop    edi
1007531a:	5e                   	pop    esi
1007531b:	5d                   	pop    ebp
1007531c:	c2 04 00             	ret    0x4
1007531f:	03 01                	add    eax,DWORD PTR [ecx]
10075321:	8b cf                	mov    ecx,edi
10075323:	50                   	push   eax
10075324:	e8 97 5a 0a 00       	call   0x1011adc0
10075329:	5f                   	pop    edi
1007532a:	5e                   	pop    esi
1007532b:	5d                   	pop    ebp
1007532c:	c2 04 00             	ret    0x4
