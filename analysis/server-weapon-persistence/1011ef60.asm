
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1011ef60 <.text+0x11df60>:
1011ef60:	55                   	push   ebp
1011ef61:	8b ec                	mov    ebp,esp
1011ef63:	56                   	push   esi
1011ef64:	57                   	push   edi
1011ef65:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1011ef68:	8b f1                	mov    esi,ecx
1011ef6a:	57                   	push   edi
1011ef6b:	e8 70 fe ff ff       	call   0x1011ede0
1011ef70:	85 c0                	test   eax,eax
1011ef72:	75 06                	jne    0x1011ef7a
1011ef74:	5f                   	pop    edi
1011ef75:	5e                   	pop    esi
1011ef76:	5d                   	pop    ebp
1011ef77:	c2 04 00             	ret    0x4
1011ef7a:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1011ef7d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1011ef82:	6a 03                	push   0x3
1011ef84:	68 60 b7 21 10       	push   0x1021b760
1011ef89:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
1011ef8f:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1011ef95:	56                   	push   esi
1011ef96:	68 10 68 1e 10       	push   0x101e6810
1011ef9b:	85 d2                	test   edx,edx
1011ef9d:	74 10                	je     0x1011efaf
1011ef9f:	03 c2                	add    eax,edx
1011efa1:	8b cf                	mov    ecx,edi
1011efa3:	50                   	push   eax
1011efa4:	e8 17 be ff ff       	call   0x1011adc0
1011efa9:	5f                   	pop    edi
1011efaa:	5e                   	pop    esi
1011efab:	5d                   	pop    ebp
1011efac:	c2 04 00             	ret    0x4
1011efaf:	03 01                	add    eax,DWORD PTR [ecx]
1011efb1:	8b cf                	mov    ecx,edi
1011efb3:	50                   	push   eax
1011efb4:	e8 07 be ff ff       	call   0x1011adc0
1011efb9:	5f                   	pop    edi
1011efba:	5e                   	pop    esi
1011efbb:	5d                   	pop    ebp
1011efbc:	c2 04 00             	ret    0x4
