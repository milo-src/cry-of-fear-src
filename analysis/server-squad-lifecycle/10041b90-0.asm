
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10041b90 <.text+0x40b90>:
10041b90:	55                   	push   ebp
10041b91:	8b ec                	mov    ebp,esp
10041b93:	56                   	push   esi
10041b94:	57                   	push   edi
10041b95:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
10041b98:	8b f1                	mov    esi,ecx
10041b9a:	57                   	push   edi
10041b9b:	e8 d0 f5 0b 00       	call   0x10101170
10041ba0:	85 c0                	test   eax,eax
10041ba2:	75 06                	jne    0x10041baa
10041ba4:	5f                   	pop    edi
10041ba5:	5e                   	pop    esi
10041ba6:	5d                   	pop    ebp
10041ba7:	c2 04 00             	ret    0x4
10041baa:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10041bad:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10041bb2:	6a 01                	push   0x1
10041bb4:	68 d8 22 21 10       	push   0x102122d8
10041bb9:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
10041bbf:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10041bc5:	56                   	push   esi
10041bc6:	68 c0 fd 1a 10       	push   0x101afdc0
10041bcb:	85 d2                	test   edx,edx
10041bcd:	74 10                	je     0x10041bdf
10041bcf:	03 c2                	add    eax,edx
10041bd1:	8b cf                	mov    ecx,edi
10041bd3:	50                   	push   eax
10041bd4:	e8 e7 91 0d 00       	call   0x1011adc0
10041bd9:	5f                   	pop    edi
10041bda:	5e                   	pop    esi
10041bdb:	5d                   	pop    ebp
10041bdc:	c2 04 00             	ret    0x4
10041bdf:	03 01                	add    eax,DWORD PTR [ecx]
10041be1:	8b cf                	mov    ecx,edi
10041be3:	50                   	push   eax
10041be4:	e8 d7 91 0d 00       	call   0x1011adc0
10041be9:	5f                   	pop    edi
10041bea:	5e                   	pop    esi
10041beb:	5d                   	pop    ebp
10041bec:	c2 04 00             	ret    0x4
