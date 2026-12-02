
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1010da80 <.text+0x10ca80>:
1010da80:	55                   	push   ebp
1010da81:	8b ec                	mov    ebp,esp
1010da83:	83 ec 08             	sub    esp,0x8
1010da86:	53                   	push   ebx
1010da87:	56                   	push   esi
1010da88:	8b f1                	mov    esi,ecx
1010da8a:	57                   	push   edi
1010da8b:	83 be 78 01 00 00 00 	cmp    DWORD PTR [esi+0x178],0x0
1010da92:	0f 84 49 04 00 00    	je     0x1010dee1
1010da98:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1010da9b:	0f 57 c0             	xorps  xmm0,xmm0
1010da9e:	f3 0f 11 45 fc       	movss  DWORD PTR [ebp-0x4],xmm0
1010daa3:	8b 81 a4 01 00 00    	mov    eax,DWORD PTR [ecx+0x1a4]
1010daa9:	a8 04                	test   al,0x4
1010daab:	0f 84 a9 00 00 00    	je     0x1010db5a
1010dab1:	f3 0f 10 96 70 01 00 	movss  xmm2,DWORD PTR [esi+0x170]
1010dab8:	00 
1010dab9:	f3 0f 10 8e 6c 01 00 	movss  xmm1,DWORD PTR [esi+0x16c]
1010dac0:	00 
1010dac1:	0f 2e d0             	ucomiss xmm2,xmm0
1010dac4:	9f                   	lahf
1010dac5:	f6 c4 44             	test   ah,0x44
1010dac8:	7b 24                	jnp    0x1010daee
1010daca:	83 ec 08             	sub    esp,0x8
1010dacd:	f3 0f 11 54 24 04    	movss  DWORD PTR [esp+0x4],xmm2
1010dad3:	f3 0f 11 0c 24       	movss  DWORD PTR [esp],xmm1
1010dad8:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
1010dade:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1010dae1:	83 c4 08             	add    esp,0x8
1010dae4:	d9 5d f8             	fstp   DWORD PTR [ebp-0x8]
1010dae7:	f3 0f 10 4d f8       	movss  xmm1,DWORD PTR [ebp-0x8]
1010daec:	eb 0c                	jmp    0x1010dafa
1010daee:	0f 2e c8             	ucomiss xmm1,xmm0
1010daf1:	9f                   	lahf
1010daf2:	f6 c4 44             	test   ah,0x44
1010daf5:	7a 03                	jp     0x1010dafa
1010daf7:	0f 57 c9             	xorps  xmm1,xmm1
1010dafa:	f3 0f 11 8e e8 00 00 	movss  DWORD PTR [esi+0xe8],xmm1
1010db01:	00 
1010db02:	f6 81 a4 01 00 00 20 	test   BYTE PTR [ecx+0x1a4],0x20
1010db09:	74 22                	je     0x1010db2d
1010db0b:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010db10:	8b 89 d0 01 00 00    	mov    ecx,DWORD PTR [ecx+0x1d0]
1010db16:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
1010db1c:	51                   	push   ecx
1010db1d:	68 6c 0a 1e 10       	push   0x101e0a6c
1010db22:	6a 01                	push   0x1
1010db24:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
1010db2a:	83 c4 0c             	add    esp,0xc
1010db2d:	8b 06                	mov    eax,DWORD PTR [esi]
1010db2f:	f3 0f 10 86 e8 00 00 	movss  xmm0,DWORD PTR [esi+0xe8]
1010db36:	00 
1010db37:	51                   	push   ecx
1010db38:	8b ce                	mov    ecx,esi
1010db3a:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1010db3f:	ff 50 08             	call   DWORD PTR [eax+0x8]
1010db42:	8b 46 58             	mov    eax,DWORD PTR [esi+0x58]
1010db45:	89 86 e8 00 00 00    	mov    DWORD PTR [esi+0xe8],eax
1010db4b:	c7 86 dc 00 00 00 01 	mov    DWORD PTR [esi+0xdc],0x1
1010db52:	00 00 00 
1010db55:	e9 91 00 00 00       	jmp    0x1010dbeb
1010db5a:	85 c0                	test   eax,eax
1010db5c:	78 47                	js     0x1010dba5
1010db5e:	a8 08                	test   al,0x8
1010db60:	75 43                	jne    0x1010dba5
1010db62:	a8 20                	test   al,0x20
1010db64:	74 22                	je     0x1010db88
1010db66:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010db6b:	8b 89 d0 01 00 00    	mov    ecx,DWORD PTR [ecx+0x1d0]
1010db71:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
1010db77:	51                   	push   ecx
1010db78:	68 c0 0a 1e 10       	push   0x101e0ac0
1010db7d:	6a 01                	push   0x1
1010db7f:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
1010db85:	83 c4 0c             	add    esp,0xc
1010db88:	c7 86 dc 00 00 00 00 	mov    DWORD PTR [esi+0xdc],0x0
1010db8f:	00 00 00 
1010db92:	c7 46 78 00 00 00 00 	mov    DWORD PTR [esi+0x78],0x0
1010db99:	c7 86 80 00 00 00 90 	mov    DWORD PTR [esi+0x80],0x1010e190
1010dba0:	e1 10 10 
1010dba3:	eb 46                	jmp    0x1010dbeb
1010dba5:	a8 20                	test   al,0x20
1010dba7:	74 22                	je     0x1010dbcb
1010dba9:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010dbae:	8b 89 d0 01 00 00    	mov    ecx,DWORD PTR [ecx+0x1d0]
1010dbb4:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
1010dbba:	51                   	push   ecx
1010dbbb:	68 9c 0a 1e 10       	push   0x101e0a9c
1010dbc0:	6a 01                	push   0x1
1010dbc2:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
1010dbc8:	83 c4 0c             	add    esp,0xc
1010dbcb:	8b 06                	mov    eax,DWORD PTR [esi]
1010dbcd:	51                   	push   ecx
1010dbce:	8b ce                	mov    ecx,esi
1010dbd0:	c7 46 78 e0 28 10 10 	mov    DWORD PTR [esi+0x78],0x101028e0
1010dbd7:	c7 04 24 cd cc cc 3d 	mov    DWORD PTR [esp],0x3dcccccd
1010dbde:	ff 50 08             	call   DWORD PTR [eax+0x8]
1010dbe1:	c7 86 80 00 00 00 00 	mov    DWORD PTR [esi+0x80],0x0
1010dbe8:	00 00 00 
1010dbeb:	8b 86 78 01 00 00    	mov    eax,DWORD PTR [esi+0x178]
1010dbf1:	83 f8 01             	cmp    eax,0x1
1010dbf4:	0f 85 7f 01 00 00    	jne    0x1010dd79
1010dbfa:	f3 0f 10 4d fc       	movss  xmm1,DWORD PTR [ebp-0x4]
1010dbff:	8b 96 e0 00 00 00    	mov    edx,DWORD PTR [esi+0xe0]
1010dc05:	0f 28 d1             	movaps xmm2,xmm1
1010dc08:	85 d2                	test   edx,edx
1010dc0a:	7e 14                	jle    0x1010dc20
1010dc0c:	8d 86 2c 01 00 00    	lea    eax,[esi+0x12c]
1010dc12:	8b ca                	mov    ecx,edx
1010dc14:	f3 0f 58 10          	addss  xmm2,DWORD PTR [eax]
1010dc18:	83 c0 04             	add    eax,0x4
1010dc1b:	83 e9 01             	sub    ecx,0x1
1010dc1e:	75 f4                	jne    0x1010dc14
1010dc20:	0f 2e d1             	ucomiss xmm2,xmm1
1010dc23:	9f                   	lahf
1010dc24:	f6 c4 44             	test   ah,0x44
1010dc27:	7a 76                	jp     0x1010dc9f
1010dc29:	8d 42 ff             	lea    eax,[edx-0x1]
1010dc2c:	50                   	push   eax
1010dc2d:	6a 00                	push   0x0
1010dc2f:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1010dc35:	83 c0 3b             	add    eax,0x3b
1010dc38:	83 c4 08             	add    esp,0x8
1010dc3b:	8b 3c 86             	mov    edi,DWORD PTR [esi+eax*4]
1010dc3e:	8d 0c 86             	lea    ecx,[esi+eax*4]
1010dc41:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010dc46:	8b 90 98 00 00 00    	mov    edx,DWORD PTR [eax+0x98]
1010dc4c:	03 fa                	add    edi,edx
1010dc4e:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1010dc51:	f6 80 a4 01 00 00 20 	test   BYTE PTR [eax+0x1a4],0x20
1010dc58:	74 1a                	je     0x1010dc74
1010dc5a:	8b 80 d0 01 00 00    	mov    eax,DWORD PTR [eax+0x1d0]
1010dc60:	57                   	push   edi
1010dc61:	03 c2                	add    eax,edx
1010dc63:	50                   	push   eax
1010dc64:	68 e8 0a 1e 10       	push   0x101e0ae8
1010dc69:	6a 01                	push   0x1
1010dc6b:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
1010dc71:	83 c4 10             	add    esp,0x10
1010dc74:	51                   	push   ecx
1010dc75:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
1010dc7c:	8d 8e 84 01 00 00    	lea    ecx,[esi+0x184]
1010dc82:	ff b6 8c 01 00 00    	push   DWORD PTR [esi+0x18c]
1010dc88:	56                   	push   esi
1010dc89:	e8 02 9b f0 ff       	call   0x10017790
1010dc8e:	50                   	push   eax
1010dc8f:	57                   	push   edi
1010dc90:	e8 5b 43 ff ff       	call   0x10101ff0
1010dc95:	83 c4 14             	add    esp,0x14
1010dc98:	5f                   	pop    edi
1010dc99:	5e                   	pop    esi
1010dc9a:	5b                   	pop    ebx
1010dc9b:	8b e5                	mov    esp,ebp
1010dc9d:	5d                   	pop    ebp
1010dc9e:	c3                   	ret
1010dc9f:	83 ec 08             	sub    esp,0x8
1010dca2:	f3 0f 11 54 24 04    	movss  DWORD PTR [esp+0x4],xmm2
1010dca8:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
1010dcaf:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
1010dcb5:	8b 8e e0 00 00 00    	mov    ecx,DWORD PTR [esi+0xe0]
1010dcbb:	83 c4 08             	add    esp,0x8
1010dcbe:	33 ff                	xor    edi,edi
1010dcc0:	d9 5d f8             	fstp   DWORD PTR [ebp-0x8]
1010dcc3:	85 c9                	test   ecx,ecx
1010dcc5:	0f 8e b7 04 00 00    	jle    0x1010e182
1010dccb:	f3 0f 10 4d f8       	movss  xmm1,DWORD PTR [ebp-0x8]
1010dcd0:	8d 86 2c 01 00 00    	lea    eax,[esi+0x12c]
1010dcd6:	66 66 0f 1f 84 00 00 	data16 nop WORD PTR [eax+eax*1+0x0]
1010dcdd:	00 00 00 
1010dce0:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1010dce4:	f3 0f 58 45 fc       	addss  xmm0,DWORD PTR [ebp-0x4]
1010dce9:	0f 2f c1             	comiss xmm0,xmm1
1010dcec:	f3 0f 11 45 fc       	movss  DWORD PTR [ebp-0x4],xmm0
1010dcf1:	73 0f                	jae    0x1010dd02
1010dcf3:	47                   	inc    edi
1010dcf4:	83 c0 04             	add    eax,0x4
1010dcf7:	3b f9                	cmp    edi,ecx
1010dcf9:	7c e5                	jl     0x1010dce0
1010dcfb:	5f                   	pop    edi
1010dcfc:	5e                   	pop    esi
1010dcfd:	5b                   	pop    ebx
1010dcfe:	8b e5                	mov    esp,ebp
1010dd00:	5d                   	pop    ebp
1010dd01:	c3                   	ret
1010dd02:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
1010dd05:	f6 82 a4 01 00 00 20 	test   BYTE PTR [edx+0x1a4],0x20
1010dd0c:	74 2e                	je     0x1010dd3c
1010dd0e:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010dd13:	8b 88 98 00 00 00    	mov    ecx,DWORD PTR [eax+0x98]
1010dd19:	8b 84 be ec 00 00 00 	mov    eax,DWORD PTR [esi+edi*4+0xec]
1010dd20:	03 c1                	add    eax,ecx
1010dd22:	50                   	push   eax
1010dd23:	8b 82 d0 01 00 00    	mov    eax,DWORD PTR [edx+0x1d0]
1010dd29:	03 c1                	add    eax,ecx
1010dd2b:	50                   	push   eax
1010dd2c:	68 28 0b 1e 10       	push   0x101e0b28
1010dd31:	6a 01                	push   0x1
1010dd33:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
1010dd39:	83 c4 10             	add    esp,0x10
1010dd3c:	51                   	push   ecx
1010dd3d:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
1010dd44:	8d 8e 84 01 00 00    	lea    ecx,[esi+0x184]
1010dd4a:	ff b6 8c 01 00 00    	push   DWORD PTR [esi+0x18c]
1010dd50:	56                   	push   esi
1010dd51:	e8 3a 9a f0 ff       	call   0x10017790
1010dd56:	8b 8c be ec 00 00 00 	mov    ecx,DWORD PTR [esi+edi*4+0xec]
1010dd5d:	50                   	push   eax
1010dd5e:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010dd63:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
1010dd69:	51                   	push   ecx
1010dd6a:	e8 81 42 ff ff       	call   0x10101ff0
1010dd6f:	83 c4 14             	add    esp,0x14
1010dd72:	5f                   	pop    edi
1010dd73:	5e                   	pop    esi
1010dd74:	5b                   	pop    ebx
1010dd75:	8b e5                	mov    esp,ebp
1010dd77:	5d                   	pop    ebp
1010dd78:	c3                   	ret
1010dd79:	83 f8 02             	cmp    eax,0x2
1010dd7c:	0f 85 ba 00 00 00    	jne    0x1010de3c
1010dd82:	33 db                	xor    ebx,ebx
1010dd84:	39 9e e0 00 00 00    	cmp    DWORD PTR [esi+0xe0],ebx
1010dd8a:	0f 8e f2 03 00 00    	jle    0x1010e182
1010dd90:	8d be ec 00 00 00    	lea    edi,[esi+0xec]
1010dd96:	6a 64                	push   0x64
1010dd98:	6a 00                	push   0x0
1010dd9a:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1010dda0:	f3 0f 10 4f 40       	movss  xmm1,DWORD PTR [edi+0x40]
1010dda5:	83 c4 08             	add    esp,0x8
1010dda8:	66 0f 6e c0          	movd   xmm0,eax
1010ddac:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1010ddaf:	0f 2f c8             	comiss xmm1,xmm0
1010ddb2:	72 71                	jb     0x1010de25
1010ddb4:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
1010ddb7:	f6 82 a4 01 00 00 20 	test   BYTE PTR [edx+0x1a4],0x20
1010ddbe:	74 34                	je     0x1010ddf4
1010ddc0:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010ddc5:	83 ec 08             	sub    esp,0x8
1010ddc8:	0f 5a c1             	cvtps2pd xmm0,xmm1
1010ddcb:	8b 88 98 00 00 00    	mov    ecx,DWORD PTR [eax+0x98]
1010ddd1:	8b 07                	mov    eax,DWORD PTR [edi]
1010ddd3:	03 c1                	add    eax,ecx
1010ddd5:	f2 0f 11 04 24       	movsd  QWORD PTR [esp],xmm0
1010ddda:	50                   	push   eax
1010dddb:	8b 82 d0 01 00 00    	mov    eax,DWORD PTR [edx+0x1d0]
1010dde1:	03 c1                	add    eax,ecx
1010dde3:	50                   	push   eax
1010dde4:	68 6c 0b 1e 10       	push   0x101e0b6c
1010dde9:	6a 01                	push   0x1
1010ddeb:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
1010ddf1:	83 c4 18             	add    esp,0x18
1010ddf4:	51                   	push   ecx
1010ddf5:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
1010ddfc:	8d 8e 84 01 00 00    	lea    ecx,[esi+0x184]
1010de02:	ff b6 8c 01 00 00    	push   DWORD PTR [esi+0x18c]
1010de08:	56                   	push   esi
1010de09:	e8 82 99 f0 ff       	call   0x10017790
1010de0e:	50                   	push   eax
1010de0f:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010de14:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1010de1a:	03 07                	add    eax,DWORD PTR [edi]
1010de1c:	50                   	push   eax
1010de1d:	e8 ce 41 ff ff       	call   0x10101ff0
1010de22:	83 c4 14             	add    esp,0x14
1010de25:	43                   	inc    ebx
1010de26:	83 c7 04             	add    edi,0x4
1010de29:	3b 9e e0 00 00 00    	cmp    ebx,DWORD PTR [esi+0xe0]
1010de2f:	0f 8c 61 ff ff ff    	jl     0x1010dd96
1010de35:	5f                   	pop    edi
1010de36:	5e                   	pop    esi
1010de37:	5b                   	pop    ebx
1010de38:	8b e5                	mov    esp,ebp
1010de3a:	5d                   	pop    ebp
1010de3b:	c3                   	ret
1010de3c:	83 f8 03             	cmp    eax,0x3
1010de3f:	0f 85 3d 03 00 00    	jne    0x1010e182
1010de45:	33 db                	xor    ebx,ebx
1010de47:	39 9e e0 00 00 00    	cmp    DWORD PTR [esi+0xe0],ebx
1010de4d:	0f 8e 2f 03 00 00    	jle    0x1010e182
1010de53:	8d 86 84 01 00 00    	lea    eax,[esi+0x184]
1010de59:	8d be ec 00 00 00    	lea    edi,[esi+0xec]
1010de5f:	90                   	nop
1010de60:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
1010de63:	f6 82 a4 01 00 00 20 	test   BYTE PTR [edx+0x1a4],0x20
1010de6a:	74 2f                	je     0x1010de9b
1010de6c:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010de71:	8b 88 98 00 00 00    	mov    ecx,DWORD PTR [eax+0x98]
1010de77:	8b 07                	mov    eax,DWORD PTR [edi]
1010de79:	03 c1                	add    eax,ecx
1010de7b:	50                   	push   eax
1010de7c:	8b 82 d0 01 00 00    	mov    eax,DWORD PTR [edx+0x1d0]
1010de82:	03 c1                	add    eax,ecx
1010de84:	50                   	push   eax
1010de85:	68 a4 0b 1e 10       	push   0x101e0ba4
1010de8a:	6a 01                	push   0x1
1010de8c:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
1010de92:	83 c4 10             	add    esp,0x10
1010de95:	8d 86 84 01 00 00    	lea    eax,[esi+0x184]
1010de9b:	51                   	push   ecx
1010de9c:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
1010dea3:	8b c8                	mov    ecx,eax
1010dea5:	ff b6 8c 01 00 00    	push   DWORD PTR [esi+0x18c]
1010deab:	56                   	push   esi
1010deac:	e8 df 98 f0 ff       	call   0x10017790
1010deb1:	50                   	push   eax
1010deb2:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010deb7:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1010debd:	03 07                	add    eax,DWORD PTR [edi]
1010debf:	50                   	push   eax
1010dec0:	e8 2b 41 ff ff       	call   0x10101ff0
1010dec5:	43                   	inc    ebx
1010dec6:	8d 86 84 01 00 00    	lea    eax,[esi+0x184]
1010decc:	83 c4 14             	add    esp,0x14
1010decf:	83 c7 04             	add    edi,0x4
1010ded2:	3b 9e e0 00 00 00    	cmp    ebx,DWORD PTR [esi+0xe0]
1010ded8:	7c 86                	jl     0x1010de60
1010deda:	5f                   	pop    edi
1010dedb:	5e                   	pop    esi
1010dedc:	5b                   	pop    ebx
1010dedd:	8b e5                	mov    esp,ebp
1010dedf:	5d                   	pop    ebp
1010dee0:	c3                   	ret
1010dee1:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010dee6:	f3 0f 10 96 e8 00 00 	movss  xmm2,DWORD PTR [esi+0xe8]
1010deed:	00 
1010deee:	8b 9e e4 00 00 00    	mov    ebx,DWORD PTR [esi+0xe4]
1010def4:	8b cb                	mov    ecx,ebx
1010def6:	8b 96 e0 00 00 00    	mov    edx,DWORD PTR [esi+0xe0]
1010defc:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1010df00:	f3 0f 5c c2          	subss  xmm0,xmm2
1010df04:	f3 0f 11 45 fc       	movss  DWORD PTR [ebp-0x4],xmm0
1010df09:	3b ca                	cmp    ecx,edx
1010df0b:	7d 18                	jge    0x1010df25
1010df0d:	8d 86 2c 01 00 00    	lea    eax,[esi+0x12c]
1010df13:	8d 04 88             	lea    eax,[eax+ecx*4]
1010df16:	0f 2f 00             	comiss xmm0,DWORD PTR [eax]
1010df19:	72 08                	jb     0x1010df23
1010df1b:	41                   	inc    ecx
1010df1c:	83 c0 04             	add    eax,0x4
1010df1f:	3b ca                	cmp    ecx,edx
1010df21:	7c f3                	jl     0x1010df16
1010df23:	3b ca                	cmp    ecx,edx
1010df25:	0f 57 c9             	xorps  xmm1,xmm1
1010df28:	0f 8c 93 01 00 00    	jl     0x1010e0c1
1010df2e:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1010df31:	f6 81 a4 01 00 00 04 	test   BYTE PTR [ecx+0x1a4],0x4
1010df38:	0f 84 d9 00 00 00    	je     0x1010e017
1010df3e:	f3 0f 10 96 70 01 00 	movss  xmm2,DWORD PTR [esi+0x170]
1010df45:	00 
1010df46:	f3 0f 10 86 6c 01 00 	movss  xmm0,DWORD PTR [esi+0x16c]
1010df4d:	00 
1010df4e:	0f 2e d1             	ucomiss xmm2,xmm1
1010df51:	c7 86 e4 00 00 00 00 	mov    DWORD PTR [esi+0xe4],0x0
1010df58:	00 00 00 
1010df5b:	9f                   	lahf
1010df5c:	f6 c4 44             	test   ah,0x44
1010df5f:	7b 2e                	jnp    0x1010df8f
1010df61:	83 ec 08             	sub    esp,0x8
1010df64:	f3 0f 11 54 24 04    	movss  DWORD PTR [esp+0x4],xmm2
1010df6a:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1010df6f:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
1010df75:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1010df78:	83 c4 08             	add    esp,0x8
1010df7b:	d9 5d f8             	fstp   DWORD PTR [ebp-0x8]
1010df7e:	f3 0f 10 45 f8       	movss  xmm0,DWORD PTR [ebp-0x8]
1010df83:	c7 86 dc 00 00 00 01 	mov    DWORD PTR [esi+0xdc],0x1
1010df8a:	00 00 00 
1010df8d:	eb 22                	jmp    0x1010dfb1
1010df8f:	0f 2e c1             	ucomiss xmm0,xmm1
1010df92:	9f                   	lahf
1010df93:	f6 c4 44             	test   ah,0x44
1010df96:	7b 0c                	jnp    0x1010dfa4
1010df98:	c7 86 dc 00 00 00 01 	mov    DWORD PTR [esi+0xdc],0x1
1010df9f:	00 00 00 
1010dfa2:	eb 0d                	jmp    0x1010dfb1
1010dfa4:	c7 86 dc 00 00 00 02 	mov    DWORD PTR [esi+0xdc],0x2
1010dfab:	00 00 00 
1010dfae:	0f 57 c0             	xorps  xmm0,xmm0
1010dfb1:	f3 0f 11 86 e8 00 00 	movss  DWORD PTR [esi+0xe8],xmm0
1010dfb8:	00 
1010dfb9:	f6 81 a4 01 00 00 20 	test   BYTE PTR [ecx+0x1a4],0x20
1010dfc0:	74 22                	je     0x1010dfe4
1010dfc2:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010dfc7:	8b 89 d0 01 00 00    	mov    ecx,DWORD PTR [ecx+0x1d0]
1010dfcd:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
1010dfd3:	51                   	push   ecx
1010dfd4:	68 6c 0a 1e 10       	push   0x101e0a6c
1010dfd9:	6a 01                	push   0x1
1010dfdb:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
1010dfe1:	83 c4 0c             	add    esp,0xc
1010dfe4:	8b 06                	mov    eax,DWORD PTR [esi]
1010dfe6:	f3 0f 10 86 e8 00 00 	movss  xmm0,DWORD PTR [esi+0xe8]
1010dfed:	00 
1010dfee:	51                   	push   ecx
1010dfef:	8b ce                	mov    ecx,esi
1010dff1:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1010dff6:	ff 50 08             	call   DWORD PTR [eax+0x8]
1010dff9:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010dffe:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1010e002:	f3 0f 58 86 e8 00 00 	addss  xmm0,DWORD PTR [esi+0xe8]
1010e009:	00 
1010e00a:	f3 0f 11 86 e8 00 00 	movss  DWORD PTR [esi+0xe8],xmm0
1010e011:	00 
1010e012:	e9 d4 00 00 00       	jmp    0x1010e0eb
1010e017:	c7 86 dc 00 00 00 00 	mov    DWORD PTR [esi+0xdc],0x0
1010e01e:	00 00 00 
1010e021:	8b 81 a4 01 00 00    	mov    eax,DWORD PTR [ecx+0x1a4]
1010e027:	85 c0                	test   eax,eax
1010e029:	78 46                	js     0x1010e071
1010e02b:	a8 08                	test   al,0x8
1010e02d:	75 42                	jne    0x1010e071
1010e02f:	c7 46 78 00 00 00 00 	mov    DWORD PTR [esi+0x78],0x0
1010e036:	c7 86 80 00 00 00 90 	mov    DWORD PTR [esi+0x80],0x1010e190
1010e03d:	e1 10 10 
1010e040:	f6 81 a4 01 00 00 20 	test   BYTE PTR [ecx+0x1a4],0x20
1010e047:	0f 84 a3 00 00 00    	je     0x1010e0f0
1010e04d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010e052:	8b 89 d0 01 00 00    	mov    ecx,DWORD PTR [ecx+0x1d0]
1010e058:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
1010e05e:	51                   	push   ecx
1010e05f:	68 c0 0a 1e 10       	push   0x101e0ac0
1010e064:	6a 01                	push   0x1
1010e066:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
1010e06c:	83 c4 0c             	add    esp,0xc
1010e06f:	eb 7a                	jmp    0x1010e0eb
1010e071:	8b 06                	mov    eax,DWORD PTR [esi]
1010e073:	51                   	push   ecx
1010e074:	8b ce                	mov    ecx,esi
1010e076:	c7 46 78 e0 28 10 10 	mov    DWORD PTR [esi+0x78],0x101028e0
1010e07d:	c7 04 24 cd cc cc 3d 	mov    DWORD PTR [esp],0x3dcccccd
1010e084:	ff 50 08             	call   DWORD PTR [eax+0x8]
1010e087:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1010e08a:	c7 86 80 00 00 00 00 	mov    DWORD PTR [esi+0x80],0x0
1010e091:	00 00 00 
1010e094:	f6 81 a4 01 00 00 20 	test   BYTE PTR [ecx+0x1a4],0x20
1010e09b:	74 4e                	je     0x1010e0eb
1010e09d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010e0a2:	8b 89 d0 01 00 00    	mov    ecx,DWORD PTR [ecx+0x1d0]
1010e0a8:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
1010e0ae:	51                   	push   ecx
1010e0af:	68 9c 0a 1e 10       	push   0x101e0a9c
1010e0b4:	6a 01                	push   0x1
1010e0b6:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
1010e0bc:	83 c4 0c             	add    esp,0xc
1010e0bf:	eb 2a                	jmp    0x1010e0eb
1010e0c1:	8b 06                	mov    eax,DWORD PTR [esi]
1010e0c3:	89 8e e4 00 00 00    	mov    DWORD PTR [esi+0xe4],ecx
1010e0c9:	c7 86 dc 00 00 00 02 	mov    DWORD PTR [esi+0xdc],0x2
1010e0d0:	00 00 00 
1010e0d3:	f3 0f 10 84 8e 2c 01 	movss  xmm0,DWORD PTR [esi+ecx*4+0x12c]
1010e0da:	00 00 
1010e0dc:	f3 0f 58 c2          	addss  xmm0,xmm2
1010e0e0:	51                   	push   ecx
1010e0e1:	8b ce                	mov    ecx,esi
1010e0e3:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1010e0e8:	ff 50 10             	call   DWORD PTR [eax+0x10]
1010e0eb:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
1010e0f0:	3b 9e e0 00 00 00    	cmp    ebx,DWORD PTR [esi+0xe0]
1010e0f6:	0f 8d 86 00 00 00    	jge    0x1010e182
1010e0fc:	8d be ec 00 00 00    	lea    edi,[esi+0xec]
1010e102:	8d 3c 9f             	lea    edi,[edi+ebx*4]
1010e105:	0f 2f 47 40          	comiss xmm0,DWORD PTR [edi+0x40]
1010e109:	72 77                	jb     0x1010e182
1010e10b:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
1010e10e:	f6 82 a4 01 00 00 20 	test   BYTE PTR [edx+0x1a4],0x20
1010e115:	74 29                	je     0x1010e140
1010e117:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010e11c:	8b 88 98 00 00 00    	mov    ecx,DWORD PTR [eax+0x98]
1010e122:	8b 07                	mov    eax,DWORD PTR [edi]
1010e124:	03 c1                	add    eax,ecx
1010e126:	50                   	push   eax
1010e127:	8b 82 d0 01 00 00    	mov    eax,DWORD PTR [edx+0x1d0]
1010e12d:	03 c1                	add    eax,ecx
1010e12f:	50                   	push   eax
1010e130:	68 dc 0b 1e 10       	push   0x101e0bdc
1010e135:	6a 01                	push   0x1
1010e137:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
1010e13d:	83 c4 10             	add    esp,0x10
1010e140:	51                   	push   ecx
1010e141:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
1010e148:	8d 8e 84 01 00 00    	lea    ecx,[esi+0x184]
1010e14e:	ff b6 8c 01 00 00    	push   DWORD PTR [esi+0x18c]
1010e154:	56                   	push   esi
1010e155:	e8 36 96 f0 ff       	call   0x10017790
1010e15a:	50                   	push   eax
1010e15b:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010e160:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1010e166:	03 07                	add    eax,DWORD PTR [edi]
1010e168:	50                   	push   eax
1010e169:	e8 82 3e ff ff       	call   0x10101ff0
1010e16e:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
1010e173:	43                   	inc    ebx
1010e174:	83 c4 14             	add    esp,0x14
1010e177:	83 c7 04             	add    edi,0x4
1010e17a:	3b 9e e0 00 00 00    	cmp    ebx,DWORD PTR [esi+0xe0]
1010e180:	7c 83                	jl     0x1010e105
1010e182:	5f                   	pop    edi
1010e183:	5e                   	pop    esi
1010e184:	5b                   	pop    ebx
1010e185:	8b e5                	mov    esp,ebp
1010e187:	5d                   	pop    ebp
1010e188:	c3                   	ret
