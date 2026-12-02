
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10027b60 <.text+0x26b60>:
10027b60:	55                   	push   ebp
10027b61:	8b ec                	mov    ebp,esp
10027b63:	53                   	push   ebx
10027b64:	56                   	push   esi
10027b65:	8b f1                	mov    esi,ecx
10027b67:	8b 4d 08             	mov    ecx,DWORD PTR [ebp+0x8]
10027b6a:	57                   	push   edi
10027b6b:	8b 01                	mov    eax,DWORD PTR [ecx]
10027b6d:	83 e8 01             	sub    eax,0x1
10027b70:	74 19                	je     0x10027b8b
10027b72:	83 e8 01             	sub    eax,0x1
10027b75:	74 14                	je     0x10027b8b
10027b77:	83 e8 01             	sub    eax,0x1
10027b7a:	74 0f                	je     0x10027b8b
10027b7c:	51                   	push   ecx
10027b7d:	8b ce                	mov    ecx,esi
10027b7f:	e8 8c 77 09 00       	call   0x100bf310
10027b84:	5f                   	pop    edi
10027b85:	5e                   	pop    esi
10027b86:	5b                   	pop    ebx
10027b87:	5d                   	pop    ebp
10027b88:	c2 04 00             	ret    0x4
10027b8b:	6a 00                	push   0x0
10027b8d:	6a 00                	push   0x0
10027b8f:	6a 04                	push   0x4
10027b91:	6a 00                	push   0x0
10027b93:	51                   	push   ecx
10027b94:	8b ce                	mov    ecx,esi
10027b96:	c7 04 24 00 00 8c 42 	mov    DWORD PTR [esp],0x428c0000
10027b9d:	e8 ae fd 05 00       	call   0x10087950
10027ba2:	8b d8                	mov    ebx,eax
10027ba4:	85 db                	test   ebx,ebx
10027ba6:	0f 84 9c 00 00 00    	je     0x10027c48
10027bac:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10027baf:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
10027bb5:	83 c1 08             	add    ecx,0x8
10027bb8:	68 34 2f 22 10       	push   0x10222f34
10027bbd:	51                   	push   ecx
10027bbe:	68 20 bf 1a 10       	push   0x101abf20
10027bc3:	e8 88 fd fe ff       	call   0x10017950
10027bc8:	8b f8                	mov    edi,eax
10027bca:	83 c4 10             	add    esp,0x10
10027bcd:	85 ff                	test   edi,edi
10027bcf:	0f 84 c0 00 00 00    	je     0x10027c95
10027bd5:	8b 0d 88 31 22 10    	mov    ecx,DWORD PTR ds:0x10223188
10027bdb:	ba 3c bf 1a 10       	mov    edx,0x101abf3c
10027be0:	53                   	push   ebx
10027be1:	2b 91 98 00 00 00    	sub    edx,DWORD PTR [ecx+0x98]
10027be7:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
10027bea:	89 91 b8 00 00 00    	mov    DWORD PTR [ecx+0xb8],edx
10027bf0:	b9 54 bf 1a 10       	mov    ecx,0x101abf54
10027bf5:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10027bfa:	2b 88 98 00 00 00    	sub    ecx,DWORD PTR [eax+0x98]
10027c00:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10027c03:	89 88 d8 01 00 00    	mov    DWORD PTR [eax+0x1d8],ecx
10027c09:	ff 77 04             	push   DWORD PTR [edi+0x4]
10027c0c:	e8 0f fe ff ff       	call   0x10027a20
10027c11:	83 c4 04             	add    esp,0x4
10027c14:	8d 88 6c 03 00 00    	lea    ecx,[eax+0x36c]
10027c1a:	e8 21 fb fe ff       	call   0x10017740
10027c1f:	56                   	push   esi
10027c20:	ff 77 04             	push   DWORD PTR [edi+0x4]
10027c23:	e8 f8 fd ff ff       	call   0x10027a20
10027c28:	83 c4 04             	add    esp,0x4
10027c2b:	8d 88 74 03 00 00    	lea    ecx,[eax+0x374]
10027c31:	e8 0a fb fe ff       	call   0x10017740
10027c36:	8b 07                	mov    eax,DWORD PTR [edi]
10027c38:	8b cf                	mov    ecx,edi
10027c3a:	ff 50 2c             	call   DWORD PTR [eax+0x2c]
10027c3d:	56                   	push   esi
10027c3e:	e8 bd 1c 0f 00       	call   0x10119900
10027c43:	83 c4 04             	add    esp,0x4
10027c46:	eb 4d                	jmp    0x10027c95
10027c48:	6a 05                	push   0x5
10027c4a:	6a fb                	push   0xfffffffb
10027c4c:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
10027c52:	83 c4 08             	add    esp,0x8
10027c55:	83 c0 64             	add    eax,0x64
10027c58:	50                   	push   eax
10027c59:	6a 00                	push   0x0
10027c5b:	83 ec 08             	sub    esp,0x8
10027c5e:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10027c65:	3f 
10027c66:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10027c6d:	6a 00                	push   0x0
10027c6f:	6a 00                	push   0x0
10027c71:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
10027c77:	83 c4 08             	add    esp,0x8
10027c7a:	8b 04 85 38 20 21 10 	mov    eax,DWORD PTR [eax*4+0x10212038]
10027c81:	50                   	push   eax
10027c82:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10027c85:	6a 01                	push   0x1
10027c87:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10027c8d:	e8 5e 4d 0d 00       	call   0x100fc9f0
10027c92:	83 c4 1c             	add    esp,0x1c
10027c95:	6a 01                	push   0x1
10027c97:	6a 00                	push   0x0
10027c99:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
10027c9f:	83 c4 08             	add    esp,0x8
10027ca2:	85 c0                	test   eax,eax
10027ca4:	74 07                	je     0x10027cad
10027ca6:	8b ce                	mov    ecx,esi
10027ca8:	e8 13 fe ff ff       	call   0x10027ac0
10027cad:	5f                   	pop    edi
10027cae:	5e                   	pop    esi
10027caf:	5b                   	pop    ebx
10027cb0:	5d                   	pop    ebp
10027cb1:	c2 04 00             	ret    0x4
