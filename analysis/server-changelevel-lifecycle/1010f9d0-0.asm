
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1010f9d0 <.text+0x10e9d0>:
1010f9d0:	55                   	push   ebp
1010f9d1:	8b ec                	mov    ebp,esp
1010f9d3:	56                   	push   esi
1010f9d4:	57                   	push   edi
1010f9d5:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1010f9d8:	8b f1                	mov    esi,ecx
1010f9da:	57                   	push   edi
1010f9db:	e8 40 31 ff ff       	call   0x10102b20
1010f9e0:	85 c0                	test   eax,eax
1010f9e2:	75 06                	jne    0x1010f9ea
1010f9e4:	5f                   	pop    edi
1010f9e5:	5e                   	pop    esi
1010f9e6:	5d                   	pop    ebp
1010f9e7:	c2 04 00             	ret    0x4
1010f9ea:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1010f9ed:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010f9f2:	6a 04                	push   0x4
1010f9f4:	68 f0 a1 21 10       	push   0x1021a1f0
1010f9f9:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
1010f9ff:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1010fa05:	56                   	push   esi
1010fa06:	68 84 27 1e 10       	push   0x101e2784
1010fa0b:	85 d2                	test   edx,edx
1010fa0d:	74 10                	je     0x1010fa1f
1010fa0f:	03 c2                	add    eax,edx
1010fa11:	8b cf                	mov    ecx,edi
1010fa13:	50                   	push   eax
1010fa14:	e8 a7 b3 00 00       	call   0x1011adc0
1010fa19:	5f                   	pop    edi
1010fa1a:	5e                   	pop    esi
1010fa1b:	5d                   	pop    ebp
1010fa1c:	c2 04 00             	ret    0x4
1010fa1f:	03 01                	add    eax,DWORD PTR [ecx]
1010fa21:	8b cf                	mov    ecx,edi
1010fa23:	50                   	push   eax
1010fa24:	e8 97 b3 00 00       	call   0x1011adc0
1010fa29:	5f                   	pop    edi
1010fa2a:	5e                   	pop    esi
1010fa2b:	5d                   	pop    ebp
1010fa2c:	c2 04 00             	ret    0x4
