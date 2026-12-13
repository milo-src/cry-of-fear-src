
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1010ffd0 <.text+0x10efd0>:
1010ffd0:	55                   	push   ebp
1010ffd1:	8b ec                	mov    ebp,esp
1010ffd3:	56                   	push   esi
1010ffd4:	57                   	push   edi
1010ffd5:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1010ffd8:	8b f1                	mov    esi,ecx
1010ffda:	57                   	push   edi
1010ffdb:	e8 e0 2a ff ff       	call   0x10102ac0
1010ffe0:	85 c0                	test   eax,eax
1010ffe2:	75 06                	jne    0x1010ffea
1010ffe4:	5f                   	pop    edi
1010ffe5:	5e                   	pop    esi
1010ffe6:	5d                   	pop    ebp
1010ffe7:	c2 04 00             	ret    0x4
1010ffea:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1010ffed:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010fff2:	6a 01                	push   0x1
1010fff4:	68 b0 a3 21 10       	push   0x1021a3b0
1010fff9:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
1010ffff:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10110005:	56                   	push   esi
10110006:	68 ec 3e 1e 10       	push   0x101e3eec
1011000b:	85 d2                	test   edx,edx
1011000d:	74 10                	je     0x1011001f
1011000f:	03 c2                	add    eax,edx
10110011:	8b cf                	mov    ecx,edi
10110013:	50                   	push   eax
10110014:	e8 a7 ad 00 00       	call   0x1011adc0
10110019:	5f                   	pop    edi
1011001a:	5e                   	pop    esi
1011001b:	5d                   	pop    ebp
1011001c:	c2 04 00             	ret    0x4
1011001f:	03 01                	add    eax,DWORD PTR [ecx]
10110021:	8b cf                	mov    ecx,edi
10110023:	50                   	push   eax
10110024:	e8 97 ad 00 00       	call   0x1011adc0
10110029:	5f                   	pop    edi
1011002a:	5e                   	pop    esi
1011002b:	5d                   	pop    ebp
1011002c:	c2 04 00             	ret    0x4
