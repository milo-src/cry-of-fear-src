
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1010feb0 <.text+0x10eeb0>:
1010feb0:	55                   	push   ebp
1010feb1:	8b ec                	mov    ebp,esp
1010feb3:	56                   	push   esi
1010feb4:	57                   	push   edi
1010feb5:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1010feb8:	8b f1                	mov    esi,ecx
1010feba:	57                   	push   edi
1010febb:	e8 00 2c ff ff       	call   0x10102ac0
1010fec0:	85 c0                	test   eax,eax
1010fec2:	75 06                	jne    0x1010feca
1010fec4:	5f                   	pop    edi
1010fec5:	5e                   	pop    esi
1010fec6:	5d                   	pop    ebp
1010fec7:	c2 04 00             	ret    0x4
1010feca:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1010fecd:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010fed2:	6a 16                	push   0x16
1010fed4:	68 d0 a3 21 10       	push   0x1021a3d0
1010fed9:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
1010fedf:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1010fee5:	56                   	push   esi
1010fee6:	68 8c 42 1e 10       	push   0x101e428c
1010feeb:	85 d2                	test   edx,edx
1010feed:	74 10                	je     0x1010feff
1010feef:	03 c2                	add    eax,edx
1010fef1:	8b cf                	mov    ecx,edi
1010fef3:	50                   	push   eax
1010fef4:	e8 c7 ae 00 00       	call   0x1011adc0
1010fef9:	5f                   	pop    edi
1010fefa:	5e                   	pop    esi
1010fefb:	5d                   	pop    ebp
1010fefc:	c2 04 00             	ret    0x4
1010feff:	03 01                	add    eax,DWORD PTR [ecx]
1010ff01:	8b cf                	mov    ecx,edi
1010ff03:	50                   	push   eax
1010ff04:	e8 b7 ae 00 00       	call   0x1011adc0
1010ff09:	5f                   	pop    edi
1010ff0a:	5e                   	pop    esi
1010ff0b:	5d                   	pop    ebp
1010ff0c:	c2 04 00             	ret    0x4
