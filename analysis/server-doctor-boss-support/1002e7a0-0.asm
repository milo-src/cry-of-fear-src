
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1002e7a0 <.text+0x2d7a0>:
1002e7a0:	56                   	push   esi
1002e7a1:	8b f1                	mov    esi,ecx
1002e7a3:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002e7a6:	8b 88 b8 00 00 00    	mov    ecx,DWORD PTR [eax+0xb8]
1002e7ac:	85 c9                	test   ecx,ecx
1002e7ae:	74 0f                	je     0x1002e7bf
1002e7b0:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002e7b5:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1002e7bb:	03 c1                	add    eax,ecx
1002e7bd:	eb 05                	jmp    0x1002e7c4
1002e7bf:	b8 54 d0 1a 10       	mov    eax,0x101ad054
1002e7c4:	50                   	push   eax
1002e7c5:	e8 c6 81 0e 00       	call   0x10116990
1002e7ca:	68 28 b5 1a 10       	push   0x101ab528
1002e7cf:	e8 bc 81 0e 00       	call   0x10116990
1002e7d4:	68 c8 cf 1a 10       	push   0x101acfc8
1002e7d9:	89 86 8c 03 00 00    	mov    DWORD PTR [esi+0x38c],eax
1002e7df:	e8 4c 82 0e 00       	call   0x10116a30
1002e7e4:	68 dc cf 1a 10       	push   0x101acfdc
1002e7e9:	e8 42 82 0e 00       	call   0x10116a30
1002e7ee:	68 f0 cf 1a 10       	push   0x101acff0
1002e7f3:	e8 38 82 0e 00       	call   0x10116a30
1002e7f8:	68 04 d0 1a 10       	push   0x101ad004
1002e7fd:	e8 2e 82 0e 00       	call   0x10116a30
1002e802:	68 18 d0 1a 10       	push   0x101ad018
1002e807:	e8 24 82 0e 00       	call   0x10116a30
1002e80c:	68 2c d0 1a 10       	push   0x101ad02c
1002e811:	e8 1a 82 0e 00       	call   0x10116a30
1002e816:	68 40 d0 1a 10       	push   0x101ad040
1002e81b:	e8 10 82 0e 00       	call   0x10116a30
1002e820:	68 6c d0 1a 10       	push   0x101ad06c
1002e825:	e8 06 82 0e 00       	call   0x10116a30
1002e82a:	68 84 d0 1a 10       	push   0x101ad084
1002e82f:	e8 fc 81 0e 00       	call   0x10116a30
1002e834:	68 a0 d0 1a 10       	push   0x101ad0a0
1002e839:	e8 f2 81 0e 00       	call   0x10116a30
1002e83e:	83 c4 30             	add    esp,0x30
1002e841:	5e                   	pop    esi
1002e842:	c3                   	ret
