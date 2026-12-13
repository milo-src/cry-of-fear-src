
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10108d80 <.text+0x107d80>:
10108d80:	55                   	push   ebp
10108d81:	8b ec                	mov    ebp,esp
10108d83:	53                   	push   ebx
10108d84:	57                   	push   edi
10108d85:	8b f9                	mov    edi,ecx
10108d87:	8d 8f e4 00 00 00    	lea    ecx,[edi+0xe4]
10108d8d:	e8 fe e9 f0 ff       	call   0x10017790
10108d92:	8b 5d 08             	mov    ebx,DWORD PTR [ebp+0x8]
10108d95:	3b c3                	cmp    eax,ebx
10108d97:	74 16                	je     0x10108daf
10108d99:	8b 8f e0 00 00 00    	mov    ecx,DWORD PTR [edi+0xe0]
10108d9f:	85 c9                	test   ecx,ecx
10108da1:	74 14                	je     0x10108db7
10108da3:	53                   	push   ebx
10108da4:	e8 d7 ff ff ff       	call   0x10108d80
10108da9:	89 87 e0 00 00 00    	mov    DWORD PTR [edi+0xe0],eax
10108daf:	8b c7                	mov    eax,edi
10108db1:	5f                   	pop    edi
10108db2:	5b                   	pop    ebx
10108db3:	5d                   	pop    ebp
10108db4:	c2 04 00             	ret    0x4
10108db7:	56                   	push   esi
10108db8:	6a 00                	push   0x0
10108dba:	e8 b1 ec ff ff       	call   0x10107a70
10108dbf:	83 c4 04             	add    esp,0x4
10108dc2:	8b f0                	mov    esi,eax
10108dc4:	53                   	push   ebx
10108dc5:	8d 8e e4 00 00 00    	lea    ecx,[esi+0xe4]
10108dcb:	e8 70 e9 f0 ff       	call   0x10017740
10108dd0:	89 be e0 00 00 00    	mov    DWORD PTR [esi+0xe0],edi
10108dd6:	8b 8f dc 00 00 00    	mov    ecx,DWORD PTR [edi+0xdc]
10108ddc:	89 8e dc 00 00 00    	mov    DWORD PTR [esi+0xdc],ecx
10108de2:	b9 54 22 1e 10       	mov    ecx,0x101e2254
10108de7:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10108dec:	53                   	push   ebx
10108ded:	2b 88 98 00 00 00    	sub    ecx,DWORD PTR [eax+0x98]
10108df3:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10108df6:	89 08                	mov    DWORD PTR [eax],ecx
10108df8:	8b 8f dc 00 00 00    	mov    ecx,DWORD PTR [edi+0xdc]
10108dfe:	e8 3d 20 00 00       	call   0x1010ae40
10108e03:	8b c6                	mov    eax,esi
10108e05:	5e                   	pop    esi
10108e06:	5f                   	pop    edi
10108e07:	5b                   	pop    ebx
10108e08:	5d                   	pop    ebp
10108e09:	c2 04 00             	ret    0x4
