
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100a3b10 <.text+0xa2b10>:
100a3b10:	55                   	push   ebp
100a3b11:	8b ec                	mov    ebp,esp
100a3b13:	83 7d 08 00          	cmp    DWORD PTR [ebp+0x8],0x0
100a3b17:	56                   	push   esi
100a3b18:	8b f1                	mov    esi,ecx
100a3b1a:	74 6c                	je     0x100a3b88
100a3b1c:	57                   	push   edi
100a3b1d:	68 30 21 1a 10       	push   0x101a2130
100a3b22:	6a 00                	push   0x0
100a3b24:	e8 37 49 07 00       	call   0x10118460
100a3b29:	8b f8                	mov    edi,eax
100a3b2b:	83 c4 08             	add    esp,0x8
100a3b2e:	85 ff                	test   edi,edi
100a3b30:	74 55                	je     0x100a3b87
100a3b32:	ff 77 04             	push   DWORD PTR [edi+0x4]
100a3b35:	e8 a6 ea f6 ff       	call   0x100125e0
100a3b3a:	83 c4 04             	add    esp,0x4
100a3b3d:	8b 80 b0 05 00 00    	mov    eax,DWORD PTR [eax+0x5b0]
100a3b43:	83 f8 01             	cmp    eax,0x1
100a3b46:	75 0b                	jne    0x100a3b53
100a3b48:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a3b4b:	8b 88 cc 01 00 00    	mov    ecx,DWORD PTR [eax+0x1cc]
100a3b51:	eb 0e                	jmp    0x100a3b61
100a3b53:	83 f8 02             	cmp    eax,0x2
100a3b56:	75 2f                	jne    0x100a3b87
100a3b58:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a3b5b:	8b 88 d8 01 00 00    	mov    ecx,DWORD PTR [eax+0x1d8]
100a3b61:	85 c9                	test   ecx,ecx
100a3b63:	74 22                	je     0x100a3b87
100a3b65:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100a3b6a:	51                   	push   ecx
100a3b6b:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100a3b72:	6a 03                	push   0x3
100a3b74:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100a3b7a:	56                   	push   esi
100a3b7b:	03 c1                	add    eax,ecx
100a3b7d:	57                   	push   edi
100a3b7e:	50                   	push   eax
100a3b7f:	e8 6c e4 05 00       	call   0x10101ff0
100a3b84:	83 c4 14             	add    esp,0x14
100a3b87:	5f                   	pop    edi
100a3b88:	5e                   	pop    esi
100a3b89:	5d                   	pop    ebp
100a3b8a:	c2 10 00             	ret    0x10
