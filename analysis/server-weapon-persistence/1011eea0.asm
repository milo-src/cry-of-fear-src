
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1011eea0 <.text+0x11dea0>:
1011eea0:	55                   	push   ebp
1011eea1:	8b ec                	mov    ebp,esp
1011eea3:	56                   	push   esi
1011eea4:	57                   	push   edi
1011eea5:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1011eea8:	8b f1                	mov    esi,ecx
1011eeaa:	57                   	push   edi
1011eeab:	e8 30 ff ff ff       	call   0x1011ede0
1011eeb0:	85 c0                	test   eax,eax
1011eeb2:	75 06                	jne    0x1011eeba
1011eeb4:	5f                   	pop    edi
1011eeb5:	5e                   	pop    esi
1011eeb6:	5d                   	pop    ebp
1011eeb7:	c2 04 00             	ret    0x4
1011eeba:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1011eebd:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1011eec2:	6a 01                	push   0x1
1011eec4:	68 50 b7 21 10       	push   0x1021b750
1011eec9:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
1011eecf:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1011eed5:	56                   	push   esi
1011eed6:	68 08 68 1e 10       	push   0x101e6808
1011eedb:	85 d2                	test   edx,edx
1011eedd:	74 10                	je     0x1011eeef
1011eedf:	03 c2                	add    eax,edx
1011eee1:	8b cf                	mov    ecx,edi
1011eee3:	50                   	push   eax
1011eee4:	e8 d7 be ff ff       	call   0x1011adc0
1011eee9:	5f                   	pop    edi
1011eeea:	5e                   	pop    esi
1011eeeb:	5d                   	pop    ebp
1011eeec:	c2 04 00             	ret    0x4
1011eeef:	03 01                	add    eax,DWORD PTR [ecx]
1011eef1:	8b cf                	mov    ecx,edi
1011eef3:	50                   	push   eax
1011eef4:	e8 c7 be ff ff       	call   0x1011adc0
1011eef9:	5f                   	pop    edi
1011eefa:	5e                   	pop    esi
1011eefb:	5d                   	pop    ebp
1011eefc:	c2 04 00             	ret    0x4
