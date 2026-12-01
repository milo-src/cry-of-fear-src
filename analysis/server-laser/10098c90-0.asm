
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10098c90 <.text+0x97c90>:
10098c90:	53                   	push   ebx
10098c91:	56                   	push   esi
10098c92:	8b f1                	mov    esi,ecx
10098c94:	57                   	push   edi
10098c95:	8b 8e e4 00 00 00    	mov    ecx,DWORD PTR [esi+0xe4]
10098c9b:	85 c9                	test   ecx,ecx
10098c9d:	0f 84 b7 01 00 00    	je     0x10098e5a
10098ca3:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10098ca8:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10098cae:	03 c1                	add    eax,ecx
10098cb0:	50                   	push   eax
10098cb1:	6a 00                	push   0x0
10098cb3:	e8 d8 f8 07 00       	call   0x10118590
10098cb8:	8b f8                	mov    edi,eax
10098cba:	83 c4 08             	add    esp,0x8
10098cbd:	85 ff                	test   edi,edi
10098cbf:	75 6b                	jne    0x10098d2c
10098cc1:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10098cc4:	83 c0 08             	add    eax,0x8
10098cc7:	6a 01                	push   0x1
10098cc9:	50                   	push   eax
10098cca:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10098ccf:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10098cd5:	03 86 e4 00 00 00    	add    eax,DWORD PTR [esi+0xe4]
10098cdb:	50                   	push   eax
10098cdc:	e8 1f 67 00 00       	call   0x1009f400
10098ce1:	8b f8                	mov    edi,eax
10098ce3:	83 c4 0c             	add    esp,0xc
10098ce6:	89 be dc 00 00 00    	mov    DWORD PTR [esi+0xdc],edi
10098cec:	85 ff                	test   edi,edi
10098cee:	0f 84 ab 00 00 00    	je     0x10098d9f
10098cf4:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
10098cf7:	f3 0f 2c 8a 50 01 00 	cvttss2si ecx,DWORD PTR [edx+0x150]
10098cfe:	00 
10098cff:	f3 0f 2c 82 5c 01 00 	cvttss2si eax,DWORD PTR [edx+0x15c]
10098d06:	00 
10098d07:	ff b2 60 01 00 00    	push   DWORD PTR [edx+0x160]
10098d0d:	51                   	push   ecx
10098d0e:	50                   	push   eax
10098d0f:	f3 0f 2c 82 58 01 00 	cvttss2si eax,DWORD PTR [edx+0x158]
10098d16:	00 
10098d17:	8b cf                	mov    ecx,edi
10098d19:	50                   	push   eax
10098d1a:	f3 0f 2c 82 54 01 00 	cvttss2si eax,DWORD PTR [edx+0x154]
10098d21:	00 
10098d22:	50                   	push   eax
10098d23:	6a 03                	push   0x3
10098d25:	e8 56 78 fd ff       	call   0x10070580
10098d2a:	eb 73                	jmp    0x10098d9f
10098d2c:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10098d31:	b9 30 0f 1c 10       	mov    ecx,0x101c0f30
10098d36:	8b 98 98 00 00 00    	mov    ebx,DWORD PTR [eax+0x98]
10098d3c:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10098d3f:	8b 00                	mov    eax,DWORD PTR [eax]
10098d41:	03 c3                	add    eax,ebx
10098d43:	8a 10                	mov    dl,BYTE PTR [eax]
10098d45:	3a 11                	cmp    dl,BYTE PTR [ecx]
10098d47:	75 1a                	jne    0x10098d63
10098d49:	84 d2                	test   dl,dl
10098d4b:	74 12                	je     0x10098d5f
10098d4d:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
10098d50:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
10098d53:	75 0e                	jne    0x10098d63
10098d55:	83 c0 02             	add    eax,0x2
10098d58:	83 c1 02             	add    ecx,0x2
10098d5b:	84 d2                	test   dl,dl
10098d5d:	75 e4                	jne    0x10098d43
10098d5f:	33 c0                	xor    eax,eax
10098d61:	eb 05                	jmp    0x10098d68
10098d63:	1b c0                	sbb    eax,eax
10098d65:	83 c8 01             	or     eax,0x1
10098d68:	85 c0                	test   eax,eax
10098d6a:	0f 84 d2 00 00 00    	je     0x10098e42
10098d70:	8b 86 e4 00 00 00    	mov    eax,DWORD PTR [esi+0xe4]
10098d76:	03 c3                	add    eax,ebx
10098d78:	50                   	push   eax
10098d79:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10098d7c:	8b 80 d0 01 00 00    	mov    eax,DWORD PTR [eax+0x1d0]
10098d82:	03 c3                	add    eax,ebx
10098d84:	50                   	push   eax
10098d85:	68 40 0f 1c 10       	push   0x101c0f40
10098d8a:	6a 04                	push   0x4
10098d8c:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
10098d92:	83 c4 10             	add    esp,0x10
10098d95:	c7 86 dc 00 00 00 00 	mov    DWORD PTR [esi+0xdc],0x0
10098d9c:	00 00 00 
10098d9f:	8b 8e e8 00 00 00    	mov    ecx,DWORD PTR [esi+0xe8]
10098da5:	85 c9                	test   ecx,ecx
10098da7:	0f 84 d3 01 00 00    	je     0x10098f80
10098dad:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10098db2:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10098db8:	03 c1                	add    eax,ecx
10098dba:	50                   	push   eax
10098dbb:	6a 00                	push   0x0
10098dbd:	e8 ce f7 07 00       	call   0x10118590
10098dc2:	8b f8                	mov    edi,eax
10098dc4:	83 c4 08             	add    esp,0x8
10098dc7:	85 ff                	test   edi,edi
10098dc9:	0f 85 bc 00 00 00    	jne    0x10098e8b
10098dcf:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10098dd2:	8d 7e 04             	lea    edi,[esi+0x4]
10098dd5:	83 c0 08             	add    eax,0x8
10098dd8:	6a 01                	push   0x1
10098dda:	50                   	push   eax
10098ddb:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10098de0:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10098de6:	03 86 e8 00 00 00    	add    eax,DWORD PTR [esi+0xe8]
10098dec:	50                   	push   eax
10098ded:	e8 0e 66 00 00       	call   0x1009f400
10098df2:	8b d8                	mov    ebx,eax
10098df4:	83 c4 0c             	add    esp,0xc
10098df7:	89 9e e0 00 00 00    	mov    DWORD PTR [esi+0xe0],ebx
10098dfd:	85 db                	test   ebx,ebx
10098dff:	0f 84 fb 00 00 00    	je     0x10098f00
10098e05:	8b 17                	mov    edx,DWORD PTR [edi]
10098e07:	f3 0f 2c 8a 50 01 00 	cvttss2si ecx,DWORD PTR [edx+0x150]
10098e0e:	00 
10098e0f:	f3 0f 2c 82 5c 01 00 	cvttss2si eax,DWORD PTR [edx+0x15c]
10098e16:	00 
10098e17:	ff b2 60 01 00 00    	push   DWORD PTR [edx+0x160]
10098e1d:	51                   	push   ecx
10098e1e:	50                   	push   eax
10098e1f:	f3 0f 2c 82 58 01 00 	cvttss2si eax,DWORD PTR [edx+0x158]
10098e26:	00 
10098e27:	8b cb                	mov    ecx,ebx
10098e29:	50                   	push   eax
10098e2a:	f3 0f 2c 82 54 01 00 	cvttss2si eax,DWORD PTR [edx+0x154]
10098e31:	00 
10098e32:	50                   	push   eax
10098e33:	6a 03                	push   0x3
10098e35:	e8 46 77 fd ff       	call   0x10070580
10098e3a:	8d 7e 04             	lea    edi,[esi+0x4]
10098e3d:	e9 be 00 00 00       	jmp    0x10098f00
10098e42:	89 be dc 00 00 00    	mov    DWORD PTR [esi+0xdc],edi
10098e48:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10098e4b:	c7 80 08 01 00 00 08 	mov    DWORD PTR [eax+0x108],0x8
10098e52:	00 00 00 
10098e55:	e9 45 ff ff ff       	jmp    0x10098d9f
10098e5a:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10098e5d:	f7 80 a4 01 00 00 00 	test   DWORD PTR [eax+0x1a4],0x400
10098e64:	04 00 00 
10098e67:	0f 84 28 ff ff ff    	je     0x10098d95
10098e6d:	6a 01                	push   0x1
10098e6f:	83 c0 08             	add    eax,0x8
10098e72:	50                   	push   eax
10098e73:	68 a0 82 1b 10       	push   0x101b82a0
10098e78:	e8 83 65 00 00       	call   0x1009f400
10098e7d:	83 c4 0c             	add    esp,0xc
10098e80:	89 86 dc 00 00 00    	mov    DWORD PTR [esi+0xdc],eax
10098e86:	e9 14 ff ff ff       	jmp    0x10098d9f
10098e8b:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10098e90:	b9 30 0f 1c 10       	mov    ecx,0x101c0f30
10098e95:	8b 98 98 00 00 00    	mov    ebx,DWORD PTR [eax+0x98]
10098e9b:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10098e9e:	8b 00                	mov    eax,DWORD PTR [eax]
10098ea0:	03 c3                	add    eax,ebx
10098ea2:	8a 10                	mov    dl,BYTE PTR [eax]
10098ea4:	3a 11                	cmp    dl,BYTE PTR [ecx]
10098ea6:	75 1a                	jne    0x10098ec2
10098ea8:	84 d2                	test   dl,dl
10098eaa:	74 12                	je     0x10098ebe
10098eac:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
10098eaf:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
10098eb2:	75 0e                	jne    0x10098ec2
10098eb4:	83 c0 02             	add    eax,0x2
10098eb7:	83 c1 02             	add    ecx,0x2
10098eba:	84 d2                	test   dl,dl
10098ebc:	75 e4                	jne    0x10098ea2
10098ebe:	33 c0                	xor    eax,eax
10098ec0:	eb 05                	jmp    0x10098ec7
10098ec2:	1b c0                	sbb    eax,eax
10098ec4:	83 c8 01             	or     eax,0x1
10098ec7:	85 c0                	test   eax,eax
10098ec9:	0f 84 99 00 00 00    	je     0x10098f68
10098ecf:	8b 86 e8 00 00 00    	mov    eax,DWORD PTR [esi+0xe8]
10098ed5:	8d 7e 04             	lea    edi,[esi+0x4]
10098ed8:	03 c3                	add    eax,ebx
10098eda:	50                   	push   eax
10098edb:	8b 07                	mov    eax,DWORD PTR [edi]
10098edd:	8b 80 d0 01 00 00    	mov    eax,DWORD PTR [eax+0x1d0]
10098ee3:	03 c3                	add    eax,ebx
10098ee5:	50                   	push   eax
10098ee6:	68 88 0f 1c 10       	push   0x101c0f88
10098eeb:	6a 04                	push   0x4
10098eed:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
10098ef3:	83 c4 10             	add    esp,0x10
10098ef6:	c7 86 e0 00 00 00 00 	mov    DWORD PTR [esi+0xe0],0x0
10098efd:	00 00 00 
10098f00:	83 be dc 00 00 00 00 	cmp    DWORD PTR [esi+0xdc],0x0
10098f07:	8b cf                	mov    ecx,edi
10098f09:	0f 84 a5 00 00 00    	je     0x10098fb4
10098f0f:	8b 96 e0 00 00 00    	mov    edx,DWORD PTR [esi+0xe0]
10098f15:	85 d2                	test   edx,edx
10098f17:	0f 84 97 00 00 00    	je     0x10098fb4
10098f1d:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10098f20:	8d 4e 04             	lea    ecx,[esi+0x4]
10098f23:	f7 80 a4 01 00 00 00 	test   DWORD PTR [eax+0x1a4],0x400
10098f2a:	04 00 00 
10098f2d:	0f 84 81 00 00 00    	je     0x10098fb4
10098f33:	8b 42 04             	mov    eax,DWORD PTR [edx+0x4]
10098f36:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10098f3c:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
10098f42:	8b 8e dc 00 00 00    	mov    ecx,DWORD PTR [esi+0xdc]
10098f48:	83 c4 04             	add    esp,0x4
10098f4b:	8b 49 04             	mov    ecx,DWORD PTR [ecx+0x4]
10098f4e:	50                   	push   eax
10098f4f:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
10098f55:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
10098f5b:	83 c4 04             	add    esp,0x4
10098f5e:	8b ce                	mov    ecx,esi
10098f60:	50                   	push   eax
10098f61:	e8 da b6 ff ff       	call   0x10094640
10098f66:	eb 5a                	jmp    0x10098fc2
10098f68:	89 be e0 00 00 00    	mov    DWORD PTR [esi+0xe0],edi
10098f6e:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10098f71:	8d 7e 04             	lea    edi,[esi+0x4]
10098f74:	c7 80 08 01 00 00 08 	mov    DWORD PTR [eax+0x108],0x8
10098f7b:	00 00 00 
10098f7e:	eb 80                	jmp    0x10098f00
10098f80:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10098f83:	8d 7e 04             	lea    edi,[esi+0x4]
10098f86:	f7 80 a4 01 00 00 00 	test   DWORD PTR [eax+0x1a4],0x400
10098f8d:	04 00 00 
10098f90:	0f 84 60 ff ff ff    	je     0x10098ef6
10098f96:	6a 01                	push   0x1
10098f98:	83 c0 08             	add    eax,0x8
10098f9b:	50                   	push   eax
10098f9c:	68 a0 82 1b 10       	push   0x101b82a0
10098fa1:	e8 5a 64 00 00       	call   0x1009f400
10098fa6:	83 c4 0c             	add    esp,0xc
10098fa9:	89 86 e0 00 00 00    	mov    DWORD PTR [esi+0xe0],eax
10098faf:	e9 4c ff ff ff       	jmp    0x10098f00
10098fb4:	8b 01                	mov    eax,DWORD PTR [ecx]
10098fb6:	8b ce                	mov    ecx,esi
10098fb8:	83 c0 08             	add    eax,0x8
10098fbb:	50                   	push   eax
10098fbc:	50                   	push   eax
10098fbd:	e8 2e fc ff ff       	call   0x10098bf0
10098fc2:	8b 07                	mov    eax,DWORD PTR [edi]
10098fc4:	83 b8 d0 01 00 00 00 	cmp    DWORD PTR [eax+0x1d0],0x0
10098fcb:	74 13                	je     0x10098fe0
10098fcd:	f6 80 a4 01 00 00 01 	test   BYTE PTR [eax+0x1a4],0x1
10098fd4:	75 0a                	jne    0x10098fe0
10098fd6:	5f                   	pop    edi
10098fd7:	8b ce                	mov    ecx,esi
10098fd9:	5e                   	pop    esi
10098fda:	5b                   	pop    ebx
10098fdb:	e9 d0 88 00 00       	jmp    0x100a18b0
10098fe0:	5f                   	pop    edi
10098fe1:	8b ce                	mov    ecx,esi
10098fe3:	5e                   	pop    esi
10098fe4:	5b                   	pop    ebx
10098fe5:	e9 96 8a 00 00       	jmp    0x100a1a80
