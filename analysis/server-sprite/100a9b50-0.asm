
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100a9b50 <.text+0xa8b50>:
100a9b50:	55                   	push   ebp
100a9b51:	8b ec                	mov    ebp,esp
100a9b53:	56                   	push   esi
100a9b54:	8b f1                	mov    esi,ecx
100a9b56:	57                   	push   edi
100a9b57:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a9b5a:	8b b8 18 01 00 00    	mov    edi,DWORD PTR [eax+0x118]
100a9b60:	33 c0                	xor    eax,eax
100a9b62:	81 ff 80 00 00 00    	cmp    edi,0x80
100a9b68:	0f 95 c0             	setne  al
100a9b6b:	50                   	push   eax
100a9b6c:	ff 75 10             	push   DWORD PTR [ebp+0x10]
100a9b6f:	e8 2c e8 f6 ff       	call   0x100183a0
100a9b74:	85 c0                	test   eax,eax
100a9b76:	74 36                	je     0x100a9bae
100a9b78:	51                   	push   ecx
100a9b79:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100a9b80:	8b ce                	mov    ecx,esi
100a9b82:	81 ff 80 00 00 00    	cmp    edi,0x80
100a9b88:	74 15                	je     0x100a9b9f
100a9b8a:	6a 00                	push   0x0
100a9b8c:	56                   	push   esi
100a9b8d:	e8 ee 8e 05 00       	call   0x10102a80
100a9b92:	8b ce                	mov    ecx,esi
100a9b94:	e8 c7 7d ff ff       	call   0x100a1960
100a9b99:	5f                   	pop    edi
100a9b9a:	5e                   	pop    esi
100a9b9b:	5d                   	pop    ebp
100a9b9c:	c2 10 00             	ret    0x10
100a9b9f:	6a 01                	push   0x1
100a9ba1:	56                   	push   esi
100a9ba2:	e8 d9 8e 05 00       	call   0x10102a80
100a9ba7:	8b ce                	mov    ecx,esi
100a9ba9:	e8 72 7f ff ff       	call   0x100a1b20
100a9bae:	5f                   	pop    edi
100a9baf:	5e                   	pop    esi
100a9bb0:	5d                   	pop    ebp
100a9bb1:	c2 10 00             	ret    0x10
