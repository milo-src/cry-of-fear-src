
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10033a40 <.text+0x32a40>:
10033a40:	55                   	push   ebp
10033a41:	8b ec                	mov    ebp,esp
10033a43:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10033a48:	53                   	push   ebx
10033a49:	8a 5d 08             	mov    bl,BYTE PTR [ebp+0x8]
10033a4c:	56                   	push   esi
10033a4d:	8b f1                	mov    esi,ecx
10033a4f:	84 db                	test   bl,bl
10033a51:	74 0a                	je     0x10033a5d
10033a53:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
10033a5a:	00 
10033a5b:	eb 08                	jmp    0x10033a65
10033a5d:	f3 0f 10 86 d0 01 00 	movss  xmm0,DWORD PTR [esi+0x1d0]
10033a64:	00 
10033a65:	0f 2f 00             	comiss xmm0,DWORD PTR [eax]
10033a68:	0f 87 12 02 00 00    	ja     0x10033c80
10033a6e:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10033a74:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10033a77:	8b 80 a8 01 00 00    	mov    eax,DWORD PTR [eax+0x1a8]
10033a7d:	a9 00 00 04 00       	test   eax,0x40000
10033a82:	0f 85 f8 01 00 00    	jne    0x10033c80
10033a88:	a9 00 02 00 00       	test   eax,0x200
10033a8d:	0f 84 ed 01 00 00    	je     0x10033c80
10033a93:	6a 02                	push   0x2
10033a95:	6a 00                	push   0x0
10033a97:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
10033a9d:	83 c4 08             	add    esp,0x8
10033aa0:	83 e8 00             	sub    eax,0x0
10033aa3:	0f 84 f4 00 00 00    	je     0x10033b9d
10033aa9:	83 e8 01             	sub    eax,0x1
10033aac:	0f 84 80 00 00 00    	je     0x10033b32
10033ab2:	83 e8 01             	sub    eax,0x1
10033ab5:	74 0d                	je     0x10033ac4
10033ab7:	84 db                	test   bl,bl
10033ab9:	0f 84 a8 01 00 00    	je     0x10033c67
10033abf:	e9 34 01 00 00       	jmp    0x10033bf8
10033ac4:	84 db                	test   bl,bl
10033ac6:	74 35                	je     0x10033afd
10033ac8:	6a 05                	push   0x5
10033aca:	ff b6 60 01 00 00    	push   DWORD PTR [esi+0x160]
10033ad0:	b9 c0 18 21 10       	mov    ecx,0x102118c0
10033ad5:	e8 36 54 00 00       	call   0x10038f10
10033ada:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10033adf:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10033ae3:	0f 5a c0             	cvtps2pd xmm0,xmm0
10033ae6:	c7 05 d8 19 21 10 07 	mov    DWORD PTR ds:0x102119d8,0x7
10033aed:	00 00 00 
10033af0:	f2 0f 58 05 28 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e28
10033af7:	10 
10033af8:	e9 d4 00 00 00       	jmp    0x10033bd1
10033afd:	8b 06                	mov    eax,DWORD PTR [esi]
10033aff:	8b ce                	mov    ecx,esi
10033b01:	6a 00                	push   0x0
10033b03:	6a 01                	push   0x1
10033b05:	6a 05                	push   0x5
10033b07:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10033b0d:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10033b13:	51                   	push   ecx
10033b14:	c7 04 24 33 33 b3 3e 	mov    DWORD PTR [esp],0x3eb33333
10033b1b:	8b 01                	mov    eax,DWORD PTR [ecx]
10033b1d:	ff 50 08             	call   DWORD PTR [eax+0x8]
10033b20:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10033b26:	c7 40 78 90 74 0e 10 	mov    DWORD PTR [eax+0x78],0x100e7490
10033b2d:	e9 15 01 00 00       	jmp    0x10033c47
10033b32:	84 db                	test   bl,bl
10033b34:	74 32                	je     0x10033b68
10033b36:	6a 04                	push   0x4
10033b38:	ff b6 60 01 00 00    	push   DWORD PTR [esi+0x160]
10033b3e:	b9 c0 18 21 10       	mov    ecx,0x102118c0
10033b43:	e8 c8 53 00 00       	call   0x10038f10
10033b48:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10033b4d:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10033b51:	0f 5a c0             	cvtps2pd xmm0,xmm0
10033b54:	c7 05 d8 19 21 10 06 	mov    DWORD PTR ds:0x102119d8,0x6
10033b5b:	00 00 00 
10033b5e:	f2 0f 58 05 a0 e0 1a 	addsd  xmm0,QWORD PTR ds:0x101ae0a0
10033b65:	10 
10033b66:	eb 69                	jmp    0x10033bd1
10033b68:	8b 06                	mov    eax,DWORD PTR [esi]
10033b6a:	8b ce                	mov    ecx,esi
10033b6c:	6a 00                	push   0x0
10033b6e:	6a 01                	push   0x1
10033b70:	6a 04                	push   0x4
10033b72:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10033b78:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10033b7e:	51                   	push   ecx
10033b7f:	c7 04 24 52 b8 9e 3e 	mov    DWORD PTR [esp],0x3e9eb852
10033b86:	8b 01                	mov    eax,DWORD PTR [ecx]
10033b88:	ff 50 08             	call   DWORD PTR [eax+0x8]
10033b8b:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10033b91:	c7 40 78 40 71 0e 10 	mov    DWORD PTR [eax+0x78],0x100e7140
10033b98:	e9 aa 00 00 00       	jmp    0x10033c47
10033b9d:	84 db                	test   bl,bl
10033b9f:	74 76                	je     0x10033c17
10033ba1:	6a 03                	push   0x3
10033ba3:	ff b6 60 01 00 00    	push   DWORD PTR [esi+0x160]
10033ba9:	b9 c0 18 21 10       	mov    ecx,0x102118c0
10033bae:	e8 5d 53 00 00       	call   0x10038f10
10033bb3:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10033bb8:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10033bbc:	0f 5a c0             	cvtps2pd xmm0,xmm0
10033bbf:	c7 05 d8 19 21 10 05 	mov    DWORD PTR ds:0x102119d8,0x5
10033bc6:	00 00 00 
10033bc9:	f2 0f 58 05 30 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e30
10033bd0:	10 
10033bd1:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10033bd5:	f3 0f 11 05 dc 19 21 	movss  DWORD PTR ds:0x102119dc,xmm0
10033bdc:	10 
10033bdd:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10033be1:	0f 5a c0             	cvtps2pd xmm0,xmm0
10033be4:	f2 0f 58 05 70 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e70
10033beb:	10 
10033bec:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10033bf0:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
10033bf7:	00 
10033bf8:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10033bfd:	5e                   	pop    esi
10033bfe:	5b                   	pop    ebx
10033bff:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10033c03:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
10033c0a:	10 
10033c0b:	f3 0f 11 05 b0 19 21 	movss  DWORD PTR ds:0x102119b0,xmm0
10033c12:	10 
10033c13:	5d                   	pop    ebp
10033c14:	c2 04 00             	ret    0x4
10033c17:	8b 06                	mov    eax,DWORD PTR [esi]
10033c19:	8b ce                	mov    ecx,esi
10033c1b:	6a 00                	push   0x0
10033c1d:	6a 01                	push   0x1
10033c1f:	6a 03                	push   0x3
10033c21:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10033c27:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10033c2d:	51                   	push   ecx
10033c2e:	c7 04 24 cd cc cc 3e 	mov    DWORD PTR [esp],0x3ecccccd
10033c35:	8b 01                	mov    eax,DWORD PTR [ecx]
10033c37:	ff 50 08             	call   DWORD PTR [eax+0x8]
10033c3a:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10033c40:	c7 40 78 c0 77 0e 10 	mov    DWORD PTR [eax+0x78],0x100e77c0
10033c47:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10033c4c:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10033c50:	0f 5a c0             	cvtps2pd xmm0,xmm0
10033c53:	f2 0f 58 05 70 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e70
10033c5a:	10 
10033c5b:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10033c5f:	f3 0f 11 86 d0 01 00 	movss  DWORD PTR [esi+0x1d0],xmm0
10033c66:	00 
10033c67:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10033c6c:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10033c70:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
10033c77:	10 
10033c78:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
10033c7f:	00 
10033c80:	5e                   	pop    esi
10033c81:	5b                   	pop    ebx
10033c82:	5d                   	pop    ebp
10033c83:	c2 04 00             	ret    0x4
