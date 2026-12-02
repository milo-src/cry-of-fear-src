
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10038eb0 <.text+0x37eb0>:
10038eb0:	55                   	push   ebp
10038eb1:	8b ec                	mov    ebp,esp
10038eb3:	56                   	push   esi
10038eb4:	57                   	push   edi
10038eb5:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
10038eb8:	8b f1                	mov    esi,ecx
10038eba:	57                   	push   edi
10038ebb:	e8 40 f1 fd ff       	call   0x10018000
10038ec0:	85 c0                	test   eax,eax
10038ec2:	75 06                	jne    0x10038eca
10038ec4:	5f                   	pop    edi
10038ec5:	5e                   	pop    esi
10038ec6:	5d                   	pop    ebp
10038ec7:	c2 04 00             	ret    0x4
10038eca:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10038ecd:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10038ed2:	6a 12                	push   0x12
10038ed4:	68 28 21 21 10       	push   0x10212128
10038ed9:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
10038edf:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10038ee5:	56                   	push   esi
10038ee6:	68 18 e2 1a 10       	push   0x101ae218
10038eeb:	85 d2                	test   edx,edx
10038eed:	74 10                	je     0x10038eff
10038eef:	03 c2                	add    eax,edx
10038ef1:	8b cf                	mov    ecx,edi
10038ef3:	50                   	push   eax
10038ef4:	e8 c7 1e 0e 00       	call   0x1011adc0
10038ef9:	5f                   	pop    edi
10038efa:	5e                   	pop    esi
10038efb:	5d                   	pop    ebp
10038efc:	c2 04 00             	ret    0x4
10038eff:	03 01                	add    eax,DWORD PTR [ecx]
10038f01:	8b cf                	mov    ecx,edi
10038f03:	50                   	push   eax
10038f04:	e8 b7 1e 0e 00       	call   0x1011adc0
10038f09:	5f                   	pop    edi
10038f0a:	5e                   	pop    esi
10038f0b:	5d                   	pop    ebp
10038f0c:	c2 04 00             	ret    0x4
