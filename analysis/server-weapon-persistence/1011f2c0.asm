
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1011f2c0 <.text+0x11e2c0>:
1011f2c0:	55                   	push   ebp
1011f2c1:	8b ec                	mov    ebp,esp
1011f2c3:	56                   	push   esi
1011f2c4:	57                   	push   edi
1011f2c5:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1011f2c8:	8b f1                	mov    esi,ecx
1011f2ca:	57                   	push   edi
1011f2cb:	e8 10 fb ff ff       	call   0x1011ede0
1011f2d0:	85 c0                	test   eax,eax
1011f2d2:	75 06                	jne    0x1011f2da
1011f2d4:	5f                   	pop    edi
1011f2d5:	5e                   	pop    esi
1011f2d6:	5d                   	pop    ebp
1011f2d7:	c2 04 00             	ret    0x4
1011f2da:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1011f2dd:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1011f2e2:	6a 01                	push   0x1
1011f2e4:	68 30 b7 21 10       	push   0x1021b730
1011f2e9:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
1011f2ef:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1011f2f5:	56                   	push   esi
1011f2f6:	68 e4 67 1e 10       	push   0x101e67e4
1011f2fb:	85 d2                	test   edx,edx
1011f2fd:	74 10                	je     0x1011f30f
1011f2ff:	03 c2                	add    eax,edx
1011f301:	8b cf                	mov    ecx,edi
1011f303:	50                   	push   eax
1011f304:	e8 b7 ba ff ff       	call   0x1011adc0
1011f309:	5f                   	pop    edi
1011f30a:	5e                   	pop    esi
1011f30b:	5d                   	pop    ebp
1011f30c:	c2 04 00             	ret    0x4
1011f30f:	03 01                	add    eax,DWORD PTR [ecx]
1011f311:	8b cf                	mov    ecx,edi
1011f313:	50                   	push   eax
1011f314:	e8 a7 ba ff ff       	call   0x1011adc0
1011f319:	5f                   	pop    edi
1011f31a:	5e                   	pop    esi
1011f31b:	5d                   	pop    ebp
1011f31c:	c2 04 00             	ret    0x4
