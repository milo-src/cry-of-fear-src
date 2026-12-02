
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10036e00 <.text+0x35e00>:
10036e00:	55                   	push   ebp
10036e01:	8b ec                	mov    ebp,esp
10036e03:	83 ec 10             	sub    esp,0x10
10036e06:	8d 45 f0             	lea    eax,[ebp-0x10]
10036e09:	56                   	push   esi
10036e0a:	8b f1                	mov    esi,ecx
10036e0c:	51                   	push   ecx
10036e0d:	c7 04 24 b6 7e b2 3d 	mov    DWORD PTR [esp],0x3db27eb6
10036e14:	50                   	push   eax
10036e15:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10036e1b:	e8 80 90 0a 00       	call   0x100dfea0
10036e20:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10036e25:	f3 0f 10 86 d8 01 00 	movss  xmm0,DWORD PTR [esi+0x1d8]
10036e2c:	00 
10036e2d:	0f 2f 00             	comiss xmm0,DWORD PTR [eax]
10036e30:	0f 87 7f 01 00 00    	ja     0x10036fb5
10036e36:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
10036e3d:	0f 85 72 01 00 00    	jne    0x10036fb5
10036e43:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
10036e4a:	0f 85 65 01 00 00    	jne    0x10036fb5
10036e50:	83 3d d0 19 21 10 00 	cmp    DWORD PTR ds:0x102119d0,0x0
10036e57:	0f 85 58 01 00 00    	jne    0x10036fb5
10036e5d:	e8 be 3c 0e 00       	call   0x1011ab20
10036e62:	f3 0f 10 86 d8 01 00 	movss  xmm0,DWORD PTR [esi+0x1d8]
10036e69:	00 
10036e6a:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
10036e6d:	0f 2f 45 fc          	comiss xmm0,DWORD PTR [ebp-0x4]
10036e71:	0f 87 3e 01 00 00    	ja     0x10036fb5
10036e77:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10036e7c:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
10036e83:	00 
10036e84:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
10036e88:	0f 2f c1             	comiss xmm0,xmm1
10036e8b:	0f 87 24 01 00 00    	ja     0x10036fb5
10036e91:	f3 0f 10 86 d0 01 00 	movss  xmm0,DWORD PTR [esi+0x1d0]
10036e98:	00 
10036e99:	0f 2f c1             	comiss xmm0,xmm1
10036e9c:	0f 87 13 01 00 00    	ja     0x10036fb5
10036ea2:	8b 86 00 02 00 00    	mov    eax,DWORD PTR [esi+0x200]
10036ea8:	48                   	dec    eax
10036ea9:	83 f8 14             	cmp    eax,0x14
10036eac:	0f 87 03 01 00 00    	ja     0x10036fb5
10036eb2:	0f b6 80 e0 6f 03 10 	movzx  eax,BYTE PTR [eax+0x10036fe0]
10036eb9:	ff 24 85 bc 6f 03 10 	jmp    DWORD PTR [eax*4+0x10036fbc]
10036ec0:	6a 00                	push   0x0
10036ec2:	6a 01                	push   0x1
10036ec4:	6a 00                	push   0x0
10036ec6:	eb 6f                	jmp    0x10036f37
10036ec8:	8b 06                	mov    eax,DWORD PTR [esi]
10036eca:	8b ce                	mov    ecx,esi
10036ecc:	6a 00                	push   0x0
10036ece:	6a 01                	push   0x1
10036ed0:	8b 90 98 01 00 00    	mov    edx,DWORD PTR [eax+0x198]
10036ed6:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10036edc:	83 b8 98 1e 00 00 00 	cmp    DWORD PTR [eax+0x1e98],0x0
10036ee3:	74 06                	je     0x10036eeb
10036ee5:	6a 05                	push   0x5
10036ee7:	ff d2                	call   edx
10036ee9:	eb 56                	jmp    0x10036f41
10036eeb:	6a 00                	push   0x0
10036eed:	ff d2                	call   edx
10036eef:	eb 50                	jmp    0x10036f41
10036ef1:	8b 06                	mov    eax,DWORD PTR [esi]
10036ef3:	8b ce                	mov    ecx,esi
10036ef5:	6a 00                	push   0x0
10036ef7:	6a 01                	push   0x1
10036ef9:	8b 90 98 01 00 00    	mov    edx,DWORD PTR [eax+0x198]
10036eff:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10036f05:	83 b8 e0 05 00 00 00 	cmp    DWORD PTR [eax+0x5e0],0x0
10036f0c:	75 dd                	jne    0x10036eeb
10036f0e:	6a 01                	push   0x1
10036f10:	ff d2                	call   edx
10036f12:	eb 2d                	jmp    0x10036f41
10036f14:	6a 00                	push   0x0
10036f16:	6a 01                	push   0x1
10036f18:	6a 05                	push   0x5
10036f1a:	eb 1b                	jmp    0x10036f37
10036f1c:	8b 06                	mov    eax,DWORD PTR [esi]
10036f1e:	8b ce                	mov    ecx,esi
10036f20:	6a 00                	push   0x0
10036f22:	6a 01                	push   0x1
10036f24:	6a 02                	push   0x2
10036f26:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10036f2c:	5e                   	pop    esi
10036f2d:	8b e5                	mov    esp,ebp
10036f2f:	5d                   	pop    ebp
10036f30:	c3                   	ret
10036f31:	6a 00                	push   0x0
10036f33:	6a 01                	push   0x1
10036f35:	6a 0f                	push   0xf
10036f37:	8b 06                	mov    eax,DWORD PTR [esi]
10036f39:	8b ce                	mov    ecx,esi
10036f3b:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10036f41:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10036f47:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10036f4a:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
10036f50:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10036f53:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10036f59:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
10036f5f:	83 c4 04             	add    esp,0x4
10036f62:	50                   	push   eax
10036f63:	e8 28 84 fd ff       	call   0x1000f390
10036f68:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10036f6d:	83 c4 08             	add    esp,0x8
10036f70:	d8 00                	fadd   DWORD PTR [eax]
10036f72:	d9 9e d8 01 00 00    	fstp   DWORD PTR [esi+0x1d8]
10036f78:	5e                   	pop    esi
10036f79:	8b e5                	mov    esp,ebp
10036f7b:	5d                   	pop    ebp
10036f7c:	c3                   	ret
10036f7d:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10036f83:	6a 0d                	push   0xd
10036f85:	e8 86 93 0a 00       	call   0x100e0310
10036f8a:	85 c0                	test   eax,eax
10036f8c:	74 27                	je     0x10036fb5
10036f8e:	8b 0e                	mov    ecx,DWORD PTR [esi]
10036f90:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10036f93:	6a 00                	push   0x0
10036f95:	6a 01                	push   0x1
10036f97:	8b 91 98 01 00 00    	mov    edx,DWORD PTR [ecx+0x198]
10036f9d:	8b ce                	mov    ecx,esi
10036f9f:	83 b8 48 02 00 00 01 	cmp    DWORD PTR [eax+0x248],0x1
10036fa6:	75 09                	jne    0x10036fb1
10036fa8:	6a 05                	push   0x5
10036faa:	ff d2                	call   edx
10036fac:	5e                   	pop    esi
10036fad:	8b e5                	mov    esp,ebp
10036faf:	5d                   	pop    ebp
10036fb0:	c3                   	ret
10036fb1:	6a 02                	push   0x2
10036fb3:	ff d2                	call   edx
10036fb5:	5e                   	pop    esi
10036fb6:	8b e5                	mov    esp,ebp
10036fb8:	5d                   	pop    ebp
10036fb9:	c3                   	ret
