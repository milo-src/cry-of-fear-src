
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1009ace0 <.text+0x99ce0>:
1009ace0:	55                   	push   ebp
1009ace1:	8b ec                	mov    ebp,esp
1009ace3:	56                   	push   esi
1009ace4:	57                   	push   edi
1009ace5:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1009ace8:	8b f1                	mov    esi,ecx
1009acea:	57                   	push   edi
1009aceb:	e8 10 d3 f7 ff       	call   0x10018000
1009acf0:	85 c0                	test   eax,eax
1009acf2:	75 06                	jne    0x1009acfa
1009acf4:	5f                   	pop    edi
1009acf5:	5e                   	pop    esi
1009acf6:	5d                   	pop    ebp
1009acf7:	c2 04 00             	ret    0x4
1009acfa:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1009acfd:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1009ad02:	6a 03                	push   0x3
1009ad04:	68 30 3d 21 10       	push   0x10213d30
1009ad09:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
1009ad0f:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1009ad15:	56                   	push   esi
1009ad16:	68 c0 7e 1c 10       	push   0x101c7ec0
1009ad1b:	85 d2                	test   edx,edx
1009ad1d:	74 10                	je     0x1009ad2f
1009ad1f:	03 c2                	add    eax,edx
1009ad21:	8b cf                	mov    ecx,edi
1009ad23:	50                   	push   eax
1009ad24:	e8 97 00 08 00       	call   0x1011adc0
1009ad29:	5f                   	pop    edi
1009ad2a:	5e                   	pop    esi
1009ad2b:	5d                   	pop    ebp
1009ad2c:	c2 04 00             	ret    0x4
1009ad2f:	03 01                	add    eax,DWORD PTR [ecx]
1009ad31:	8b cf                	mov    ecx,edi
1009ad33:	50                   	push   eax
1009ad34:	e8 87 00 08 00       	call   0x1011adc0
1009ad39:	5f                   	pop    edi
1009ad3a:	5e                   	pop    esi
1009ad3b:	5d                   	pop    ebp
1009ad3c:	c2 04 00             	ret    0x4
