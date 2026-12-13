
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1011efc0 <.text+0x11dfc0>:
1011efc0:	55                   	push   ebp
1011efc1:	8b ec                	mov    ebp,esp
1011efc3:	56                   	push   esi
1011efc4:	57                   	push   edi
1011efc5:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1011efc8:	8b f1                	mov    esi,ecx
1011efca:	57                   	push   edi
1011efcb:	e8 10 fe ff ff       	call   0x1011ede0
1011efd0:	85 c0                	test   eax,eax
1011efd2:	75 06                	jne    0x1011efda
1011efd4:	5f                   	pop    edi
1011efd5:	5e                   	pop    esi
1011efd6:	5d                   	pop    ebp
1011efd7:	c2 04 00             	ret    0x4
1011efda:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1011efdd:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1011efe2:	6a 01                	push   0x1
1011efe4:	68 90 b7 21 10       	push   0x1021b790
1011efe9:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
1011efef:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1011eff5:	56                   	push   esi
1011eff6:	68 18 68 1e 10       	push   0x101e6818
1011effb:	85 d2                	test   edx,edx
1011effd:	74 10                	je     0x1011f00f
1011efff:	03 c2                	add    eax,edx
1011f001:	8b cf                	mov    ecx,edi
1011f003:	50                   	push   eax
1011f004:	e8 b7 bd ff ff       	call   0x1011adc0
1011f009:	5f                   	pop    edi
1011f00a:	5e                   	pop    esi
1011f00b:	5d                   	pop    ebp
1011f00c:	c2 04 00             	ret    0x4
1011f00f:	03 01                	add    eax,DWORD PTR [ecx]
1011f011:	8b cf                	mov    ecx,edi
1011f013:	50                   	push   eax
1011f014:	e8 a7 bd ff ff       	call   0x1011adc0
1011f019:	5f                   	pop    edi
1011f01a:	5e                   	pop    esi
1011f01b:	5d                   	pop    ebp
1011f01c:	c2 04 00             	ret    0x4
