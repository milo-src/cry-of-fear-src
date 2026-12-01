
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10040a40 <.text+0x3fa40>:
10040a40:	55                   	push   ebp
10040a41:	8b ec                	mov    ebp,esp
10040a43:	83 ec 70             	sub    esp,0x70
10040a46:	53                   	push   ebx
10040a47:	8b d9                	mov    ebx,ecx
10040a49:	8b 4d 08             	mov    ecx,DWORD PTR [ebp+0x8]
10040a4c:	56                   	push   esi
10040a4d:	57                   	push   edi
10040a4e:	8b 01                	mov    eax,DWORD PTR [ecx]
10040a50:	83 c0 fe             	add    eax,0xfffffffe
10040a53:	83 f8 04             	cmp    eax,0x4
10040a56:	0f 87 e4 03 00 00    	ja     0x10040e40
10040a5c:	ff 24 85 54 0e 04 10 	jmp    DWORD PTR [eax*4+0x10040e54]
10040a63:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
10040a66:	83 c0 50             	add    eax,0x50
10040a69:	50                   	push   eax
10040a6a:	e8 b1 88 0d 00       	call   0x10119320
10040a6f:	83 c4 04             	add    esp,0x4
10040a72:	8d 45 c8             	lea    eax,[ebp-0x38]
10040a75:	8b cb                	mov    ecx,ebx
10040a77:	50                   	push   eax
10040a78:	8d 45 ec             	lea    eax,[ebp-0x14]
10040a7b:	50                   	push   eax
10040a7c:	6a 00                	push   0x0
10040a7e:	e8 3d dd fc ff       	call   0x1000e7c0
10040a83:	8d 8b 84 01 00 00    	lea    ecx,[ebx+0x184]
10040a89:	e8 12 6d fd ff       	call   0x100177a0
10040a8e:	8d 8b 84 01 00 00    	lea    ecx,[ebx+0x184]
10040a94:	8b 78 04             	mov    edi,DWORD PTR [eax+0x4]
10040a97:	e8 04 6d fd ff       	call   0x100177a0
10040a9c:	f3 0f 10 97 78 01 00 	movss  xmm2,DWORD PTR [edi+0x178]
10040aa3:	00 
10040aa4:	8d 4d e0             	lea    ecx,[ebp-0x20]
10040aa7:	f3 0f 10 8f 7c 01 00 	movss  xmm1,DWORD PTR [edi+0x17c]
10040aae:	00 
10040aaf:	f3 0f 10 87 80 01 00 	movss  xmm0,DWORD PTR [edi+0x180]
10040ab6:	00 
10040ab7:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10040aba:	f3 0f 58 50 08       	addss  xmm2,DWORD PTR [eax+0x8]
10040abf:	f3 0f 58 48 0c       	addss  xmm1,DWORD PTR [eax+0xc]
10040ac4:	f3 0f 58 40 10       	addss  xmm0,DWORD PTR [eax+0x10]
10040ac9:	8d 45 d4             	lea    eax,[ebp-0x2c]
10040acc:	50                   	push   eax
10040acd:	f3 0f 5c 55 ec       	subss  xmm2,DWORD PTR [ebp-0x14]
10040ad2:	f3 0f 5c 4d f0       	subss  xmm1,DWORD PTR [ebp-0x10]
10040ad7:	f3 0f 5c 45 f4       	subss  xmm0,DWORD PTR [ebp-0xc]
10040adc:	f3 0f 11 55 e0       	movss  DWORD PTR [ebp-0x20],xmm2
10040ae1:	f3 0f 11 4d e4       	movss  DWORD PTR [ebp-0x1c],xmm1
10040ae6:	f3 0f 11 45 e8       	movss  DWORD PTR [ebp-0x18],xmm0
10040aeb:	e8 80 73 fd ff       	call   0x10017e70
10040af0:	83 ec 08             	sub    esp,0x8
10040af3:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3d4ccccd
10040afa:	3d 
10040afb:	c7 04 24 cd cc 4c bd 	mov    DWORD PTR [esp],0xbd4ccccd
10040b02:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
10040b08:	d8 45 d4             	fadd   DWORD PTR [ebp-0x2c]
10040b0b:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3d4ccccd
10040b12:	3d 
10040b13:	c7 04 24 cd cc 4c bd 	mov    DWORD PTR [esp],0xbd4ccccd
10040b1a:	d9 5d 08             	fstp   DWORD PTR [ebp+0x8]
10040b1d:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
10040b23:	d8 45 d8             	fadd   DWORD PTR [ebp-0x28]
10040b26:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
10040b2d:	00 
10040b2e:	c7 04 24 cd cc 4c bd 	mov    DWORD PTR [esp],0xbd4ccccd
10040b35:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
10040b38:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
10040b3e:	d8 45 dc             	fadd   DWORD PTR [ebp-0x24]
10040b41:	83 c4 08             	add    esp,0x8
10040b44:	8b cb                	mov    ecx,ebx
10040b46:	d9 5d f8             	fstp   DWORD PTR [ebp-0x8]
10040b49:	e8 12 f9 ff ff       	call   0x10040460
10040b4e:	f3 0f 10 05 40 1f 1a 	movss  xmm0,DWORD PTR ds:0x101a1f40
10040b55:	10 
10040b56:	83 ec 0c             	sub    esp,0xc
10040b59:	f3 0f 10 5d 08       	movss  xmm3,DWORD PTR [ebp+0x8]
10040b5e:	8b c4                	mov    eax,esp
10040b60:	f3 0f 10 55 fc       	movss  xmm2,DWORD PTR [ebp-0x4]
10040b65:	83 ec 0c             	sub    esp,0xc
10040b68:	f3 0f 10 4d f8       	movss  xmm1,DWORD PTR [ebp-0x8]
10040b6d:	f3 0f 59 d8          	mulss  xmm3,xmm0
10040b71:	f3 0f 59 d0          	mulss  xmm2,xmm0
10040b75:	f3 0f 59 c8          	mulss  xmm1,xmm0
10040b79:	f3 0f 11 18          	movss  DWORD PTR [eax],xmm3
10040b7d:	f3 0f 11 50 04       	movss  DWORD PTR [eax+0x4],xmm2
10040b82:	f3 0f 11 48 08       	movss  DWORD PTR [eax+0x8],xmm1
10040b87:	8b c4                	mov    eax,esp
10040b89:	f3 0f 10 45 ec       	movss  xmm0,DWORD PTR [ebp-0x14]
10040b8e:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
10040b92:	f3 0f 10 45 f0       	movss  xmm0,DWORD PTR [ebp-0x10]
10040b97:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
10040b9c:	f3 0f 10 45 f4       	movss  xmm0,DWORD PTR [ebp-0xc]
10040ba1:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
10040ba6:	ff 73 04             	push   DWORD PTR [ebx+0x4]
10040ba9:	e8 32 11 00 00       	call   0x10041ce0
10040bae:	83 c4 1c             	add    esp,0x1c
10040bb1:	5f                   	pop    edi
10040bb2:	5e                   	pop    esi
10040bb3:	5b                   	pop    ebx
10040bb4:	8b e5                	mov    esp,ebp
10040bb6:	5d                   	pop    ebp
10040bb7:	c2 04 00             	ret    0x4
10040bba:	f3 0f 2c 05 cc 67 22 	cvttss2si eax,DWORD PTR ds:0x102267cc
10040bc1:	10 
10040bc2:	6a 00                	push   0x0
10040bc4:	6a 00                	push   0x0
10040bc6:	6a 04                	push   0x4
10040bc8:	50                   	push   eax
10040bc9:	51                   	push   ecx
10040bca:	8b cb                	mov    ecx,ebx
10040bcc:	c7 04 24 00 00 5c 42 	mov    DWORD PTR [esp],0x425c0000
10040bd3:	e8 78 6d 04 00       	call   0x10087950
10040bd8:	8b c8                	mov    ecx,eax
10040bda:	85 c9                	test   ecx,ecx
10040bdc:	0f 84 66 02 00 00    	je     0x10040e48
10040be2:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
10040be5:	f6 80 a8 01 00 00 28 	test   BYTE PTR [eax+0x1a8],0x28
10040bec:	0f 84 99 00 00 00    	je     0x10040c8b
10040bf2:	f3 0f 10 0d 28 1f 1a 	movss  xmm1,DWORD PTR ds:0x101a1f28
10040bf9:	10 
10040bfa:	f3 0f 10 1d fc 1e 1a 	movss  xmm3,DWORD PTR ds:0x101a1efc
10040c01:	10 
10040c02:	c7 40 70 00 00 90 c1 	mov    DWORD PTR [eax+0x70],0xc1900000
10040c09:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
10040c0c:	c7 40 68 00 00 a0 40 	mov    DWORD PTR [eax+0x68],0x40a00000
10040c13:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10040c18:	8b 49 04             	mov    ecx,DWORD PTR [ecx+0x4]
10040c1b:	f3 0f 10 40 40       	movss  xmm0,DWORD PTR [eax+0x40]
10040c20:	f3 0f 10 61 20       	movss  xmm4,DWORD PTR [ecx+0x20]
10040c25:	f3 0f 10 51 24       	movss  xmm2,DWORD PTR [ecx+0x24]
10040c2a:	f3 0f 59 c1          	mulss  xmm0,xmm1
10040c2e:	f3 0f 5c e0          	subss  xmm4,xmm0
10040c32:	f3 0f 10 40 34       	movss  xmm0,DWORD PTR [eax+0x34]
10040c37:	f3 0f 59 c3          	mulss  xmm0,xmm3
10040c3b:	f3 0f 5c e0          	subss  xmm4,xmm0
10040c3f:	f3 0f 10 40 44       	movss  xmm0,DWORD PTR [eax+0x44]
10040c44:	f3 0f 59 c1          	mulss  xmm0,xmm1
10040c48:	f3 0f 5c d0          	subss  xmm2,xmm0
10040c4c:	f3 0f 10 40 38       	movss  xmm0,DWORD PTR [eax+0x38]
10040c51:	f3 0f 59 c3          	mulss  xmm0,xmm3
10040c55:	f3 0f 5c d0          	subss  xmm2,xmm0
10040c59:	f3 0f 10 40 48       	movss  xmm0,DWORD PTR [eax+0x48]
10040c5e:	f3 0f 59 c1          	mulss  xmm0,xmm1
10040c62:	f3 0f 10 49 28       	movss  xmm1,DWORD PTR [ecx+0x28]
10040c67:	f3 0f 5c c8          	subss  xmm1,xmm0
10040c6b:	0f 14 e2             	unpcklps xmm4,xmm2
10040c6e:	f3 0f 10 40 3c       	movss  xmm0,DWORD PTR [eax+0x3c]
10040c73:	f3 0f 59 c3          	mulss  xmm0,xmm3
10040c77:	66 0f d6 61 20       	movq   QWORD PTR [ecx+0x20],xmm4
10040c7c:	f3 0f 5c c8          	subss  xmm1,xmm0
10040c80:	f3 0f 11 4d dc       	movss  DWORD PTR [ebp-0x24],xmm1
10040c85:	8b 45 dc             	mov    eax,DWORD PTR [ebp-0x24]
10040c88:	89 41 28             	mov    DWORD PTR [ecx+0x28],eax
10040c8b:	6a 00                	push   0x0
10040c8d:	6a 00                	push   0x0
10040c8f:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
10040c95:	83 c4 08             	add    esp,0x8
10040c98:	8b 04 85 10 23 21 10 	mov    eax,DWORD PTR [eax*4+0x10212310]
10040c9f:	6a 64                	push   0x64
10040ca1:	6a 00                	push   0x0
10040ca3:	83 ec 08             	sub    esp,0x8
10040ca6:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10040cad:	3f 
10040cae:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10040cb5:	50                   	push   eax
10040cb6:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
10040cb9:	6a 01                	push   0x1
10040cbb:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10040cc1:	e8 2a bd 0b 00       	call   0x100fc9f0
10040cc6:	83 c4 1c             	add    esp,0x1c
10040cc9:	5f                   	pop    edi
10040cca:	5e                   	pop    esi
10040ccb:	5b                   	pop    ebx
10040ccc:	8b e5                	mov    esp,ebp
10040cce:	5d                   	pop    ebp
10040ccf:	c2 04 00             	ret    0x4
10040cd2:	f3 0f 2c 05 cc 67 22 	cvttss2si eax,DWORD PTR ds:0x102267cc
10040cd9:	10 
10040cda:	6a 00                	push   0x0
10040cdc:	6a 00                	push   0x0
10040cde:	6a 04                	push   0x4
10040ce0:	50                   	push   eax
10040ce1:	51                   	push   ecx
10040ce2:	8b cb                	mov    ecx,ebx
10040ce4:	c7 04 24 00 00 5c 42 	mov    DWORD PTR [esp],0x425c0000
10040ceb:	e8 60 6c 04 00       	call   0x10087950
10040cf0:	8b c8                	mov    ecx,eax
10040cf2:	85 c9                	test   ecx,ecx
10040cf4:	0f 84 4e 01 00 00    	je     0x10040e48
10040cfa:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
10040cfd:	f6 80 a8 01 00 00 28 	test   BYTE PTR [eax+0x1a8],0x28
10040d04:	74 85                	je     0x10040c8b
10040d06:	f3 0f 10 25 28 1f 1a 	movss  xmm4,DWORD PTR ds:0x101a1f28
10040d0d:	10 
10040d0e:	f3 0f 10 15 fc 1e 1a 	movss  xmm2,DWORD PTR ds:0x101a1efc
10040d15:	10 
10040d16:	c7 40 70 00 00 90 41 	mov    DWORD PTR [eax+0x70],0x41900000
10040d1d:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
10040d20:	c7 40 68 00 00 a0 40 	mov    DWORD PTR [eax+0x68],0x40a00000
10040d27:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10040d2c:	8b 49 04             	mov    ecx,DWORD PTR [ecx+0x4]
10040d2f:	f3 0f 10 68 40       	movss  xmm5,DWORD PTR [eax+0x40]
10040d34:	f3 0f 10 40 34       	movss  xmm0,DWORD PTR [eax+0x34]
10040d39:	f3 0f 10 58 44       	movss  xmm3,DWORD PTR [eax+0x44]
10040d3e:	f3 0f 10 48 48       	movss  xmm1,DWORD PTR [eax+0x48]
10040d43:	f3 0f 59 ec          	mulss  xmm5,xmm4
10040d47:	f3 0f 59 c2          	mulss  xmm0,xmm2
10040d4b:	f3 0f 58 69 20       	addss  xmm5,DWORD PTR [ecx+0x20]
10040d50:	f3 0f 59 dc          	mulss  xmm3,xmm4
10040d54:	f3 0f 59 cc          	mulss  xmm1,xmm4
10040d58:	f3 0f 58 59 24       	addss  xmm3,DWORD PTR [ecx+0x24]
10040d5d:	f3 0f 5c e8          	subss  xmm5,xmm0
10040d61:	f3 0f 10 40 38       	movss  xmm0,DWORD PTR [eax+0x38]
10040d66:	f3 0f 58 49 28       	addss  xmm1,DWORD PTR [ecx+0x28]
10040d6b:	f3 0f 59 c2          	mulss  xmm0,xmm2
10040d6f:	f3 0f 5c d8          	subss  xmm3,xmm0
10040d73:	f3 0f 10 40 3c       	movss  xmm0,DWORD PTR [eax+0x3c]
10040d78:	f3 0f 59 c2          	mulss  xmm0,xmm2
10040d7c:	0f 14 eb             	unpcklps xmm5,xmm3
10040d7f:	66 0f d6 69 20       	movq   QWORD PTR [ecx+0x20],xmm5
10040d84:	e9 f3 fe ff ff       	jmp    0x10040c7c
10040d89:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
10040d8c:	83 c0 50             	add    eax,0x50
10040d8f:	50                   	push   eax
10040d90:	e8 ab 84 0d 00       	call   0x10119240
10040d95:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
10040d98:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10040d9d:	f3 0f 10 0d c0 fe 1a 	movss  xmm1,DWORD PTR ds:0x101afec0
10040da4:	10 
10040da5:	f3 0f 10 61 08       	movss  xmm4,DWORD PTR [ecx+0x8]
10040daa:	f3 0f 11 65 e0       	movss  DWORD PTR [ebp-0x20],xmm4
10040daf:	f3 0f 10 69 0c       	movss  xmm5,DWORD PTR [ecx+0xc]
10040db4:	f3 0f 11 6d e4       	movss  DWORD PTR [ebp-0x1c],xmm5
10040db9:	f3 0f 10 71 10       	movss  xmm6,DWORD PTR [ecx+0x10]
10040dbe:	f3 0f 11 75 e8       	movss  DWORD PTR [ebp-0x18],xmm6
10040dc3:	f3 0f 10 50 38       	movss  xmm2,DWORD PTR [eax+0x38]
10040dc8:	f3 0f 10 58 3c       	movss  xmm3,DWORD PTR [eax+0x3c]
10040dcd:	f3 0f 10 40 34       	movss  xmm0,DWORD PTR [eax+0x34]
10040dd2:	8d 45 90             	lea    eax,[ebp-0x70]
10040dd5:	f3 0f 59 c1          	mulss  xmm0,xmm1
10040dd9:	50                   	push   eax
10040dda:	f3 0f 59 d1          	mulss  xmm2,xmm1
10040dde:	8d 45 d4             	lea    eax,[ebp-0x2c]
10040de1:	f3 0f 59 d9          	mulss  xmm3,xmm1
10040de5:	f3 0f 5c e0          	subss  xmm4,xmm0
10040de9:	f3 0f 5c ea          	subss  xmm5,xmm2
10040ded:	f3 0f 5c f3          	subss  xmm6,xmm3
10040df1:	f3 0f 11 65 d4       	movss  DWORD PTR [ebp-0x2c],xmm4
10040df6:	f3 0f 11 6d d8       	movss  DWORD PTR [ebp-0x28],xmm5
10040dfb:	f3 0f 11 75 dc       	movss  DWORD PTR [ebp-0x24],xmm6
10040e00:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
10040e06:	6a 01                	push   0x1
10040e08:	6a 00                	push   0x0
10040e0a:	50                   	push   eax
10040e0b:	8d 45 e0             	lea    eax,[ebp-0x20]
10040e0e:	50                   	push   eax
10040e0f:	e8 cc 99 0d 00       	call   0x1011a7e0
10040e14:	8b 4d c0             	mov    ecx,DWORD PTR [ebp-0x40]
10040e17:	83 c4 1c             	add    esp,0x1c
10040e1a:	85 c9                	test   ecx,ecx
10040e1c:	74 2a                	je     0x10040e48
10040e1e:	8b 49 7c             	mov    ecx,DWORD PTR [ecx+0x7c]
10040e21:	f3 0f 10 05 cc 67 22 	movss  xmm0,DWORD PTR ds:0x102267cc
10040e28:	10 
10040e29:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
10040e2c:	6a 04                	push   0x4
10040e2e:	8b 11                	mov    edx,DWORD PTR [ecx]
10040e30:	51                   	push   ecx
10040e31:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10040e36:	50                   	push   eax
10040e37:	50                   	push   eax
10040e38:	ff 52 64             	call   DWORD PTR [edx+0x64]
10040e3b:	e9 4b fe ff ff       	jmp    0x10040c8b
10040e40:	51                   	push   ecx
10040e41:	8b cb                	mov    ecx,ebx
10040e43:	e8 c8 e4 07 00       	call   0x100bf310
10040e48:	5f                   	pop    edi
10040e49:	5e                   	pop    esi
10040e4a:	5b                   	pop    ebx
10040e4b:	8b e5                	mov    esp,ebp
10040e4d:	5d                   	pop    ebp
10040e4e:	c2 04 00             	ret    0x4
