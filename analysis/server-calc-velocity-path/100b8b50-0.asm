
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100b8b50 <.text+0xb7b50>:
100b8b50:	55                   	push   ebp
100b8b51:	8b ec                	mov    ebp,esp
100b8b53:	83 e4 f0             	and    esp,0xfffffff0
100b8b56:	83 ec 68             	sub    esp,0x68
100b8b59:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100b8b5e:	56                   	push   esi
100b8b5f:	8b 75 0c             	mov    esi,DWORD PTR [ebp+0xc]
100b8b62:	57                   	push   edi
100b8b63:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100b8b69:	8b f9                	mov    edi,ecx
100b8b6b:	8b 57 04             	mov    edx,DWORD PTR [edi+0x4]
100b8b6e:	03 82 cc 01 00 00    	add    eax,DWORD PTR [edx+0x1cc]
100b8b74:	50                   	push   eax
100b8b75:	56                   	push   esi
100b8b76:	8d 44 24 1c          	lea    eax,[esp+0x1c]
100b8b7a:	57                   	push   edi
100b8b7b:	50                   	push   eax
100b8b7c:	e8 8f f5 ff ff       	call   0x100b8110
100b8b81:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100b8b86:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
100b8b89:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100b8b8f:	03 81 ec 01 00 00    	add    eax,DWORD PTR [ecx+0x1ec]
100b8b95:	50                   	push   eax
100b8b96:	56                   	push   esi
100b8b97:	e8 44 f6 ff ff       	call   0x100b81e0
100b8b9c:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
100b8b9f:	83 c4 18             	add    esp,0x18
100b8ba2:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100b8ba5:	d9 5c 24 10          	fstp   DWORD PTR [esp+0x10]
100b8ba9:	f3 0f 2c 81 c0 01 00 	cvttss2si eax,DWORD PTR [ecx+0x1c0]
100b8bb0:	00 
100b8bb1:	83 e8 00             	sub    eax,0x0
100b8bb4:	74 37                	je     0x100b8bed
100b8bb6:	83 e8 01             	sub    eax,0x1
100b8bb9:	0f 85 86 00 00 00    	jne    0x100b8c45
100b8bbf:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100b8bc4:	8b 89 d4 01 00 00    	mov    ecx,DWORD PTR [ecx+0x1d4]
100b8bca:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
100b8bd0:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
100b8bd3:	51                   	push   ecx
100b8bd4:	50                   	push   eax
100b8bd5:	8d 44 24 28          	lea    eax,[esp+0x28]
100b8bd9:	57                   	push   edi
100b8bda:	50                   	push   eax
100b8bdb:	e8 60 f6 ff ff       	call   0x100b8240
100b8be0:	f3 0f 7e 00          	movq   xmm0,QWORD PTR [eax]
100b8be4:	8b 40 08             	mov    eax,DWORD PTR [eax+0x8]
100b8be7:	66 0f d6 06          	movq   QWORD PTR [esi],xmm0
100b8beb:	eb 52                	jmp    0x100b8c3f
100b8bed:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100b8bf2:	8b 89 d4 01 00 00    	mov    ecx,DWORD PTR [ecx+0x1d4]
100b8bf8:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
100b8bfe:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
100b8c01:	51                   	push   ecx
100b8c02:	50                   	push   eax
100b8c03:	8d 44 24 28          	lea    eax,[esp+0x28]
100b8c07:	57                   	push   edi
100b8c08:	50                   	push   eax
100b8c09:	e8 02 f5 ff ff       	call   0x100b8110
100b8c0e:	f3 0f 10 10          	movss  xmm2,DWORD PTR [eax]
100b8c12:	f3 0f 10 48 04       	movss  xmm1,DWORD PTR [eax+0x4]
100b8c17:	f3 0f 10 40 08       	movss  xmm0,DWORD PTR [eax+0x8]
100b8c1c:	f3 0f 5c 54 24 24    	subss  xmm2,DWORD PTR [esp+0x24]
100b8c22:	f3 0f 5c 4c 24 28    	subss  xmm1,DWORD PTR [esp+0x28]
100b8c28:	f3 0f 5c 44 24 2c    	subss  xmm0,DWORD PTR [esp+0x2c]
100b8c2e:	0f 14 d1             	unpcklps xmm2,xmm1
100b8c31:	f3 0f 11 44 24 38    	movss  DWORD PTR [esp+0x38],xmm0
100b8c37:	8b 44 24 38          	mov    eax,DWORD PTR [esp+0x38]
100b8c3b:	66 0f d6 16          	movq   QWORD PTR [esi],xmm2
100b8c3f:	89 46 08             	mov    DWORD PTR [esi+0x8],eax
100b8c42:	83 c4 10             	add    esp,0x10
100b8c45:	8b 7f 04             	mov    edi,DWORD PTR [edi+0x4]
100b8c48:	0f 57 c9             	xorps  xmm1,xmm1
100b8c4b:	f3 0f 10 87 64 01 00 	movss  xmm0,DWORD PTR [edi+0x164]
100b8c52:	00 
100b8c53:	0f 2e c1             	ucomiss xmm0,xmm1
100b8c56:	9f                   	lahf
100b8c57:	f6 c4 44             	test   ah,0x44
100b8c5a:	0f 8b e2 00 00 00    	jnp    0x100b8d42
100b8c60:	f3 0f 10 06          	movss  xmm0,DWORD PTR [esi]
100b8c64:	0f 28 c8             	movaps xmm1,xmm0
100b8c67:	0f 29 44 24 20       	movaps XMMWORD PTR [esp+0x20],xmm0
100b8c6c:	f3 0f 59 c8          	mulss  xmm1,xmm0
100b8c70:	f3 0f 10 46 04       	movss  xmm0,DWORD PTR [esi+0x4]
100b8c75:	f3 0f 59 c0          	mulss  xmm0,xmm0
100b8c79:	f3 0f 58 c8          	addss  xmm1,xmm0
100b8c7d:	f3 0f 10 46 08       	movss  xmm0,DWORD PTR [esi+0x8]
100b8c82:	f3 0f 59 c0          	mulss  xmm0,xmm0
100b8c86:	f3 0f 58 c8          	addss  xmm1,xmm0
100b8c8a:	0f 5a c1             	cvtps2pd xmm0,xmm1
100b8c8d:	0f 57 c9             	xorps  xmm1,xmm1
100b8c90:	66 0f 2e c8          	ucomisd xmm1,xmm0
100b8c94:	77 06                	ja     0x100b8c9c
100b8c96:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
100b8c9a:	eb 05                	jmp    0x100b8ca1
100b8c9c:	e8 ef 31 0b 00       	call   0x1016be90
100b8ca1:	f3 0f 2c 87 64 01 00 	cvttss2si eax,DWORD PTR [edi+0x164]
100b8ca8:	00 
100b8ca9:	0f 57 c9             	xorps  xmm1,xmm1
100b8cac:	48                   	dec    eax
100b8cad:	f2 0f 5a c8          	cvtsd2ss xmm1,xmm0
100b8cb1:	83 f8 03             	cmp    eax,0x3
100b8cb4:	0f 87 88 00 00 00    	ja     0x100b8d42
100b8cba:	ff 24 85 40 8e 0b 10 	jmp    DWORD PTR [eax*4+0x100b8e40]
100b8cc1:	0f 28 44 24 20       	movaps xmm0,XMMWORD PTR [esp+0x20]
100b8cc6:	f3 0f 10 56 04       	movss  xmm2,DWORD PTR [esi+0x4]
100b8ccb:	f3 0f 10 5e 08       	movss  xmm3,DWORD PTR [esi+0x8]
100b8cd0:	f3 0f 5e c1          	divss  xmm0,xmm1
100b8cd4:	f3 0f 5e d1          	divss  xmm2,xmm1
100b8cd8:	f3 0f 5e d9          	divss  xmm3,xmm1
100b8cdc:	eb 50                	jmp    0x100b8d2e
100b8cde:	f3 0f 59 c9          	mulss  xmm1,xmm1
100b8ce2:	eb dd                	jmp    0x100b8cc1
100b8ce4:	f3 0f 10 56 04       	movss  xmm2,DWORD PTR [esi+0x4]
100b8ce9:	0f 28 c1             	movaps xmm0,xmm1
100b8cec:	f3 0f 59 c1          	mulss  xmm0,xmm1
100b8cf0:	f3 0f 10 5e 08       	movss  xmm3,DWORD PTR [esi+0x8]
100b8cf5:	f3 0f 59 c1          	mulss  xmm0,xmm1
100b8cf9:	0f 28 4c 24 20       	movaps xmm1,XMMWORD PTR [esp+0x20]
100b8cfe:	f3 0f 5e c8          	divss  xmm1,xmm0
100b8d02:	f3 0f 5e d0          	divss  xmm2,xmm0
100b8d06:	f3 0f 5e d8          	divss  xmm3,xmm0
100b8d0a:	0f 14 ca             	unpcklps xmm1,xmm2
100b8d0d:	66 0f d6 0e          	movq   QWORD PTR [esi],xmm1
100b8d11:	eb 22                	jmp    0x100b8d35
100b8d13:	0f 28 44 24 20       	movaps xmm0,XMMWORD PTR [esp+0x20]
100b8d18:	f3 0f 10 56 04       	movss  xmm2,DWORD PTR [esi+0x4]
100b8d1d:	f3 0f 10 5e 08       	movss  xmm3,DWORD PTR [esi+0x8]
100b8d22:	f3 0f 59 c1          	mulss  xmm0,xmm1
100b8d26:	f3 0f 59 d1          	mulss  xmm2,xmm1
100b8d2a:	f3 0f 59 d9          	mulss  xmm3,xmm1
100b8d2e:	0f 14 c2             	unpcklps xmm0,xmm2
100b8d31:	66 0f d6 06          	movq   QWORD PTR [esi],xmm0
100b8d35:	f3 0f 11 5c 24 28    	movss  DWORD PTR [esp+0x28],xmm3
100b8d3b:	8b 44 24 28          	mov    eax,DWORD PTR [esp+0x28]
100b8d3f:	89 46 08             	mov    DWORD PTR [esi+0x8],eax
100b8d42:	f3 0f 10 1e          	movss  xmm3,DWORD PTR [esi]
100b8d46:	f3 0f 10 4e 04       	movss  xmm1,DWORD PTR [esi+0x4]
100b8d4b:	f3 0f 10 46 08       	movss  xmm0,DWORD PTR [esi+0x8]
100b8d50:	f3 0f 10 54 24 10    	movss  xmm2,DWORD PTR [esp+0x10]
100b8d56:	f3 0f 59 ca          	mulss  xmm1,xmm2
100b8d5a:	f3 0f 59 c2          	mulss  xmm0,xmm2
100b8d5e:	f3 0f 59 da          	mulss  xmm3,xmm2
100b8d62:	f3 0f 11 44 24 28    	movss  DWORD PTR [esp+0x28],xmm0
100b8d68:	f3 0f 10 87 68 01 00 	movss  xmm0,DWORD PTR [edi+0x168]
100b8d6f:	00 
100b8d70:	8b 44 24 28          	mov    eax,DWORD PTR [esp+0x28]
100b8d74:	0f 14 d9             	unpcklps xmm3,xmm1
100b8d77:	0f 57 c9             	xorps  xmm1,xmm1
100b8d7a:	0f 2e c1             	ucomiss xmm0,xmm1
100b8d7d:	66 0f d6 1e          	movq   QWORD PTR [esi],xmm3
100b8d81:	89 46 08             	mov    DWORD PTR [esi+0x8],eax
100b8d84:	9f                   	lahf
100b8d85:	f6 c4 44             	test   ah,0x44
100b8d88:	0f 8b a5 00 00 00    	jnp    0x100b8e33
100b8d8e:	f3 0f 2c c0          	cvttss2si eax,xmm0
100b8d92:	b9 01 00 00 00       	mov    ecx,0x1
100b8d97:	8b d1                	mov    edx,ecx
100b8d99:	83 e8 02             	sub    eax,0x2
100b8d9c:	74 0e                	je     0x100b8dac
100b8d9e:	2b c1                	sub    eax,ecx
100b8da0:	74 06                	je     0x100b8da8
100b8da2:	2b c1                	sub    eax,ecx
100b8da4:	75 08                	jne    0x100b8dae
100b8da6:	33 c9                	xor    ecx,ecx
100b8da8:	33 d2                	xor    edx,edx
100b8daa:	eb 02                	jmp    0x100b8dae
100b8dac:	33 c9                	xor    ecx,ecx
100b8dae:	f3 0f 10 06          	movss  xmm0,DWORD PTR [esi]
100b8db2:	8d 44 24 38          	lea    eax,[esp+0x38]
100b8db6:	f3 0f 58 44 24 14    	addss  xmm0,DWORD PTR [esp+0x14]
100b8dbc:	50                   	push   eax
100b8dbd:	6a 00                	push   0x0
100b8dbf:	51                   	push   ecx
100b8dc0:	52                   	push   edx
100b8dc1:	f3 0f 11 44 24 30    	movss  DWORD PTR [esp+0x30],xmm0
100b8dc7:	8d 44 24 30          	lea    eax,[esp+0x30]
100b8dcb:	f3 0f 10 46 04       	movss  xmm0,DWORD PTR [esi+0x4]
100b8dd0:	f3 0f 58 44 24 28    	addss  xmm0,DWORD PTR [esp+0x28]
100b8dd6:	50                   	push   eax
100b8dd7:	8d 44 24 28          	lea    eax,[esp+0x28]
100b8ddb:	50                   	push   eax
100b8ddc:	f3 0f 11 44 24 3c    	movss  DWORD PTR [esp+0x3c],xmm0
100b8de2:	f3 0f 10 46 08       	movss  xmm0,DWORD PTR [esi+0x8]
100b8de7:	f3 0f 58 44 24 34    	addss  xmm0,DWORD PTR [esp+0x34]
100b8ded:	f3 0f 11 44 24 40    	movss  DWORD PTR [esp+0x40],xmm0
100b8df3:	e8 28 1a 06 00       	call   0x1011a820
100b8df8:	f3 0f 10 54 24 64    	movss  xmm2,DWORD PTR [esp+0x64]
100b8dfe:	83 c4 18             	add    esp,0x18
100b8e01:	f3 0f 10 4c 24 50    	movss  xmm1,DWORD PTR [esp+0x50]
100b8e07:	f3 0f 10 44 24 54    	movss  xmm0,DWORD PTR [esp+0x54]
100b8e0d:	f3 0f 5c 54 24 14    	subss  xmm2,DWORD PTR [esp+0x14]
100b8e13:	f3 0f 5c 4c 24 18    	subss  xmm1,DWORD PTR [esp+0x18]
100b8e19:	f3 0f 5c 44 24 1c    	subss  xmm0,DWORD PTR [esp+0x1c]
100b8e1f:	0f 14 d1             	unpcklps xmm2,xmm1
100b8e22:	f3 0f 11 44 24 28    	movss  DWORD PTR [esp+0x28],xmm0
100b8e28:	8b 4c 24 28          	mov    ecx,DWORD PTR [esp+0x28]
100b8e2c:	66 0f d6 16          	movq   QWORD PTR [esi],xmm2
100b8e30:	89 4e 08             	mov    DWORD PTR [esi+0x8],ecx
100b8e33:	5f                   	pop    edi
100b8e34:	8b c6                	mov    eax,esi
100b8e36:	5e                   	pop    esi
100b8e37:	8b e5                	mov    esp,ebp
100b8e39:	5d                   	pop    ebp
100b8e3a:	c2 08 00             	ret    0x8
