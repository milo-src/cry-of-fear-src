
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1009ac80 <.text+0x99c80>:
1009ac80:	55                   	push   ebp
1009ac81:	8b ec                	mov    ebp,esp
1009ac83:	56                   	push   esi
1009ac84:	57                   	push   edi
1009ac85:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1009ac88:	8b f1                	mov    esi,ecx
1009ac8a:	57                   	push   edi
1009ac8b:	e8 70 d3 f7 ff       	call   0x10018000
1009ac90:	85 c0                	test   eax,eax
1009ac92:	75 06                	jne    0x1009ac9a
1009ac94:	5f                   	pop    edi
1009ac95:	5e                   	pop    esi
1009ac96:	5d                   	pop    ebp
1009ac97:	c2 04 00             	ret    0x4
1009ac9a:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1009ac9d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1009aca2:	6a 0a                	push   0xa
1009aca4:	68 18 40 21 10       	push   0x10214018
1009aca9:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
1009acaf:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1009acb5:	56                   	push   esi
1009acb6:	68 80 48 1c 10       	push   0x101c4880
1009acbb:	85 d2                	test   edx,edx
1009acbd:	74 10                	je     0x1009accf
1009acbf:	03 c2                	add    eax,edx
1009acc1:	8b cf                	mov    ecx,edi
1009acc3:	50                   	push   eax
1009acc4:	e8 f7 00 08 00       	call   0x1011adc0
1009acc9:	5f                   	pop    edi
1009acca:	5e                   	pop    esi
1009accb:	5d                   	pop    ebp
1009accc:	c2 04 00             	ret    0x4
1009accf:	03 01                	add    eax,DWORD PTR [ecx]
1009acd1:	8b cf                	mov    ecx,edi
1009acd3:	50                   	push   eax
1009acd4:	e8 e7 00 08 00       	call   0x1011adc0
1009acd9:	5f                   	pop    edi
1009acda:	5e                   	pop    esi
1009acdb:	5d                   	pop    ebp
1009acdc:	c2 04 00             	ret    0x4
