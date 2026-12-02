
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1009abc0 <.text+0x99bc0>:
1009abc0:	55                   	push   ebp
1009abc1:	8b ec                	mov    ebp,esp
1009abc3:	56                   	push   esi
1009abc4:	57                   	push   edi
1009abc5:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1009abc8:	8b f1                	mov    esi,ecx
1009abca:	57                   	push   edi
1009abcb:	e8 30 d4 f7 ff       	call   0x10018000
1009abd0:	85 c0                	test   eax,eax
1009abd2:	75 06                	jne    0x1009abda
1009abd4:	5f                   	pop    edi
1009abd5:	5e                   	pop    esi
1009abd6:	5d                   	pop    ebp
1009abd7:	c2 04 00             	ret    0x4
1009abda:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1009abdd:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1009abe2:	6a 03                	push   0x3
1009abe4:	68 2c 42 21 10       	push   0x1021422c
1009abe9:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
1009abef:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1009abf5:	56                   	push   esi
1009abf6:	68 00 0d 1c 10       	push   0x101c0d00
1009abfb:	85 d2                	test   edx,edx
1009abfd:	74 10                	je     0x1009ac0f
1009abff:	03 c2                	add    eax,edx
1009ac01:	8b cf                	mov    ecx,edi
1009ac03:	50                   	push   eax
1009ac04:	e8 b7 01 08 00       	call   0x1011adc0
1009ac09:	5f                   	pop    edi
1009ac0a:	5e                   	pop    esi
1009ac0b:	5d                   	pop    ebp
1009ac0c:	c2 04 00             	ret    0x4
1009ac0f:	03 01                	add    eax,DWORD PTR [ecx]
1009ac11:	8b cf                	mov    ecx,edi
1009ac13:	50                   	push   eax
1009ac14:	e8 a7 01 08 00       	call   0x1011adc0
1009ac19:	5f                   	pop    edi
1009ac1a:	5e                   	pop    esi
1009ac1b:	5d                   	pop    ebp
1009ac1c:	c2 04 00             	ret    0x4
