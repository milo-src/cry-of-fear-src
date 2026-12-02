
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1011f1a0 <.text+0x11e1a0>:
1011f1a0:	55                   	push   ebp
1011f1a1:	8b ec                	mov    ebp,esp
1011f1a3:	56                   	push   esi
1011f1a4:	57                   	push   edi
1011f1a5:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1011f1a8:	8b f1                	mov    esi,ecx
1011f1aa:	57                   	push   edi
1011f1ab:	e8 30 fc ff ff       	call   0x1011ede0
1011f1b0:	85 c0                	test   eax,eax
1011f1b2:	75 06                	jne    0x1011f1ba
1011f1b4:	5f                   	pop    edi
1011f1b5:	5e                   	pop    esi
1011f1b6:	5d                   	pop    ebp
1011f1b7:	c2 04 00             	ret    0x4
1011f1ba:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1011f1bd:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1011f1c2:	6a 07                	push   0x7
1011f1c4:	68 10 b6 21 10       	push   0x1021b610
1011f1c9:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
1011f1cf:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1011f1d5:	56                   	push   esi
1011f1d6:	68 f4 67 1e 10       	push   0x101e67f4
1011f1db:	85 d2                	test   edx,edx
1011f1dd:	74 10                	je     0x1011f1ef
1011f1df:	03 c2                	add    eax,edx
1011f1e1:	8b cf                	mov    ecx,edi
1011f1e3:	50                   	push   eax
1011f1e4:	e8 d7 bb ff ff       	call   0x1011adc0
1011f1e9:	5f                   	pop    edi
1011f1ea:	5e                   	pop    esi
1011f1eb:	5d                   	pop    ebp
1011f1ec:	c2 04 00             	ret    0x4
1011f1ef:	03 01                	add    eax,DWORD PTR [ecx]
1011f1f1:	8b cf                	mov    ecx,edi
1011f1f3:	50                   	push   eax
1011f1f4:	e8 c7 bb ff ff       	call   0x1011adc0
1011f1f9:	5f                   	pop    edi
1011f1fa:	5e                   	pop    esi
1011f1fb:	5d                   	pop    ebp
1011f1fc:	c2 04 00             	ret    0x4
