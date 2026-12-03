
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

100579c0 <.text+0x569c0>:
100579c0:	55                   	push   ebp
100579c1:	8b ec                	mov    ebp,esp
100579c3:	81 ec 1c 01 00 00    	sub    esp,0x11c
100579c9:	a1 00 06 19 10       	mov    eax,ds:0x10190600
100579ce:	33 c5                	xor    eax,ebp
100579d0:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
100579d3:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
100579d6:	83 ca ff             	or     edx,0xffffffff
100579d9:	53                   	push   ebx
100579da:	8b 5d 08             	mov    ebx,DWORD PTR [ebp+0x8]
100579dd:	33 c9                	xor    ecx,ecx
100579df:	56                   	push   esi
100579e0:	8b 75 28             	mov    esi,DWORD PTR [ebp+0x28]
100579e3:	89 b5 f8 fe ff ff    	mov    DWORD PTR [ebp-0x108],esi
100579e9:	57                   	push   edi
100579ea:	85 c0                	test   eax,eax
100579ec:	0f 8e b4 02 00 00    	jle    0x10057ca6
100579f2:	f3 0f 10 5d 24       	movss  xmm3,DWORD PTR [ebp+0x24]
100579f7:	8d 7b 08             	lea    edi,[ebx+0x8]
100579fa:	f3 0f 10 65 20       	movss  xmm4,DWORD PTR [ebp+0x20]
100579ff:	0f 57 d2             	xorps  xmm2,xmm2
10057a02:	f3 0f 10 6d 1c       	movss  xmm5,DWORD PTR [ebp+0x1c]
10057a07:	f3 0f 10 75 18       	movss  xmm6,DWORD PTR [ebp+0x18]
10057a0c:	f3 0f 10 7d 14       	movss  xmm7,DWORD PTR [ebp+0x14]
10057a11:	f3 0f 10 47 f8       	movss  xmm0,DWORD PTR [edi-0x8]
10057a16:	f3 0f 10 4f fc       	movss  xmm1,DWORD PTR [edi-0x4]
10057a1b:	f3 0f 5c c5          	subss  xmm0,xmm5
10057a1f:	f3 0f 5c cc          	subss  xmm1,xmm4
10057a23:	f3 0f 59 45 10       	mulss  xmm0,DWORD PTR [ebp+0x10]
10057a28:	f3 0f 59 cf          	mulss  xmm1,xmm7
10057a2c:	f3 0f 58 c8          	addss  xmm1,xmm0
10057a30:	f3 0f 10 07          	movss  xmm0,DWORD PTR [edi]
10057a34:	f3 0f 5c c3          	subss  xmm0,xmm3
10057a38:	f3 0f 59 c6          	mulss  xmm0,xmm6
10057a3c:	f3 0f 58 c8          	addss  xmm1,xmm0
10057a40:	0f 2f ca             	comiss xmm1,xmm2
10057a43:	f3 0f 11 8c 8d fc fe 	movss  DWORD PTR [ebp+ecx*4-0x104],xmm1
10057a4a:	ff ff 
10057a4c:	0f 47 d1             	cmova  edx,ecx
10057a4f:	41                   	inc    ecx
10057a50:	83 c7 0c             	add    edi,0xc
10057a53:	3b c8                	cmp    ecx,eax
10057a55:	7c ba                	jl     0x10057a11
10057a57:	89 95 f0 fe ff ff    	mov    DWORD PTR [ebp-0x110],edx
10057a5d:	83 fa ff             	cmp    edx,0xffffffff
10057a60:	0f 84 40 02 00 00    	je     0x10057ca6
10057a66:	8d 0c 52             	lea    ecx,[edx+edx*2]
10057a69:	bf 01 00 00 00       	mov    edi,0x1
10057a6e:	8b 04 8b             	mov    eax,DWORD PTR [ebx+ecx*4]
10057a71:	89 06                	mov    DWORD PTR [esi],eax
10057a73:	8b 44 8b 04          	mov    eax,DWORD PTR [ebx+ecx*4+0x4]
10057a77:	89 46 04             	mov    DWORD PTR [esi+0x4],eax
10057a7a:	8b 44 8b 08          	mov    eax,DWORD PTR [ebx+ecx*4+0x8]
10057a7e:	8b 4d 0c             	mov    ecx,DWORD PTR [ebp+0xc]
10057a81:	89 46 08             	mov    DWORD PTR [esi+0x8],eax
10057a84:	8d 42 01             	lea    eax,[edx+0x1]
10057a87:	33 f6                	xor    esi,esi
10057a89:	3b c1                	cmp    eax,ecx
10057a8b:	0f 45 f0             	cmovne esi,eax
10057a8e:	3b f2                	cmp    esi,edx
10057a90:	0f 84 fd 01 00 00    	je     0x10057c93
10057a96:	8b 85 f8 fe ff ff    	mov    eax,DWORD PTR [ebp-0x108]
10057a9c:	83 c0 14             	add    eax,0x14
10057a9f:	89 85 f4 fe ff ff    	mov    DWORD PTR [ebp-0x10c],eax
10057aa5:	66 66 66 0f 1f 84 00 	data16 data16 nop WORD PTR [eax+eax*1+0x0]
10057aac:	00 00 00 00 
10057ab0:	f3 0f 10 84 b5 fc fe 	movss  xmm0,DWORD PTR [ebp+esi*4-0x104]
10057ab7:	ff ff 
10057ab9:	0f 2f c2             	comiss xmm0,xmm2
10057abc:	76 3f                	jbe    0x10057afd
10057abe:	8b 95 f4 fe ff ff    	mov    edx,DWORD PTR [ebp-0x10c]
10057ac4:	8d 0c 76             	lea    ecx,[esi+esi*2]
10057ac7:	8b 04 8b             	mov    eax,DWORD PTR [ebx+ecx*4]
10057aca:	47                   	inc    edi
10057acb:	89 42 f8             	mov    DWORD PTR [edx-0x8],eax
10057ace:	8b 44 8b 04          	mov    eax,DWORD PTR [ebx+ecx*4+0x4]
10057ad2:	89 42 fc             	mov    DWORD PTR [edx-0x4],eax
10057ad5:	8b 44 8b 08          	mov    eax,DWORD PTR [ebx+ecx*4+0x8]
10057ad9:	8b ca                	mov    ecx,edx
10057adb:	8b 95 f0 fe ff ff    	mov    edx,DWORD PTR [ebp-0x110]
10057ae1:	89 01                	mov    DWORD PTR [ecx],eax
10057ae3:	83 c1 0c             	add    ecx,0xc
10057ae6:	8d 46 01             	lea    eax,[esi+0x1]
10057ae9:	89 8d f4 fe ff ff    	mov    DWORD PTR [ebp-0x10c],ecx
10057aef:	8b 4d 0c             	mov    ecx,DWORD PTR [ebp+0xc]
10057af2:	33 f6                	xor    esi,esi
10057af4:	3b c1                	cmp    eax,ecx
10057af6:	0f 45 f0             	cmovne esi,eax
10057af9:	3b f2                	cmp    esi,edx
10057afb:	75 b3                	jne    0x10057ab0
10057afd:	3b f2                	cmp    esi,edx
10057aff:	0f 84 8e 01 00 00    	je     0x10057c93
10057b05:	0f 2f 94 b5 fc fe ff 	comiss xmm2,DWORD PTR [ebp+esi*4-0x104]
10057b0c:	ff 
10057b0d:	8d 04 76             	lea    eax,[esi+esi*2]
10057b10:	8d 04 83             	lea    eax,[ebx+eax*4]
10057b13:	89 85 f4 fe ff ff    	mov    DWORD PTR [ebp-0x10c],eax
10057b19:	8d 14 7f             	lea    edx,[edi+edi*2]
10057b1c:	76 60                	jbe    0x10057b7e
10057b1e:	8d 95 e4 fe ff ff    	lea    edx,[ebp-0x11c]
10057b24:	85 f6                	test   esi,esi
10057b26:	52                   	push   edx
10057b27:	8d 55 1c             	lea    edx,[ebp+0x1c]
10057b2a:	52                   	push   edx
10057b2b:	8d 55 10             	lea    edx,[ebp+0x10]
10057b2e:	52                   	push   edx
10057b2f:	50                   	push   eax
10057b30:	8b c6                	mov    eax,esi
10057b32:	0f 4e c1             	cmovle eax,ecx
10057b35:	8d 04 40             	lea    eax,[eax+eax*2]
10057b38:	8d 40 fd             	lea    eax,[eax-0x3]
10057b3b:	8d 04 83             	lea    eax,[ebx+eax*4]
10057b3e:	50                   	push   eax
10057b3f:	e8 dc 11 00 00       	call   0x10058d20
10057b44:	8b 95 f8 fe ff ff    	mov    edx,DWORD PTR [ebp-0x108]
10057b4a:	8d 04 7f             	lea    eax,[edi+edi*2]
10057b4d:	f3 0f 10 85 e4 fe ff 	movss  xmm0,DWORD PTR [ebp-0x11c]
10057b54:	ff 
10057b55:	83 c4 14             	add    esp,0x14
10057b58:	0f 57 d2             	xorps  xmm2,xmm2
10057b5b:	f3 0f 11 04 82       	movss  DWORD PTR [edx+eax*4],xmm0
10057b60:	f3 0f 10 85 e8 fe ff 	movss  xmm0,DWORD PTR [ebp-0x118]
10057b67:	ff 
10057b68:	f3 0f 11 44 82 04    	movss  DWORD PTR [edx+eax*4+0x4],xmm0
10057b6e:	f3 0f 10 85 ec fe ff 	movss  xmm0,DWORD PTR [ebp-0x114]
10057b75:	ff 
10057b76:	f3 0f 11 44 82 08    	movss  DWORD PTR [edx+eax*4+0x8],xmm0
10057b7c:	eb 25                	jmp    0x10057ba3
10057b7e:	8b 00                	mov    eax,DWORD PTR [eax]
10057b80:	8b 8d f8 fe ff ff    	mov    ecx,DWORD PTR [ebp-0x108]
10057b86:	89 04 91             	mov    DWORD PTR [ecx+edx*4],eax
10057b89:	8b 85 f4 fe ff ff    	mov    eax,DWORD PTR [ebp-0x10c]
10057b8f:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10057b92:	89 44 91 04          	mov    DWORD PTR [ecx+edx*4+0x4],eax
10057b96:	8b 85 f4 fe ff ff    	mov    eax,DWORD PTR [ebp-0x10c]
10057b9c:	8b 40 08             	mov    eax,DWORD PTR [eax+0x8]
10057b9f:	89 44 91 08          	mov    DWORD PTR [ecx+edx*4+0x8],eax
10057ba3:	8b 4d 0c             	mov    ecx,DWORD PTR [ebp+0xc]
10057ba6:	8d 46 01             	lea    eax,[esi+0x1]
10057ba9:	33 f6                	xor    esi,esi
10057bab:	47                   	inc    edi
10057bac:	3b c1                	cmp    eax,ecx
10057bae:	0f 45 f0             	cmovne esi,eax
10057bb1:	0f 2f 94 b5 fc fe ff 	comiss xmm2,DWORD PTR [ebp+esi*4-0x104]
10057bb8:	ff 
10057bb9:	76 19                	jbe    0x10057bd4
10057bbb:	0f 1f 44 00 00       	nop    DWORD PTR [eax+eax*1+0x0]
10057bc0:	8d 46 01             	lea    eax,[esi+0x1]
10057bc3:	33 f6                	xor    esi,esi
10057bc5:	3b c1                	cmp    eax,ecx
10057bc7:	0f 45 f0             	cmovne esi,eax
10057bca:	0f 2f 94 b5 fc fe ff 	comiss xmm2,DWORD PTR [ebp+esi*4-0x104]
10057bd1:	ff 
10057bd2:	77 ec                	ja     0x10057bc0
10057bd4:	f3 0f 10 84 b5 fc fe 	movss  xmm0,DWORD PTR [ebp+esi*4-0x104]
10057bdb:	ff ff 
10057bdd:	85 f6                	test   esi,esi
10057bdf:	8b d6                	mov    edx,esi
10057be1:	0f 4e d1             	cmovle edx,ecx
10057be4:	4a                   	dec    edx
10057be5:	0f 2f c2             	comiss xmm0,xmm2
10057be8:	76 64                	jbe    0x10057c4e
10057bea:	0f 2f 94 95 fc fe ff 	comiss xmm2,DWORD PTR [ebp+edx*4-0x104]
10057bf1:	ff 
10057bf2:	76 5a                	jbe    0x10057c4e
10057bf4:	8d 85 e4 fe ff ff    	lea    eax,[ebp-0x11c]
10057bfa:	50                   	push   eax
10057bfb:	8d 45 1c             	lea    eax,[ebp+0x1c]
10057bfe:	50                   	push   eax
10057bff:	8d 45 10             	lea    eax,[ebp+0x10]
10057c02:	50                   	push   eax
10057c03:	8d 04 76             	lea    eax,[esi+esi*2]
10057c06:	8d 04 83             	lea    eax,[ebx+eax*4]
10057c09:	50                   	push   eax
10057c0a:	8d 04 52             	lea    eax,[edx+edx*2]
10057c0d:	8d 04 83             	lea    eax,[ebx+eax*4]
10057c10:	50                   	push   eax
10057c11:	e8 0a 11 00 00       	call   0x10058d20
10057c16:	8b 8d f8 fe ff ff    	mov    ecx,DWORD PTR [ebp-0x108]
10057c1c:	8d 04 7f             	lea    eax,[edi+edi*2]
10057c1f:	f3 0f 10 85 e4 fe ff 	movss  xmm0,DWORD PTR [ebp-0x11c]
10057c26:	ff 
10057c27:	83 c4 14             	add    esp,0x14
10057c2a:	47                   	inc    edi
10057c2b:	f3 0f 11 04 81       	movss  DWORD PTR [ecx+eax*4],xmm0
10057c30:	f3 0f 10 85 e8 fe ff 	movss  xmm0,DWORD PTR [ebp-0x118]
10057c37:	ff 
10057c38:	f3 0f 11 44 81 04    	movss  DWORD PTR [ecx+eax*4+0x4],xmm0
10057c3e:	f3 0f 10 85 ec fe ff 	movss  xmm0,DWORD PTR [ebp-0x114]
10057c45:	ff 
10057c46:	f3 0f 11 44 81 08    	movss  DWORD PTR [ecx+eax*4+0x8],xmm0
10057c4c:	eb 06                	jmp    0x10057c54
10057c4e:	8b 8d f8 fe ff ff    	mov    ecx,DWORD PTR [ebp-0x108]
10057c54:	3b b5 f0 fe ff ff    	cmp    esi,DWORD PTR [ebp-0x110]
10057c5a:	74 37                	je     0x10057c93
10057c5c:	8d 57 01             	lea    edx,[edi+0x1]
10057c5f:	8d 14 57             	lea    edx,[edi+edx*2]
10057c62:	8d 14 91             	lea    edx,[ecx+edx*4]
10057c65:	8d 0c 76             	lea    ecx,[esi+esi*2]
10057c68:	47                   	inc    edi
10057c69:	8b 04 8b             	mov    eax,DWORD PTR [ebx+ecx*4]
10057c6c:	8d 52 0c             	lea    edx,[edx+0xc]
10057c6f:	89 42 ec             	mov    DWORD PTR [edx-0x14],eax
10057c72:	8b 44 8b 04          	mov    eax,DWORD PTR [ebx+ecx*4+0x4]
10057c76:	89 42 f0             	mov    DWORD PTR [edx-0x10],eax
10057c79:	8b 44 8b 08          	mov    eax,DWORD PTR [ebx+ecx*4+0x8]
10057c7d:	89 42 f4             	mov    DWORD PTR [edx-0xc],eax
10057c80:	8d 46 01             	lea    eax,[esi+0x1]
10057c83:	33 f6                	xor    esi,esi
10057c85:	3b 45 0c             	cmp    eax,DWORD PTR [ebp+0xc]
10057c88:	0f 45 f0             	cmovne esi,eax
10057c8b:	3b b5 f0 fe ff ff    	cmp    esi,DWORD PTR [ebp-0x110]
10057c91:	75 d2                	jne    0x10057c65
10057c93:	8b c7                	mov    eax,edi
10057c95:	5f                   	pop    edi
10057c96:	5e                   	pop    esi
10057c97:	5b                   	pop    ebx
10057c98:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
10057c9b:	33 cd                	xor    ecx,ebp
10057c9d:	e8 1e c6 05 00       	call   0x100b42c0
10057ca2:	8b e5                	mov    esp,ebp
10057ca4:	5d                   	pop    ebp
10057ca5:	c3                   	ret
10057ca6:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
10057ca9:	33 c0                	xor    eax,eax
10057cab:	5f                   	pop    edi
10057cac:	5e                   	pop    esi
10057cad:	33 cd                	xor    ecx,ebp
10057caf:	5b                   	pop    ebx
10057cb0:	e8 0b c6 05 00       	call   0x100b42c0
10057cb5:	8b e5                	mov    esp,ebp
10057cb7:	5d                   	pop    ebp
10057cb8:	c3                   	ret
