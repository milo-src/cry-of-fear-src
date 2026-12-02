
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

101100f0 <.text+0x10f0f0>:
101100f0:	55                   	push   ebp
101100f1:	8b ec                	mov    ebp,esp
101100f3:	56                   	push   esi
101100f4:	57                   	push   edi
101100f5:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
101100f8:	8b f1                	mov    esi,ecx
101100fa:	57                   	push   edi
101100fb:	e8 20 2a ff ff       	call   0x10102b20
10110100:	85 c0                	test   eax,eax
10110102:	75 06                	jne    0x1011010a
10110104:	5f                   	pop    edi
10110105:	5e                   	pop    esi
10110106:	5d                   	pop    ebp
10110107:	c2 04 00             	ret    0x4
1011010a:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1011010d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10110112:	6a 02                	push   0x2
10110114:	68 50 a2 21 10       	push   0x1021a250
10110119:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
1011011f:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10110125:	56                   	push   esi
10110126:	68 20 2e 1e 10       	push   0x101e2e20
1011012b:	85 d2                	test   edx,edx
1011012d:	74 10                	je     0x1011013f
1011012f:	03 c2                	add    eax,edx
10110131:	8b cf                	mov    ecx,edi
10110133:	50                   	push   eax
10110134:	e8 87 ac 00 00       	call   0x1011adc0
10110139:	5f                   	pop    edi
1011013a:	5e                   	pop    esi
1011013b:	5d                   	pop    ebp
1011013c:	c2 04 00             	ret    0x4
1011013f:	03 01                	add    eax,DWORD PTR [ecx]
10110141:	8b cf                	mov    ecx,edi
10110143:	50                   	push   eax
10110144:	e8 77 ac 00 00       	call   0x1011adc0
10110149:	5f                   	pop    edi
1011014a:	5e                   	pop    esi
1011014b:	5d                   	pop    ebp
1011014c:	c2 04 00             	ret    0x4
