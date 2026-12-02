
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10089d40 <.text+0x88d40>:
10089d40:	55                   	push   ebp
10089d41:	8b ec                	mov    ebp,esp
10089d43:	51                   	push   ecx
10089d44:	56                   	push   esi
10089d45:	57                   	push   edi
10089d46:	6a 64                	push   0x64
10089d48:	33 ff                	xor    edi,edi
10089d4a:	8b f1                	mov    esi,ecx
10089d4c:	57                   	push   edi
10089d4d:	83 ec 08             	sub    esp,0x8
10089d50:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10089d53:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10089d5a:	3f 
10089d5b:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10089d62:	68 dc 90 1a 10       	push   0x101a90dc
10089d67:	6a 01                	push   0x1
10089d69:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10089d6f:	e8 7c 2c 07 00       	call   0x100fc9f0
10089d74:	8b 06                	mov    eax,DWORD PTR [esi]
10089d76:	83 c4 1c             	add    esp,0x1c
10089d79:	8b ce                	mov    ecx,esi
10089d7b:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
10089d81:	85 c0                	test   eax,eax
10089d83:	74 6b                	je     0x10089df0
10089d85:	ff 76 04             	push   DWORD PTR [esi+0x4]
10089d88:	e8 53 88 f8 ff       	call   0x100125e0
10089d8d:	83 c4 04             	add    esp,0x4
10089d90:	85 c0                	test   eax,eax
10089d92:	74 0e                	je     0x10089da2
10089d94:	c6 80 29 1f 00 00 01 	mov    BYTE PTR [eax+0x1f29],0x1
10089d9b:	c6 80 01 05 00 00 01 	mov    BYTE PTR [eax+0x501],0x1
10089da2:	68 ac ec 1b 10       	push   0x101becac
10089da7:	ff 15 2c 30 22 10    	call   DWORD PTR ds:0x1022302c
10089dad:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
10089db0:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
10089db5:	83 c4 04             	add    esp,0x4
10089db8:	0f 2e 05 70 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1370
10089dbf:	9f                   	lahf
10089dc0:	f6 c4 44             	test   ah,0x44
10089dc3:	0f 8b 5a 01 00 00    	jnp    0x10089f23
10089dc9:	bf 01 00 00 00       	mov    edi,0x1
10089dce:	66 90                	xchg   ax,ax
10089dd0:	8d 47 ff             	lea    eax,[edi-0x1]
10089dd3:	50                   	push   eax
10089dd4:	68 f4 90 1a 10       	push   0x101a90f4
10089dd9:	ff 76 04             	push   DWORD PTR [esi+0x4]
10089ddc:	e8 9f 0f 00 00       	call   0x1008ad80
10089de1:	47                   	inc    edi
10089de2:	83 c4 0c             	add    esp,0xc
10089de5:	83 ff 07             	cmp    edi,0x7
10089de8:	7e e6                	jle    0x10089dd0
10089dea:	5f                   	pop    edi
10089deb:	5e                   	pop    esi
10089dec:	8b e5                	mov    esp,ebp
10089dee:	5d                   	pop    ebp
10089def:	c3                   	ret
10089df0:	8b 06                	mov    eax,DWORD PTR [esi]
10089df2:	8b ce                	mov    ecx,esi
10089df4:	53                   	push   ebx
10089df5:	ff 90 14 02 00 00    	call   DWORD PTR [eax+0x214]
10089dfb:	8b d8                	mov    ebx,eax
10089dfd:	85 db                	test   ebx,ebx
10089dff:	74 5e                	je     0x10089e5f
10089e01:	68 ac ec 1b 10       	push   0x101becac
10089e06:	ff 15 2c 30 22 10    	call   DWORD PTR ds:0x1022302c
10089e0c:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
10089e0f:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
10089e14:	83 c4 04             	add    esp,0x4
10089e17:	0f 57 c9             	xorps  xmm1,xmm1
10089e1a:	0f 2e c1             	ucomiss xmm0,xmm1
10089e1d:	9f                   	lahf
10089e1e:	f6 c4 44             	test   ah,0x44
10089e21:	0f 8b c0 00 00 00    	jnp    0x10089ee7
10089e27:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10089e2c:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10089e32:	03 c3                	add    eax,ebx
10089e34:	50                   	push   eax
10089e35:	ff 76 04             	push   DWORD PTR [esi+0x4]
10089e38:	e8 a3 12 00 00       	call   0x1008b0e0
10089e3d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10089e42:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10089e48:	03 c3                	add    eax,ebx
10089e4a:	50                   	push   eax
10089e4b:	6a 01                	push   0x1
10089e4d:	6a 04                	push   0x4
10089e4f:	ff 76 04             	push   DWORD PTR [esi+0x4]
10089e52:	e8 a9 15 00 00       	call   0x1008b400
10089e57:	83 c4 18             	add    esp,0x18
10089e5a:	e9 88 00 00 00       	jmp    0x10089ee7
10089e5f:	8b 06                	mov    eax,DWORD PTR [esi]
10089e61:	8b ce                	mov    ecx,esi
10089e63:	ff 90 18 02 00 00    	call   DWORD PTR [eax+0x218]
10089e69:	85 c0                	test   eax,eax
10089e6b:	74 3b                	je     0x10089ea8
10089e6d:	68 ac ec 1b 10       	push   0x101becac
10089e72:	ff 15 2c 30 22 10    	call   DWORD PTR ds:0x1022302c
10089e78:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
10089e7b:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
10089e80:	83 c4 04             	add    esp,0x4
10089e83:	0f 57 c9             	xorps  xmm1,xmm1
10089e86:	0f 2e c1             	ucomiss xmm0,xmm1
10089e89:	9f                   	lahf
10089e8a:	f6 c4 44             	test   ah,0x44
10089e8d:	7b 58                	jnp    0x10089ee7
10089e8f:	ff 76 04             	push   DWORD PTR [esi+0x4]
10089e92:	e8 19 12 00 00       	call   0x1008b0b0
10089e97:	6a 01                	push   0x1
10089e99:	6a 04                	push   0x4
10089e9b:	ff 76 04             	push   DWORD PTR [esi+0x4]
10089e9e:	e8 ed 14 00 00       	call   0x1008b390
10089ea3:	83 c4 10             	add    esp,0x10
10089ea6:	eb 3f                	jmp    0x10089ee7
10089ea8:	8b 06                	mov    eax,DWORD PTR [esi]
10089eaa:	8b ce                	mov    ecx,esi
10089eac:	ff 90 1c 02 00 00    	call   DWORD PTR [eax+0x21c]
10089eb2:	85 c0                	test   eax,eax
10089eb4:	74 36                	je     0x10089eec
10089eb6:	68 bc ec 1b 10       	push   0x101becbc
10089ebb:	ff 15 2c 30 22 10    	call   DWORD PTR ds:0x1022302c
10089ec1:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
10089ec4:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
10089ec9:	83 c4 04             	add    esp,0x4
10089ecc:	0f 57 c9             	xorps  xmm1,xmm1
10089ecf:	0f 2e c1             	ucomiss xmm0,xmm1
10089ed2:	9f                   	lahf
10089ed3:	f6 c4 44             	test   ah,0x44
10089ed6:	7b 0f                	jnp    0x10089ee7
10089ed8:	6a 00                	push   0x0
10089eda:	6a 04                	push   0x4
10089edc:	ff 76 04             	push   DWORD PTR [esi+0x4]
10089edf:	e8 ac 14 00 00       	call   0x1008b390
10089ee4:	83 c4 0c             	add    esp,0xc
10089ee7:	bf 01 00 00 00       	mov    edi,0x1
10089eec:	8b 06                	mov    eax,DWORD PTR [esi]
10089eee:	8b ce                	mov    ecx,esi
10089ef0:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
10089ef6:	5b                   	pop    ebx
10089ef7:	85 c0                	test   eax,eax
10089ef9:	75 28                	jne    0x10089f23
10089efb:	8b 06                	mov    eax,DWORD PTR [esi]
10089efd:	85 ff                	test   edi,edi
10089eff:	74 1a                	je     0x10089f1b
10089f01:	51                   	push   ecx
10089f02:	8b ce                	mov    ecx,esi
10089f04:	c7 46 78 e0 28 10 10 	mov    DWORD PTR [esi+0x78],0x101028e0
10089f0b:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
10089f12:	ff 50 08             	call   DWORD PTR [eax+0x8]
10089f15:	5f                   	pop    edi
10089f16:	5e                   	pop    esi
10089f17:	8b e5                	mov    esp,ebp
10089f19:	5d                   	pop    ebp
10089f1a:	c3                   	ret
10089f1b:	8b ce                	mov    ecx,esi
10089f1d:	ff 90 20 02 00 00    	call   DWORD PTR [eax+0x220]
10089f23:	5f                   	pop    edi
10089f24:	5e                   	pop    esi
10089f25:	8b e5                	mov    esp,ebp
10089f27:	5d                   	pop    ebp
10089f28:	c3                   	ret
