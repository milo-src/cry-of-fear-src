
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1009b4d0 <.text+0x9a4d0>:
1009b4d0:	55                   	push   ebp
1009b4d1:	8b ec                	mov    ebp,esp
1009b4d3:	56                   	push   esi
1009b4d4:	57                   	push   edi
1009b4d5:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1009b4d8:	8b f1                	mov    esi,ecx
1009b4da:	57                   	push   edi
1009b4db:	e8 20 cb f7 ff       	call   0x10018000
1009b4e0:	85 c0                	test   eax,eax
1009b4e2:	75 06                	jne    0x1009b4ea
1009b4e4:	5f                   	pop    edi
1009b4e5:	5e                   	pop    esi
1009b4e6:	5d                   	pop    ebp
1009b4e7:	c2 04 00             	ret    0x4
1009b4ea:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1009b4ed:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1009b4f2:	6a 0d                	push   0xd
1009b4f4:	68 60 42 21 10       	push   0x10214260
1009b4f9:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
1009b4ff:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1009b505:	56                   	push   esi
1009b506:	68 78 0e 1c 10       	push   0x101c0e78
1009b50b:	85 d2                	test   edx,edx
1009b50d:	74 10                	je     0x1009b51f
1009b50f:	03 c2                	add    eax,edx
1009b511:	8b cf                	mov    ecx,edi
1009b513:	50                   	push   eax
1009b514:	e8 a7 f8 07 00       	call   0x1011adc0
1009b519:	5f                   	pop    edi
1009b51a:	5e                   	pop    esi
1009b51b:	5d                   	pop    ebp
1009b51c:	c2 04 00             	ret    0x4
1009b51f:	03 01                	add    eax,DWORD PTR [ecx]
1009b521:	8b cf                	mov    ecx,edi
1009b523:	50                   	push   eax
1009b524:	e8 97 f8 07 00       	call   0x1011adc0
1009b529:	5f                   	pop    edi
1009b52a:	5e                   	pop    esi
1009b52b:	5d                   	pop    ebp
1009b52c:	c2 04 00             	ret    0x4
