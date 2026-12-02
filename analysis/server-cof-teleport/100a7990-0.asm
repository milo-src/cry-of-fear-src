
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100a7990 <.text+0xa6990>:
100a7990:	55                   	push   ebp
100a7991:	8b ec                	mov    ebp,esp
100a7993:	83 ec 0c             	sub    esp,0xc
100a7996:	56                   	push   esi
100a7997:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100a799a:	57                   	push   edi
100a799b:	8b f9                	mov    edi,ecx
100a799d:	85 f6                	test   esi,esi
100a799f:	0f 84 65 02 00 00    	je     0x100a7c0a
100a79a5:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100a79a8:	83 b8 cc 01 00 00 00 	cmp    DWORD PTR [eax+0x1cc],0x0
100a79af:	0f 84 55 02 00 00    	je     0x100a7c0a
100a79b5:	8b 88 d8 01 00 00    	mov    ecx,DWORD PTR [eax+0x1d8]
100a79bb:	53                   	push   ebx
100a79bc:	33 db                	xor    ebx,ebx
100a79be:	85 c9                	test   ecx,ecx
100a79c0:	74 19                	je     0x100a79db
100a79c2:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100a79c7:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100a79cd:	03 c1                	add    eax,ecx
100a79cf:	50                   	push   eax
100a79d0:	53                   	push   ebx
100a79d1:	e8 ba 0b 07 00       	call   0x10118590
100a79d6:	83 c4 08             	add    esp,0x8
100a79d9:	8b d8                	mov    ebx,eax
100a79db:	8b 16                	mov    edx,DWORD PTR [esi]
100a79dd:	8b ce                	mov    ecx,esi
100a79df:	ff 92 d0 00 00 00    	call   DWORD PTR [edx+0xd0]
100a79e5:	85 c0                	test   eax,eax
100a79e7:	0f 84 4d 01 00 00    	je     0x100a7b3a
100a79ed:	ff 76 04             	push   DWORD PTR [esi+0x4]
100a79f0:	e8 eb ab f6 ff       	call   0x100125e0
100a79f5:	8b f0                	mov    esi,eax
100a79f7:	83 c4 04             	add    esp,0x4
100a79fa:	85 f6                	test   esi,esi
100a79fc:	0f 84 38 01 00 00    	je     0x100a7b3a
100a7a02:	8b 57 04             	mov    edx,DWORD PTR [edi+0x4]
100a7a05:	83 ba d8 01 00 00 00 	cmp    DWORD PTR [edx+0x1d8],0x0
100a7a0c:	0f 85 28 01 00 00    	jne    0x100a7b3a
100a7a12:	8b 0d 88 31 22 10    	mov    ecx,DWORD PTR ds:0x10223188
100a7a18:	8b 92 cc 01 00 00    	mov    edx,DWORD PTR [edx+0x1cc]
100a7a1e:	03 91 98 00 00 00    	add    edx,DWORD PTR [ecx+0x98]
100a7a24:	52                   	push   edx
100a7a25:	6a 00                	push   0x0
100a7a27:	e8 64 0b 07 00       	call   0x10118590
100a7a2c:	8b f8                	mov    edi,eax
100a7a2e:	83 c4 08             	add    esp,0x8
100a7a31:	85 ff                	test   edi,edi
100a7a33:	0f 84 d0 01 00 00    	je     0x100a7c09
100a7a39:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
100a7a3c:	8b 06                	mov    eax,DWORD PTR [esi]
100a7a3e:	f3 0f 10 41 08       	movss  xmm0,DWORD PTR [ecx+0x8]
100a7a43:	f3 0f 11 45 f4       	movss  DWORD PTR [ebp-0xc],xmm0
100a7a48:	f3 0f 10 41 0c       	movss  xmm0,DWORD PTR [ecx+0xc]
100a7a4d:	f3 0f 11 45 f8       	movss  DWORD PTR [ebp-0x8],xmm0
100a7a52:	f3 0f 10 41 10       	movss  xmm0,DWORD PTR [ecx+0x10]
100a7a57:	8b ce                	mov    ecx,esi
100a7a59:	f3 0f 11 45 fc       	movss  DWORD PTR [ebp-0x4],xmm0
100a7a5e:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
100a7a64:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
100a7a69:	85 c0                	test   eax,eax
100a7a6b:	74 0b                	je     0x100a7a78
100a7a6d:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a7a70:	f3 0f 5c 80 e4 00 00 	subss  xmm0,DWORD PTR [eax+0xe4]
100a7a77:	00 
100a7a78:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
100a7a7f:	10 
100a7a80:	8d 45 f4             	lea    eax,[ebp-0xc]
100a7a83:	50                   	push   eax
100a7a84:	56                   	push   esi
100a7a85:	f3 0f 11 45 fc       	movss  DWORD PTR [ebp-0x4],xmm0
100a7a8a:	e8 51 25 07 00       	call   0x10119fe0
100a7a8f:	f3 0f 7e 45 f4       	movq   xmm0,QWORD PTR [ebp-0xc]
100a7a94:	83 c4 08             	add    esp,0x8
100a7a97:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
100a7a9a:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100a7a9d:	66 0f d6 86 18 06 00 	movq   QWORD PTR [esi+0x618],xmm0
100a7aa4:	00 
100a7aa5:	89 86 20 06 00 00    	mov    DWORD PTR [esi+0x620],eax
100a7aab:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100a7aae:	f3 0f 7e 40 50       	movq   xmm0,QWORD PTR [eax+0x50]
100a7ab3:	66 0f d6 41 50       	movq   QWORD PTR [ecx+0x50],xmm0
100a7ab8:	8b 40 58             	mov    eax,DWORD PTR [eax+0x58]
100a7abb:	89 41 58             	mov    DWORD PTR [ecx+0x58],eax
100a7abe:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100a7ac1:	f3 0f 7e 05 34 2f 22 	movq   xmm0,QWORD PTR ds:0x10222f34
100a7ac8:	10 
100a7ac9:	66 0f d6 41 2c       	movq   QWORD PTR [ecx+0x2c],xmm0
100a7ace:	a1 3c 2f 22 10       	mov    eax,ds:0x10222f3c
100a7ad3:	89 41 34             	mov    DWORD PTR [ecx+0x34],eax
100a7ad6:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100a7ad9:	f3 0f 7e 41 2c       	movq   xmm0,QWORD PTR [ecx+0x2c]
100a7ade:	66 0f d6 41 20       	movq   QWORD PTR [ecx+0x20],xmm0
100a7ae3:	8b 41 34             	mov    eax,DWORD PTR [ecx+0x34]
100a7ae6:	89 41 28             	mov    DWORD PTR [ecx+0x28],eax
100a7ae9:	8b ce                	mov    ecx,esi
100a7aeb:	8b 06                	mov    eax,DWORD PTR [esi]
100a7aed:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
100a7af3:	85 c0                	test   eax,eax
100a7af5:	74 19                	je     0x100a7b10
100a7af7:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100a7afa:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100a7afd:	8b 40 54             	mov    eax,DWORD PTR [eax+0x54]
100a7b00:	89 41 78             	mov    DWORD PTR [ecx+0x78],eax
100a7b03:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a7b06:	c7 80 a0 00 00 00 01 	mov    DWORD PTR [eax+0xa0],0x1
100a7b0d:	00 00 00 
100a7b10:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a7b13:	5b                   	pop    ebx
100a7b14:	5f                   	pop    edi
100a7b15:	81 a0 a8 01 00 00 ff 	and    DWORD PTR [eax+0x1a8],0xfffffdff
100a7b1c:	fd ff ff 
100a7b1f:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a7b22:	c7 80 a0 00 00 00 01 	mov    DWORD PTR [eax+0xa0],0x1
100a7b29:	00 00 00 
100a7b2c:	c6 86 a4 1e 00 00 00 	mov    BYTE PTR [esi+0x1ea4],0x0
100a7b33:	5e                   	pop    esi
100a7b34:	8b e5                	mov    esp,ebp
100a7b36:	5d                   	pop    ebp
100a7b37:	c2 10 00             	ret    0x10
100a7b3a:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
100a7b3d:	83 b9 d8 01 00 00 00 	cmp    DWORD PTR [ecx+0x1d8],0x0
100a7b44:	0f 84 bf 00 00 00    	je     0x100a7c09
100a7b4a:	85 db                	test   ebx,ebx
100a7b4c:	0f 84 b7 00 00 00    	je     0x100a7c09
100a7b52:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100a7b57:	8b 89 cc 01 00 00    	mov    ecx,DWORD PTR [ecx+0x1cc]
100a7b5d:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
100a7b63:	51                   	push   ecx
100a7b64:	6a 00                	push   0x0
100a7b66:	e8 25 0a 07 00       	call   0x10118590
100a7b6b:	8b f0                	mov    esi,eax
100a7b6d:	83 c4 08             	add    esp,0x8
100a7b70:	85 f6                	test   esi,esi
100a7b72:	0f 84 91 00 00 00    	je     0x100a7c09
100a7b78:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100a7b7b:	8d 45 f4             	lea    eax,[ebp-0xc]
100a7b7e:	50                   	push   eax
100a7b7f:	53                   	push   ebx
100a7b80:	f3 0f 10 41 08       	movss  xmm0,DWORD PTR [ecx+0x8]
100a7b85:	f3 0f 11 45 f4       	movss  DWORD PTR [ebp-0xc],xmm0
100a7b8a:	f3 0f 10 41 0c       	movss  xmm0,DWORD PTR [ecx+0xc]
100a7b8f:	f3 0f 11 45 f8       	movss  DWORD PTR [ebp-0x8],xmm0
100a7b94:	f3 0f 10 41 10       	movss  xmm0,DWORD PTR [ecx+0x10]
100a7b99:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
100a7ba0:	10 
100a7ba1:	f3 0f 11 45 fc       	movss  DWORD PTR [ebp-0x4],xmm0
100a7ba6:	e8 35 24 07 00       	call   0x10119fe0
100a7bab:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a7bae:	83 c4 08             	add    esp,0x8
100a7bb1:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
100a7bb4:	f3 0f 7e 40 50       	movq   xmm0,QWORD PTR [eax+0x50]
100a7bb9:	66 0f d6 41 50       	movq   QWORD PTR [ecx+0x50],xmm0
100a7bbe:	8b 40 58             	mov    eax,DWORD PTR [eax+0x58]
100a7bc1:	89 41 58             	mov    DWORD PTR [ecx+0x58],eax
100a7bc4:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
100a7bc7:	f3 0f 7e 05 34 2f 22 	movq   xmm0,QWORD PTR ds:0x10222f34
100a7bce:	10 
100a7bcf:	66 0f d6 41 2c       	movq   QWORD PTR [ecx+0x2c],xmm0
100a7bd4:	a1 3c 2f 22 10       	mov    eax,ds:0x10222f3c
100a7bd9:	89 41 34             	mov    DWORD PTR [ecx+0x34],eax
100a7bdc:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
100a7bdf:	f3 0f 7e 41 2c       	movq   xmm0,QWORD PTR [ecx+0x2c]
100a7be4:	66 0f d6 41 20       	movq   QWORD PTR [ecx+0x20],xmm0
100a7be9:	8b 41 34             	mov    eax,DWORD PTR [ecx+0x34]
100a7bec:	89 41 28             	mov    DWORD PTR [ecx+0x28],eax
100a7bef:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100a7bf2:	81 a0 a8 01 00 00 ff 	and    DWORD PTR [eax+0x1a8],0xfffffdff
100a7bf9:	fd ff ff 
100a7bfc:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100a7bff:	c7 80 a0 00 00 00 01 	mov    DWORD PTR [eax+0xa0],0x1
100a7c06:	00 00 00 
100a7c09:	5b                   	pop    ebx
100a7c0a:	5f                   	pop    edi
100a7c0b:	5e                   	pop    esi
100a7c0c:	8b e5                	mov    esp,ebp
100a7c0e:	5d                   	pop    ebp
100a7c0f:	c2 10 00             	ret    0x10
