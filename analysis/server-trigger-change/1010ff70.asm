
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1010ff70 <.text+0x10ef70>:
1010ff70:	55                   	push   ebp
1010ff71:	8b ec                	mov    ebp,esp
1010ff73:	56                   	push   esi
1010ff74:	57                   	push   edi
1010ff75:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1010ff78:	8b f1                	mov    esi,ecx
1010ff7a:	57                   	push   edi
1010ff7b:	e8 40 2b ff ff       	call   0x10102ac0
1010ff80:	85 c0                	test   eax,eax
1010ff82:	75 06                	jne    0x1010ff8a
1010ff84:	5f                   	pop    edi
1010ff85:	5e                   	pop    esi
1010ff86:	5d                   	pop    ebp
1010ff87:	c2 04 00             	ret    0x4
1010ff8a:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1010ff8d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010ff92:	6a 01                	push   0x1
1010ff94:	68 a0 a3 21 10       	push   0x1021a3a0
1010ff99:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
1010ff9f:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1010ffa5:	56                   	push   esi
1010ffa6:	68 84 3d 1e 10       	push   0x101e3d84
1010ffab:	85 d2                	test   edx,edx
1010ffad:	74 10                	je     0x1010ffbf
1010ffaf:	03 c2                	add    eax,edx
1010ffb1:	8b cf                	mov    ecx,edi
1010ffb3:	50                   	push   eax
1010ffb4:	e8 07 ae 00 00       	call   0x1011adc0
1010ffb9:	5f                   	pop    edi
1010ffba:	5e                   	pop    esi
1010ffbb:	5d                   	pop    ebp
1010ffbc:	c2 04 00             	ret    0x4
1010ffbf:	03 01                	add    eax,DWORD PTR [ecx]
1010ffc1:	8b cf                	mov    ecx,edi
1010ffc3:	50                   	push   eax
1010ffc4:	e8 f7 ad 00 00       	call   0x1011adc0
1010ffc9:	5f                   	pop    edi
1010ffca:	5e                   	pop    esi
1010ffcb:	5d                   	pop    ebp
1010ffcc:	c2 04 00             	ret    0x4
