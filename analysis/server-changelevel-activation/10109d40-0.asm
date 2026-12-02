
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10109d40 <.text+0x108d40>:
10109d40:	55                   	push   ebp
10109d41:	8b ec                	mov    ebp,esp
10109d43:	83 ec 08             	sub    esp,0x8
10109d46:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
10109d49:	53                   	push   ebx
10109d4a:	8b d9                	mov    ebx,ecx
10109d4c:	89 45 f8             	mov    DWORD PTR [ebp-0x8],eax
10109d4f:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
10109d55:	85 c9                	test   ecx,ecx
10109d57:	74 0d                	je     0x10109d66
10109d59:	8b 01                	mov    eax,DWORD PTR [ecx]
10109d5b:	ff 50 24             	call   DWORD PTR [eax+0x24]
10109d5e:	85 c0                	test   eax,eax
10109d60:	0f 85 b5 01 00 00    	jne    0x10109f1b
10109d66:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10109d6b:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
10109d6e:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10109d72:	0f 2e 81 e8 01 00 00 	ucomiss xmm0,DWORD PTR [ecx+0x1e8]
10109d79:	9f                   	lahf
10109d7a:	f6 c4 44             	test   ah,0x44
10109d7d:	0f 8b 98 01 00 00    	jnp    0x10109f1b
10109d83:	57                   	push   edi
10109d84:	6a 01                	push   0x1
10109d86:	f3 0f 11 81 e8 01 00 	movss  DWORD PTR [ecx+0x1e8],xmm0
10109d8d:	00 
10109d8e:	ff 15 68 30 22 10    	call   DWORD PTR ds:0x10223068
10109d94:	83 c4 04             	add    esp,0x4
10109d97:	85 c0                	test   eax,eax
10109d99:	75 12                	jne    0x10109dad
10109d9b:	50                   	push   eax
10109d9c:	ff 15 5c 30 22 10    	call   DWORD PTR ds:0x1022305c
10109da2:	83 c4 04             	add    esp,0x4
10109da5:	85 c0                	test   eax,eax
10109da7:	75 04                	jne    0x10109dad
10109da9:	33 ff                	xor    edi,edi
10109dab:	eb 03                	jmp    0x10109db0
10109dad:	8b 78 7c             	mov    edi,DWORD PTR [eax+0x7c]
10109db0:	56                   	push   esi
10109db1:	8d b3 a0 01 00 00    	lea    esi,[ebx+0x1a0]
10109db7:	56                   	push   esi
10109db8:	57                   	push   edi
10109db9:	e8 02 1c 00 00       	call   0x1010b9c0
10109dbe:	83 c4 08             	add    esp,0x8
10109dc1:	85 c0                	test   eax,eax
10109dc3:	75 1a                	jne    0x10109ddf
10109dc5:	56                   	push   esi
10109dc6:	68 80 28 1e 10       	push   0x101e2880
10109dcb:	6a 02                	push   0x2
10109dcd:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
10109dd3:	83 c4 0c             	add    esp,0xc
10109dd6:	5e                   	pop    esi
10109dd7:	5f                   	pop    edi
10109dd8:	5b                   	pop    ebx
10109dd9:	8b e5                	mov    esp,ebp
10109ddb:	5d                   	pop    ebp
10109ddc:	c2 04 00             	ret    0x4
10109ddf:	85 ff                	test   edi,edi
10109de1:	74 18                	je     0x10109dfb
10109de3:	8b 07                	mov    eax,DWORD PTR [edi]
10109de5:	8b cf                	mov    ecx,edi
10109de7:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
10109ded:	85 c0                	test   eax,eax
10109def:	74 0a                	je     0x10109dfb
10109df1:	c7 87 c8 04 00 00 39 	mov    DWORD PTR [edi+0x4c8],0x539
10109df8:	05 00 00 
10109dfb:	83 bb c0 01 00 00 00 	cmp    DWORD PTR [ebx+0x1c0],0x0
10109e02:	74 56                	je     0x10109e5a
10109e04:	6a 00                	push   0x0
10109e06:	e8 85 da ff ff       	call   0x10107890
10109e0b:	83 c4 04             	add    esp,0x4
10109e0e:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
10109e11:	85 c0                	test   eax,eax
10109e13:	74 45                	je     0x10109e5a
10109e15:	8b 50 04             	mov    edx,DWORD PTR [eax+0x4]
10109e18:	8b 8b c0 01 00 00    	mov    ecx,DWORD PTR [ebx+0x1c0]
10109e1e:	89 8a cc 01 00 00    	mov    DWORD PTR [edx+0x1cc],ecx
10109e24:	8b 8b c4 01 00 00    	mov    ecx,DWORD PTR [ebx+0x1c4]
10109e2a:	8b 55 fc             	mov    edx,DWORD PTR [ebp-0x4]
10109e2d:	89 88 dc 00 00 00    	mov    DWORD PTR [eax+0xdc],ecx
10109e33:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10109e36:	8b 4a 04             	mov    ecx,DWORD PTR [edx+0x4]
10109e39:	f3 0f 7e 40 08       	movq   xmm0,QWORD PTR [eax+0x8]
10109e3e:	66 0f d6 41 08       	movq   QWORD PTR [ecx+0x8],xmm0
10109e43:	8b 40 10             	mov    eax,DWORD PTR [eax+0x10]
10109e46:	89 41 10             	mov    DWORD PTR [ecx+0x10],eax
10109e49:	8b 42 04             	mov    eax,DWORD PTR [edx+0x4]
10109e4c:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10109e52:	e8 79 c9 f0 ff       	call   0x100167d0
10109e57:	83 c4 04             	add    esp,0x4
10109e5a:	8d 8b 80 01 00 00    	lea    ecx,[ebx+0x180]
10109e60:	ba 14 10 23 10       	mov    edx,0x10231014
10109e65:	2b d1                	sub    edx,ecx
10109e67:	8a 01                	mov    al,BYTE PTR [ecx]
10109e69:	8d 49 01             	lea    ecx,[ecx+0x1]
10109e6c:	88 44 0a ff          	mov    BYTE PTR [edx+ecx*1-0x1],al
10109e70:	84 c0                	test   al,al
10109e72:	75 f3                	jne    0x10109e67
10109e74:	8b 7d f8             	mov    edi,DWORD PTR [ebp-0x8]
10109e77:	8d 8b e4 00 00 00    	lea    ecx,[ebx+0xe4]
10109e7d:	57                   	push   edi
10109e7e:	e8 bd d8 f0 ff       	call   0x10017740
10109e83:	51                   	push   ecx
10109e84:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
10109e8b:	8b cb                	mov    ecx,ebx
10109e8d:	6a 03                	push   0x3
10109e8f:	57                   	push   edi
10109e90:	e8 9b 8a ff ff       	call   0x10102930
10109e95:	56                   	push   esi
10109e96:	c6 05 34 10 23 10 00 	mov    BYTE PTR ds:0x10231034,0x0
10109e9d:	e8 fe 0e 00 00       	call   0x1010ada0
10109ea2:	8b f8                	mov    edi,eax
10109ea4:	83 c4 04             	add    esp,0x4
10109ea7:	85 ff                	test   edi,edi
10109ea9:	74 44                	je     0x10109eef
10109eab:	57                   	push   edi
10109eac:	ff 15 60 30 22 10    	call   DWORD PTR ds:0x10223060
10109eb2:	83 c4 04             	add    esp,0x4
10109eb5:	85 c0                	test   eax,eax
10109eb7:	74 36                	je     0x10109eef
10109eb9:	b9 34 10 23 10       	mov    ecx,0x10231034
10109ebe:	2b ce                	sub    ecx,esi
10109ec0:	8a 06                	mov    al,BYTE PTR [esi]
10109ec2:	8d 76 01             	lea    esi,[esi+0x1]
10109ec5:	88 44 31 ff          	mov    BYTE PTR [ecx+esi*1-0x1],al
10109ec9:	84 c0                	test   al,al
10109ecb:	75 f3                	jne    0x10109ec0
10109ecd:	8b 0d 88 31 22 10    	mov    ecx,DWORD PTR ds:0x10223188
10109ed3:	f3 0f 7e 87 88 00 00 	movq   xmm0,QWORD PTR [edi+0x88]
10109eda:	00 
10109edb:	66 0f d6 81 a0 00 00 	movq   QWORD PTR [ecx+0xa0],xmm0
10109ee2:	00 
10109ee3:	8b 87 90 00 00 00    	mov    eax,DWORD PTR [edi+0x90]
10109ee9:	89 81 a8 00 00 00    	mov    DWORD PTR [ecx+0xa8],eax
10109eef:	68 34 10 23 10       	push   0x10231034
10109ef4:	68 14 10 23 10       	push   0x10231014
10109ef9:	68 b4 28 1e 10       	push   0x101e28b4
10109efe:	6a 01                	push   0x1
10109f00:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
10109f06:	68 34 10 23 10       	push   0x10231034
10109f0b:	68 14 10 23 10       	push   0x10231014
10109f10:	ff 15 60 2f 22 10    	call   DWORD PTR ds:0x10222f60
10109f16:	83 c4 18             	add    esp,0x18
10109f19:	5e                   	pop    esi
10109f1a:	5f                   	pop    edi
10109f1b:	5b                   	pop    ebx
10109f1c:	8b e5                	mov    esp,ebp
10109f1e:	5d                   	pop    ebp
10109f1f:	c2 04 00             	ret    0x4
