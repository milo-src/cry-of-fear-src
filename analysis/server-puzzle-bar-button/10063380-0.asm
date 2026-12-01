
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10063380 <.text+0x62380>:
10063380:	55                   	push   ebp
10063381:	8b ec                	mov    ebp,esp
10063383:	56                   	push   esi
10063384:	57                   	push   edi
10063385:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
10063388:	8b f1                	mov    esi,ecx
1006338a:	57                   	push   edi
1006338b:	e8 90 f7 09 00       	call   0x10102b20
10063390:	85 c0                	test   eax,eax
10063392:	75 06                	jne    0x1006339a
10063394:	5f                   	pop    edi
10063395:	5e                   	pop    esi
10063396:	5d                   	pop    ebp
10063397:	c2 04 00             	ret    0x4
1006339a:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1006339d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100633a2:	6a 02                	push   0x2
100633a4:	68 f0 2a 21 10       	push   0x10212af0
100633a9:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
100633af:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100633b5:	56                   	push   esi
100633b6:	68 54 6d 1b 10       	push   0x101b6d54
100633bb:	85 d2                	test   edx,edx
100633bd:	74 10                	je     0x100633cf
100633bf:	03 c2                	add    eax,edx
100633c1:	8b cf                	mov    ecx,edi
100633c3:	50                   	push   eax
100633c4:	e8 f7 79 0b 00       	call   0x1011adc0
100633c9:	5f                   	pop    edi
100633ca:	5e                   	pop    esi
100633cb:	5d                   	pop    ebp
100633cc:	c2 04 00             	ret    0x4
100633cf:	03 01                	add    eax,DWORD PTR [ecx]
100633d1:	8b cf                	mov    ecx,edi
100633d3:	50                   	push   eax
100633d4:	e8 e7 79 0b 00       	call   0x1011adc0
100633d9:	5f                   	pop    edi
100633da:	5e                   	pop    esi
100633db:	5d                   	pop    ebp
100633dc:	c2 04 00             	ret    0x4
