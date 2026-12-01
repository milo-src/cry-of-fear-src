
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10086b50 <.text+0x85b50>:
10086b50:	55                   	push   ebp
10086b51:	8b ec                	mov    ebp,esp
10086b53:	56                   	push   esi
10086b54:	57                   	push   edi
10086b55:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
10086b58:	8b f1                	mov    esi,ecx
10086b5a:	57                   	push   edi
10086b5b:	e8 60 b3 03 00       	call   0x100c1ec0
10086b60:	85 c0                	test   eax,eax
10086b62:	75 06                	jne    0x10086b6a
10086b64:	5f                   	pop    edi
10086b65:	5e                   	pop    esi
10086b66:	5d                   	pop    ebp
10086b67:	c2 04 00             	ret    0x4
10086b6a:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10086b6d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10086b72:	6a 05                	push   0x5
10086b74:	68 e0 30 21 10       	push   0x102130e0
10086b79:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
10086b7f:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10086b85:	56                   	push   esi
10086b86:	68 b4 e8 1b 10       	push   0x101be8b4
10086b8b:	85 d2                	test   edx,edx
10086b8d:	74 10                	je     0x10086b9f
10086b8f:	03 c2                	add    eax,edx
10086b91:	8b cf                	mov    ecx,edi
10086b93:	50                   	push   eax
10086b94:	e8 27 42 09 00       	call   0x1011adc0
10086b99:	5f                   	pop    edi
10086b9a:	5e                   	pop    esi
10086b9b:	5d                   	pop    ebp
10086b9c:	c2 04 00             	ret    0x4
10086b9f:	03 01                	add    eax,DWORD PTR [ecx]
10086ba1:	8b cf                	mov    ecx,edi
10086ba3:	50                   	push   eax
10086ba4:	e8 17 42 09 00       	call   0x1011adc0
10086ba9:	5f                   	pop    edi
10086baa:	5e                   	pop    esi
10086bab:	5d                   	pop    ebp
10086bac:	c2 04 00             	ret    0x4
