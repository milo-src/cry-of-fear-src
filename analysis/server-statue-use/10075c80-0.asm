
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10075c80 <.text+0x74c80>:
10075c80:	55                   	push   ebp
10075c81:	8b ec                	mov    ebp,esp
10075c83:	56                   	push   esi
10075c84:	57                   	push   edi
10075c85:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
10075c88:	8b f1                	mov    esi,ecx
10075c8a:	57                   	push   edi
10075c8b:	e8 70 23 fa ff       	call   0x10018000
10075c90:	85 c0                	test   eax,eax
10075c92:	75 06                	jne    0x10075c9a
10075c94:	5f                   	pop    edi
10075c95:	5e                   	pop    esi
10075c96:	5d                   	pop    ebp
10075c97:	c2 04 00             	ret    0x4
10075c9a:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10075c9d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10075ca2:	6a 03                	push   0x3
10075ca4:	68 c0 2d 21 10       	push   0x10212dc0
10075ca9:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
10075caf:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10075cb5:	56                   	push   esi
10075cb6:	68 70 ab 1b 10       	push   0x101bab70
10075cbb:	85 d2                	test   edx,edx
10075cbd:	74 10                	je     0x10075ccf
10075cbf:	03 c2                	add    eax,edx
10075cc1:	8b cf                	mov    ecx,edi
10075cc3:	50                   	push   eax
10075cc4:	e8 f7 50 0a 00       	call   0x1011adc0
10075cc9:	5f                   	pop    edi
10075cca:	5e                   	pop    esi
10075ccb:	5d                   	pop    ebp
10075ccc:	c2 04 00             	ret    0x4
10075ccf:	03 01                	add    eax,DWORD PTR [ecx]
10075cd1:	8b cf                	mov    ecx,edi
10075cd3:	50                   	push   eax
10075cd4:	e8 e7 50 0a 00       	call   0x1011adc0
10075cd9:	5f                   	pop    edi
10075cda:	5e                   	pop    esi
10075cdb:	5d                   	pop    ebp
10075cdc:	c2 04 00             	ret    0x4
