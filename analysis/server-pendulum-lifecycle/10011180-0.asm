
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10011180 <.text+0x10180>:
10011180:	55                   	push   ebp
10011181:	8b ec                	mov    ebp,esp
10011183:	56                   	push   esi
10011184:	57                   	push   edi
10011185:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
10011188:	8b f1                	mov    esi,ecx
1001118a:	57                   	push   edi
1001118b:	e8 70 6e 00 00       	call   0x10018000
10011190:	85 c0                	test   eax,eax
10011192:	75 06                	jne    0x1001119a
10011194:	5f                   	pop    edi
10011195:	5e                   	pop    esi
10011196:	5d                   	pop    ebp
10011197:	c2 04 00             	ret    0x4
1001119a:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1001119d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100111a2:	6a 08                	push   0x8
100111a4:	68 90 14 21 10       	push   0x10211490
100111a9:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
100111af:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100111b5:	56                   	push   esi
100111b6:	68 98 41 1a 10       	push   0x101a4198
100111bb:	85 d2                	test   edx,edx
100111bd:	74 10                	je     0x100111cf
100111bf:	03 c2                	add    eax,edx
100111c1:	8b cf                	mov    ecx,edi
100111c3:	50                   	push   eax
100111c4:	e8 f7 9b 10 00       	call   0x1011adc0
100111c9:	5f                   	pop    edi
100111ca:	5e                   	pop    esi
100111cb:	5d                   	pop    ebp
100111cc:	c2 04 00             	ret    0x4
100111cf:	03 01                	add    eax,DWORD PTR [ecx]
100111d1:	8b cf                	mov    ecx,edi
100111d3:	50                   	push   eax
100111d4:	e8 e7 9b 10 00       	call   0x1011adc0
100111d9:	5f                   	pop    edi
100111da:	5e                   	pop    esi
100111db:	5d                   	pop    ebp
100111dc:	c2 04 00             	ret    0x4
