
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10028e60 <.text+0x27e60>:
10028e60:	55                   	push   ebp
10028e61:	8b ec                	mov    ebp,esp
10028e63:	56                   	push   esi
10028e64:	57                   	push   edi
10028e65:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
10028e68:	8b f1                	mov    esi,ecx
10028e6a:	57                   	push   edi
10028e6b:	e8 90 f1 fe ff       	call   0x10018000
10028e70:	85 c0                	test   eax,eax
10028e72:	75 06                	jne    0x10028e7a
10028e74:	5f                   	pop    edi
10028e75:	5e                   	pop    esi
10028e76:	5d                   	pop    ebp
10028e77:	c2 04 00             	ret    0x4
10028e7a:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10028e7d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10028e82:	6a 03                	push   0x3
10028e84:	68 6c 20 21 10       	push   0x1021206c
10028e89:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
10028e8f:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10028e95:	56                   	push   esi
10028e96:	68 78 c2 1a 10       	push   0x101ac278
10028e9b:	85 d2                	test   edx,edx
10028e9d:	74 10                	je     0x10028eaf
10028e9f:	03 c2                	add    eax,edx
10028ea1:	8b cf                	mov    ecx,edi
10028ea3:	50                   	push   eax
10028ea4:	e8 17 1f 0f 00       	call   0x1011adc0
10028ea9:	5f                   	pop    edi
10028eaa:	5e                   	pop    esi
10028eab:	5d                   	pop    ebp
10028eac:	c2 04 00             	ret    0x4
10028eaf:	03 01                	add    eax,DWORD PTR [ecx]
10028eb1:	8b cf                	mov    ecx,edi
10028eb3:	50                   	push   eax
10028eb4:	e8 07 1f 0f 00       	call   0x1011adc0
10028eb9:	5f                   	pop    edi
10028eba:	5e                   	pop    esi
10028ebb:	5d                   	pop    ebp
10028ebc:	c2 04 00             	ret    0x4
