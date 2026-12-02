
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10076d10 <.text+0x75d10>:
10076d10:	55                   	push   ebp
10076d11:	8b ec                	mov    ebp,esp
10076d13:	83 ec 0c             	sub    esp,0xc
10076d16:	83 7d 08 00          	cmp    DWORD PTR [ebp+0x8],0x0
10076d1a:	53                   	push   ebx
10076d1b:	8b d9                	mov    ebx,ecx
10076d1d:	0f 84 3d 02 00 00    	je     0x10076f60
10076d23:	57                   	push   edi
10076d24:	68 30 21 1a 10       	push   0x101a2130
10076d29:	6a 00                	push   0x0
10076d2b:	e8 30 17 0a 00       	call   0x10118460
10076d30:	83 c4 08             	add    esp,0x8
10076d33:	33 ff                	xor    edi,edi
10076d35:	85 c0                	test   eax,eax
10076d37:	74 0d                	je     0x10076d46
10076d39:	ff 70 04             	push   DWORD PTR [eax+0x4]
10076d3c:	e8 9f b8 f9 ff       	call   0x100125e0
10076d41:	83 c4 04             	add    esp,0x4
10076d44:	8b f8                	mov    edi,eax
10076d46:	56                   	push   esi
10076d47:	8d 8b e0 00 00 00    	lea    ecx,[ebx+0xe0]
10076d4d:	e8 2e 0a fa ff       	call   0x10017780
10076d52:	85 c0                	test   eax,eax
10076d54:	75 35                	jne    0x10076d8b
10076d56:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
10076d59:	8b 89 d8 01 00 00    	mov    ecx,DWORD PTR [ecx+0x1d8]
10076d5f:	85 c9                	test   ecx,ecx
10076d61:	74 28                	je     0x10076d8b
10076d63:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10076d68:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10076d6e:	03 c1                	add    eax,ecx
10076d70:	50                   	push   eax
10076d71:	6a 00                	push   0x0
10076d73:	e8 18 18 0a 00       	call   0x10118590
10076d78:	83 c4 08             	add    esp,0x8
10076d7b:	85 c0                	test   eax,eax
10076d7d:	74 0c                	je     0x10076d8b
10076d7f:	50                   	push   eax
10076d80:	8d 8b e0 00 00 00    	lea    ecx,[ebx+0xe0]
10076d86:	e8 b5 09 fa ff       	call   0x10017740
10076d8b:	85 ff                	test   edi,edi
10076d8d:	0f 84 cb 01 00 00    	je     0x10076f5e
10076d93:	80 bf 3c 04 00 00 00 	cmp    BYTE PTR [edi+0x43c],0x0
10076d9a:	c6 87 35 04 00 00 01 	mov    BYTE PTR [edi+0x435],0x1
10076da1:	74 23                	je     0x10076dc6
10076da3:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10076da6:	68 34 12 1a 10       	push   0x101a1234
10076dab:	c6 87 3c 04 00 00 00 	mov    BYTE PTR [edi+0x43c],0x0
10076db2:	68 70 14 1a 10       	push   0x101a1470
10076db7:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10076dbd:	ff 15 28 31 22 10    	call   DWORD PTR ds:0x10223128
10076dc3:	83 c4 0c             	add    esp,0xc
10076dc6:	6a 00                	push   0x0
10076dc8:	8b cf                	mov    ecx,edi
10076dca:	89 bb dc 00 00 00    	mov    DWORD PTR [ebx+0xdc],edi
10076dd0:	e8 1b 82 06 00       	call   0x100deff0
10076dd5:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10076dd8:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
10076ddb:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10076de1:	8d 41 50             	lea    eax,[ecx+0x50]
10076de4:	50                   	push   eax
10076de5:	8d 41 08             	lea    eax,[ecx+0x8]
10076de8:	50                   	push   eax
10076de9:	68 68 1c 1b 10       	push   0x101b1c68
10076dee:	e8 5d 0b fa ff       	call   0x10017950
10076df3:	83 c4 10             	add    esp,0x10
10076df6:	89 87 ac 05 00 00    	mov    DWORD PTR [edi+0x5ac],eax
10076dfc:	85 c0                	test   eax,eax
10076dfe:	0f 84 44 01 00 00    	je     0x10076f48
10076e04:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
10076e07:	f3 0f 10 49 0c       	movss  xmm1,DWORD PTR [ecx+0xc]
10076e0c:	f3 0f 10 51 10       	movss  xmm2,DWORD PTR [ecx+0x10]
10076e11:	f3 0f 10 41 08       	movss  xmm0,DWORD PTR [ecx+0x8]
10076e16:	8d 4d f4             	lea    ecx,[ebp-0xc]
10076e19:	51                   	push   ecx
10076e1a:	50                   	push   eax
10076e1b:	f3 0f 11 45 f4       	movss  DWORD PTR [ebp-0xc],xmm0
10076e20:	f3 0f 11 4d f8       	movss  DWORD PTR [ebp-0x8],xmm1
10076e25:	f3 0f 11 55 fc       	movss  DWORD PTR [ebp-0x4],xmm2
10076e2a:	e8 b1 31 0a 00       	call   0x10119fe0
10076e2f:	8b 87 ac 05 00 00    	mov    eax,DWORD PTR [edi+0x5ac]
10076e35:	68 e0 b0 1b 10       	push   0x101bb0e0
10076e3a:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10076e3d:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10076e43:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
10076e49:	83 c4 10             	add    esp,0x10
10076e4c:	8d 8f 88 03 00 00    	lea    ecx,[edi+0x388]
10076e52:	ff b7 ac 05 00 00    	push   DWORD PTR [edi+0x5ac]
10076e58:	e8 e3 08 fa ff       	call   0x10017740
10076e5d:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10076e60:	6a 64                	push   0x64
10076e62:	6a 00                	push   0x0
10076e64:	83 ec 08             	sub    esp,0x8
10076e67:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
10076e6e:	00 
10076e6f:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10076e76:	68 04 b1 1b 10       	push   0x101bb104
10076e7b:	6a 00                	push   0x0
10076e7d:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10076e83:	e8 68 5b 08 00       	call   0x100fc9f0
10076e88:	8b 8f ac 05 00 00    	mov    ecx,DWORD PTR [edi+0x5ac]
10076e8e:	83 c4 1c             	add    esp,0x1c
10076e91:	68 20 b1 1b 10       	push   0x101bb120
10076e96:	e8 25 b2 04 00       	call   0x100c20c0
10076e9b:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10076e9e:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10076ea4:	6a 00                	push   0x0
10076ea6:	ff 35 4c 66 22 10    	push   DWORD PTR ds:0x1022664c
10076eac:	6a 01                	push   0x1
10076eae:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
10076eb4:	83 c4 10             	add    esp,0x10
10076eb7:	8d 8f 88 03 00 00    	lea    ecx,[edi+0x388]
10076ebd:	e8 de 08 fa ff       	call   0x100177a0
10076ec2:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10076ec5:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10076ecb:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
10076ed1:	50                   	push   eax
10076ed2:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
10076ed8:	6a 00                	push   0x0
10076eda:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10076ee0:	83 c4 0c             	add    esp,0xc
10076ee3:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
10076ee9:	8b 87 ac 05 00 00    	mov    eax,DWORD PTR [edi+0x5ac]
10076eef:	68 20 b1 1b 10       	push   0x101bb120
10076ef4:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10076ef7:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10076efd:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
10076f03:	83 c4 04             	add    esp,0x4
10076f06:	50                   	push   eax
10076f07:	e8 d4 84 f9 ff       	call   0x1000f3e0
10076f0c:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10076f11:	83 c4 08             	add    esp,0x8
10076f14:	d8 00                	fadd   DWORD PTR [eax]
10076f16:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
10076f19:	d9 5d 08             	fstp   DWORD PTR [ebp+0x8]
10076f1c:	f3 0f 10 45 08       	movss  xmm0,DWORD PTR [ebp+0x8]
10076f21:	f3 0f 11 80 b8 01 00 	movss  DWORD PTR [eax+0x1b8],xmm0
10076f28:	00 
10076f29:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
10076f2c:	c7 80 48 02 00 00 01 	mov    DWORD PTR [eax+0x248],0x1
10076f33:	00 00 00 
10076f36:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10076f39:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
10076f3c:	8b 80 0c 02 00 00    	mov    eax,DWORD PTR [eax+0x20c]
10076f42:	89 81 9c 01 00 00    	mov    DWORD PTR [ecx+0x19c],eax
10076f48:	8b 03                	mov    eax,DWORD PTR [ebx]
10076f4a:	51                   	push   ecx
10076f4b:	8b cb                	mov    ecx,ebx
10076f4d:	c7 43 78 80 68 07 10 	mov    DWORD PTR [ebx+0x78],0x10076880
10076f54:	c7 04 24 cd cc cc 3d 	mov    DWORD PTR [esp],0x3dcccccd
10076f5b:	ff 50 08             	call   DWORD PTR [eax+0x8]
10076f5e:	5e                   	pop    esi
10076f5f:	5f                   	pop    edi
10076f60:	5b                   	pop    ebx
10076f61:	8b e5                	mov    esp,ebp
10076f63:	5d                   	pop    ebp
10076f64:	c2 10 00             	ret    0x10
