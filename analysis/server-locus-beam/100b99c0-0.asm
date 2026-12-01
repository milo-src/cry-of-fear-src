
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100b99c0 <.text+0xb89c0>:
100b99c0:	55                   	push   ebp
100b99c1:	8b ec                	mov    ebp,esp
100b99c3:	83 ec 24             	sub    esp,0x24
100b99c6:	53                   	push   ebx
100b99c7:	56                   	push   esi
100b99c8:	57                   	push   edi
100b99c9:	8b f9                	mov    edi,ecx
100b99cb:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100b99ce:	8b 80 88 01 00 00    	mov    eax,DWORD PTR [eax+0x188]
100b99d4:	83 f8 03             	cmp    eax,0x3
100b99d7:	0f 87 93 02 00 00    	ja     0x100b9c70
100b99dd:	ff 24 85 e8 9d 0b 10 	jmp    DWORD PTR [eax*4+0x100b9de8]
100b99e4:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100b99e9:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100b99ec:	56                   	push   esi
100b99ed:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100b99f3:	03 87 e4 00 00 00    	add    eax,DWORD PTR [edi+0xe4]
100b99f9:	50                   	push   eax
100b99fa:	6a 00                	push   0x0
100b99fc:	e8 ff ea 05 00       	call   0x10118500
100b9a01:	8b 0d 88 31 22 10    	mov    ecx,DWORD PTR ds:0x10223188
100b9a07:	56                   	push   esi
100b9a08:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
100b9a0b:	8b 89 98 00 00 00    	mov    ecx,DWORD PTR [ecx+0x98]
100b9a11:	03 8f e8 00 00 00    	add    ecx,DWORD PTR [edi+0xe8]
100b9a17:	51                   	push   ecx
100b9a18:	6a 00                	push   0x0
100b9a1a:	e8 e1 ea 05 00       	call   0x10118500
100b9a1f:	83 c4 18             	add    esp,0x18
100b9a22:	8b d8                	mov    ebx,eax
100b9a24:	83 7d 08 00          	cmp    DWORD PTR [ebp+0x8],0x0
100b9a28:	0f 84 af 03 00 00    	je     0x100b9ddd
100b9a2e:	85 db                	test   ebx,ebx
100b9a30:	0f 84 a7 03 00 00    	je     0x100b9ddd
100b9a36:	8b 0d 88 31 22 10    	mov    ecx,DWORD PTR ds:0x10223188
100b9a3c:	ff b7 ec 00 00 00    	push   DWORD PTR [edi+0xec]
100b9a42:	8b 81 98 00 00 00    	mov    eax,DWORD PTR [ecx+0x98]
100b9a48:	03 87 dc 00 00 00    	add    eax,DWORD PTR [edi+0xdc]
100b9a4e:	50                   	push   eax
100b9a4f:	e8 4c 8c fd ff       	call   0x100926a0
100b9a54:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
100b9a57:	8b f0                	mov    esi,eax
100b9a59:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
100b9a5f:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
100b9a65:	8b 4d 08             	mov    ecx,DWORD PTR [ebp+0x8]
100b9a68:	83 c4 0c             	add    esp,0xc
100b9a6b:	8b 49 04             	mov    ecx,DWORD PTR [ecx+0x4]
100b9a6e:	50                   	push   eax
100b9a6f:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
100b9a75:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
100b9a7b:	83 c4 04             	add    esp,0x4
100b9a7e:	8b ce                	mov    ecx,esi
100b9a80:	50                   	push   eax
100b9a81:	e8 ba ab fd ff       	call   0x10094640
100b9a86:	e9 e8 01 00 00       	jmp    0x100b9c73
100b9a8b:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100b9a90:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100b9a93:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100b9a99:	03 87 e4 00 00 00    	add    eax,DWORD PTR [edi+0xe4]
100b9a9f:	50                   	push   eax
100b9aa0:	56                   	push   esi
100b9aa1:	8d 45 dc             	lea    eax,[ebp-0x24]
100b9aa4:	57                   	push   edi
100b9aa5:	50                   	push   eax
100b9aa6:	e8 65 e6 ff ff       	call   0x100b8110
100b9aab:	56                   	push   esi
100b9aac:	f3 0f 7e 00          	movq   xmm0,QWORD PTR [eax]
100b9ab0:	66 0f d6 45 f4       	movq   QWORD PTR [ebp-0xc],xmm0
100b9ab5:	8b 40 08             	mov    eax,DWORD PTR [eax+0x8]
100b9ab8:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
100b9abb:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100b9ac0:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100b9ac6:	03 87 e8 00 00 00    	add    eax,DWORD PTR [edi+0xe8]
100b9acc:	50                   	push   eax
100b9acd:	6a 00                	push   0x0
100b9acf:	e8 2c ea 05 00       	call   0x10118500
100b9ad4:	8b d8                	mov    ebx,eax
100b9ad6:	83 c4 1c             	add    esp,0x1c
100b9ad9:	85 db                	test   ebx,ebx
100b9adb:	0f 84 fc 02 00 00    	je     0x100b9ddd
100b9ae1:	8b 0d 88 31 22 10    	mov    ecx,DWORD PTR ds:0x10223188
100b9ae7:	ff b7 ec 00 00 00    	push   DWORD PTR [edi+0xec]
100b9aed:	8b 89 98 00 00 00    	mov    ecx,DWORD PTR [ecx+0x98]
100b9af3:	03 8f dc 00 00 00    	add    ecx,DWORD PTR [edi+0xdc]
100b9af9:	51                   	push   ecx
100b9afa:	e8 a1 8b fd ff       	call   0x100926a0
100b9aff:	8b f0                	mov    esi,eax
100b9b01:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100b9b04:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100b9b0a:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
100b9b10:	83 c4 0c             	add    esp,0xc
100b9b13:	8b ce                	mov    ecx,esi
100b9b15:	50                   	push   eax
100b9b16:	8d 45 f4             	lea    eax,[ebp-0xc]
100b9b19:	50                   	push   eax
100b9b1a:	e8 71 f0 fd ff       	call   0x10098b90
100b9b1f:	e9 4f 01 00 00       	jmp    0x100b9c73
100b9b24:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100b9b29:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100b9b2c:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100b9b32:	03 87 e4 00 00 00    	add    eax,DWORD PTR [edi+0xe4]
100b9b38:	50                   	push   eax
100b9b39:	56                   	push   esi
100b9b3a:	8d 45 dc             	lea    eax,[ebp-0x24]
100b9b3d:	57                   	push   edi
100b9b3e:	50                   	push   eax
100b9b3f:	e8 cc e5 ff ff       	call   0x100b8110
100b9b44:	f3 0f 7e 00          	movq   xmm0,QWORD PTR [eax]
100b9b48:	66 0f d6 45 f4       	movq   QWORD PTR [ebp-0xc],xmm0
100b9b4d:	8b 40 08             	mov    eax,DWORD PTR [eax+0x8]
100b9b50:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
100b9b53:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100b9b58:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100b9b5e:	03 87 e8 00 00 00    	add    eax,DWORD PTR [edi+0xe8]
100b9b64:	50                   	push   eax
100b9b65:	56                   	push   esi
100b9b66:	8d 45 dc             	lea    eax,[ebp-0x24]
100b9b69:	57                   	push   edi
100b9b6a:	50                   	push   eax
100b9b6b:	e8 a0 e5 ff ff       	call   0x100b8110
100b9b70:	ff b7 ec 00 00 00    	push   DWORD PTR [edi+0xec]
100b9b76:	f3 0f 7e 00          	movq   xmm0,QWORD PTR [eax]
100b9b7a:	66 0f d6 45 e8       	movq   QWORD PTR [ebp-0x18],xmm0
100b9b7f:	8b 40 08             	mov    eax,DWORD PTR [eax+0x8]
100b9b82:	89 45 f0             	mov    DWORD PTR [ebp-0x10],eax
100b9b85:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100b9b8a:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100b9b90:	03 87 dc 00 00 00    	add    eax,DWORD PTR [edi+0xdc]
100b9b96:	50                   	push   eax
100b9b97:	e8 04 8b fd ff       	call   0x100926a0
100b9b9c:	83 c4 28             	add    esp,0x28
100b9b9f:	8b f0                	mov    esi,eax
100b9ba1:	8d 45 e8             	lea    eax,[ebp-0x18]
100b9ba4:	8b ce                	mov    ecx,esi
100b9ba6:	50                   	push   eax
100b9ba7:	8d 45 f4             	lea    eax,[ebp-0xc]
100b9baa:	50                   	push   eax
100b9bab:	e8 40 f0 fd ff       	call   0x10098bf0
100b9bb0:	e9 be 00 00 00       	jmp    0x100b9c73
100b9bb5:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100b9bba:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100b9bbd:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100b9bc3:	03 87 e4 00 00 00    	add    eax,DWORD PTR [edi+0xe4]
100b9bc9:	50                   	push   eax
100b9bca:	56                   	push   esi
100b9bcb:	8d 45 dc             	lea    eax,[ebp-0x24]
100b9bce:	57                   	push   edi
100b9bcf:	50                   	push   eax
100b9bd0:	e8 3b e5 ff ff       	call   0x100b8110
100b9bd5:	f3 0f 7e 00          	movq   xmm0,QWORD PTR [eax]
100b9bd9:	66 0f d6 45 f4       	movq   QWORD PTR [ebp-0xc],xmm0
100b9bde:	8b 40 08             	mov    eax,DWORD PTR [eax+0x8]
100b9be1:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
100b9be4:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100b9be9:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100b9bef:	03 87 e8 00 00 00    	add    eax,DWORD PTR [edi+0xe8]
100b9bf5:	50                   	push   eax
100b9bf6:	56                   	push   esi
100b9bf7:	8d 45 dc             	lea    eax,[ebp-0x24]
100b9bfa:	57                   	push   edi
100b9bfb:	50                   	push   eax
100b9bfc:	e8 3f e6 ff ff       	call   0x100b8240
100b9c01:	ff b7 ec 00 00 00    	push   DWORD PTR [edi+0xec]
100b9c07:	f3 0f 7e 00          	movq   xmm0,QWORD PTR [eax]
100b9c0b:	66 0f d6 45 e8       	movq   QWORD PTR [ebp-0x18],xmm0
100b9c10:	8b 40 08             	mov    eax,DWORD PTR [eax+0x8]
100b9c13:	89 45 f0             	mov    DWORD PTR [ebp-0x10],eax
100b9c16:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100b9c1b:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100b9c21:	03 87 dc 00 00 00    	add    eax,DWORD PTR [edi+0xdc]
100b9c27:	50                   	push   eax
100b9c28:	e8 73 8a fd ff       	call   0x100926a0
100b9c2d:	f3 0f 10 45 f4       	movss  xmm0,DWORD PTR [ebp-0xc]
100b9c32:	83 c4 28             	add    esp,0x28
100b9c35:	f3 0f 58 45 e8       	addss  xmm0,DWORD PTR [ebp-0x18]
100b9c3a:	8b f0                	mov    esi,eax
100b9c3c:	8d 45 dc             	lea    eax,[ebp-0x24]
100b9c3f:	8b ce                	mov    ecx,esi
100b9c41:	50                   	push   eax
100b9c42:	8d 45 f4             	lea    eax,[ebp-0xc]
100b9c45:	f3 0f 11 45 dc       	movss  DWORD PTR [ebp-0x24],xmm0
100b9c4a:	f3 0f 10 45 f8       	movss  xmm0,DWORD PTR [ebp-0x8]
100b9c4f:	f3 0f 58 45 ec       	addss  xmm0,DWORD PTR [ebp-0x14]
100b9c54:	50                   	push   eax
100b9c55:	f3 0f 11 45 e0       	movss  DWORD PTR [ebp-0x20],xmm0
100b9c5a:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
100b9c5f:	f3 0f 58 45 f0       	addss  xmm0,DWORD PTR [ebp-0x10]
100b9c64:	f3 0f 11 45 e4       	movss  DWORD PTR [ebp-0x1c],xmm0
100b9c69:	e8 82 ef fd ff       	call   0x10098bf0
100b9c6e:	eb 03                	jmp    0x100b9c73
100b9c70:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100b9c73:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100b9c76:	f3 0f 2c 90 5c 01 00 	cvttss2si edx,DWORD PTR [eax+0x15c]
100b9c7d:	00 
100b9c7e:	f3 0f 2c 88 58 01 00 	cvttss2si ecx,DWORD PTR [eax+0x158]
100b9c85:	00 
100b9c86:	f3 0f 2c 80 54 01 00 	cvttss2si eax,DWORD PTR [eax+0x154]
100b9c8d:	00 
100b9c8e:	66 0f 6e c0          	movd   xmm0,eax
100b9c92:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100b9c95:	0f 5b c0             	cvtdq2ps xmm0,xmm0
100b9c98:	f3 0f 11 80 54 01 00 	movss  DWORD PTR [eax+0x154],xmm0
100b9c9f:	00 
100b9ca0:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100b9ca3:	66 0f 6e c1          	movd   xmm0,ecx
100b9ca7:	0f 5b c0             	cvtdq2ps xmm0,xmm0
100b9caa:	f3 0f 11 80 58 01 00 	movss  DWORD PTR [eax+0x158],xmm0
100b9cb1:	00 
100b9cb2:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100b9cb5:	66 0f 6e c2          	movd   xmm0,edx
100b9cb9:	0f 5b c0             	cvtdq2ps xmm0,xmm0
100b9cbc:	f3 0f 11 80 5c 01 00 	movss  DWORD PTR [eax+0x15c],xmm0
100b9cc3:	00 
100b9cc4:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100b9cc7:	f3 0f 2c 80 50 01 00 	cvttss2si eax,DWORD PTR [eax+0x150]
100b9cce:	00 
100b9ccf:	66 0f 6e c0          	movd   xmm0,eax
100b9cd3:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100b9cd6:	0f 5b c0             	cvtdq2ps xmm0,xmm0
100b9cd9:	f3 0f 11 80 50 01 00 	movss  DWORD PTR [eax+0x150],xmm0
100b9ce0:	00 
100b9ce1:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100b9ce4:	8b 87 f0 00 00 00    	mov    eax,DWORD PTR [edi+0xf0]
100b9cea:	89 81 14 01 00 00    	mov    DWORD PTR [ecx+0x114],eax
100b9cf0:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100b9cf3:	8b 87 f4 00 00 00    	mov    eax,DWORD PTR [edi+0xf4]
100b9cf9:	89 81 34 01 00 00    	mov    DWORD PTR [ecx+0x134],eax
100b9cff:	66 0f 6e 87 f8 00 00 	movd   xmm0,DWORD PTR [edi+0xf8]
100b9d06:	00 
100b9d07:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100b9d0a:	0f 5b c0             	cvtdq2ps xmm0,xmm0
100b9d0d:	f3 0f 11 80 38 01 00 	movss  DWORD PTR [eax+0x138],xmm0
100b9d14:	00 
100b9d15:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
100b9d18:	8b 8f 08 01 00 00    	mov    ecx,DWORD PTR [edi+0x108]
100b9d1e:	81 e1 f0 00 00 00    	and    ecx,0xf0
100b9d24:	8b 82 4c 01 00 00    	mov    eax,DWORD PTR [edx+0x14c]
100b9d2a:	83 e0 0f             	and    eax,0xf
100b9d2d:	0b c8                	or     ecx,eax
100b9d2f:	89 8a 4c 01 00 00    	mov    DWORD PTR [edx+0x14c],ecx
100b9d35:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100b9d38:	8b 87 00 01 00 00    	mov    eax,DWORD PTR [edi+0x100]
100b9d3e:	89 81 e4 01 00 00    	mov    DWORD PTR [ecx+0x1e4],eax
100b9d44:	66 0f 6e 87 04 01 00 	movd   xmm0,DWORD PTR [edi+0x104]
100b9d4b:	00 
100b9d4c:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100b9d4f:	0f 5b c0             	cvtdq2ps xmm0,xmm0
100b9d52:	f3 0f 11 80 68 01 00 	movss  DWORD PTR [eax+0x168],xmm0
100b9d59:	00 
100b9d5a:	0f 57 c0             	xorps  xmm0,xmm0
100b9d5d:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100b9d60:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100b9d63:	8b 80 a4 01 00 00    	mov    eax,DWORD PTR [eax+0x1a4]
100b9d69:	83 e0 78             	and    eax,0x78
100b9d6c:	09 81 a4 01 00 00    	or     DWORD PTR [ecx+0x1a4],eax
100b9d72:	f3 0f 10 8f fc 00 00 	movss  xmm1,DWORD PTR [edi+0xfc]
100b9d79:	00 
100b9d7a:	0f 2e c8             	ucomiss xmm1,xmm0
100b9d7d:	9f                   	lahf
100b9d7e:	f6 c4 44             	test   ah,0x44
100b9d81:	7b 1c                	jnp    0x100b9d9f
100b9d83:	8b 06                	mov    eax,DWORD PTR [esi]
100b9d85:	c7 46 78 e0 28 10 10 	mov    DWORD PTR [esi+0x78],0x101028e0
100b9d8c:	f3 0f 10 87 fc 00 00 	movss  xmm0,DWORD PTR [edi+0xfc]
100b9d93:	00 
100b9d94:	51                   	push   ecx
100b9d95:	8b ce                	mov    ecx,esi
100b9d97:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100b9d9c:	ff 50 08             	call   DWORD PTR [eax+0x8]
100b9d9f:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100b9da2:	8b 87 e0 00 00 00    	mov    eax,DWORD PTR [edi+0xe0]
100b9da8:	89 81 d0 01 00 00    	mov    DWORD PTR [ecx+0x1d0],eax
100b9dae:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100b9db1:	8b 88 cc 01 00 00    	mov    ecx,DWORD PTR [eax+0x1cc]
100b9db7:	85 c9                	test   ecx,ecx
100b9db9:	74 22                	je     0x100b9ddd
100b9dbb:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100b9dc0:	51                   	push   ecx
100b9dc1:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100b9dc8:	6a 03                	push   0x3
100b9dca:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100b9dd0:	57                   	push   edi
100b9dd1:	03 c1                	add    eax,ecx
100b9dd3:	56                   	push   esi
100b9dd4:	50                   	push   eax
100b9dd5:	e8 16 82 04 00       	call   0x10101ff0
100b9dda:	83 c4 14             	add    esp,0x14
100b9ddd:	5f                   	pop    edi
100b9dde:	5e                   	pop    esi
100b9ddf:	5b                   	pop    ebx
100b9de0:	8b e5                	mov    esp,ebp
100b9de2:	5d                   	pop    ebp
100b9de3:	c2 10 00             	ret    0x10
