
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10021a30 <.text+0x20a30>:
10021a30:	55                   	push   ebp
10021a31:	8b ec                	mov    ebp,esp
10021a33:	83 ec 08             	sub    esp,0x8
10021a36:	53                   	push   ebx
10021a37:	56                   	push   esi
10021a38:	57                   	push   edi
10021a39:	8b 7d 1c             	mov    edi,DWORD PTR [ebp+0x1c]
10021a3c:	8b d9                	mov    ebx,ecx
10021a3e:	83 c7 14             	add    edi,0x14
10021a41:	57                   	push   edi
10021a42:	e8 49 88 0f 00       	call   0x1011a290
10021a47:	6a 00                	push   0x0
10021a49:	ff 15 5c 30 22 10    	call   DWORD PTR ds:0x1022305c
10021a4f:	6a 0a                	push   0xa
10021a51:	6a f6                	push   0xfffffff6
10021a53:	8b f0                	mov    esi,eax
10021a55:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
10021a5b:	83 c4 10             	add    esp,0x10
10021a5e:	83 c0 64             	add    eax,0x64
10021a61:	50                   	push   eax
10021a62:	6a 00                	push   0x0
10021a64:	83 ec 08             	sub    esp,0x8
10021a67:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
10021a6e:	00 
10021a6f:	c7 04 24 00 00 c0 3f 	mov    DWORD PTR [esp],0x3fc00000
10021a76:	68 b4 a5 1a 10       	push   0x101aa5b4
10021a7b:	57                   	push   edi
10021a7c:	56                   	push   esi
10021a7d:	e8 2e 68 0f 00       	call   0x101182b0
10021a82:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10021a87:	83 c4 1c             	add    esp,0x1c
10021a8a:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
10021a8d:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10021a91:	0f 2f 81 b8 01 00 00 	comiss xmm0,DWORD PTR [ecx+0x1b8]
10021a98:	0f 86 c5 00 00 00    	jbe    0x10021b63
10021a9e:	66 90                	xchg   ax,ax
10021aa0:	6a 05                	push   0x5
10021aa2:	6a 00                	push   0x0
10021aa4:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
10021aaa:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
10021aad:	8b f0                	mov    esi,eax
10021aaf:	83 c4 08             	add    esp,0x8
10021ab2:	66 0f 6e c6          	movd   xmm0,esi
10021ab6:	0f 5b c0             	cvtdq2ps xmm0,xmm0
10021ab9:	0f 2e 81 68 01 00 00 	ucomiss xmm0,DWORD PTR [ecx+0x168]
10021ac0:	9f                   	lahf
10021ac1:	f6 c4 44             	test   ah,0x44
10021ac4:	7b da                	jnp    0x10021aa0
10021ac6:	f3 0f 11 81 68 01 00 	movss  DWORD PTR [ecx+0x168],xmm0
10021acd:	00 
10021ace:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
10021ad1:	8b 88 d8 01 00 00    	mov    ecx,DWORD PTR [eax+0x1d8]
10021ad7:	85 c9                	test   ecx,ecx
10021ad9:	0f 84 84 00 00 00    	je     0x10021b63
10021adf:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10021ae4:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10021aea:	03 c1                	add    eax,ecx
10021aec:	50                   	push   eax
10021aed:	6a 00                	push   0x0
10021aef:	e8 9c 6a 0f 00       	call   0x10118590
10021af4:	8b f8                	mov    edi,eax
10021af6:	83 c4 08             	add    esp,0x8
10021af9:	85 ff                	test   edi,edi
10021afb:	74 66                	je     0x10021b63
10021afd:	ff 34 b5 8c 1f 21 10 	push   DWORD PTR [esi*4+0x10211f8c]
10021b04:	e8 e3 da 14 00       	call   0x1016f5ec
10021b09:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10021b0e:	83 c4 04             	add    esp,0x4
10021b11:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10021b15:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
10021b18:	0f 5a c0             	cvtps2pd xmm0,xmm0
10021b1b:	6a 64                	push   0x64
10021b1d:	6a 00                	push   0x0
10021b1f:	83 ec 08             	sub    esp,0x8
10021b22:	f2 0f 11 45 f8       	movsd  QWORD PTR [ebp-0x8],xmm0
10021b27:	dc 45 f8             	fadd   QWORD PTR [ebp-0x8]
10021b2a:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10021b31:	3f 
10021b32:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10021b39:	d9 5d 1c             	fstp   DWORD PTR [ebp+0x1c]
10021b3c:	f3 0f 10 45 1c       	movss  xmm0,DWORD PTR [ebp+0x1c]
10021b41:	f3 0f 11 80 b8 01 00 	movss  DWORD PTR [eax+0x1b8],xmm0
10021b48:	00 
10021b49:	ff 34 b5 a4 1f 21 10 	push   DWORD PTR [esi*4+0x10211fa4]
10021b50:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10021b53:	6a 02                	push   0x2
10021b55:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10021b5b:	e8 90 ae 0d 00       	call   0x100fc9f0
10021b60:	83 c4 1c             	add    esp,0x1c
10021b63:	5f                   	pop    edi
10021b64:	5e                   	pop    esi
10021b65:	5b                   	pop    ebx
10021b66:	8b e5                	mov    esp,ebp
10021b68:	5d                   	pop    ebp
10021b69:	c2 1c 00             	ret    0x1c
