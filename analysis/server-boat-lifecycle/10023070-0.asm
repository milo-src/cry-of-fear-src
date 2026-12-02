
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10023070 <.text+0x22070>:
10023070:	55                   	push   ebp
10023071:	8b ec                	mov    ebp,esp
10023073:	56                   	push   esi
10023074:	57                   	push   edi
10023075:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
10023078:	8b f1                	mov    esi,ecx
1002307a:	57                   	push   edi
1002307b:	e8 20 ba fe ff       	call   0x1000eaa0
10023080:	85 c0                	test   eax,eax
10023082:	75 06                	jne    0x1002308a
10023084:	5f                   	pop    edi
10023085:	5e                   	pop    esi
10023086:	5d                   	pop    ebp
10023087:	c2 04 00             	ret    0x4
1002308a:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1002308d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10023092:	6a 04                	push   0x4
10023094:	68 c0 1f 21 10       	push   0x10211fc0
10023099:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
1002309f:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100230a5:	56                   	push   esi
100230a6:	68 fc a5 1a 10       	push   0x101aa5fc
100230ab:	85 d2                	test   edx,edx
100230ad:	74 10                	je     0x100230bf
100230af:	03 c2                	add    eax,edx
100230b1:	8b cf                	mov    ecx,edi
100230b3:	50                   	push   eax
100230b4:	e8 07 7d 0f 00       	call   0x1011adc0
100230b9:	5f                   	pop    edi
100230ba:	5e                   	pop    esi
100230bb:	5d                   	pop    ebp
100230bc:	c2 04 00             	ret    0x4
100230bf:	03 01                	add    eax,DWORD PTR [ecx]
100230c1:	8b cf                	mov    ecx,edi
100230c3:	50                   	push   eax
100230c4:	e8 f7 7c 0f 00       	call   0x1011adc0
100230c9:	5f                   	pop    edi
100230ca:	5e                   	pop    esi
100230cb:	5d                   	pop    ebp
100230cc:	c2 04 00             	ret    0x4
