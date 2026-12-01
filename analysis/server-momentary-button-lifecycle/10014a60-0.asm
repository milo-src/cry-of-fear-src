
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10014a60 <.text+0x13a60>:
10014a60:	55                   	push   ebp
10014a61:	8b ec                	mov    ebp,esp
10014a63:	56                   	push   esi
10014a64:	57                   	push   edi
10014a65:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
10014a68:	8b f1                	mov    esi,ecx
10014a6a:	57                   	push   edi
10014a6b:	e8 b0 e0 0e 00       	call   0x10102b20
10014a70:	85 c0                	test   eax,eax
10014a72:	75 06                	jne    0x10014a7a
10014a74:	5f                   	pop    edi
10014a75:	5e                   	pop    esi
10014a76:	5d                   	pop    ebp
10014a77:	c2 04 00             	ret    0x4
10014a7a:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10014a7d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10014a82:	6a 06                	push   0x6
10014a84:	68 80 15 21 10       	push   0x10211580
10014a89:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
10014a8f:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10014a95:	56                   	push   esi
10014a96:	68 8c 5b 1a 10       	push   0x101a5b8c
10014a9b:	85 d2                	test   edx,edx
10014a9d:	74 10                	je     0x10014aaf
10014a9f:	03 c2                	add    eax,edx
10014aa1:	8b cf                	mov    ecx,edi
10014aa3:	50                   	push   eax
10014aa4:	e8 17 63 10 00       	call   0x1011adc0
10014aa9:	5f                   	pop    edi
10014aaa:	5e                   	pop    esi
10014aab:	5d                   	pop    ebp
10014aac:	c2 04 00             	ret    0x4
10014aaf:	03 01                	add    eax,DWORD PTR [ecx]
10014ab1:	8b cf                	mov    ecx,edi
10014ab3:	50                   	push   eax
10014ab4:	e8 07 63 10 00       	call   0x1011adc0
10014ab9:	5f                   	pop    edi
10014aba:	5e                   	pop    esi
10014abb:	5d                   	pop    ebp
10014abc:	c2 04 00             	ret    0x4
