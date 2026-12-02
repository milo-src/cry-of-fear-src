
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100e6bc0 <.text+0xe5bc0>:
100e6bc0:	55                   	push   ebp
100e6bc1:	8b ec                	mov    ebp,esp
100e6bc3:	83 ec 68             	sub    esp,0x68
100e6bc6:	56                   	push   esi
100e6bc7:	8b f1                	mov    esi,ecx
100e6bc9:	57                   	push   edi
100e6bca:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e6bcd:	83 c0 74             	add    eax,0x74
100e6bd0:	50                   	push   eax
100e6bd1:	e8 4a 27 03 00       	call   0x10119320
100e6bd6:	8b 06                	mov    eax,DWORD PTR [esi]
100e6bd8:	8d 4d f4             	lea    ecx,[ebp-0xc]
100e6bdb:	83 c4 04             	add    esp,0x4
100e6bde:	51                   	push   ecx
100e6bdf:	8b ce                	mov    ecx,esi
100e6be1:	ff 90 28 02 00 00    	call   DWORD PTR [eax+0x228]
100e6be7:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100e6bec:	f3 0f 10 05 70 b6 1a 	movss  xmm0,DWORD PTR ds:0x101ab670
100e6bf3:	10 
100e6bf4:	f3 0f 10 65 f4       	movss  xmm4,DWORD PTR [ebp-0xc]
100e6bf9:	f3 0f 10 48 28       	movss  xmm1,DWORD PTR [eax+0x28]
100e6bfe:	f3 0f 10 50 2c       	movss  xmm2,DWORD PTR [eax+0x2c]
100e6c03:	f3 0f 10 58 30       	movss  xmm3,DWORD PTR [eax+0x30]
100e6c08:	8d 45 98             	lea    eax,[ebp-0x68]
100e6c0b:	f3 0f 59 c8          	mulss  xmm1,xmm0
100e6c0f:	50                   	push   eax
100e6c10:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e6c13:	f3 0f 59 d0          	mulss  xmm2,xmm0
100e6c17:	f3 0f 59 d8          	mulss  xmm3,xmm0
100e6c1b:	f3 0f 58 e1          	addss  xmm4,xmm1
100e6c1f:	f3 0f 10 4d f8       	movss  xmm1,DWORD PTR [ebp-0x8]
100e6c24:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
100e6c29:	f3 0f 58 ca          	addss  xmm1,xmm2
100e6c2d:	f3 0f 58 c3          	addss  xmm0,xmm3
100e6c31:	f3 0f 11 65 e8       	movss  DWORD PTR [ebp-0x18],xmm4
100e6c36:	f3 0f 11 4d ec       	movss  DWORD PTR [ebp-0x14],xmm1
100e6c3b:	f3 0f 11 45 f0       	movss  DWORD PTR [ebp-0x10],xmm0
100e6c40:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100e6c46:	8d 45 e8             	lea    eax,[ebp-0x18]
100e6c49:	6a 00                	push   0x0
100e6c4b:	50                   	push   eax
100e6c4c:	8d 45 f4             	lea    eax,[ebp-0xc]
100e6c4f:	50                   	push   eax
100e6c50:	e8 ab 3b 03 00       	call   0x1011a800
100e6c55:	f3 0f 10 45 a8       	movss  xmm0,DWORD PTR [ebp-0x58]
100e6c5a:	83 c4 14             	add    esp,0x14
100e6c5d:	f3 0f 10 0d 90 13 1a 	movss  xmm1,DWORD PTR ds:0x101a1390
100e6c64:	10 
100e6c65:	0f 2f c1             	comiss xmm0,xmm1
100e6c68:	0f 82 c3 00 00 00    	jb     0x100e6d31
100e6c6e:	8d 45 98             	lea    eax,[ebp-0x68]
100e6c71:	50                   	push   eax
100e6c72:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e6c75:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100e6c7b:	8d 45 e8             	lea    eax,[ebp-0x18]
100e6c7e:	6a 03                	push   0x3
100e6c80:	6a 00                	push   0x0
100e6c82:	50                   	push   eax
100e6c83:	8d 45 f4             	lea    eax,[ebp-0xc]
100e6c86:	50                   	push   eax
100e6c87:	e8 54 3b 03 00       	call   0x1011a7e0
100e6c8c:	f3 0f 10 05 90 13 1a 	movss  xmm0,DWORD PTR ds:0x101a1390
100e6c93:	10 
100e6c94:	83 c4 18             	add    esp,0x18
100e6c97:	0f 2f 45 a8          	comiss xmm0,DWORD PTR [ebp-0x58]
100e6c9b:	0f 86 e8 01 00 00    	jbe    0x100e6e89
100e6ca1:	8b 45 c8             	mov    eax,DWORD PTR [ebp-0x38]
100e6ca4:	85 c0                	test   eax,eax
100e6ca6:	75 0e                	jne    0x100e6cb6
100e6ca8:	50                   	push   eax
100e6ca9:	ff 15 5c 30 22 10    	call   DWORD PTR ds:0x1022305c
100e6caf:	83 c4 04             	add    esp,0x4
100e6cb2:	85 c0                	test   eax,eax
100e6cb4:	74 13                	je     0x100e6cc9
100e6cb6:	8b 48 7c             	mov    ecx,DWORD PTR [eax+0x7c]
100e6cb9:	85 c9                	test   ecx,ecx
100e6cbb:	74 0c                	je     0x100e6cc9
100e6cbd:	8b 01                	mov    eax,DWORD PTR [ecx]
100e6cbf:	ff 90 c0 00 00 00    	call   DWORD PTR [eax+0xc0]
100e6cc5:	85 c0                	test   eax,eax
100e6cc7:	74 4b                	je     0x100e6d14
100e6cc9:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e6ccc:	8b ce                	mov    ecx,esi
100e6cce:	8b 80 0c 02 00 00    	mov    eax,DWORD PTR [eax+0x20c]
100e6cd4:	50                   	push   eax
100e6cd5:	8d 45 dc             	lea    eax,[ebp-0x24]
100e6cd8:	c7 45 dc 00 00 80 41 	mov    DWORD PTR [ebp-0x24],0x41800000
100e6cdf:	50                   	push   eax
100e6ce0:	8d 45 d0             	lea    eax,[ebp-0x30]
100e6ce3:	c7 45 e0 00 00 80 41 	mov    DWORD PTR [ebp-0x20],0x41800000
100e6cea:	50                   	push   eax
100e6ceb:	8d 45 98             	lea    eax,[ebp-0x68]
100e6cee:	c7 45 e4 00 00 90 41 	mov    DWORD PTR [ebp-0x1c],0x41900000
100e6cf5:	50                   	push   eax
100e6cf6:	8d 45 f4             	lea    eax,[ebp-0xc]
100e6cf9:	c7 45 d0 00 00 80 c1 	mov    DWORD PTR [ebp-0x30],0xc1800000
100e6d00:	50                   	push   eax
100e6d01:	c7 45 d4 00 00 80 c1 	mov    DWORD PTR [ebp-0x2c],0xc1800000
100e6d08:	c7 45 d8 00 00 90 c1 	mov    DWORD PTR [ebp-0x28],0xc1900000
100e6d0f:	e8 0c 8b ff ff       	call   0x100df820
100e6d14:	f3 0f 7e 45 ac       	movq   xmm0,QWORD PTR [ebp-0x54]
100e6d19:	8b 45 b4             	mov    eax,DWORD PTR [ebp-0x4c]
100e6d1c:	f3 0f 10 0d 90 13 1a 	movss  xmm1,DWORD PTR ds:0x101a1390
100e6d23:	10 
100e6d24:	66 0f d6 45 e8       	movq   QWORD PTR [ebp-0x18],xmm0
100e6d29:	f3 0f 10 45 a8       	movss  xmm0,DWORD PTR [ebp-0x58]
100e6d2e:	89 45 f0             	mov    DWORD PTR [ebp-0x10],eax
100e6d31:	0f 2f c8             	comiss xmm1,xmm0
100e6d34:	0f 86 4f 01 00 00    	jbe    0x100e6e89
100e6d3a:	8b 45 c8             	mov    eax,DWORD PTR [ebp-0x38]
100e6d3d:	85 c0                	test   eax,eax
100e6d3f:	75 12                	jne    0x100e6d53
100e6d41:	50                   	push   eax
100e6d42:	ff 15 5c 30 22 10    	call   DWORD PTR ds:0x1022305c
100e6d48:	83 c4 04             	add    esp,0x4
100e6d4b:	85 c0                	test   eax,eax
100e6d4d:	0f 84 9d 00 00 00    	je     0x100e6df0
100e6d53:	8b 78 7c             	mov    edi,DWORD PTR [eax+0x7c]
100e6d56:	85 ff                	test   edi,edi
100e6d58:	0f 84 92 00 00 00    	je     0x100e6df0
100e6d5e:	e8 0d 53 03 00       	call   0x1011c070
100e6d63:	8b 15 88 31 22 10    	mov    edx,DWORD PTR ds:0x10223188
100e6d69:	8d 45 98             	lea    eax,[ebp-0x68]
100e6d6c:	68 00 10 00 04       	push   0x4001000
100e6d71:	50                   	push   eax
100e6d72:	83 ec 0c             	sub    esp,0xc
100e6d75:	8b 42 28             	mov    eax,DWORD PTR [edx+0x28]
100e6d78:	8b cc                	mov    ecx,esp
100e6d7a:	51                   	push   ecx
100e6d7b:	89 01                	mov    DWORD PTR [ecx],eax
100e6d7d:	8b 42 2c             	mov    eax,DWORD PTR [edx+0x2c]
100e6d80:	89 41 04             	mov    DWORD PTR [ecx+0x4],eax
100e6d83:	8b 42 30             	mov    eax,DWORD PTR [edx+0x30]
100e6d86:	89 41 08             	mov    DWORD PTR [ecx+0x8],eax
100e6d89:	8b cf                	mov    ecx,edi
100e6d8b:	f3 0f 10 05 40 67 22 	movss  xmm0,DWORD PTR ds:0x10226740
100e6d92:	10 
100e6d93:	8b 07                	mov    eax,DWORD PTR [edi]
100e6d95:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100e6d9a:	ff 76 04             	push   DWORD PTR [esi+0x4]
100e6d9d:	ff 50 60             	call   DWORD PTR [eax+0x60]
100e6da0:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e6da3:	50                   	push   eax
100e6da4:	50                   	push   eax
100e6da5:	e8 46 4b 03 00       	call   0x1011b8f0
100e6daa:	8b 07                	mov    eax,DWORD PTR [edi]
100e6dac:	83 c4 08             	add    esp,0x8
100e6daf:	8b cf                	mov    ecx,edi
100e6db1:	ff 50 50             	call   DWORD PTR [eax+0x50]
100e6db4:	85 c0                	test   eax,eax
100e6db6:	74 38                	je     0x100e6df0
100e6db8:	8b 07                	mov    eax,DWORD PTR [edi]
100e6dba:	8b cf                	mov    ecx,edi
100e6dbc:	ff 50 50             	call   DWORD PTR [eax+0x50]
100e6dbf:	83 f8 01             	cmp    eax,0x1
100e6dc2:	74 2c                	je     0x100e6df0
100e6dc4:	6a 0a                	push   0xa
100e6dc6:	6a f6                	push   0xfffffff6
100e6dc8:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100e6dce:	83 c4 08             	add    esp,0x8
100e6dd1:	83 c0 64             	add    eax,0x64
100e6dd4:	50                   	push   eax
100e6dd5:	6a 00                	push   0x0
100e6dd7:	83 ec 08             	sub    esp,0x8
100e6dda:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100e6de1:	3f 
100e6de2:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100e6de9:	68 bc a3 1a 10       	push   0x101aa3bc
100e6dee:	eb 58                	jmp    0x100e6e48
100e6df0:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e6df3:	83 ec 10             	sub    esp,0x10
100e6df6:	83 c0 08             	add    eax,0x8
100e6df9:	c7 44 24 0c 00 00 00 	mov    DWORD PTR [esp+0xc],0x40000000
100e6e00:	40 
100e6e01:	c7 44 24 08 9a 99 19 	mov    DWORD PTR [esp+0x8],0x3e19999a
100e6e08:	3e 
100e6e09:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3e800000
100e6e10:	3e 
100e6e11:	c7 04 24 00 00 00 40 	mov    DWORD PTR [esp],0x40000000
100e6e18:	50                   	push   eax
100e6e19:	e8 c2 2f 03 00       	call   0x10119de0
100e6e1e:	6a 0a                	push   0xa
100e6e20:	6a f6                	push   0xfffffff6
100e6e22:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100e6e28:	83 c4 1c             	add    esp,0x1c
100e6e2b:	83 c0 64             	add    eax,0x64
100e6e2e:	50                   	push   eax
100e6e2f:	6a 00                	push   0x0
100e6e31:	83 ec 08             	sub    esp,0x8
100e6e34:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100e6e3b:	3f 
100e6e3c:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100e6e43:	68 a4 a3 1a 10       	push   0x101aa3a4
100e6e48:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e6e4b:	6a 01                	push   0x1
100e6e4d:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100e6e53:	e8 98 5b 01 00       	call   0x100fc9f0
100e6e58:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e6e5b:	83 c4 0c             	add    esp,0xc
100e6e5e:	83 c0 08             	add    eax,0x8
100e6e61:	c7 44 24 0c 00 00 00 	mov    DWORD PTR [esp+0xc],0x40000000
100e6e68:	40 
100e6e69:	c7 44 24 08 cd cc cc 	mov    DWORD PTR [esp+0x8],0x3dcccccd
100e6e70:	3d 
100e6e71:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3e800000
100e6e78:	3e 
100e6e79:	c7 04 24 00 00 00 40 	mov    DWORD PTR [esp],0x40000000
100e6e80:	50                   	push   eax
100e6e81:	e8 5a 2f 03 00       	call   0x10119de0
100e6e86:	83 c4 14             	add    esp,0x14
100e6e89:	5f                   	pop    edi
100e6e8a:	5e                   	pop    esi
100e6e8b:	8b e5                	mov    esp,ebp
100e6e8d:	5d                   	pop    ebp
100e6e8e:	c3                   	ret
