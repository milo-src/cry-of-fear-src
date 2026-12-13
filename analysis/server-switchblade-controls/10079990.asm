
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10079990 <.text+0x78990>:
10079990:	55                   	push   ebp
10079991:	8b ec                	mov    ebp,esp
10079993:	83 e4 f8             	and    esp,0xfffffff8
10079996:	83 ec 08             	sub    esp,0x8
10079999:	56                   	push   esi
1007999a:	8b f1                	mov    esi,ecx
1007999c:	57                   	push   edi
1007999d:	83 be 28 01 00 00 02 	cmp    DWORD PTR [esi+0x128],0x2
100799a4:	75 13                	jne    0x100799b9
100799a6:	83 be f0 01 00 00 00 	cmp    DWORD PTR [esi+0x1f0],0x0
100799ad:	75 0a                	jne    0x100799b9
100799af:	c7 86 28 01 00 00 00 	mov    DWORD PTR [esi+0x128],0x0
100799b6:	00 00 00 
100799b9:	8b be 60 01 00 00    	mov    edi,DWORD PTR [esi+0x160]
100799bf:	8b 87 08 1f 00 00    	mov    eax,DWORD PTR [edi+0x1f08]
100799c5:	83 f8 02             	cmp    eax,0x2
100799c8:	7d 18                	jge    0x100799e2
100799ca:	8b 86 f8 01 00 00    	mov    eax,DWORD PTR [esi+0x1f8]
100799d0:	85 c0                	test   eax,eax
100799d2:	74 66                	je     0x10079a3a
100799d4:	c7 86 f8 01 00 00 00 	mov    DWORD PTR [esi+0x1f8],0x0
100799db:	00 00 00 
100799de:	33 c0                	xor    eax,eax
100799e0:	eb 58                	jmp    0x10079a3a
100799e2:	83 f8 05             	cmp    eax,0x5
100799e5:	7f 1c                	jg     0x10079a03
100799e7:	8b 86 f8 01 00 00    	mov    eax,DWORD PTR [esi+0x1f8]
100799ed:	83 f8 01             	cmp    eax,0x1
100799f0:	74 48                	je     0x10079a3a
100799f2:	c7 86 f8 01 00 00 01 	mov    DWORD PTR [esi+0x1f8],0x1
100799f9:	00 00 00 
100799fc:	b8 01 00 00 00       	mov    eax,0x1
10079a01:	eb 37                	jmp    0x10079a3a
10079a03:	8b 8e f8 01 00 00    	mov    ecx,DWORD PTR [esi+0x1f8]
10079a09:	83 f8 08             	cmp    eax,0x8
10079a0c:	8b c1                	mov    eax,ecx
10079a0e:	7f 16                	jg     0x10079a26
10079a10:	83 f9 02             	cmp    ecx,0x2
10079a13:	74 25                	je     0x10079a3a
10079a15:	c7 86 f8 01 00 00 02 	mov    DWORD PTR [esi+0x1f8],0x2
10079a1c:	00 00 00 
10079a1f:	b8 02 00 00 00       	mov    eax,0x2
10079a24:	eb 14                	jmp    0x10079a3a
10079a26:	83 f9 03             	cmp    ecx,0x3
10079a29:	74 0f                	je     0x10079a3a
10079a2b:	c7 86 f8 01 00 00 03 	mov    DWORD PTR [esi+0x1f8],0x3
10079a32:	00 00 00 
10079a35:	b8 03 00 00 00       	mov    eax,0x3
10079a3a:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10079a3d:	39 81 14 01 00 00    	cmp    DWORD PTR [ecx+0x114],eax
10079a43:	74 25                	je     0x10079a6a
10079a45:	89 81 14 01 00 00    	mov    DWORD PTR [ecx+0x114],eax
10079a4b:	8b ce                	mov    ecx,esi
10079a4d:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10079a50:	8b 16                	mov    edx,DWORD PTR [esi]
10079a52:	ff b0 14 01 00 00    	push   DWORD PTR [eax+0x114]
10079a58:	ff b6 60 01 00 00    	push   DWORD PTR [esi+0x160]
10079a5e:	ff 92 9c 01 00 00    	call   DWORD PTR [edx+0x19c]
10079a64:	8b be 60 01 00 00    	mov    edi,DWORD PTR [esi+0x160]
10079a6a:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10079a6d:	f3 0f 10 48 24       	movss  xmm1,DWORD PTR [eax+0x24]
10079a72:	f3 0f 10 40 20       	movss  xmm0,DWORD PTR [eax+0x20]
10079a77:	f3 0f 59 c0          	mulss  xmm0,xmm0
10079a7b:	f3 0f 59 c9          	mulss  xmm1,xmm1
10079a7f:	f3 0f 58 c1          	addss  xmm0,xmm1
10079a83:	0f 57 c9             	xorps  xmm1,xmm1
10079a86:	0f 5a c0             	cvtps2pd xmm0,xmm0
10079a89:	66 0f 2e c8          	ucomisd xmm1,xmm0
10079a8d:	77 06                	ja     0x10079a95
10079a8f:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
10079a93:	eb 05                	jmp    0x10079a9a
10079a95:	e8 f6 23 0f 00       	call   0x1016be90
10079a9a:	83 be f0 01 00 00 00 	cmp    DWORD PTR [esi+0x1f0],0x0
10079aa1:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
10079aa5:	f3 0f 11 44 24 08    	movss  DWORD PTR [esp+0x8],xmm0
10079aab:	0f 85 e0 03 00 00    	jne    0x10079e91
10079ab1:	83 be 28 01 00 00 02 	cmp    DWORD PTR [esi+0x128],0x2
10079ab8:	0f 84 d3 03 00 00    	je     0x10079e91
10079abe:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10079ac3:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10079ac7:	0f 2f 86 cc 01 00 00 	comiss xmm0,DWORD PTR [esi+0x1cc]
10079ace:	0f 86 bd 03 00 00    	jbe    0x10079e91
10079ad4:	8b cf                	mov    ecx,edi
10079ad6:	e8 c5 c2 07 00       	call   0x100f5da0
10079adb:	8b 8e 28 01 00 00    	mov    ecx,DWORD PTR [esi+0x128]
10079ae1:	85 c0                	test   eax,eax
10079ae3:	0f 84 a5 00 00 00    	je     0x10079b8e
10079ae9:	85 c9                	test   ecx,ecx
10079aeb:	0f 85 35 01 00 00    	jne    0x10079c26
10079af1:	c7 86 28 01 00 00 05 	mov    DWORD PTR [esi+0x128],0x5
10079af8:	00 00 00 
10079afb:	38 8e 04 02 00 00    	cmp    BYTE PTR [esi+0x204],cl
10079b01:	74 16                	je     0x10079b19
10079b03:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10079b06:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10079b0c:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
10079b12:	b9 0d 00 00 00       	mov    ecx,0xd
10079b17:	eb 24                	jmp    0x10079b3d
10079b19:	8b 06                	mov    eax,DWORD PTR [esi]
10079b1b:	8b ce                	mov    ecx,esi
10079b1d:	6a 00                	push   0x0
10079b1f:	6a 01                	push   0x1
10079b21:	6a 0a                	push   0xa
10079b23:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10079b29:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10079b2c:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10079b32:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
10079b38:	b9 0a 00 00 00       	mov    ecx,0xa
10079b3d:	83 c4 04             	add    esp,0x4
10079b40:	51                   	push   ecx
10079b41:	50                   	push   eax
10079b42:	e8 49 58 f9 ff       	call   0x1000f390
10079b47:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10079b4c:	d9 5c 24 14          	fstp   DWORD PTR [esp+0x14]
10079b50:	f3 0f 10 54 24 14    	movss  xmm2,DWORD PTR [esp+0x14]
10079b56:	0f 5a ca             	cvtps2pd xmm1,xmm2
10079b59:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10079b5d:	f2 0f 59 0d 48 1e 1a 	mulsd  xmm1,QWORD PTR ds:0x101a1e48
10079b64:	10 
10079b65:	0f 5a c0             	cvtps2pd xmm0,xmm0
10079b68:	f2 0f 58 c8          	addsd  xmm1,xmm0
10079b6c:	66 0f 5a c1          	cvtpd2ps xmm0,xmm1
10079b70:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
10079b77:	00 
10079b78:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10079b7d:	f3 0f 58 10          	addss  xmm2,DWORD PTR [eax]
10079b81:	f3 0f 11 96 2c 01 00 	movss  DWORD PTR [esi+0x12c],xmm2
10079b88:	00 
10079b89:	e9 95 00 00 00       	jmp    0x10079c23
10079b8e:	83 f9 05             	cmp    ecx,0x5
10079b91:	0f 85 8f 00 00 00    	jne    0x10079c26
10079b97:	80 be 04 02 00 00 00 	cmp    BYTE PTR [esi+0x204],0x0
10079b9e:	8b ce                	mov    ecx,esi
10079ba0:	8b 06                	mov    eax,DWORD PTR [esi]
10079ba2:	6a 00                	push   0x0
10079ba4:	6a 01                	push   0x1
10079ba6:	8b 80 98 01 00 00    	mov    eax,DWORD PTR [eax+0x198]
10079bac:	74 1a                	je     0x10079bc8
10079bae:	6a 0f                	push   0xf
10079bb0:	ff d0                	call   eax
10079bb2:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10079bb5:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10079bbb:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
10079bc1:	b9 0f 00 00 00       	mov    ecx,0xf
10079bc6:	eb 18                	jmp    0x10079be0
10079bc8:	6a 0c                	push   0xc
10079bca:	ff d0                	call   eax
10079bcc:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10079bcf:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10079bd5:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
10079bdb:	b9 0c 00 00 00       	mov    ecx,0xc
10079be0:	83 c4 04             	add    esp,0x4
10079be3:	51                   	push   ecx
10079be4:	50                   	push   eax
10079be5:	e8 a6 57 f9 ff       	call   0x1000f390
10079bea:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10079bef:	d9 5c 24 14          	fstp   DWORD PTR [esp+0x14]
10079bf3:	f3 0f 10 4c 24 14    	movss  xmm1,DWORD PTR [esp+0x14]
10079bf9:	0f 28 c1             	movaps xmm0,xmm1
10079bfc:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
10079c00:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
10079c07:	00 
10079c08:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10079c0d:	f3 0f 58 08          	addss  xmm1,DWORD PTR [eax]
10079c11:	c7 86 28 01 00 00 00 	mov    DWORD PTR [esi+0x128],0x0
10079c18:	00 00 00 
10079c1b:	f3 0f 11 8e d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm1
10079c22:	00 
10079c23:	83 c4 08             	add    esp,0x8
10079c26:	f3 0f 10 4c 24 08    	movss  xmm1,DWORD PTR [esp+0x8]
10079c2c:	0f 57 c0             	xorps  xmm0,xmm0
10079c2f:	0f 2f c8             	comiss xmm1,xmm0
10079c32:	0f 86 dc 00 00 00    	jbe    0x10079d14
10079c38:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10079c3e:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10079c41:	f7 80 a8 01 00 00 00 	test   DWORD PTR [eax+0x1a8],0x40000
10079c48:	00 04 00 
10079c4b:	0f 84 c3 00 00 00    	je     0x10079d14
10079c51:	8b 86 28 01 00 00    	mov    eax,DWORD PTR [esi+0x128]
10079c57:	83 f8 05             	cmp    eax,0x5
10079c5a:	0f 84 b4 00 00 00    	je     0x10079d14
10079c60:	83 f8 01             	cmp    eax,0x1
10079c63:	0f 84 ab 00 00 00    	je     0x10079d14
10079c69:	80 be 04 02 00 00 00 	cmp    BYTE PTR [esi+0x204],0x0
10079c70:	8b ce                	mov    ecx,esi
10079c72:	8b 06                	mov    eax,DWORD PTR [esi]
10079c74:	6a 00                	push   0x0
10079c76:	c7 86 28 01 00 00 01 	mov    DWORD PTR [esi+0x128],0x1
10079c7d:	00 00 00 
10079c80:	6a 01                	push   0x1
10079c82:	8b 80 98 01 00 00    	mov    eax,DWORD PTR [eax+0x198]
10079c88:	74 1a                	je     0x10079ca4
10079c8a:	6a 0d                	push   0xd
10079c8c:	ff d0                	call   eax
10079c8e:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10079c91:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10079c97:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
10079c9d:	b9 0d 00 00 00       	mov    ecx,0xd
10079ca2:	eb 18                	jmp    0x10079cbc
10079ca4:	6a 0a                	push   0xa
10079ca6:	ff d0                	call   eax
10079ca8:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10079cab:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10079cb1:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
10079cb7:	b9 0a 00 00 00       	mov    ecx,0xa
10079cbc:	83 c4 04             	add    esp,0x4
10079cbf:	51                   	push   ecx
10079cc0:	50                   	push   eax
10079cc1:	e8 ca 56 f9 ff       	call   0x1000f390
10079cc6:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10079ccb:	83 c4 08             	add    esp,0x8
10079cce:	d9 5c 24 0c          	fstp   DWORD PTR [esp+0xc]
10079cd2:	f3 0f 10 54 24 0c    	movss  xmm2,DWORD PTR [esp+0xc]
10079cd8:	0f 5a ca             	cvtps2pd xmm1,xmm2
10079cdb:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10079cdf:	f2 0f 59 0d 48 1e 1a 	mulsd  xmm1,QWORD PTR ds:0x101a1e48
10079ce6:	10 
10079ce7:	0f 5a c0             	cvtps2pd xmm0,xmm0
10079cea:	f2 0f 58 c8          	addsd  xmm1,xmm0
10079cee:	66 0f 5a c1          	cvtpd2ps xmm0,xmm1
10079cf2:	f3 0f 10 4c 24 08    	movss  xmm1,DWORD PTR [esp+0x8]
10079cf8:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
10079cff:	00 
10079d00:	0f 57 c0             	xorps  xmm0,xmm0
10079d03:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10079d08:	f3 0f 58 10          	addss  xmm2,DWORD PTR [eax]
10079d0c:	f3 0f 11 96 2c 01 00 	movss  DWORD PTR [esi+0x12c],xmm2
10079d13:	00 
10079d14:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10079d1a:	8b d1                	mov    edx,ecx
10079d1c:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
10079d1f:	f7 80 a8 01 00 00 00 	test   DWORD PTR [eax+0x1a8],0x40000
10079d26:	00 04 00 
10079d29:	0f 84 aa 00 00 00    	je     0x10079dd9
10079d2f:	0f 2f c8             	comiss xmm1,xmm0
10079d32:	0f 86 a1 00 00 00    	jbe    0x10079dd9
10079d38:	8b 86 28 01 00 00    	mov    eax,DWORD PTR [esi+0x128]
10079d3e:	83 f8 05             	cmp    eax,0x5
10079d41:	0f 84 92 00 00 00    	je     0x10079dd9
10079d47:	83 f8 01             	cmp    eax,0x1
10079d4a:	0f 85 89 00 00 00    	jne    0x10079dd9
10079d50:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10079d55:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10079d59:	0f 2f 86 2c 01 00 00 	comiss xmm0,DWORD PTR [esi+0x12c]
10079d60:	76 77                	jbe    0x10079dd9
10079d62:	80 be 04 02 00 00 00 	cmp    BYTE PTR [esi+0x204],0x0
10079d69:	8b ce                	mov    ecx,esi
10079d6b:	8b 06                	mov    eax,DWORD PTR [esi]
10079d6d:	6a 00                	push   0x0
10079d6f:	6a 01                	push   0x1
10079d71:	8b 80 98 01 00 00    	mov    eax,DWORD PTR [eax+0x198]
10079d77:	74 1a                	je     0x10079d93
10079d79:	6a 0e                	push   0xe
10079d7b:	ff d0                	call   eax
10079d7d:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10079d80:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10079d86:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
10079d8c:	b9 0e 00 00 00       	mov    ecx,0xe
10079d91:	eb 18                	jmp    0x10079dab
10079d93:	6a 0b                	push   0xb
10079d95:	ff d0                	call   eax
10079d97:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10079d9a:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10079da0:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
10079da6:	b9 0b 00 00 00       	mov    ecx,0xb
10079dab:	83 c4 04             	add    esp,0x4
10079dae:	51                   	push   ecx
10079daf:	50                   	push   eax
10079db0:	e8 db 55 f9 ff       	call   0x1000f390
10079db5:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10079dba:	83 c4 08             	add    esp,0x8
10079dbd:	8b 96 60 01 00 00    	mov    edx,DWORD PTR [esi+0x160]
10079dc3:	d9 5c 24 0c          	fstp   DWORD PTR [esp+0xc]
10079dc7:	f3 0f 10 44 24 0c    	movss  xmm0,DWORD PTR [esp+0xc]
10079dcd:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
10079dd1:	f3 0f 11 86 2c 01 00 	movss  DWORD PTR [esi+0x12c],xmm0
10079dd8:	00 
10079dd9:	8b 42 04             	mov    eax,DWORD PTR [edx+0x4]
10079ddc:	f7 80 a8 01 00 00 00 	test   DWORD PTR [eax+0x1a8],0x40000
10079de3:	00 04 00 
10079de6:	74 0e                	je     0x10079df6
10079de8:	0f 57 c0             	xorps  xmm0,xmm0
10079deb:	0f 2f 44 24 08       	comiss xmm0,DWORD PTR [esp+0x8]
10079df0:	0f 82 9b 00 00 00    	jb     0x10079e91
10079df6:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10079dfb:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10079dff:	0f 2f 86 2c 01 00 00 	comiss xmm0,DWORD PTR [esi+0x12c]
10079e06:	0f 86 85 00 00 00    	jbe    0x10079e91
10079e0c:	8b 86 28 01 00 00    	mov    eax,DWORD PTR [esi+0x128]
10079e12:	83 f8 05             	cmp    eax,0x5
10079e15:	74 7a                	je     0x10079e91
10079e17:	83 f8 01             	cmp    eax,0x1
10079e1a:	75 75                	jne    0x10079e91
10079e1c:	80 be 04 02 00 00 00 	cmp    BYTE PTR [esi+0x204],0x0
10079e23:	8b ce                	mov    ecx,esi
10079e25:	8b 06                	mov    eax,DWORD PTR [esi]
10079e27:	6a 00                	push   0x0
10079e29:	6a 01                	push   0x1
10079e2b:	8b 80 98 01 00 00    	mov    eax,DWORD PTR [eax+0x198]
10079e31:	74 04                	je     0x10079e37
10079e33:	6a 0f                	push   0xf
10079e35:	eb 02                	jmp    0x10079e39
10079e37:	6a 0c                	push   0xc
10079e39:	ff d0                	call   eax
10079e3b:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10079e3e:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10079e44:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
10079e4a:	83 c4 04             	add    esp,0x4
10079e4d:	6a 0b                	push   0xb
10079e4f:	50                   	push   eax
10079e50:	e8 3b 55 f9 ff       	call   0x1000f390
10079e55:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10079e5a:	83 c4 08             	add    esp,0x8
10079e5d:	d9 5c 24 0c          	fstp   DWORD PTR [esp+0xc]
10079e61:	f3 0f 10 4c 24 0c    	movss  xmm1,DWORD PTR [esp+0xc]
10079e67:	0f 28 c1             	movaps xmm0,xmm1
10079e6a:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
10079e6e:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
10079e75:	00 
10079e76:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10079e7b:	f3 0f 58 08          	addss  xmm1,DWORD PTR [eax]
10079e7f:	c7 86 28 01 00 00 00 	mov    DWORD PTR [esi+0x128],0x0
10079e86:	00 00 00 
10079e89:	f3 0f 11 8e d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm1
10079e90:	00 
10079e91:	8b ce                	mov    ecx,esi
10079e93:	e8 c8 36 0a 00       	call   0x1011d560
10079e98:	5f                   	pop    edi
10079e99:	5e                   	pop    esi
10079e9a:	8b e5                	mov    esp,ebp
10079e9c:	5d                   	pop    ebp
10079e9d:	c3                   	ret
