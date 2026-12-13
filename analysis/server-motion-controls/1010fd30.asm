
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1010fd30 <.text+0x10ed30>:
1010fd30:	55                   	push   ebp
1010fd31:	8b ec                	mov    ebp,esp
1010fd33:	56                   	push   esi
1010fd34:	57                   	push   edi
1010fd35:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1010fd38:	8b f1                	mov    esi,ecx
1010fd3a:	57                   	push   edi
1010fd3b:	e8 c0 82 f0 ff       	call   0x10018000
1010fd40:	85 c0                	test   eax,eax
1010fd42:	75 06                	jne    0x1010fd4a
1010fd44:	5f                   	pop    edi
1010fd45:	5e                   	pop    esi
1010fd46:	5d                   	pop    ebp
1010fd47:	c2 04 00             	ret    0x4
1010fd4a:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1010fd4d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010fd52:	6a 06                	push   0x6
1010fd54:	68 00 a3 21 10       	push   0x1021a300
1010fd59:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
1010fd5f:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1010fd65:	56                   	push   esi
1010fd66:	68 cc 39 1e 10       	push   0x101e39cc
1010fd6b:	85 d2                	test   edx,edx
1010fd6d:	74 10                	je     0x1010fd7f
1010fd6f:	03 c2                	add    eax,edx
1010fd71:	8b cf                	mov    ecx,edi
1010fd73:	50                   	push   eax
1010fd74:	e8 47 b0 00 00       	call   0x1011adc0
1010fd79:	5f                   	pop    edi
1010fd7a:	5e                   	pop    esi
1010fd7b:	5d                   	pop    ebp
1010fd7c:	c2 04 00             	ret    0x4
1010fd7f:	03 01                	add    eax,DWORD PTR [ecx]
1010fd81:	8b cf                	mov    ecx,edi
1010fd83:	50                   	push   eax
1010fd84:	e8 37 b0 00 00       	call   0x1011adc0
1010fd89:	5f                   	pop    edi
1010fd8a:	5e                   	pop    esi
1010fd8b:	5d                   	pop    ebp
1010fd8c:	c2 04 00             	ret    0x4
