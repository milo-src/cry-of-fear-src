
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10032b30 <.text+0x31b30>:
10032b30:	56                   	push   esi
10032b31:	8b f1                	mov    esi,ecx
10032b33:	57                   	push   edi
10032b34:	8b 86 04 02 00 00    	mov    eax,DWORD PTR [esi+0x204]
10032b3a:	48                   	dec    eax
10032b3b:	83 f8 14             	cmp    eax,0x14
10032b3e:	77 67                	ja     0x10032ba7
10032b40:	0f b6 80 c4 2d 03 10 	movzx  eax,BYTE PTR [eax+0x10032dc4]
10032b47:	ff 24 85 a4 2d 03 10 	jmp    DWORD PTR [eax*4+0x10032da4]
10032b4e:	6a 02                	push   0x2
10032b50:	eb 45                	jmp    0x10032b97
10032b52:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10032b58:	8b 81 dc 05 00 00    	mov    eax,DWORD PTR [ecx+0x5dc]
10032b5e:	f7 d8                	neg    eax
10032b60:	1b c0                	sbb    eax,eax
10032b62:	83 c0 09             	add    eax,0x9
10032b65:	50                   	push   eax
10032b66:	51                   	push   ecx
10032b67:	eb 34                	jmp    0x10032b9d
10032b69:	6a 03                	push   0x3
10032b6b:	eb 2a                	jmp    0x10032b97
10032b6d:	6a 07                	push   0x7
10032b6f:	eb 26                	jmp    0x10032b97
10032b71:	6a 04                	push   0x4
10032b73:	eb 22                	jmp    0x10032b97
10032b75:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10032b7b:	8b 81 98 1e 00 00    	mov    eax,DWORD PTR [ecx+0x1e98]
10032b81:	83 e8 00             	sub    eax,0x0
10032b84:	74 0a                	je     0x10032b90
10032b86:	83 e8 01             	sub    eax,0x1
10032b89:	75 1c                	jne    0x10032ba7
10032b8b:	6a 09                	push   0x9
10032b8d:	51                   	push   ecx
10032b8e:	eb 0d                	jmp    0x10032b9d
10032b90:	6a 03                	push   0x3
10032b92:	51                   	push   ecx
10032b93:	eb 08                	jmp    0x10032b9d
10032b95:	6a 12                	push   0x12
10032b97:	ff b6 60 01 00 00    	push   DWORD PTR [esi+0x160]
10032b9d:	b9 c0 18 21 10       	mov    ecx,0x102118c0
10032ba2:	e8 69 63 00 00       	call   0x10038f10
10032ba7:	8b 86 00 02 00 00    	mov    eax,DWORD PTR [esi+0x200]
10032bad:	48                   	dec    eax
10032bae:	83 f8 14             	cmp    eax,0x14
10032bb1:	0f 87 a8 01 00 00    	ja     0x10032d5f
10032bb7:	0f b6 80 00 2e 03 10 	movzx  eax,BYTE PTR [eax+0x10032e00]
10032bbe:	ff 24 85 dc 2d 03 10 	jmp    DWORD PTR [eax*4+0x10032ddc]
10032bc5:	6a 00                	push   0x0
10032bc7:	6a 01                	push   0x1
10032bc9:	6a 02                	push   0x2
10032bcb:	e9 85 01 00 00       	jmp    0x10032d55
10032bd0:	8b 06                	mov    eax,DWORD PTR [esi]
10032bd2:	8b ce                	mov    ecx,esi
10032bd4:	6a 00                	push   0x0
10032bd6:	6a 01                	push   0x1
10032bd8:	8b 90 98 01 00 00    	mov    edx,DWORD PTR [eax+0x198]
10032bde:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10032be4:	83 b8 e0 05 00 00 00 	cmp    DWORD PTR [eax+0x5e0],0x0
10032beb:	74 09                	je     0x10032bf6
10032bed:	6a 08                	push   0x8
10032bef:	ff d2                	call   edx
10032bf1:	e9 69 01 00 00       	jmp    0x10032d5f
10032bf6:	6a 09                	push   0x9
10032bf8:	ff d2                	call   edx
10032bfa:	e9 60 01 00 00       	jmp    0x10032d5f
10032bff:	6a 00                	push   0x0
10032c01:	6a 01                	push   0x1
10032c03:	6a 03                	push   0x3
10032c05:	e9 4b 01 00 00       	jmp    0x10032d55
10032c0a:	6a 00                	push   0x0
10032c0c:	6a 01                	push   0x1
10032c0e:	6a 07                	push   0x7
10032c10:	e9 40 01 00 00       	jmp    0x10032d55
10032c15:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10032c1b:	6a 0d                	push   0xd
10032c1d:	e8 ee d6 0a 00       	call   0x100e0310
10032c22:	f2 0f 10 0d 48 1e 1a 	movsd  xmm1,QWORD PTR ds:0x101a1e48
10032c29:	10 
10032c2a:	8b f8                	mov    edi,eax
10032c2c:	85 ff                	test   edi,edi
10032c2e:	0f 84 84 00 00 00    	je     0x10032cb8
10032c34:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10032c37:	83 b8 48 02 00 00 01 	cmp    DWORD PTR [eax+0x248],0x1
10032c3e:	75 6f                	jne    0x10032caf
10032c40:	8b 06                	mov    eax,DWORD PTR [esi]
10032c42:	8b ce                	mov    ecx,esi
10032c44:	6a 00                	push   0x0
10032c46:	6a 01                	push   0x1
10032c48:	6a 08                	push   0x8
10032c4a:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10032c50:	8b 06                	mov    eax,DWORD PTR [esi]
10032c52:	51                   	push   ecx
10032c53:	8b ce                	mov    ecx,esi
10032c55:	c7 04 24 66 66 66 3f 	mov    DWORD PTR [esp],0x3f666666
10032c5c:	ff 50 08             	call   DWORD PTR [eax+0x8]
10032c5f:	f2 0f 10 0d 48 1e 1a 	movsd  xmm1,QWORD PTR ds:0x101a1e48
10032c66:	10 
10032c67:	c7 46 78 00 61 03 10 	mov    DWORD PTR [esi+0x78],0x10036100
10032c6e:	c6 87 f8 01 00 00 01 	mov    BYTE PTR [edi+0x1f8],0x1
10032c75:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10032c7a:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10032c7e:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
10032c85:	10 
10032c86:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10032c8c:	f3 0f 11 80 08 03 00 	movss  DWORD PTR [eax+0x308],xmm0
10032c93:	00 
10032c94:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
10032c9b:	00 
10032c9c:	f3 0f 11 86 d0 01 00 	movss  DWORD PTR [esi+0x1d0],xmm0
10032ca3:	00 
10032ca4:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
10032cab:	00 
10032cac:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10032caf:	83 b8 48 02 00 00 00 	cmp    DWORD PTR [eax+0x248],0x0
10032cb6:	75 3e                	jne    0x10032cf6
10032cb8:	8b 06                	mov    eax,DWORD PTR [esi]
10032cba:	8b ce                	mov    ecx,esi
10032cbc:	6a 00                	push   0x0
10032cbe:	6a 01                	push   0x1
10032cc0:	6a 06                	push   0x6
10032cc2:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10032cc8:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10032ccd:	f2 0f 10 0d 48 1e 1a 	movsd  xmm1,QWORD PTR ds:0x101a1e48
10032cd4:	10 
10032cd5:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10032cd9:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10032cdf:	0f 5a c0             	cvtps2pd xmm0,xmm0
10032ce2:	f2 0f 58 c1          	addsd  xmm0,xmm1
10032ce6:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10032cea:	f3 0f 11 80 08 03 00 	movss  DWORD PTR [eax+0x308],xmm0
10032cf1:	00 
10032cf2:	85 ff                	test   edi,edi
10032cf4:	74 69                	je     0x10032d5f
10032cf6:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10032cf9:	83 b8 48 02 00 00 02 	cmp    DWORD PTR [eax+0x248],0x2
10032d00:	75 5d                	jne    0x10032d5f
10032d02:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10032d07:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10032d0b:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10032d11:	0f 5a c0             	cvtps2pd xmm0,xmm0
10032d14:	f2 0f 58 c1          	addsd  xmm0,xmm1
10032d18:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10032d1c:	f3 0f 11 80 08 03 00 	movss  DWORD PTR [eax+0x308],xmm0
10032d23:	00 
10032d24:	eb 39                	jmp    0x10032d5f
10032d26:	6a 00                	push   0x0
10032d28:	6a 01                	push   0x1
10032d2a:	6a 04                	push   0x4
10032d2c:	eb 27                	jmp    0x10032d55
10032d2e:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10032d34:	8b 80 98 1e 00 00    	mov    eax,DWORD PTR [eax+0x1e98]
10032d3a:	83 e8 00             	sub    eax,0x0
10032d3d:	0f 84 bc fe ff ff    	je     0x10032bff
10032d43:	83 e8 01             	sub    eax,0x1
10032d46:	75 17                	jne    0x10032d5f
10032d48:	50                   	push   eax
10032d49:	6a 01                	push   0x1
10032d4b:	6a 09                	push   0x9
10032d4d:	eb 06                	jmp    0x10032d55
10032d4f:	6a 00                	push   0x0
10032d51:	6a 01                	push   0x1
10032d53:	6a 12                	push   0x12
10032d55:	8b 06                	mov    eax,DWORD PTR [esi]
10032d57:	8b ce                	mov    ecx,esi
10032d59:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10032d5f:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10032d64:	5f                   	pop    edi
10032d65:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10032d69:	0f 5a c0             	cvtps2pd xmm0,xmm0
10032d6c:	f2 0f 58 05 88 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e88
10032d73:	10 
10032d74:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10032d78:	f3 0f 11 05 b0 19 21 	movss  DWORD PTR ds:0x102119b0,xmm0
10032d7f:	10 
10032d80:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10032d84:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10032d8a:	0f 5a c0             	cvtps2pd xmm0,xmm0
10032d8d:	5e                   	pop    esi
10032d8e:	f2 0f 58 05 78 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e78
10032d95:	10 
10032d96:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10032d9a:	f3 0f 11 80 08 03 00 	movss  DWORD PTR [eax+0x308],xmm0
10032da1:	00 
10032da2:	c3                   	ret
