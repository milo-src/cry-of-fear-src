
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10109a20 <.text+0x108a20>:
10109a20:	55                   	push   ebp
10109a21:	8b ec                	mov    ebp,esp
10109a23:	83 e4 f8             	and    esp,0xfffffff8
10109a26:	83 ec 54             	sub    esp,0x54
10109a29:	53                   	push   ebx
10109a2a:	8b 5d 0c             	mov    ebx,DWORD PTR [ebp+0xc]
10109a2d:	56                   	push   esi
10109a2e:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10109a31:	57                   	push   edi
10109a32:	8b f9                	mov    edi,ecx
10109a34:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
10109a37:	f3 0f 10 81 68 01 00 	movss  xmm0,DWORD PTR [ecx+0x168]
10109a3e:	00 
10109a3f:	0f 2e 05 70 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1370
10109a46:	9f                   	lahf
10109a47:	f6 c4 44             	test   ah,0x44
10109a4a:	7b 63                	jnp    0x10109aaf
10109a4c:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10109a4f:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
10109a52:	f3 0f 10 48 08       	movss  xmm1,DWORD PTR [eax+0x8]
10109a57:	f3 0f 10 50 0c       	movss  xmm2,DWORD PTR [eax+0xc]
10109a5c:	f3 0f 5c 51 0c       	subss  xmm2,DWORD PTR [ecx+0xc]
10109a61:	f3 0f 5c 49 08       	subss  xmm1,DWORD PTR [ecx+0x8]
10109a66:	f3 0f 10 40 10       	movss  xmm0,DWORD PTR [eax+0x10]
10109a6b:	f3 0f 5c 41 10       	subss  xmm0,DWORD PTR [ecx+0x10]
10109a70:	f3 0f 59 d2          	mulss  xmm2,xmm2
10109a74:	f3 0f 59 c9          	mulss  xmm1,xmm1
10109a78:	f3 0f 59 c0          	mulss  xmm0,xmm0
10109a7c:	f3 0f 58 d1          	addss  xmm2,xmm1
10109a80:	0f 57 c9             	xorps  xmm1,xmm1
10109a83:	f3 0f 58 d0          	addss  xmm2,xmm0
10109a87:	0f 5a c2             	cvtps2pd xmm0,xmm2
10109a8a:	66 0f 2e c8          	ucomisd xmm1,xmm0
10109a8e:	77 06                	ja     0x10109a96
10109a90:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
10109a94:	eb 05                	jmp    0x10109a9b
10109a96:	e8 f5 23 06 00       	call   0x1016be90
10109a9b:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
10109a9e:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
10109aa2:	0f 2f 81 68 01 00 00 	comiss xmm0,DWORD PTR [ecx+0x168]
10109aa9:	0f 87 6e 01 00 00    	ja     0x10109c1d
10109aaf:	f3 0f 10 05 cc 13 1a 	movss  xmm0,DWORD PTR ds:0x101a13cc
10109ab6:	10 
10109ab7:	0f 2f 81 b4 01 00 00 	comiss xmm0,DWORD PTR [ecx+0x1b4]
10109abe:	0f 86 fe 00 00 00    	jbe    0x10109bc2
10109ac4:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10109ac7:	f3 0f 10 81 64 01 00 	movss  xmm0,DWORD PTR [ecx+0x164]
10109ace:	00 
10109acf:	83 c0 50             	add    eax,0x50
10109ad2:	50                   	push   eax
10109ad3:	f3 0f 11 44 24 1c    	movss  DWORD PTR [esp+0x1c],xmm0
10109ad9:	e8 42 f8 00 00       	call   0x10119320
10109ade:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
10109ae1:	83 c4 04             	add    esp,0x4
10109ae4:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10109ae7:	f3 0f 10 40 08       	movss  xmm0,DWORD PTR [eax+0x8]
10109aec:	f3 0f 5c 41 08       	subss  xmm0,DWORD PTR [ecx+0x8]
10109af1:	f3 0f 10 50 0c       	movss  xmm2,DWORD PTR [eax+0xc]
10109af6:	f3 0f 5c 51 0c       	subss  xmm2,DWORD PTR [ecx+0xc]
10109afb:	0f 28 c8             	movaps xmm1,xmm0
10109afe:	f3 0f 11 44 24 10    	movss  DWORD PTR [esp+0x10],xmm0
10109b04:	f3 0f 59 c8          	mulss  xmm1,xmm0
10109b08:	0f 28 c2             	movaps xmm0,xmm2
10109b0b:	f3 0f 11 54 24 14    	movss  DWORD PTR [esp+0x14],xmm2
10109b11:	f3 0f 59 c2          	mulss  xmm0,xmm2
10109b15:	f3 0f 58 c8          	addss  xmm1,xmm0
10109b19:	0f 5a c1             	cvtps2pd xmm0,xmm1
10109b1c:	0f 57 c9             	xorps  xmm1,xmm1
10109b1f:	66 0f 2e c8          	ucomisd xmm1,xmm0
10109b23:	77 06                	ja     0x10109b2b
10109b25:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
10109b29:	eb 05                	jmp    0x10109b30
10109b2b:	e8 60 23 06 00       	call   0x1016be90
10109b30:	0f 57 d2             	xorps  xmm2,xmm2
10109b33:	0f 57 c9             	xorps  xmm1,xmm1
10109b36:	f2 0f 5a d0          	cvtsd2ss xmm2,xmm0
10109b3a:	0f 2e d1             	ucomiss xmm2,xmm1
10109b3d:	9f                   	lahf
10109b3e:	f6 c4 44             	test   ah,0x44
10109b41:	7a 05                	jp     0x10109b48
10109b43:	0f 57 c0             	xorps  xmm0,xmm0
10109b46:	eb 1b                	jmp    0x10109b63
10109b48:	f3 0f 10 05 90 13 1a 	movss  xmm0,DWORD PTR ds:0x101a1390
10109b4f:	10 
10109b50:	f3 0f 5e c2          	divss  xmm0,xmm2
10109b54:	0f 28 c8             	movaps xmm1,xmm0
10109b57:	f3 0f 59 44 24 14    	mulss  xmm0,DWORD PTR [esp+0x14]
10109b5d:	f3 0f 59 4c 24 10    	mulss  xmm1,DWORD PTR [esp+0x10]
10109b63:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10109b68:	f3 0f 10 50 2c       	movss  xmm2,DWORD PTR [eax+0x2c]
10109b6d:	f3 0f 59 d0          	mulss  xmm2,xmm0
10109b71:	f3 0f 10 40 28       	movss  xmm0,DWORD PTR [eax+0x28]
10109b76:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10109b79:	f3 0f 59 c1          	mulss  xmm0,xmm1
10109b7d:	f3 0f 58 d0          	addss  xmm2,xmm0
10109b81:	f3 0f 10 80 b4 01 00 	movss  xmm0,DWORD PTR [eax+0x1b4]
10109b88:	00 
10109b89:	0f 2e 05 d0 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a13d0
10109b90:	f3 0f 11 54 24 14    	movss  DWORD PTR [esp+0x14],xmm2
10109b96:	9f                   	lahf
10109b97:	f6 c4 44             	test   ah,0x44
10109b9a:	7a 1b                	jp     0x10109bb7
10109b9c:	8b 06                	mov    eax,DWORD PTR [esi]
10109b9e:	8b ce                	mov    ecx,esi
10109ba0:	ff 50 78             	call   DWORD PTR [eax+0x78]
10109ba3:	85 c0                	test   eax,eax
10109ba5:	74 76                	je     0x10109c1d
10109ba7:	f3 0f 10 80 08 02 00 	movss  xmm0,DWORD PTR [eax+0x208]
10109bae:	00 
10109baf:	f3 0f 10 54 24 14    	movss  xmm2,DWORD PTR [esp+0x14]
10109bb5:	eb 06                	jmp    0x10109bbd
10109bb7:	f3 0f 10 44 24 18    	movss  xmm0,DWORD PTR [esp+0x18]
10109bbd:	0f 2f c2             	comiss xmm0,xmm2
10109bc0:	73 5b                	jae    0x10109c1d
10109bc2:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10109bc5:	f6 80 a4 01 00 00 01 	test   BYTE PTR [eax+0x1a4],0x1
10109bcc:	75 5a                	jne    0x10109c28
10109bce:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10109bd1:	8d 4c 24 28          	lea    ecx,[esp+0x28]
10109bd5:	51                   	push   ecx
10109bd6:	8d 4c 24 20          	lea    ecx,[esp+0x20]
10109bda:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10109be0:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
10109be3:	6a 01                	push   0x1
10109be5:	6a 01                	push   0x1
10109be7:	83 c0 08             	add    eax,0x8
10109bea:	50                   	push   eax
10109beb:	8b 06                	mov    eax,DWORD PTR [esi]
10109bed:	51                   	push   ecx
10109bee:	8b ce                	mov    ecx,esi
10109bf0:	ff 90 00 01 00 00    	call   DWORD PTR [eax+0x100]
10109bf6:	50                   	push   eax
10109bf7:	e8 24 0c 01 00       	call   0x1011a820
10109bfc:	f3 0f 10 05 90 13 1a 	movss  xmm0,DWORD PTR ds:0x101a1390
10109c03:	10 
10109c04:	83 c4 18             	add    esp,0x18
10109c07:	0f 2f 44 24 38       	comiss xmm0,DWORD PTR [esp+0x38]
10109c0c:	76 1a                	jbe    0x10109c28
10109c0e:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
10109c11:	8b 44 24 58          	mov    eax,DWORD PTR [esp+0x58]
10109c15:	3b 81 0c 02 00 00    	cmp    eax,DWORD PTR [ecx+0x20c]
10109c1b:	74 0b                	je     0x10109c28
10109c1d:	33 c0                	xor    eax,eax
10109c1f:	5f                   	pop    edi
10109c20:	5e                   	pop    esi
10109c21:	5b                   	pop    ebx
10109c22:	8b e5                	mov    esp,ebp
10109c24:	5d                   	pop    ebp
10109c25:	c2 08 00             	ret    0x8
10109c28:	5f                   	pop    edi
10109c29:	5e                   	pop    esi
10109c2a:	b8 01 00 00 00       	mov    eax,0x1
10109c2f:	5b                   	pop    ebx
10109c30:	8b e5                	mov    esp,ebp
10109c32:	5d                   	pop    ebp
10109c33:	c2 08 00             	ret    0x8
