
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10024450 <.text+0x23450>:
10024450:	55                   	push   ebp
10024451:	8b ec                	mov    ebp,esp
10024453:	56                   	push   esi
10024454:	57                   	push   edi
10024455:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
10024458:	8b f1                	mov    esi,ecx
1002445a:	57                   	push   edi
1002445b:	e8 80 a9 0f 00       	call   0x1011ede0
10024460:	85 c0                	test   eax,eax
10024462:	75 06                	jne    0x1002446a
10024464:	5f                   	pop    edi
10024465:	5e                   	pop    esi
10024466:	5d                   	pop    ebp
10024467:	c2 04 00             	ret    0x4
1002446a:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1002446d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10024472:	6a 01                	push   0x1
10024474:	68 00 20 21 10       	push   0x10212000
10024479:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
1002447f:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10024485:	56                   	push   esi
10024486:	68 68 ab 1a 10       	push   0x101aab68
1002448b:	85 d2                	test   edx,edx
1002448d:	74 10                	je     0x1002449f
1002448f:	03 c2                	add    eax,edx
10024491:	8b cf                	mov    ecx,edi
10024493:	50                   	push   eax
10024494:	e8 27 69 0f 00       	call   0x1011adc0
10024499:	5f                   	pop    edi
1002449a:	5e                   	pop    esi
1002449b:	5d                   	pop    ebp
1002449c:	c2 04 00             	ret    0x4
1002449f:	03 01                	add    eax,DWORD PTR [ecx]
100244a1:	8b cf                	mov    ecx,edi
100244a3:	50                   	push   eax
100244a4:	e8 17 69 0f 00       	call   0x1011adc0
100244a9:	5f                   	pop    edi
100244aa:	5e                   	pop    esi
100244ab:	5d                   	pop    ebp
100244ac:	c2 04 00             	ret    0x4
