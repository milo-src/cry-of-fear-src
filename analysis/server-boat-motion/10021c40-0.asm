
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10021c40 <.text+0x20c40>:
10021c40:	55                   	push   ebp
10021c41:	8b ec                	mov    ebp,esp
10021c43:	83 e4 f8             	and    esp,0xfffffff8
10021c46:	83 ec 54             	sub    esp,0x54
10021c49:	53                   	push   ebx
10021c4a:	56                   	push   esi
10021c4b:	57                   	push   edi
10021c4c:	51                   	push   ecx
10021c4d:	8b f9                	mov    edi,ecx
10021c4f:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
10021c56:	e8 45 d1 fe ff       	call   0x1000eda0
10021c5b:	8d 44 24 48          	lea    eax,[esp+0x48]
10021c5f:	8b cf                	mov    ecx,edi
10021c61:	50                   	push   eax
10021c62:	8d 44 24 28          	lea    eax,[esp+0x28]
10021c66:	50                   	push   eax
10021c67:	6a 01                	push   0x1
10021c69:	d9 5c 24 20          	fstp   DWORD PTR [esp+0x20]
10021c6d:	e8 4e cb fe ff       	call   0x1000e7c0
10021c72:	8d 44 24 54          	lea    eax,[esp+0x54]
10021c76:	8b cf                	mov    ecx,edi
10021c78:	50                   	push   eax
10021c79:	8d 44 24 34          	lea    eax,[esp+0x34]
10021c7d:	50                   	push   eax
10021c7e:	6a 02                	push   0x2
10021c80:	e8 3b cb fe ff       	call   0x1000e7c0
10021c85:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10021c88:	51                   	push   ecx
10021c89:	83 c0 08             	add    eax,0x8
10021c8c:	c7 04 24 00 00 96 43 	mov    DWORD PTR [esp],0x43960000
10021c93:	50                   	push   eax
10021c94:	6a 00                	push   0x0
10021c96:	e8 15 6a 0f 00       	call   0x101186b0
10021c9b:	8b d8                	mov    ebx,eax
10021c9d:	83 c4 0c             	add    esp,0xc
10021ca0:	85 db                	test   ebx,ebx
10021ca2:	0f 84 c4 00 00 00    	je     0x10021d6c
10021ca8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [eax+eax*1+0x0]
10021caf:	00 
10021cb0:	8b 0d 88 31 22 10    	mov    ecx,DWORD PTR ds:0x10223188
10021cb6:	be 04 a6 1a 10       	mov    esi,0x101aa604
10021cbb:	8b 53 04             	mov    edx,DWORD PTR [ebx+0x4]
10021cbe:	8b 81 98 00 00 00    	mov    eax,DWORD PTR [ecx+0x98]
10021cc4:	03 02                	add    eax,DWORD PTR [edx]
10021cc6:	8a 08                	mov    cl,BYTE PTR [eax]
10021cc8:	3a 0e                	cmp    cl,BYTE PTR [esi]
10021cca:	75 1a                	jne    0x10021ce6
10021ccc:	84 c9                	test   cl,cl
10021cce:	74 12                	je     0x10021ce2
10021cd0:	8a 48 01             	mov    cl,BYTE PTR [eax+0x1]
10021cd3:	3a 4e 01             	cmp    cl,BYTE PTR [esi+0x1]
10021cd6:	75 0e                	jne    0x10021ce6
10021cd8:	83 c0 02             	add    eax,0x2
10021cdb:	83 c6 02             	add    esi,0x2
10021cde:	84 c9                	test   cl,cl
10021ce0:	75 e4                	jne    0x10021cc6
10021ce2:	33 c0                	xor    eax,eax
10021ce4:	eb 05                	jmp    0x10021ceb
10021ce6:	1b c0                	sbb    eax,eax
10021ce8:	83 c8 01             	or     eax,0x1
10021ceb:	85 c0                	test   eax,eax
10021ced:	75 5b                	jne    0x10021d4a
10021cef:	3b 9f 14 01 00 00    	cmp    ebx,DWORD PTR [edi+0x114]
10021cf5:	74 53                	je     0x10021d4a
10021cf7:	8b 8f 18 01 00 00    	mov    ecx,DWORD PTR [edi+0x118]
10021cfd:	85 c9                	test   ecx,ecx
10021cff:	74 49                	je     0x10021d4a
10021d01:	89 9f 14 01 00 00    	mov    DWORD PTR [edi+0x114],ebx
10021d07:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
10021d0a:	6a 00                	push   0x0
10021d0c:	6a 05                	push   0x5
10021d0e:	8b 90 d8 01 00 00    	mov    edx,DWORD PTR [eax+0x1d8]
10021d14:	85 d2                	test   edx,edx
10021d16:	74 24                	je     0x10021d3c
10021d18:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10021d1d:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10021d23:	03 c2                	add    eax,edx
10021d25:	50                   	push   eax
10021d26:	68 90 a6 1a 10       	push   0x101aa690
10021d2b:	e8 70 8b 0f 00       	call   0x1011a8a0
10021d30:	83 c4 08             	add    esp,0x8
10021d33:	50                   	push   eax
10021d34:	ff b7 18 01 00 00    	push   DWORD PTR [edi+0x118]
10021d3a:	eb 06                	jmp    0x10021d42
10021d3c:	68 a8 a6 1a 10       	push   0x101aa6a8
10021d41:	51                   	push   ecx
10021d42:	e8 c9 7a 0f 00       	call   0x10119810
10021d47:	83 c4 10             	add    esp,0x10
10021d4a:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10021d4d:	51                   	push   ecx
10021d4e:	83 c0 08             	add    eax,0x8
10021d51:	c7 04 24 00 00 96 43 	mov    DWORD PTR [esp],0x43960000
10021d58:	50                   	push   eax
10021d59:	53                   	push   ebx
10021d5a:	e8 51 69 0f 00       	call   0x101186b0
10021d5f:	8b d8                	mov    ebx,eax
10021d61:	83 c4 0c             	add    esp,0xc
10021d64:	85 db                	test   ebx,ebx
10021d66:	0f 85 44 ff ff ff    	jne    0x10021cb0
10021d6c:	8d 44 24 24          	lea    eax,[esp+0x24]
10021d70:	50                   	push   eax
10021d71:	e8 0a 7a 0f 00       	call   0x10119780
10021d76:	83 c4 04             	add    esp,0x4
10021d79:	83 f8 fd             	cmp    eax,0xfffffffd
10021d7c:	0f 84 8a 00 00 00    	je     0x10021e0c
10021d82:	8d 44 24 30          	lea    eax,[esp+0x30]
10021d86:	50                   	push   eax
10021d87:	e8 f4 79 0f 00       	call   0x10119780
10021d8c:	83 c4 04             	add    esp,0x4
10021d8f:	83 f8 fd             	cmp    eax,0xfffffffd
10021d92:	74 78                	je     0x10021e0c
10021d94:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10021d97:	0f 57 c9             	xorps  xmm1,xmm1
10021d9a:	f3 0f 10 80 68 01 00 	movss  xmm0,DWORD PTR [eax+0x168]
10021da1:	00 
10021da2:	0f 2e c1             	ucomiss xmm0,xmm1
10021da5:	9f                   	lahf
10021da6:	f6 c4 44             	test   ah,0x44
10021da9:	7b 61                	jnp    0x10021e0c
10021dab:	f3 0f 10 44 24 24    	movss  xmm0,DWORD PTR [esp+0x24]
10021db1:	83 ec 0c             	sub    esp,0xc
10021db4:	8b c4                	mov    eax,esp
10021db6:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
10021dba:	f3 0f 10 44 24 34    	movss  xmm0,DWORD PTR [esp+0x34]
10021dc0:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
10021dc5:	f3 0f 10 44 24 38    	movss  xmm0,DWORD PTR [esp+0x38]
10021dcb:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
10021dd0:	e8 5b 15 00 00       	call   0x10023330
10021dd5:	f3 0f 10 44 24 3c    	movss  xmm0,DWORD PTR [esp+0x3c]
10021ddb:	8b c4                	mov    eax,esp
10021ddd:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
10021de1:	f3 0f 10 44 24 40    	movss  xmm0,DWORD PTR [esp+0x40]
10021de7:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
10021dec:	f3 0f 10 44 24 44    	movss  xmm0,DWORD PTR [esp+0x44]
10021df2:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
10021df7:	e8 34 15 00 00       	call   0x10023330
10021dfc:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10021dff:	83 c4 0c             	add    esp,0xc
10021e02:	c7 80 68 01 00 00 00 	mov    DWORD PTR [eax+0x168],0x0
10021e09:	00 00 00 
10021e0c:	8d 44 24 24          	lea    eax,[esp+0x24]
10021e10:	50                   	push   eax
10021e11:	e8 6a 79 0f 00       	call   0x10119780
10021e16:	83 c4 04             	add    esp,0x4
10021e19:	83 f8 fd             	cmp    eax,0xfffffffd
10021e1c:	75 64                	jne    0x10021e82
10021e1e:	8d 44 24 30          	lea    eax,[esp+0x30]
10021e22:	50                   	push   eax
10021e23:	e8 58 79 0f 00       	call   0x10119780
10021e28:	83 c4 04             	add    esp,0x4
10021e2b:	83 f8 fd             	cmp    eax,0xfffffffd
10021e2e:	74 52                	je     0x10021e82
10021e30:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10021e33:	f3 0f 10 80 68 01 00 	movss  xmm0,DWORD PTR [eax+0x168]
10021e3a:	00 
10021e3b:	0f 2e 05 90 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1390
10021e42:	9f                   	lahf
10021e43:	f6 c4 44             	test   ah,0x44
10021e46:	7b 3a                	jnp    0x10021e82
10021e48:	f3 0f 10 44 24 24    	movss  xmm0,DWORD PTR [esp+0x24]
10021e4e:	83 ec 0c             	sub    esp,0xc
10021e51:	8b c4                	mov    eax,esp
10021e53:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
10021e57:	f3 0f 10 44 24 34    	movss  xmm0,DWORD PTR [esp+0x34]
10021e5d:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
10021e62:	f3 0f 10 44 24 38    	movss  xmm0,DWORD PTR [esp+0x38]
10021e68:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
10021e6d:	e8 be 14 00 00       	call   0x10023330
10021e72:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10021e75:	83 c4 0c             	add    esp,0xc
10021e78:	c7 80 68 01 00 00 00 	mov    DWORD PTR [eax+0x168],0x3f800000
10021e7f:	00 80 3f 
10021e82:	8d 44 24 24          	lea    eax,[esp+0x24]
10021e86:	50                   	push   eax
10021e87:	e8 f4 78 0f 00       	call   0x10119780
10021e8c:	83 c4 04             	add    esp,0x4
10021e8f:	83 f8 fd             	cmp    eax,0xfffffffd
10021e92:	74 64                	je     0x10021ef8
10021e94:	8d 44 24 30          	lea    eax,[esp+0x30]
10021e98:	50                   	push   eax
10021e99:	e8 e2 78 0f 00       	call   0x10119780
10021e9e:	83 c4 04             	add    esp,0x4
10021ea1:	83 f8 fd             	cmp    eax,0xfffffffd
10021ea4:	75 52                	jne    0x10021ef8
10021ea6:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10021ea9:	f3 0f 10 80 68 01 00 	movss  xmm0,DWORD PTR [eax+0x168]
10021eb0:	00 
10021eb1:	0f 2e 05 80 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1380
10021eb8:	9f                   	lahf
10021eb9:	f6 c4 44             	test   ah,0x44
10021ebc:	7b 3a                	jnp    0x10021ef8
10021ebe:	f3 0f 10 44 24 30    	movss  xmm0,DWORD PTR [esp+0x30]
10021ec4:	83 ec 0c             	sub    esp,0xc
10021ec7:	8b c4                	mov    eax,esp
10021ec9:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
10021ecd:	f3 0f 10 44 24 40    	movss  xmm0,DWORD PTR [esp+0x40]
10021ed3:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
10021ed8:	f3 0f 10 44 24 44    	movss  xmm0,DWORD PTR [esp+0x44]
10021ede:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
10021ee3:	e8 48 14 00 00       	call   0x10023330
10021ee8:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10021eeb:	83 c4 0c             	add    esp,0xc
10021eee:	c7 80 68 01 00 00 00 	mov    DWORD PTR [eax+0x168],0x40000000
10021ef5:	00 00 40 
10021ef8:	8d 44 24 24          	lea    eax,[esp+0x24]
10021efc:	50                   	push   eax
10021efd:	e8 7e 78 0f 00       	call   0x10119780
10021f02:	83 c4 04             	add    esp,0x4
10021f05:	83 f8 fd             	cmp    eax,0xfffffffd
10021f08:	0f 85 8b 00 00 00    	jne    0x10021f99
10021f0e:	8d 44 24 30          	lea    eax,[esp+0x30]
10021f12:	50                   	push   eax
10021f13:	e8 68 78 0f 00       	call   0x10119780
10021f18:	83 c4 04             	add    esp,0x4
10021f1b:	83 f8 fd             	cmp    eax,0xfffffffd
10021f1e:	75 79                	jne    0x10021f99
10021f20:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10021f23:	f3 0f 10 80 68 01 00 	movss  xmm0,DWORD PTR [eax+0x168]
10021f2a:	00 
10021f2b:	0f 2e 05 a0 1e 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1ea0
10021f32:	9f                   	lahf
10021f33:	f6 c4 44             	test   ah,0x44
10021f36:	7b 61                	jnp    0x10021f99
10021f38:	f3 0f 10 44 24 24    	movss  xmm0,DWORD PTR [esp+0x24]
10021f3e:	83 ec 0c             	sub    esp,0xc
10021f41:	8b c4                	mov    eax,esp
10021f43:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
10021f47:	f3 0f 10 44 24 34    	movss  xmm0,DWORD PTR [esp+0x34]
10021f4d:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
10021f52:	f3 0f 10 44 24 38    	movss  xmm0,DWORD PTR [esp+0x38]
10021f58:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
10021f5d:	e8 ce 13 00 00       	call   0x10023330
10021f62:	f3 0f 10 44 24 3c    	movss  xmm0,DWORD PTR [esp+0x3c]
10021f68:	8b c4                	mov    eax,esp
10021f6a:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
10021f6e:	f3 0f 10 44 24 40    	movss  xmm0,DWORD PTR [esp+0x40]
10021f74:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
10021f79:	f3 0f 10 44 24 44    	movss  xmm0,DWORD PTR [esp+0x44]
10021f7f:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
10021f84:	e8 a7 13 00 00       	call   0x10023330
10021f89:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10021f8c:	83 c4 0c             	add    esp,0xc
10021f8f:	c7 80 68 01 00 00 00 	mov    DWORD PTR [eax+0x168],0x40400000
10021f96:	00 40 40 
10021f99:	83 bf 18 01 00 00 00 	cmp    DWORD PTR [edi+0x118],0x0
10021fa0:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10021fa3:	74 15                	je     0x10021fba
10021fa5:	83 b8 14 01 00 00 00 	cmp    DWORD PTR [eax+0x114],0x0
10021fac:	74 1f                	je     0x10021fcd
10021fae:	c7 80 14 01 00 00 00 	mov    DWORD PTR [eax+0x114],0x0
10021fb5:	00 00 00 
10021fb8:	eb 13                	jmp    0x10021fcd
10021fba:	83 b8 14 01 00 00 01 	cmp    DWORD PTR [eax+0x114],0x1
10021fc1:	74 0a                	je     0x10021fcd
10021fc3:	c7 80 14 01 00 00 01 	mov    DWORD PTR [eax+0x114],0x1
10021fca:	00 00 00 
10021fcd:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10021fd0:	f3 0f 10 48 60       	movss  xmm1,DWORD PTR [eax+0x60]
10021fd5:	0f 2f 0d 80 13 1a 10 	comiss xmm1,DWORD PTR ds:0x101a1380
10021fdc:	77 21                	ja     0x10021fff
10021fde:	f3 0f 10 05 60 1f 1a 	movss  xmm0,DWORD PTR ds:0x101a1f60
10021fe5:	10 
10021fe6:	0f 2f c1             	comiss xmm0,xmm1
10021fe9:	77 14                	ja     0x10021fff
10021feb:	51                   	push   ecx
10021fec:	c7 80 4c 02 00 00 00 	mov    DWORD PTR [eax+0x24c],0x0
10021ff3:	00 00 00 
10021ff6:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
10021ffd:	eb 44                	jmp    0x10022043
10021fff:	83 b8 4c 02 00 00 01 	cmp    DWORD PTR [eax+0x24c],0x1
10022006:	75 20                	jne    0x10022028
10022008:	51                   	push   ecx
10022009:	c7 04 24 00 00 70 c2 	mov    DWORD PTR [esp],0xc2700000
10022010:	8b cf                	mov    ecx,edi
10022012:	6a 00                	push   0x0
10022014:	c7 80 4c 02 00 00 05 	mov    DWORD PTR [eax+0x24c],0x5
1002201b:	00 00 00 
1002201e:	e8 4d cb fe ff       	call   0x1000eb70
10022023:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10022026:	dd d8                	fstp   st(0)
10022028:	83 b8 4c 02 00 00 02 	cmp    DWORD PTR [eax+0x24c],0x2
1002202f:	75 1d                	jne    0x1002204e
10022031:	51                   	push   ecx
10022032:	c7 80 4c 02 00 00 05 	mov    DWORD PTR [eax+0x24c],0x5
10022039:	00 00 00 
1002203c:	c7 04 24 00 00 70 42 	mov    DWORD PTR [esp],0x42700000
10022043:	6a 00                	push   0x0
10022045:	8b cf                	mov    ecx,edi
10022047:	e8 24 cb fe ff       	call   0x1000eb70
1002204c:	dd d8                	fstp   st(0)
1002204e:	8b 35 88 31 22 10    	mov    esi,DWORD PTR ds:0x10223188
10022054:	f3 0f 10 06          	movss  xmm0,DWORD PTR [esi]
10022058:	0f 2f 87 04 01 00 00 	comiss xmm0,DWORD PTR [edi+0x104]
1002205f:	0f 86 f1 01 00 00    	jbe    0x10022256
10022065:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10022068:	83 c0 50             	add    eax,0x50
1002206b:	50                   	push   eax
1002206c:	e8 af 72 0f 00       	call   0x10119320
10022071:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
10022074:	83 c4 04             	add    esp,0x4
10022077:	f3 0f 10 1d e8 1d 1a 	movss  xmm3,DWORD PTR ds:0x101a1de8
1002207e:	10 
1002207f:	f3 0f 10 51 20       	movss  xmm2,DWORD PTR [ecx+0x20]
10022084:	f3 0f 10 49 24       	movss  xmm1,DWORD PTR [ecx+0x24]
10022089:	f3 0f 10 41 28       	movss  xmm0,DWORD PTR [ecx+0x28]
1002208e:	f3 0f 59 cb          	mulss  xmm1,xmm3
10022092:	f3 0f 59 c3          	mulss  xmm0,xmm3
10022096:	f3 0f 59 d3          	mulss  xmm2,xmm3
1002209a:	f3 0f 11 44 24 20    	movss  DWORD PTR [esp+0x20],xmm0
100220a0:	8b 44 24 20          	mov    eax,DWORD PTR [esp+0x20]
100220a4:	0f 14 d1             	unpcklps xmm2,xmm1
100220a7:	66 0f d6 51 20       	movq   QWORD PTR [ecx+0x20],xmm2
100220ac:	89 41 28             	mov    DWORD PTR [ecx+0x28],eax
100220af:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
100220b2:	f3 0f 10 51 5c       	movss  xmm2,DWORD PTR [ecx+0x5c]
100220b7:	f3 0f 10 49 60       	movss  xmm1,DWORD PTR [ecx+0x60]
100220bc:	f3 0f 10 41 64       	movss  xmm0,DWORD PTR [ecx+0x64]
100220c1:	f3 0f 59 cb          	mulss  xmm1,xmm3
100220c5:	f3 0f 59 c3          	mulss  xmm0,xmm3
100220c9:	f3 0f 59 d3          	mulss  xmm2,xmm3
100220cd:	f3 0f 11 44 24 20    	movss  DWORD PTR [esp+0x20],xmm0
100220d3:	8b 44 24 20          	mov    eax,DWORD PTR [esp+0x20]
100220d7:	0f 14 d1             	unpcklps xmm2,xmm1
100220da:	66 0f d6 51 5c       	movq   QWORD PTR [ecx+0x5c],xmm2
100220df:	89 41 64             	mov    DWORD PTR [ecx+0x64],eax
100220e2:	8b 77 04             	mov    esi,DWORD PTR [edi+0x4]
100220e5:	f3 0f 10 4e 20       	movss  xmm1,DWORD PTR [esi+0x20]
100220ea:	f3 0f 10 46 24       	movss  xmm0,DWORD PTR [esi+0x24]
100220ef:	f3 0f 59 c0          	mulss  xmm0,xmm0
100220f3:	f3 0f 59 c9          	mulss  xmm1,xmm1
100220f7:	f3 0f 58 c8          	addss  xmm1,xmm0
100220fb:	f3 0f 10 46 28       	movss  xmm0,DWORD PTR [esi+0x28]
10022100:	f3 0f 59 c0          	mulss  xmm0,xmm0
10022104:	f3 0f 58 c8          	addss  xmm1,xmm0
10022108:	0f 5a c1             	cvtps2pd xmm0,xmm1
1002210b:	0f 57 c9             	xorps  xmm1,xmm1
1002210e:	66 0f 2e c8          	ucomisd xmm1,xmm0
10022112:	77 06                	ja     0x1002211a
10022114:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
10022118:	eb 05                	jmp    0x1002211f
1002211a:	e8 71 9d 14 00       	call   0x1016be90
1002211f:	f3 0f 10 1d 18 47 1a 	movss  xmm3,DWORD PTR ds:0x101a4718
10022126:	10 
10022127:	0f 57 c9             	xorps  xmm1,xmm1
1002212a:	f2 0f 5a c8          	cvtsd2ss xmm1,xmm0
1002212e:	0f 2f cb             	comiss xmm1,xmm3
10022131:	76 59                	jbe    0x1002218c
10022133:	0f 57 c0             	xorps  xmm0,xmm0
10022136:	0f 2e c8             	ucomiss xmm1,xmm0
10022139:	f3 0f 10 05 90 13 1a 	movss  xmm0,DWORD PTR ds:0x101a1390
10022140:	10 
10022141:	9f                   	lahf
10022142:	f6 c4 44             	test   ah,0x44
10022145:	7a 08                	jp     0x1002214f
10022147:	0f 57 c9             	xorps  xmm1,xmm1
1002214a:	0f 57 d2             	xorps  xmm2,xmm2
1002214d:	eb 19                	jmp    0x10022168
1002214f:	f3 0f 5e c1          	divss  xmm0,xmm1
10022153:	0f 28 c8             	movaps xmm1,xmm0
10022156:	0f 28 d0             	movaps xmm2,xmm0
10022159:	f3 0f 59 4e 20       	mulss  xmm1,DWORD PTR [esi+0x20]
1002215e:	f3 0f 59 56 24       	mulss  xmm2,DWORD PTR [esi+0x24]
10022163:	f3 0f 59 46 28       	mulss  xmm0,DWORD PTR [esi+0x28]
10022168:	f3 0f 59 cb          	mulss  xmm1,xmm3
1002216c:	f3 0f 59 d3          	mulss  xmm2,xmm3
10022170:	f3 0f 59 c3          	mulss  xmm0,xmm3
10022174:	0f 14 ca             	unpcklps xmm1,xmm2
10022177:	66 0f d6 4e 20       	movq   QWORD PTR [esi+0x20],xmm1
1002217c:	f3 0f 11 44 24 20    	movss  DWORD PTR [esp+0x20],xmm0
10022182:	8b 44 24 20          	mov    eax,DWORD PTR [esp+0x20]
10022186:	89 46 28             	mov    DWORD PTR [esi+0x28],eax
10022189:	8b 77 04             	mov    esi,DWORD PTR [edi+0x4]
1002218c:	f3 0f 10 4e 5c       	movss  xmm1,DWORD PTR [esi+0x5c]
10022191:	f3 0f 10 46 60       	movss  xmm0,DWORD PTR [esi+0x60]
10022196:	f3 0f 59 c0          	mulss  xmm0,xmm0
1002219a:	f3 0f 59 c9          	mulss  xmm1,xmm1
1002219e:	f3 0f 58 c8          	addss  xmm1,xmm0
100221a2:	f3 0f 10 46 64       	movss  xmm0,DWORD PTR [esi+0x64]
100221a7:	f3 0f 59 c0          	mulss  xmm0,xmm0
100221ab:	f3 0f 58 c8          	addss  xmm1,xmm0
100221af:	0f 5a c1             	cvtps2pd xmm0,xmm1
100221b2:	0f 57 c9             	xorps  xmm1,xmm1
100221b5:	66 0f 2e c8          	ucomisd xmm1,xmm0
100221b9:	77 06                	ja     0x100221c1
100221bb:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
100221bf:	eb 05                	jmp    0x100221c6
100221c1:	e8 ca 9c 14 00       	call   0x1016be90
100221c6:	f3 0f 10 1d ec 1e 1a 	movss  xmm3,DWORD PTR ds:0x101a1eec
100221cd:	10 
100221ce:	0f 57 c9             	xorps  xmm1,xmm1
100221d1:	f2 0f 5a c8          	cvtsd2ss xmm1,xmm0
100221d5:	0f 2f cb             	comiss xmm1,xmm3
100221d8:	76 56                	jbe    0x10022230
100221da:	0f 57 c0             	xorps  xmm0,xmm0
100221dd:	0f 2e c8             	ucomiss xmm1,xmm0
100221e0:	f3 0f 10 05 90 13 1a 	movss  xmm0,DWORD PTR ds:0x101a1390
100221e7:	10 
100221e8:	9f                   	lahf
100221e9:	f6 c4 44             	test   ah,0x44
100221ec:	7a 08                	jp     0x100221f6
100221ee:	0f 57 c9             	xorps  xmm1,xmm1
100221f1:	0f 57 d2             	xorps  xmm2,xmm2
100221f4:	eb 19                	jmp    0x1002220f
100221f6:	f3 0f 5e c1          	divss  xmm0,xmm1
100221fa:	0f 28 c8             	movaps xmm1,xmm0
100221fd:	0f 28 d0             	movaps xmm2,xmm0
10022200:	f3 0f 59 4e 5c       	mulss  xmm1,DWORD PTR [esi+0x5c]
10022205:	f3 0f 59 56 60       	mulss  xmm2,DWORD PTR [esi+0x60]
1002220a:	f3 0f 59 46 64       	mulss  xmm0,DWORD PTR [esi+0x64]
1002220f:	f3 0f 59 cb          	mulss  xmm1,xmm3
10022213:	f3 0f 59 d3          	mulss  xmm2,xmm3
10022217:	f3 0f 59 c3          	mulss  xmm0,xmm3
1002221b:	0f 14 ca             	unpcklps xmm1,xmm2
1002221e:	66 0f d6 4e 5c       	movq   QWORD PTR [esi+0x5c],xmm1
10022223:	f3 0f 11 44 24 20    	movss  DWORD PTR [esp+0x20],xmm0
10022229:	8b 44 24 20          	mov    eax,DWORD PTR [esp+0x20]
1002222d:	89 46 64             	mov    DWORD PTR [esi+0x64],eax
10022230:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10022235:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10022239:	0f 5a c0             	cvtps2pd xmm0,xmm0
1002223c:	f2 0f 58 05 f8 1d 1a 	addsd  xmm0,QWORD PTR ds:0x101a1df8
10022243:	10 
10022244:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10022248:	f3 0f 11 87 04 01 00 	movss  DWORD PTR [edi+0x104],xmm0
1002224f:	00 
10022250:	8b 35 88 31 22 10    	mov    esi,DWORD PTR ds:0x10223188
10022256:	f3 0f 10 06          	movss  xmm0,DWORD PTR [esi]
1002225a:	0f 2f 87 00 01 00 00 	comiss xmm0,DWORD PTR [edi+0x100]
10022261:	0f 86 6b 02 00 00    	jbe    0x100224d2
10022267:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1002226a:	0f 57 c9             	xorps  xmm1,xmm1
1002226d:	f3 0f 10 80 68 01 00 	movss  xmm0,DWORD PTR [eax+0x168]
10022274:	00 
10022275:	0f 2e c1             	ucomiss xmm0,xmm1
10022278:	9f                   	lahf
10022279:	f6 c4 44             	test   ah,0x44
1002227c:	0f 8b 50 02 00 00    	jnp    0x100224d2
10022282:	8d 44 24 3c          	lea    eax,[esp+0x3c]
10022286:	8b cf                	mov    ecx,edi
10022288:	50                   	push   eax
10022289:	8d 44 24 1c          	lea    eax,[esp+0x1c]
1002228d:	50                   	push   eax
1002228e:	6a 01                	push   0x1
10022290:	e8 2b c5 fe ff       	call   0x1000e7c0
10022295:	83 ec 08             	sub    esp,0x8
10022298:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3f800000
1002229f:	3f 
100222a0:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100222a7:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
100222ad:	d9 5c 24 14          	fstp   DWORD PTR [esp+0x14]
100222b1:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3f800000
100222b8:	3f 
100222b9:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100222c0:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
100222c6:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100222c9:	83 c4 08             	add    esp,0x8
100222cc:	d9 5c 24 10          	fstp   DWORD PTR [esp+0x10]
100222d0:	f3 0f 10 80 68 01 00 	movss  xmm0,DWORD PTR [eax+0x168]
100222d7:	00 
100222d8:	0f 2e 05 90 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1390
100222df:	9f                   	lahf
100222e0:	f6 c4 44             	test   ah,0x44
100222e3:	7b 11                	jnp    0x100222f6
100222e5:	0f 2e 05 a0 1e 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1ea0
100222ec:	9f                   	lahf
100222ed:	f6 c4 44             	test   ah,0x44
100222f0:	0f 8a a5 00 00 00    	jp     0x1002239b
100222f6:	8d 44 24 18          	lea    eax,[esp+0x18]
100222fa:	50                   	push   eax
100222fb:	e8 80 74 0f 00       	call   0x10119780
10022300:	83 c4 04             	add    esp,0x4
10022303:	83 f8 fd             	cmp    eax,0xfffffffd
10022306:	75 2e                	jne    0x10022336
10022308:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [eax+eax*1+0x0]
1002230f:	00 
10022310:	f3 0f 10 44 24 20    	movss  xmm0,DWORD PTR [esp+0x20]
10022316:	8d 44 24 18          	lea    eax,[esp+0x18]
1002231a:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
10022321:	10 
10022322:	50                   	push   eax
10022323:	f3 0f 11 44 24 24    	movss  DWORD PTR [esp+0x24],xmm0
10022329:	e8 52 74 0f 00       	call   0x10119780
1002232e:	83 c4 04             	add    esp,0x4
10022331:	83 f8 fd             	cmp    eax,0xfffffffd
10022334:	74 da                	je     0x10022310
10022336:	6a 00                	push   0x0
10022338:	6a 00                	push   0x0
1002233a:	ff 35 44 66 22 10    	push   DWORD PTR ds:0x10226644
10022340:	6a 02                	push   0x2
10022342:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
10022348:	f3 0f 10 44 24 28    	movss  xmm0,DWORD PTR [esp+0x28]
1002234e:	83 c4 0c             	add    esp,0xc
10022351:	f3 0f 58 44 24 10    	addss  xmm0,DWORD PTR [esp+0x10]
10022357:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1002235c:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
10022362:	f3 0f 10 44 24 20    	movss  xmm0,DWORD PTR [esp+0x20]
10022368:	f3 0f 58 44 24 14    	addss  xmm0,DWORD PTR [esp+0x14]
1002236e:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10022373:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
10022379:	f3 0f 10 44 24 24    	movss  xmm0,DWORD PTR [esp+0x24]
1002237f:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10022384:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
1002238a:	6a 0a                	push   0xa
1002238c:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
10022392:	83 c4 08             	add    esp,0x8
10022395:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
1002239b:	83 ec 08             	sub    esp,0x8
1002239e:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3f800000
100223a5:	3f 
100223a6:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100223ad:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
100223b3:	d9 5c 24 14          	fstp   DWORD PTR [esp+0x14]
100223b7:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3f800000
100223be:	3f 
100223bf:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100223c6:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
100223cc:	83 c4 08             	add    esp,0x8
100223cf:	8d 44 24 3c          	lea    eax,[esp+0x3c]
100223d3:	8b cf                	mov    ecx,edi
100223d5:	d9 5c 24 10          	fstp   DWORD PTR [esp+0x10]
100223d9:	50                   	push   eax
100223da:	8d 44 24 1c          	lea    eax,[esp+0x1c]
100223de:	50                   	push   eax
100223df:	6a 02                	push   0x2
100223e1:	e8 da c3 fe ff       	call   0x1000e7c0
100223e6:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100223e9:	f3 0f 10 80 68 01 00 	movss  xmm0,DWORD PTR [eax+0x168]
100223f0:	00 
100223f1:	0f 2e 05 80 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1380
100223f8:	9f                   	lahf
100223f9:	f6 c4 44             	test   ah,0x44
100223fc:	7b 11                	jnp    0x1002240f
100223fe:	0f 2e 05 a0 1e 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1ea0
10022405:	9f                   	lahf
10022406:	f6 c4 44             	test   ah,0x44
10022409:	0f 8a 9d 00 00 00    	jp     0x100224ac
1002240f:	8d 44 24 18          	lea    eax,[esp+0x18]
10022413:	50                   	push   eax
10022414:	e8 67 73 0f 00       	call   0x10119780
10022419:	83 c4 04             	add    esp,0x4
1002241c:	83 f8 fd             	cmp    eax,0xfffffffd
1002241f:	75 26                	jne    0x10022447
10022421:	f3 0f 10 44 24 20    	movss  xmm0,DWORD PTR [esp+0x20]
10022427:	8d 44 24 18          	lea    eax,[esp+0x18]
1002242b:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
10022432:	10 
10022433:	50                   	push   eax
10022434:	f3 0f 11 44 24 24    	movss  DWORD PTR [esp+0x24],xmm0
1002243a:	e8 41 73 0f 00       	call   0x10119780
1002243f:	83 c4 04             	add    esp,0x4
10022442:	83 f8 fd             	cmp    eax,0xfffffffd
10022445:	74 da                	je     0x10022421
10022447:	6a 00                	push   0x0
10022449:	6a 00                	push   0x0
1002244b:	ff 35 44 66 22 10    	push   DWORD PTR ds:0x10226644
10022451:	6a 02                	push   0x2
10022453:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
10022459:	f3 0f 10 44 24 28    	movss  xmm0,DWORD PTR [esp+0x28]
1002245f:	83 c4 0c             	add    esp,0xc
10022462:	f3 0f 58 44 24 10    	addss  xmm0,DWORD PTR [esp+0x10]
10022468:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1002246d:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
10022473:	f3 0f 10 44 24 20    	movss  xmm0,DWORD PTR [esp+0x20]
10022479:	f3 0f 58 44 24 14    	addss  xmm0,DWORD PTR [esp+0x14]
1002247f:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10022484:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
1002248a:	f3 0f 10 44 24 24    	movss  xmm0,DWORD PTR [esp+0x24]
10022490:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10022495:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
1002249b:	6a 0a                	push   0xa
1002249d:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
100224a3:	83 c4 08             	add    esp,0x8
100224a6:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100224ac:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100224b1:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100224b5:	0f 5a c0             	cvtps2pd xmm0,xmm0
100224b8:	f2 0f 58 05 f8 1d 1a 	addsd  xmm0,QWORD PTR ds:0x101a1df8
100224bf:	10 
100224c0:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
100224c4:	f3 0f 11 87 00 01 00 	movss  DWORD PTR [edi+0x100],xmm0
100224cb:	00 
100224cc:	8b 35 88 31 22 10    	mov    esi,DWORD PTR ds:0x10223188
100224d2:	f3 0f 10 06          	movss  xmm0,DWORD PTR [esi]
100224d6:	0f 2f 87 0c 01 00 00 	comiss xmm0,DWORD PTR [edi+0x10c]
100224dd:	0f 86 2d 01 00 00    	jbe    0x10022610
100224e3:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100224e6:	f3 0f 10 48 24       	movss  xmm1,DWORD PTR [eax+0x24]
100224eb:	f3 0f 10 50 20       	movss  xmm2,DWORD PTR [eax+0x20]
100224f0:	f3 0f 10 40 28       	movss  xmm0,DWORD PTR [eax+0x28]
100224f5:	f3 0f 59 d2          	mulss  xmm2,xmm2
100224f9:	f3 0f 59 c9          	mulss  xmm1,xmm1
100224fd:	f3 0f 59 c0          	mulss  xmm0,xmm0
10022501:	f3 0f 58 d1          	addss  xmm2,xmm1
10022505:	0f 57 c9             	xorps  xmm1,xmm1
10022508:	f3 0f 58 d0          	addss  xmm2,xmm0
1002250c:	0f 5a c2             	cvtps2pd xmm0,xmm2
1002250f:	66 0f 2e c8          	ucomisd xmm1,xmm0
10022513:	77 06                	ja     0x1002251b
10022515:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
10022519:	eb 05                	jmp    0x10022520
1002251b:	e8 70 99 14 00       	call   0x1016be90
10022520:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
10022524:	0f 2f 05 e0 1e 1a 10 	comiss xmm0,DWORD PTR ds:0x101a1ee0
1002252b:	0f 86 be 00 00 00    	jbe    0x100225ef
10022531:	be 03 00 00 00       	mov    esi,0x3
10022536:	66 66 0f 1f 84 00 00 	data16 nop WORD PTR [eax+eax*1+0x0]
1002253d:	00 00 00 
10022540:	83 ec 08             	sub    esp,0x8
10022543:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x40800000
1002254a:	40 
1002254b:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
10022552:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
10022558:	d9 5c 24 18          	fstp   DWORD PTR [esp+0x18]
1002255c:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x40800000
10022563:	40 
10022564:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
1002256b:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
10022571:	6a 00                	push   0x0
10022573:	6a 00                	push   0x0
10022575:	ff 35 44 66 22 10    	push   DWORD PTR ds:0x10226644
1002257b:	d9 5c 24 20          	fstp   DWORD PTR [esp+0x20]
1002257f:	6a 02                	push   0x2
10022581:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
10022587:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1002258a:	83 c4 14             	add    esp,0x14
1002258d:	f3 0f 10 40 08       	movss  xmm0,DWORD PTR [eax+0x8]
10022592:	f3 0f 58 44 24 14    	addss  xmm0,DWORD PTR [esp+0x14]
10022598:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1002259d:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
100225a3:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100225a6:	f3 0f 10 40 0c       	movss  xmm0,DWORD PTR [eax+0xc]
100225ab:	f3 0f 58 44 24 10    	addss  xmm0,DWORD PTR [esp+0x10]
100225b1:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100225b6:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
100225bc:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100225bf:	f3 0f 10 40 10       	movss  xmm0,DWORD PTR [eax+0x10]
100225c4:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100225c9:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
100225cf:	6a 3c                	push   0x3c
100225d1:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
100225d7:	83 c4 08             	add    esp,0x8
100225da:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100225e0:	83 ee 01             	sub    esi,0x1
100225e3:	0f 85 57 ff ff ff    	jne    0x10022540
100225e9:	8b 35 88 31 22 10    	mov    esi,DWORD PTR ds:0x10223188
100225ef:	f3 0f 10 06          	movss  xmm0,DWORD PTR [esi]
100225f3:	0f 5a c0             	cvtps2pd xmm0,xmm0
100225f6:	f2 0f 58 05 18 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e18
100225fd:	10 
100225fe:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10022602:	f3 0f 11 87 0c 01 00 	movss  DWORD PTR [edi+0x10c],xmm0
10022609:	00 
1002260a:	8b 35 88 31 22 10    	mov    esi,DWORD PTR ds:0x10223188
10022610:	f3 0f 10 06          	movss  xmm0,DWORD PTR [esi]
10022614:	0f 2f 87 08 01 00 00 	comiss xmm0,DWORD PTR [edi+0x108]
1002261b:	76 3d                	jbe    0x1002265a
1002261d:	68 10 a6 1a 10       	push   0x101aa610
10022622:	8b cf                	mov    ecx,edi
10022624:	e8 87 c3 fe ff       	call   0x1000e9b0
10022629:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
1002262c:	39 81 2c 01 00 00    	cmp    DWORD PTR [ecx+0x12c],eax
10022632:	74 26                	je     0x1002265a
10022634:	68 10 a6 1a 10       	push   0x101aa610
10022639:	8b cf                	mov    ecx,edi
1002263b:	e8 f0 0a 00 00       	call   0x10023130
10022640:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10022643:	c7 80 48 02 00 00 00 	mov    DWORD PTR [eax+0x248],0x0
1002264a:	00 00 00 
1002264d:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10022650:	c7 80 68 01 00 00 00 	mov    DWORD PTR [eax+0x168],0x0
10022657:	00 00 00 
1002265a:	8b 07                	mov    eax,DWORD PTR [edi]
1002265c:	51                   	push   ecx
1002265d:	8b cf                	mov    ecx,edi
1002265f:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
10022666:	ff 50 08             	call   DWORD PTR [eax+0x8]
10022669:	f3 0f 10 44 24 14    	movss  xmm0,DWORD PTR [esp+0x14]
1002266f:	51                   	push   ecx
10022670:	8b cf                	mov    ecx,edi
10022672:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10022677:	e8 74 bf fe ff       	call   0x1000e5f0
1002267c:	5f                   	pop    edi
1002267d:	5e                   	pop    esi
1002267e:	5b                   	pop    ebx
1002267f:	8b e5                	mov    esp,ebp
10022681:	5d                   	pop    ebp
10022682:	c3                   	ret
