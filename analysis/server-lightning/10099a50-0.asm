
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10099a50 <.text+0x98a50>:
10099a50:	55                   	push   ebp
10099a51:	8b ec                	mov    ebp,esp
10099a53:	83 e4 f8             	and    esp,0xfffffff8
10099a56:	81 ec c8 00 00 00    	sub    esp,0xc8
10099a5c:	56                   	push   esi
10099a5d:	57                   	push   edi
10099a5e:	8b f1                	mov    esi,ecx
10099a60:	33 ff                	xor    edi,edi
10099a62:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10099a65:	83 ec 08             	sub    esp,0x8
10099a68:	f3 0f 10 40 08       	movss  xmm0,DWORD PTR [eax+0x8]
10099a6d:	f3 0f 11 44 24 20    	movss  DWORD PTR [esp+0x20],xmm0
10099a73:	f3 0f 10 40 0c       	movss  xmm0,DWORD PTR [eax+0xc]
10099a78:	f3 0f 11 44 24 24    	movss  DWORD PTR [esp+0x24],xmm0
10099a7e:	f3 0f 10 40 10       	movss  xmm0,DWORD PTR [eax+0x10]
10099a83:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3f800000
10099a8a:	3f 
10099a8b:	f3 0f 11 44 24 28    	movss  DWORD PTR [esp+0x28],xmm0
10099a91:	c7 04 24 00 00 80 bf 	mov    DWORD PTR [esp],0xbf800000
10099a98:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
10099a9e:	d9 5c 24 38          	fstp   DWORD PTR [esp+0x38]
10099aa2:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3f800000
10099aa9:	3f 
10099aaa:	c7 04 24 00 00 80 bf 	mov    DWORD PTR [esp],0xbf800000
10099ab1:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
10099ab7:	d9 5c 24 3c          	fstp   DWORD PTR [esp+0x3c]
10099abb:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3f800000
10099ac2:	3f 
10099ac3:	c7 04 24 00 00 80 bf 	mov    DWORD PTR [esp],0xbf800000
10099aca:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
10099ad0:	f3 0f 10 44 24 3c    	movss  xmm0,DWORD PTR [esp+0x3c]
10099ad6:	83 c4 08             	add    esp,0x8
10099ad9:	f3 0f 10 54 24 30    	movss  xmm2,DWORD PTR [esp+0x30]
10099adf:	0f 28 c8             	movaps xmm1,xmm0
10099ae2:	f3 0f 59 c8          	mulss  xmm1,xmm0
10099ae6:	f3 0f 11 44 24 0c    	movss  DWORD PTR [esp+0xc],xmm0
10099aec:	0f 28 c2             	movaps xmm0,xmm2
10099aef:	f3 0f 59 c2          	mulss  xmm0,xmm2
10099af3:	d9 5c 24 38          	fstp   DWORD PTR [esp+0x38]
10099af7:	f3 0f 11 54 24 10    	movss  DWORD PTR [esp+0x10],xmm2
10099afd:	f3 0f 10 54 24 38    	movss  xmm2,DWORD PTR [esp+0x38]
10099b03:	f3 0f 58 c8          	addss  xmm1,xmm0
10099b07:	0f 28 c2             	movaps xmm0,xmm2
10099b0a:	f3 0f 11 54 24 14    	movss  DWORD PTR [esp+0x14],xmm2
10099b10:	f3 0f 59 c2          	mulss  xmm0,xmm2
10099b14:	f3 0f 58 c8          	addss  xmm1,xmm0
10099b18:	0f 5a c1             	cvtps2pd xmm0,xmm1
10099b1b:	0f 57 c9             	xorps  xmm1,xmm1
10099b1e:	66 0f 2e c8          	ucomisd xmm1,xmm0
10099b22:	77 06                	ja     0x10099b2a
10099b24:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
10099b28:	eb 05                	jmp    0x10099b2f
10099b2a:	e8 61 23 0d 00       	call   0x1016be90
10099b2f:	0f 57 c9             	xorps  xmm1,xmm1
10099b32:	f2 0f 5a c8          	cvtsd2ss xmm1,xmm0
10099b36:	0f 57 c0             	xorps  xmm0,xmm0
10099b39:	0f 2e c8             	ucomiss xmm1,xmm0
10099b3c:	9f                   	lahf
10099b3d:	f6 c4 44             	test   ah,0x44
10099b40:	7a 10                	jp     0x10099b52
10099b42:	f3 0f 10 25 90 13 1a 	movss  xmm4,DWORD PTR ds:0x101a1390
10099b49:	10 
10099b4a:	0f 57 d2             	xorps  xmm2,xmm2
10099b4d:	0f 57 db             	xorps  xmm3,xmm3
10099b50:	eb 2a                	jmp    0x10099b7c
10099b52:	f3 0f 10 05 90 13 1a 	movss  xmm0,DWORD PTR ds:0x101a1390
10099b59:	10 
10099b5a:	f3 0f 5e c1          	divss  xmm0,xmm1
10099b5e:	f3 0f 10 54 24 10    	movss  xmm2,DWORD PTR [esp+0x10]
10099b64:	f3 0f 10 5c 24 0c    	movss  xmm3,DWORD PTR [esp+0xc]
10099b6a:	f3 0f 10 64 24 14    	movss  xmm4,DWORD PTR [esp+0x14]
10099b70:	f3 0f 59 d0          	mulss  xmm2,xmm0
10099b74:	f3 0f 59 d8          	mulss  xmm3,xmm0
10099b78:	f3 0f 59 e0          	mulss  xmm4,xmm0
10099b7c:	f3 0f 10 8e 0c 01 00 	movss  xmm1,DWORD PTR [esi+0x10c]
10099b83:	00 
10099b84:	8d 84 24 98 00 00 00 	lea    eax,[esp+0x98]
10099b8b:	0f 28 c2             	movaps xmm0,xmm2
10099b8e:	f3 0f 11 64 24 14    	movss  DWORD PTR [esp+0x14],xmm4
10099b94:	f3 0f 59 c1          	mulss  xmm0,xmm1
10099b98:	50                   	push   eax
10099b99:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10099b9c:	f3 0f 11 5c 24 10    	movss  DWORD PTR [esp+0x10],xmm3
10099ba2:	f3 0f 58 44 24 1c    	addss  xmm0,DWORD PTR [esp+0x1c]
10099ba8:	f3 0f 11 54 24 14    	movss  DWORD PTR [esp+0x14],xmm2
10099bae:	f3 0f 11 44 24 4c    	movss  DWORD PTR [esp+0x4c],xmm0
10099bb4:	0f 28 c3             	movaps xmm0,xmm3
10099bb7:	f3 0f 59 c1          	mulss  xmm0,xmm1
10099bbb:	f3 0f 58 44 24 20    	addss  xmm0,DWORD PTR [esp+0x20]
10099bc1:	f3 0f 11 44 24 50    	movss  DWORD PTR [esp+0x50],xmm0
10099bc7:	0f 28 c4             	movaps xmm0,xmm4
10099bca:	f3 0f 59 c1          	mulss  xmm0,xmm1
10099bce:	f3 0f 58 44 24 24    	addss  xmm0,DWORD PTR [esp+0x24]
10099bd4:	f3 0f 11 44 24 54    	movss  DWORD PTR [esp+0x54],xmm0
10099bda:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10099be0:	8d 44 24 50          	lea    eax,[esp+0x50]
10099be4:	6a 01                	push   0x1
10099be6:	50                   	push   eax
10099be7:	8d 44 24 28          	lea    eax,[esp+0x28]
10099beb:	50                   	push   eax
10099bec:	e8 0f 0c 08 00       	call   0x1011a800
10099bf1:	f3 0f 10 84 24 bc 00 	movss  xmm0,DWORD PTR [esp+0xbc]
10099bf8:	00 00 
10099bfa:	83 c4 14             	add    esp,0x14
10099bfd:	0f 2e 05 90 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1390
10099c04:	9f                   	lahf
10099c05:	f6 c4 44             	test   ah,0x44
10099c08:	0f 8b 52 02 00 00    	jnp    0x10099e60
10099c0e:	66 90                	xchg   ax,ax
10099c10:	83 ec 08             	sub    esp,0x8
10099c13:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3f800000
10099c1a:	3f 
10099c1b:	c7 04 24 00 00 80 bf 	mov    DWORD PTR [esp],0xbf800000
10099c22:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
10099c28:	d9 5c 24 44          	fstp   DWORD PTR [esp+0x44]
10099c2c:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3f800000
10099c33:	3f 
10099c34:	c7 04 24 00 00 80 bf 	mov    DWORD PTR [esp],0xbf800000
10099c3b:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
10099c41:	d9 5c 24 48          	fstp   DWORD PTR [esp+0x48]
10099c45:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3f800000
10099c4c:	3f 
10099c4d:	c7 04 24 00 00 80 bf 	mov    DWORD PTR [esp],0xbf800000
10099c54:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
10099c5a:	f3 0f 10 5c 24 48    	movss  xmm3,DWORD PTR [esp+0x48]
10099c60:	83 c4 08             	add    esp,0x8
10099c63:	f3 0f 10 54 24 3c    	movss  xmm2,DWORD PTR [esp+0x3c]
10099c69:	0f 28 cb             	movaps xmm1,xmm3
10099c6c:	f3 0f 59 4c 24 0c    	mulss  xmm1,DWORD PTR [esp+0xc]
10099c72:	0f 28 c2             	movaps xmm0,xmm2
10099c75:	f3 0f 59 44 24 10    	mulss  xmm0,DWORD PTR [esp+0x10]
10099c7b:	d9 5c 24 44          	fstp   DWORD PTR [esp+0x44]
10099c7f:	f3 0f 10 64 24 44    	movss  xmm4,DWORD PTR [esp+0x44]
10099c85:	f3 0f 58 c8          	addss  xmm1,xmm0
10099c89:	f3 0f 11 5c 24 28    	movss  DWORD PTR [esp+0x28],xmm3
10099c8f:	0f 28 c4             	movaps xmm0,xmm4
10099c92:	f3 0f 11 54 24 24    	movss  DWORD PTR [esp+0x24],xmm2
10099c98:	f3 0f 59 44 24 14    	mulss  xmm0,DWORD PTR [esp+0x14]
10099c9e:	f3 0f 11 64 24 2c    	movss  DWORD PTR [esp+0x2c],xmm4
10099ca4:	f3 0f 58 c8          	addss  xmm1,xmm0
10099ca8:	0f 57 c0             	xorps  xmm0,xmm0
10099cab:	0f 2f c8             	comiss xmm1,xmm0
10099cae:	0f 87 5c ff ff ff    	ja     0x10099c10
10099cb4:	0f 28 cb             	movaps xmm1,xmm3
10099cb7:	0f 28 c2             	movaps xmm0,xmm2
10099cba:	f3 0f 59 c2          	mulss  xmm0,xmm2
10099cbe:	f3 0f 59 cb          	mulss  xmm1,xmm3
10099cc2:	f3 0f 58 c8          	addss  xmm1,xmm0
10099cc6:	0f 28 c4             	movaps xmm0,xmm4
10099cc9:	f3 0f 59 c4          	mulss  xmm0,xmm4
10099ccd:	f3 0f 58 c8          	addss  xmm1,xmm0
10099cd1:	0f 5a c1             	cvtps2pd xmm0,xmm1
10099cd4:	0f 57 c9             	xorps  xmm1,xmm1
10099cd7:	66 0f 2e c8          	ucomisd xmm1,xmm0
10099cdb:	77 06                	ja     0x10099ce3
10099cdd:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
10099ce1:	eb 05                	jmp    0x10099ce8
10099ce3:	e8 a8 21 0d 00       	call   0x1016be90
10099ce8:	0f 57 c9             	xorps  xmm1,xmm1
10099ceb:	f2 0f 5a c8          	cvtsd2ss xmm1,xmm0
10099cef:	0f 57 c0             	xorps  xmm0,xmm0
10099cf2:	0f 2e c8             	ucomiss xmm1,xmm0
10099cf5:	9f                   	lahf
10099cf6:	f6 c4 44             	test   ah,0x44
10099cf9:	7a 10                	jp     0x10099d0b
10099cfb:	f3 0f 10 1d 90 13 1a 	movss  xmm3,DWORD PTR ds:0x101a1390
10099d02:	10 
10099d03:	0f 57 c9             	xorps  xmm1,xmm1
10099d06:	0f 57 d2             	xorps  xmm2,xmm2
10099d09:	eb 2a                	jmp    0x10099d35
10099d0b:	f3 0f 10 05 90 13 1a 	movss  xmm0,DWORD PTR ds:0x101a1390
10099d12:	10 
10099d13:	f3 0f 5e c1          	divss  xmm0,xmm1
10099d17:	f3 0f 10 4c 24 24    	movss  xmm1,DWORD PTR [esp+0x24]
10099d1d:	f3 0f 10 54 24 28    	movss  xmm2,DWORD PTR [esp+0x28]
10099d23:	f3 0f 10 5c 24 2c    	movss  xmm3,DWORD PTR [esp+0x2c]
10099d29:	f3 0f 59 c8          	mulss  xmm1,xmm0
10099d2d:	f3 0f 59 d0          	mulss  xmm2,xmm0
10099d31:	f3 0f 59 d8          	mulss  xmm3,xmm0
10099d35:	f3 0f 10 86 0c 01 00 	movss  xmm0,DWORD PTR [esi+0x10c]
10099d3c:	00 
10099d3d:	8d 44 24 60          	lea    eax,[esp+0x60]
10099d41:	f3 0f 59 c8          	mulss  xmm1,xmm0
10099d45:	50                   	push   eax
10099d46:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10099d49:	f3 0f 59 d0          	mulss  xmm2,xmm0
10099d4d:	f3 0f 58 4c 24 1c    	addss  xmm1,DWORD PTR [esp+0x1c]
10099d53:	f3 0f 59 d8          	mulss  xmm3,xmm0
10099d57:	f3 0f 58 54 24 20    	addss  xmm2,DWORD PTR [esp+0x20]
10099d5d:	f3 0f 58 5c 24 24    	addss  xmm3,DWORD PTR [esp+0x24]
10099d63:	f3 0f 11 4c 24 58    	movss  DWORD PTR [esp+0x58],xmm1
10099d69:	f3 0f 11 54 24 5c    	movss  DWORD PTR [esp+0x5c],xmm2
10099d6f:	f3 0f 11 5c 24 60    	movss  DWORD PTR [esp+0x60],xmm3
10099d75:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10099d7b:	8d 44 24 5c          	lea    eax,[esp+0x5c]
10099d7f:	6a 01                	push   0x1
10099d81:	50                   	push   eax
10099d82:	8d 44 24 28          	lea    eax,[esp+0x28]
10099d86:	50                   	push   eax
10099d87:	e8 74 0a 08 00       	call   0x1011a800
10099d8c:	f3 0f 10 84 24 84 00 	movss  xmm0,DWORD PTR [esp+0x84]
10099d93:	00 00 
10099d95:	83 c4 14             	add    esp,0x14
10099d98:	0f 2e 05 90 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1390
10099d9f:	9f                   	lahf
10099da0:	f6 c4 44             	test   ah,0x44
10099da3:	0f 8b b7 00 00 00    	jnp    0x10099e60
10099da9:	f3 0f 10 8c 24 ac 00 	movss  xmm1,DWORD PTR [esp+0xac]
10099db0:	00 00 
10099db2:	f3 0f 10 94 24 b0 00 	movss  xmm2,DWORD PTR [esp+0xb0]
10099db9:	00 00 
10099dbb:	f3 0f 5c 54 24 78    	subss  xmm2,DWORD PTR [esp+0x78]
10099dc1:	f3 0f 5c 4c 24 74    	subss  xmm1,DWORD PTR [esp+0x74]
10099dc7:	f3 0f 10 84 24 b4 00 	movss  xmm0,DWORD PTR [esp+0xb4]
10099dce:	00 00 
10099dd0:	f3 0f 5c 44 24 7c    	subss  xmm0,DWORD PTR [esp+0x7c]
10099dd6:	f3 0f 59 d2          	mulss  xmm2,xmm2
10099dda:	f3 0f 59 c9          	mulss  xmm1,xmm1
10099dde:	f3 0f 59 c0          	mulss  xmm0,xmm0
10099de2:	f3 0f 58 d1          	addss  xmm2,xmm1
10099de6:	0f 57 c9             	xorps  xmm1,xmm1
10099de9:	f3 0f 58 d0          	addss  xmm2,xmm0
10099ded:	0f 5a c2             	cvtps2pd xmm0,xmm2
10099df0:	66 0f 2e c8          	ucomisd xmm1,xmm0
10099df4:	77 06                	ja     0x10099dfc
10099df6:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
10099dfa:	eb 05                	jmp    0x10099e01
10099dfc:	e8 8f 20 0d 00       	call   0x1016be90
10099e01:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
10099e05:	0f 57 c9             	xorps  xmm1,xmm1
10099e08:	f3 0f 5a c8          	cvtss2sd xmm1,xmm0
10099e0c:	f3 0f 10 86 0c 01 00 	movss  xmm0,DWORD PTR [esi+0x10c]
10099e13:	00 
10099e14:	0f 5a c0             	cvtps2pd xmm0,xmm0
10099e17:	f2 0f 59 05 f8 1d 1a 	mulsd  xmm0,QWORD PTR ds:0x101a1df8
10099e1e:	10 
10099e1f:	66 0f 2f c1          	comisd xmm0,xmm1
10099e23:	77 3b                	ja     0x10099e60
10099e25:	8d 44 24 60          	lea    eax,[esp+0x60]
10099e29:	50                   	push   eax
10099e2a:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10099e2d:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10099e33:	8d 44 24 7c          	lea    eax,[esp+0x7c]
10099e37:	6a 01                	push   0x1
10099e39:	50                   	push   eax
10099e3a:	8d 84 24 bc 00 00 00 	lea    eax,[esp+0xbc]
10099e41:	50                   	push   eax
10099e42:	e8 b9 09 08 00       	call   0x1011a800
10099e47:	f3 0f 10 84 24 84 00 	movss  xmm0,DWORD PTR [esp+0x84]
10099e4e:	00 00 
10099e50:	83 c4 14             	add    esp,0x14
10099e53:	0f 2e 05 90 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1390
10099e5a:	9f                   	lahf
10099e5b:	f6 c4 44             	test   ah,0x44
10099e5e:	7b 10                	jnp    0x10099e70
10099e60:	47                   	inc    edi
10099e61:	83 ff 0a             	cmp    edi,0xa
10099e64:	0f 8c f8 fb ff ff    	jl     0x10099a62
10099e6a:	5f                   	pop    edi
10099e6b:	5e                   	pop    esi
10099e6c:	8b e5                	mov    esp,ebp
10099e6e:	5d                   	pop    ebp
10099e6f:	c3                   	ret
10099e70:	8d 44 24 74          	lea    eax,[esp+0x74]
10099e74:	8b ce                	mov    ecx,esi
10099e76:	50                   	push   eax
10099e77:	8d 84 24 b0 00 00 00 	lea    eax,[esp+0xb0]
10099e7e:	50                   	push   eax
10099e7f:	e8 fc 00 01 00       	call   0x100a9f80
10099e84:	5f                   	pop    edi
10099e85:	5e                   	pop    esi
10099e86:	8b e5                	mov    esp,ebp
10099e88:	5d                   	pop    ebp
10099e89:	c3                   	ret
