
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100f3a40 <.text+0xf2a40>:
100f3a40:	55                   	push   ebp
100f3a41:	8b ec                	mov    ebp,esp
100f3a43:	56                   	push   esi
100f3a44:	8b f1                	mov    esi,ecx
100f3a46:	57                   	push   edi
100f3a47:	83 cf ff             	or     edi,0xffffffff
100f3a4a:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100f3a4d:	83 b8 6c 01 00 00 00 	cmp    DWORD PTR [eax+0x16c],0x0
100f3a54:	0f 8d 8c 01 00 00    	jge    0x100f3be6
100f3a5a:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
100f3a60:	85 c9                	test   ecx,ecx
100f3a62:	74 0d                	je     0x100f3a71
100f3a64:	8b 01                	mov    eax,DWORD PTR [ecx]
100f3a66:	ff 50 20             	call   DWORD PTR [eax+0x20]
100f3a69:	85 c0                	test   eax,eax
100f3a6b:	0f 85 75 01 00 00    	jne    0x100f3be6
100f3a71:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
100f3a74:	85 c0                	test   eax,eax
100f3a76:	75 1e                	jne    0x100f3a96
100f3a78:	5f                   	pop    edi
100f3a79:	89 86 84 23 00 00    	mov    DWORD PTR [esi+0x2384],eax
100f3a7f:	89 86 88 23 00 00    	mov    DWORD PTR [esi+0x2388],eax
100f3a85:	89 86 8c 23 00 00    	mov    DWORD PTR [esi+0x238c],eax
100f3a8b:	89 86 90 23 00 00    	mov    DWORD PTR [esi+0x2390],eax
100f3a91:	5e                   	pop    esi
100f3a92:	5d                   	pop    ebp
100f3a93:	c2 0c 00             	ret    0xc
100f3a96:	83 7d 0c 00          	cmp    DWORD PTR [ebp+0xc],0x0
100f3a9a:	53                   	push   ebx
100f3a9b:	75 2b                	jne    0x100f3ac8
100f3a9d:	6a 00                	push   0x0
100f3a9f:	50                   	push   eax
100f3aa0:	e8 5b a8 00 00       	call   0x100fe300
100f3aa5:	8b d8                	mov    ebx,eax
100f3aa7:	83 c4 08             	add    esp,0x8
100f3aaa:	85 db                	test   ebx,ebx
100f3aac:	79 27                	jns    0x100f3ad5
100f3aae:	ff 75 08             	push   DWORD PTR [ebp+0x8]
100f3ab1:	68 68 b3 1d 10       	push   0x101db368
100f3ab6:	6a 01                	push   0x1
100f3ab8:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
100f3abe:	83 c4 0c             	add    esp,0xc
100f3ac1:	5b                   	pop    ebx
100f3ac2:	5f                   	pop    edi
100f3ac3:	5e                   	pop    esi
100f3ac4:	5d                   	pop    ebp
100f3ac5:	c2 0c 00             	ret    0xc
100f3ac8:	50                   	push   eax
100f3ac9:	e8 22 a4 00 00       	call   0x100fdef0
100f3ace:	8b d8                	mov    ebx,eax
100f3ad0:	83 c4 04             	add    esp,0x4
100f3ad3:	f7 db                	neg    ebx
100f3ad5:	33 c9                	xor    ecx,ecx
100f3ad7:	66 0f 1f 84 00 00 00 	nop    WORD PTR [eax+eax*1+0x0]
100f3ade:	00 00 
100f3ae0:	8b 94 8e 98 23 00 00 	mov    edx,DWORD PTR [esi+ecx*4+0x2398]
100f3ae7:	3b da                	cmp    ebx,edx
100f3ae9:	74 11                	je     0x100f3afc
100f3aeb:	85 d2                	test   edx,edx
100f3aed:	8b c1                	mov    eax,ecx
100f3aef:	0f 45 c7             	cmovne eax,edi
100f3af2:	41                   	inc    ecx
100f3af3:	8b f8                	mov    edi,eax
100f3af5:	83 f9 20             	cmp    ecx,0x20
100f3af8:	7c e6                	jl     0x100f3ae0
100f3afa:	eb 2f                	jmp    0x100f3b2b
100f3afc:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100f3b01:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100f3b05:	0f 2f 84 8e 18 24 00 	comiss xmm0,DWORD PTR [esi+ecx*4+0x2418]
100f3b0c:	00 
100f3b0d:	0f 86 d2 00 00 00    	jbe    0x100f3be5
100f3b13:	c7 84 8e 98 23 00 00 	mov    DWORD PTR [esi+ecx*4+0x2398],0x0
100f3b1a:	00 00 00 00 
100f3b1e:	8b f9                	mov    edi,ecx
100f3b20:	c7 84 8e 18 24 00 00 	mov    DWORD PTR [esi+ecx*4+0x2418],0x0
100f3b27:	00 00 00 00 
100f3b2b:	8b 45 10             	mov    eax,DWORD PTR [ebp+0x10]
100f3b2e:	85 c0                	test   eax,eax
100f3b30:	74 37                	je     0x100f3b69
100f3b32:	85 ff                	test   edi,edi
100f3b34:	79 12                	jns    0x100f3b48
100f3b36:	6a 1f                	push   0x1f
100f3b38:	6a 00                	push   0x0
100f3b3a:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100f3b40:	8b f8                	mov    edi,eax
100f3b42:	83 c4 08             	add    esp,0x8
100f3b45:	8b 45 10             	mov    eax,DWORD PTR [ebp+0x10]
100f3b48:	66 0f 6e c0          	movd   xmm0,eax
100f3b4c:	89 9c be 98 23 00 00 	mov    DWORD PTR [esi+edi*4+0x2398],ebx
100f3b53:	8b 0d 88 31 22 10    	mov    ecx,DWORD PTR ds:0x10223188
100f3b59:	0f 5b c0             	cvtdq2ps xmm0,xmm0
100f3b5c:	f3 0f 58 01          	addss  xmm0,DWORD PTR [ecx]
100f3b60:	f3 0f 11 84 be 18 24 	movss  DWORD PTR [esi+edi*4+0x2418],xmm0
100f3b67:	00 00 
100f3b69:	8b 86 94 23 00 00    	mov    eax,DWORD PTR [esi+0x2394]
100f3b6f:	33 c9                	xor    ecx,ecx
100f3b71:	89 9c 86 84 23 00 00 	mov    DWORD PTR [esi+eax*4+0x2384],ebx
100f3b78:	ff 86 94 23 00 00    	inc    DWORD PTR [esi+0x2394]
100f3b7e:	8b 86 94 23 00 00    	mov    eax,DWORD PTR [esi+0x2394]
100f3b84:	83 f8 04             	cmp    eax,0x4
100f3b87:	f3 0f 10 8e 80 23 00 	movss  xmm1,DWORD PTR [esi+0x2380]
100f3b8e:	00 
100f3b8f:	0f 44 c1             	cmove  eax,ecx
100f3b92:	89 86 94 23 00 00    	mov    DWORD PTR [esi+0x2394],eax
100f3b98:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100f3b9d:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100f3ba1:	0f 2f c1             	comiss xmm0,xmm1
100f3ba4:	72 3f                	jb     0x100f3be5
100f3ba6:	0f 2e 0d 70 13 1a 10 	ucomiss xmm1,DWORD PTR ds:0x101a1370
100f3bad:	0f 5a c0             	cvtps2pd xmm0,xmm0
100f3bb0:	9f                   	lahf
100f3bb1:	f6 c4 44             	test   ah,0x44
100f3bb4:	7a 1b                	jp     0x100f3bd1
100f3bb6:	f2 0f 58 05 f8 1d 1a 	addsd  xmm0,QWORD PTR ds:0x101a1df8
100f3bbd:	10 
100f3bbe:	5b                   	pop    ebx
100f3bbf:	5f                   	pop    edi
100f3bc0:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
100f3bc4:	f3 0f 11 86 80 23 00 	movss  DWORD PTR [esi+0x2380],xmm0
100f3bcb:	00 
100f3bcc:	5e                   	pop    esi
100f3bcd:	5d                   	pop    ebp
100f3bce:	c2 0c 00             	ret    0xc
100f3bd1:	f2 0f 58 05 b8 da 1d 	addsd  xmm0,QWORD PTR ds:0x101ddab8
100f3bd8:	10 
100f3bd9:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
100f3bdd:	f3 0f 11 86 80 23 00 	movss  DWORD PTR [esi+0x2380],xmm0
100f3be4:	00 
100f3be5:	5b                   	pop    ebx
100f3be6:	5f                   	pop    edi
100f3be7:	5e                   	pop    esi
100f3be8:	5d                   	pop    ebp
100f3be9:	c2 0c 00             	ret    0xc
