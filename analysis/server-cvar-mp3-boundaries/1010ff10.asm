
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1010ff10 <.text+0x10ef10>:
1010ff10:	55                   	push   ebp
1010ff11:	8b ec                	mov    ebp,esp
1010ff13:	56                   	push   esi
1010ff14:	57                   	push   edi
1010ff15:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1010ff18:	8b f1                	mov    esi,ecx
1010ff1a:	57                   	push   edi
1010ff1b:	e8 e0 80 f0 ff       	call   0x10018000
1010ff20:	85 c0                	test   eax,eax
1010ff22:	75 06                	jne    0x1010ff2a
1010ff24:	5f                   	pop    edi
1010ff25:	5e                   	pop    esi
1010ff26:	5d                   	pop    ebp
1010ff27:	c2 04 00             	ret    0x4
1010ff2a:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1010ff2d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010ff32:	6a 01                	push   0x1
1010ff34:	68 c0 a3 21 10       	push   0x1021a3c0
1010ff39:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
1010ff3f:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1010ff45:	56                   	push   esi
1010ff46:	68 44 41 1e 10       	push   0x101e4144
1010ff4b:	85 d2                	test   edx,edx
1010ff4d:	74 10                	je     0x1010ff5f
1010ff4f:	03 c2                	add    eax,edx
1010ff51:	8b cf                	mov    ecx,edi
1010ff53:	50                   	push   eax
1010ff54:	e8 67 ae 00 00       	call   0x1011adc0
1010ff59:	5f                   	pop    edi
1010ff5a:	5e                   	pop    esi
1010ff5b:	5d                   	pop    ebp
1010ff5c:	c2 04 00             	ret    0x4
1010ff5f:	03 01                	add    eax,DWORD PTR [ecx]
1010ff61:	8b cf                	mov    ecx,edi
1010ff63:	50                   	push   eax
1010ff64:	e8 57 ae 00 00       	call   0x1011adc0
1010ff69:	5f                   	pop    edi
1010ff6a:	5e                   	pop    esi
1010ff6b:	5d                   	pop    ebp
1010ff6c:	c2 04 00             	ret    0x4
