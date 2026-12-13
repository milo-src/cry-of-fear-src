
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1011f4a0 <.text+0x11e4a0>:
1011f4a0:	55                   	push   ebp
1011f4a1:	8b ec                	mov    ebp,esp
1011f4a3:	56                   	push   esi
1011f4a4:	57                   	push   edi
1011f4a5:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1011f4a8:	8b f1                	mov    esi,ecx
1011f4aa:	57                   	push   edi
1011f4ab:	e8 30 f9 ff ff       	call   0x1011ede0
1011f4b0:	85 c0                	test   eax,eax
1011f4b2:	75 06                	jne    0x1011f4ba
1011f4b4:	5f                   	pop    edi
1011f4b5:	5e                   	pop    esi
1011f4b6:	5d                   	pop    ebp
1011f4b7:	c2 04 00             	ret    0x4
1011f4ba:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1011f4bd:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1011f4c2:	6a 02                	push   0x2
1011f4c4:	68 00 b7 21 10       	push   0x1021b700
1011f4c9:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
1011f4cf:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1011f4d5:	56                   	push   esi
1011f4d6:	68 a0 67 1e 10       	push   0x101e67a0
1011f4db:	85 d2                	test   edx,edx
1011f4dd:	74 10                	je     0x1011f4ef
1011f4df:	03 c2                	add    eax,edx
1011f4e1:	8b cf                	mov    ecx,edi
1011f4e3:	50                   	push   eax
1011f4e4:	e8 d7 b8 ff ff       	call   0x1011adc0
1011f4e9:	5f                   	pop    edi
1011f4ea:	5e                   	pop    esi
1011f4eb:	5d                   	pop    ebp
1011f4ec:	c2 04 00             	ret    0x4
1011f4ef:	03 01                	add    eax,DWORD PTR [ecx]
1011f4f1:	8b cf                	mov    ecx,edi
1011f4f3:	50                   	push   eax
1011f4f4:	e8 c7 b8 ff ff       	call   0x1011adc0
1011f4f9:	5f                   	pop    edi
1011f4fa:	5e                   	pop    esi
1011f4fb:	5d                   	pop    ebp
1011f4fc:	c2 04 00             	ret    0x4
