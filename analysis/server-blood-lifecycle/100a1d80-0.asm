
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100a1d80 <.text+0xa0d80>:
100a1d80:	55                   	push   ebp
100a1d81:	8b ec                	mov    ebp,esp
100a1d83:	83 ec 5c             	sub    esp,0x5c
100a1d86:	56                   	push   esi
100a1d87:	8b f1                	mov    esi,ecx
100a1d89:	57                   	push   edi
100a1d8a:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
100a1d8d:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100a1d90:	f6 81 a4 01 00 00 02 	test   BYTE PTR [ecx+0x1a4],0x2
100a1d97:	74 42                	je     0x100a1ddb
100a1d99:	8b 91 88 01 00 00    	mov    edx,DWORD PTR [ecx+0x188]
100a1d9f:	b8 46 00 00 00       	mov    eax,0x46
100a1da4:	81 fa f7 00 00 00    	cmp    edx,0xf7
100a1daa:	0f 44 d0             	cmove  edx,eax
100a1dad:	f3 0f 2c 81 e4 01 00 	cvttss2si eax,DWORD PTR [ecx+0x1e4]
100a1db4:	00 
100a1db5:	8b ce                	mov    ecx,esi
100a1db7:	50                   	push   eax
100a1db8:	52                   	push   edx
100a1db9:	57                   	push   edi
100a1dba:	8d 45 dc             	lea    eax,[ebp-0x24]
100a1dbd:	50                   	push   eax
100a1dbe:	e8 2d 24 ff ff       	call   0x100941f0
100a1dc3:	50                   	push   eax
100a1dc4:	57                   	push   edi
100a1dc5:	8d 45 e8             	lea    eax,[ebp-0x18]
100a1dc8:	8b ce                	mov    ecx,esi
100a1dca:	50                   	push   eax
100a1dcb:	e8 c0 0d ff ff       	call   0x10092b90
100a1dd0:	50                   	push   eax
100a1dd1:	e8 2a 5a 07 00       	call   0x10117800
100a1dd6:	83 c4 10             	add    esp,0x10
100a1dd9:	eb 5c                	jmp    0x100a1e37
100a1ddb:	f3 0f 10 05 34 2f 22 	movss  xmm0,DWORD PTR ds:0x10222f34
100a1de2:	10 
100a1de3:	83 ec 0c             	sub    esp,0xc
100a1de6:	8b c4                	mov    eax,esp
100a1de8:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
100a1dec:	f3 0f 10 05 38 2f 22 	movss  xmm0,DWORD PTR ds:0x10222f38
100a1df3:	10 
100a1df4:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
100a1df9:	f3 0f 10 05 3c 2f 22 	movss  xmm0,DWORD PTR ds:0x10222f3c
100a1e00:	10 
100a1e01:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
100a1e06:	f3 0f 2c 81 e4 01 00 	cvttss2si eax,DWORD PTR [ecx+0x1e4]
100a1e0d:	00 
100a1e0e:	50                   	push   eax
100a1e0f:	ff b1 88 01 00 00    	push   DWORD PTR [ecx+0x188]
100a1e15:	8d 45 dc             	lea    eax,[ebp-0x24]
100a1e18:	8b ce                	mov    ecx,esi
100a1e1a:	57                   	push   edi
100a1e1b:	50                   	push   eax
100a1e1c:	e8 cf 23 ff ff       	call   0x100941f0
100a1e21:	50                   	push   eax
100a1e22:	57                   	push   edi
100a1e23:	8d 45 e8             	lea    eax,[ebp-0x18]
100a1e26:	8b ce                	mov    ecx,esi
100a1e28:	50                   	push   eax
100a1e29:	e8 62 0d ff ff       	call   0x10092b90
100a1e2e:	50                   	push   eax
100a1e2f:	e8 3c 59 07 00       	call   0x10117770
100a1e34:	83 c4 1c             	add    esp,0x1c
100a1e37:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a1e3a:	f6 80 a4 01 00 00 08 	test   BYTE PTR [eax+0x1a4],0x8
100a1e41:	0f 84 a7 00 00 00    	je     0x100a1eee
100a1e47:	57                   	push   edi
100a1e48:	8d 45 e8             	lea    eax,[ebp-0x18]
100a1e4b:	8b ce                	mov    ecx,esi
100a1e4d:	50                   	push   eax
100a1e4e:	e8 9d 23 ff ff       	call   0x100941f0
100a1e53:	57                   	push   edi
100a1e54:	8d 45 f4             	lea    eax,[ebp-0xc]
100a1e57:	8b ce                	mov    ecx,esi
100a1e59:	50                   	push   eax
100a1e5a:	e8 31 0d ff ff       	call   0x10092b90
100a1e5f:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a1e62:	f3 0f 10 4d e8       	movss  xmm1,DWORD PTR [ebp-0x18]
100a1e67:	f3 0f 10 55 ec       	movss  xmm2,DWORD PTR [ebp-0x14]
100a1e6c:	f3 0f 10 5d f0       	movss  xmm3,DWORD PTR [ebp-0x10]
100a1e71:	f3 0f 10 80 e4 01 00 	movss  xmm0,DWORD PTR [eax+0x1e4]
100a1e78:	00 
100a1e79:	8d 45 a4             	lea    eax,[ebp-0x5c]
100a1e7c:	f3 0f 59 c8          	mulss  xmm1,xmm0
100a1e80:	50                   	push   eax
100a1e81:	f3 0f 59 d0          	mulss  xmm2,xmm0
100a1e85:	8d 45 dc             	lea    eax,[ebp-0x24]
100a1e88:	6a 00                	push   0x0
100a1e8a:	f3 0f 59 d8          	mulss  xmm3,xmm0
100a1e8e:	f3 0f 58 c9          	addss  xmm1,xmm1
100a1e92:	6a 01                	push   0x1
100a1e94:	f3 0f 58 d2          	addss  xmm2,xmm2
100a1e98:	50                   	push   eax
100a1e99:	f3 0f 58 db          	addss  xmm3,xmm3
100a1e9d:	f3 0f 58 4d f4       	addss  xmm1,DWORD PTR [ebp-0xc]
100a1ea2:	8d 45 f4             	lea    eax,[ebp-0xc]
100a1ea5:	f3 0f 58 55 f8       	addss  xmm2,DWORD PTR [ebp-0x8]
100a1eaa:	50                   	push   eax
100a1eab:	f3 0f 58 5d fc       	addss  xmm3,DWORD PTR [ebp-0x4]
100a1eb0:	f3 0f 11 4d dc       	movss  DWORD PTR [ebp-0x24],xmm1
100a1eb5:	f3 0f 11 55 e0       	movss  DWORD PTR [ebp-0x20],xmm2
100a1eba:	f3 0f 11 5d e4       	movss  DWORD PTR [ebp-0x1c],xmm3
100a1ebf:	e8 3c 89 07 00       	call   0x1011a800
100a1ec4:	f3 0f 10 45 b4       	movss  xmm0,DWORD PTR [ebp-0x4c]
100a1ec9:	83 c4 14             	add    esp,0x14
100a1ecc:	0f 2e 05 90 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1390
100a1ed3:	9f                   	lahf
100a1ed4:	f6 c4 44             	test   ah,0x44
100a1ed7:	7b 15                	jnp    0x100a1eee
100a1ed9:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a1edc:	ff b0 88 01 00 00    	push   DWORD PTR [eax+0x188]
100a1ee2:	8d 45 a4             	lea    eax,[ebp-0x5c]
100a1ee5:	50                   	push   eax
100a1ee6:	e8 15 58 07 00       	call   0x10117700
100a1eeb:	83 c4 08             	add    esp,0x8
100a1eee:	5f                   	pop    edi
100a1eef:	5e                   	pop    esi
100a1ef0:	8b e5                	mov    esp,ebp
100a1ef2:	5d                   	pop    ebp
100a1ef3:	c2 10 00             	ret    0x10
