
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10115b30 <.text+0x114b30>:
10115b30:	53                   	push   ebx
10115b31:	56                   	push   esi
10115b32:	8b f1                	mov    esi,ecx
10115b34:	57                   	push   edi
10115b35:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10115b38:	8b 88 d4 01 00 00    	mov    ecx,DWORD PTR [eax+0x1d4]
10115b3e:	85 c9                	test   ecx,ecx
10115b40:	0f 84 b6 00 00 00    	je     0x10115bfc
10115b46:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10115b4b:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10115b51:	03 c1                	add    eax,ecx
10115b53:	50                   	push   eax
10115b54:	6a 00                	push   0x0
10115b56:	e8 35 2a 00 00       	call   0x10118590
10115b5b:	8b d8                	mov    ebx,eax
10115b5d:	83 c4 08             	add    esp,0x8
10115b60:	85 db                	test   ebx,ebx
10115b62:	0f 84 f9 00 00 00    	je     0x10115c61
10115b68:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10115b6b:	8b 88 d8 01 00 00    	mov    ecx,DWORD PTR [eax+0x1d8]
10115b71:	85 c9                	test   ecx,ecx
10115b73:	0f 84 f7 00 00 00    	je     0x10115c70
10115b79:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10115b7e:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10115b84:	03 c1                	add    eax,ecx
10115b86:	50                   	push   eax
10115b87:	6a 00                	push   0x0
10115b89:	e8 02 2a 00 00       	call   0x10118590
10115b8e:	8b f8                	mov    edi,eax
10115b90:	83 c4 08             	add    esp,0x8
10115b93:	85 ff                	test   edi,edi
10115b95:	0f 85 95 00 00 00    	jne    0x10115c30
10115b9b:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10115ba0:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10115ba3:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10115ba9:	03 81 d8 01 00 00    	add    eax,DWORD PTR [ecx+0x1d8]
10115baf:	50                   	push   eax
10115bb0:	57                   	push   edi
10115bb1:	e8 aa 28 00 00       	call   0x10118460
10115bb6:	8b f8                	mov    edi,eax
10115bb8:	83 c4 08             	add    esp,0x8
10115bbb:	85 ff                	test   edi,edi
10115bbd:	0f 84 9e 00 00 00    	je     0x10115c61
10115bc3:	57                   	push   edi
10115bc4:	53                   	push   ebx
10115bc5:	8b ce                	mov    ecx,esi
10115bc7:	e8 54 3e ff ff       	call   0x10109a20
10115bcc:	85 c0                	test   eax,eax
10115bce:	0f 85 93 00 00 00    	jne    0x10115c67
10115bd4:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10115bd9:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10115bdc:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10115be2:	03 81 d8 01 00 00    	add    eax,DWORD PTR [ecx+0x1d8]
10115be8:	50                   	push   eax
10115be9:	57                   	push   edi
10115bea:	e8 71 28 00 00       	call   0x10118460
10115bef:	8b f8                	mov    edi,eax
10115bf1:	83 c4 08             	add    esp,0x8
10115bf4:	85 ff                	test   edi,edi
10115bf6:	75 cb                	jne    0x10115bc3
10115bf8:	5f                   	pop    edi
10115bf9:	5e                   	pop    esi
10115bfa:	5b                   	pop    ebx
10115bfb:	c3                   	ret
10115bfc:	68 30 21 1a 10       	push   0x101a2130
10115c01:	6a 00                	push   0x0
10115c03:	e8 58 28 00 00       	call   0x10118460
10115c08:	8b d8                	mov    ebx,eax
10115c0a:	83 c4 08             	add    esp,0x8
10115c0d:	85 db                	test   ebx,ebx
10115c0f:	0f 85 53 ff ff ff    	jne    0x10115b68
10115c15:	68 74 30 1e 10       	push   0x101e3074
10115c1a:	6a 04                	push   0x4
10115c1c:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
10115c22:	83 c4 08             	add    esp,0x8
10115c25:	33 c0                	xor    eax,eax
10115c27:	5f                   	pop    edi
10115c28:	5e                   	pop    esi
10115c29:	5b                   	pop    ebx
10115c2a:	c3                   	ret
