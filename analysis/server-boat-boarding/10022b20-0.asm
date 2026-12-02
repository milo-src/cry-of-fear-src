
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10022b20 <.text+0x21b20>:
10022b20:	55                   	push   ebp
10022b21:	8b ec                	mov    ebp,esp
10022b23:	83 ec 0c             	sub    esp,0xc
10022b26:	56                   	push   esi
10022b27:	8b f1                	mov    esi,ecx
10022b29:	83 be 18 01 00 00 00 	cmp    DWORD PTR [esi+0x118],0x0
10022b30:	0f 84 ea 00 00 00    	je     0x10022c20
10022b36:	83 be 10 01 00 00 00 	cmp    DWORD PTR [esi+0x110],0x0
10022b3d:	0f 85 dd 00 00 00    	jne    0x10022c20
10022b43:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10022b46:	57                   	push   edi
10022b47:	51                   	push   ecx
10022b48:	83 c0 08             	add    eax,0x8
10022b4b:	c7 04 24 00 00 96 43 	mov    DWORD PTR [esp],0x43960000
10022b52:	50                   	push   eax
10022b53:	6a 00                	push   0x0
10022b55:	e8 56 5b 0f 00       	call   0x101186b0
10022b5a:	8b f8                	mov    edi,eax
10022b5c:	83 c4 0c             	add    esp,0xc
10022b5f:	85 ff                	test   edi,edi
10022b61:	0f 84 b8 00 00 00    	je     0x10022c1f
10022b67:	66 0f 1f 84 00 00 00 	nop    WORD PTR [eax+eax*1+0x0]
10022b6e:	00 00 
10022b70:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10022b73:	ba 04 a6 1a 10       	mov    edx,0x101aa604
10022b78:	8b 08                	mov    ecx,DWORD PTR [eax]
10022b7a:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10022b7f:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
10022b85:	8a 01                	mov    al,BYTE PTR [ecx]
10022b87:	3a 02                	cmp    al,BYTE PTR [edx]
10022b89:	75 1a                	jne    0x10022ba5
10022b8b:	84 c0                	test   al,al
10022b8d:	74 12                	je     0x10022ba1
10022b8f:	8a 41 01             	mov    al,BYTE PTR [ecx+0x1]
10022b92:	3a 42 01             	cmp    al,BYTE PTR [edx+0x1]
10022b95:	75 0e                	jne    0x10022ba5
10022b97:	83 c1 02             	add    ecx,0x2
10022b9a:	83 c2 02             	add    edx,0x2
10022b9d:	84 c0                	test   al,al
10022b9f:	75 e4                	jne    0x10022b85
10022ba1:	33 c0                	xor    eax,eax
10022ba3:	eb 05                	jmp    0x10022baa
10022ba5:	1b c0                	sbb    eax,eax
10022ba7:	83 c8 01             	or     eax,0x1
10022baa:	85 c0                	test   eax,eax
10022bac:	75 4f                	jne    0x10022bfd
10022bae:	6a 05                	push   0x5
10022bb0:	68 ff 00 00 00       	push   0xff
10022bb5:	83 ec 08             	sub    esp,0x8
10022bb8:	89 45 f4             	mov    DWORD PTR [ebp-0xc],eax
10022bbb:	89 45 f8             	mov    DWORD PTR [ebp-0x8],eax
10022bbe:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
10022bc1:	8d 45 f4             	lea    eax,[ebp-0xc]
10022bc4:	89 be 10 01 00 00    	mov    DWORD PTR [esi+0x110],edi
10022bca:	c7 44 24 04 00 00 a0 	mov    DWORD PTR [esp+0x4],0x40a00000
10022bd1:	40 
10022bd2:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10022bd9:	50                   	push   eax
10022bda:	ff b6 18 01 00 00    	push   DWORD PTR [esi+0x118]
10022be0:	e8 1b 70 0f 00       	call   0x10119c00
10022be5:	8b 06                	mov    eax,DWORD PTR [esi]
10022be7:	83 c4 14             	add    esp,0x14
10022bea:	8b ce                	mov    ecx,esi
10022bec:	c7 46 78 50 27 02 10 	mov    DWORD PTR [esi+0x78],0x10022750
10022bf3:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10022bfa:	ff 50 08             	call   DWORD PTR [eax+0x8]
10022bfd:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10022c00:	51                   	push   ecx
10022c01:	83 c0 08             	add    eax,0x8
10022c04:	c7 04 24 00 00 96 43 	mov    DWORD PTR [esp],0x43960000
10022c0b:	50                   	push   eax
10022c0c:	57                   	push   edi
10022c0d:	e8 9e 5a 0f 00       	call   0x101186b0
10022c12:	8b f8                	mov    edi,eax
10022c14:	83 c4 0c             	add    esp,0xc
10022c17:	85 ff                	test   edi,edi
10022c19:	0f 85 51 ff ff ff    	jne    0x10022b70
10022c1f:	5f                   	pop    edi
10022c20:	5e                   	pop    esi
10022c21:	8b e5                	mov    esp,ebp
10022c23:	5d                   	pop    ebp
10022c24:	c3                   	ret
