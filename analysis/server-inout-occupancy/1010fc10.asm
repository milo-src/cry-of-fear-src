
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1010fc10 <.text+0x10ec10>:
1010fc10:	55                   	push   ebp
1010fc11:	8b ec                	mov    ebp,esp
1010fc13:	56                   	push   esi
1010fc14:	57                   	push   edi
1010fc15:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1010fc18:	8b f1                	mov    esi,ecx
1010fc1a:	57                   	push   edi
1010fc1b:	e8 e0 83 f0 ff       	call   0x10018000
1010fc20:	85 c0                	test   eax,eax
1010fc22:	75 06                	jne    0x1010fc2a
1010fc24:	5f                   	pop    edi
1010fc25:	5e                   	pop    esi
1010fc26:	5d                   	pop    ebp
1010fc27:	c2 04 00             	ret    0x4
1010fc2a:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1010fc2d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010fc32:	6a 03                	push   0x3
1010fc34:	68 90 a1 21 10       	push   0x1021a190
1010fc39:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
1010fc3f:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1010fc45:	56                   	push   esi
1010fc46:	68 44 22 1e 10       	push   0x101e2244
1010fc4b:	85 d2                	test   edx,edx
1010fc4d:	74 10                	je     0x1010fc5f
1010fc4f:	03 c2                	add    eax,edx
1010fc51:	8b cf                	mov    ecx,edi
1010fc53:	50                   	push   eax
1010fc54:	e8 67 b1 00 00       	call   0x1011adc0
1010fc59:	5f                   	pop    edi
1010fc5a:	5e                   	pop    esi
1010fc5b:	5d                   	pop    ebp
1010fc5c:	c2 04 00             	ret    0x4
1010fc5f:	03 01                	add    eax,DWORD PTR [ecx]
1010fc61:	8b cf                	mov    ecx,edi
1010fc63:	50                   	push   eax
1010fc64:	e8 57 b1 00 00       	call   0x1011adc0
1010fc69:	5f                   	pop    edi
1010fc6a:	5e                   	pop    esi
1010fc6b:	5d                   	pop    ebp
1010fc6c:	c2 04 00             	ret    0x4
