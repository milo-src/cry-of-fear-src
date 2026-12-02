
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100ff9b0 <.text+0xfe9b0>:
100ff9b0:	55                   	push   ebp
100ff9b1:	8b ec                	mov    ebp,esp
100ff9b3:	51                   	push   ecx
100ff9b4:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100ff9b9:	56                   	push   esi
100ff9ba:	57                   	push   edi
100ff9bb:	8b f9                	mov    edi,ecx
100ff9bd:	8a 0d 77 64 22 10    	mov    cl,BYTE PTR ds:0x10226477
100ff9c3:	8b b0 98 00 00 00    	mov    esi,DWORD PTR [eax+0x98]
100ff9c9:	8b 57 04             	mov    edx,DWORD PTR [edi+0x4]
100ff9cc:	03 b2 d8 01 00 00    	add    esi,DWORD PTR [edx+0x1d8]
100ff9d2:	84 c9                	test   cl,cl
100ff9d4:	74 2e                	je     0x100ffa04
100ff9d6:	68 48 81 1c 10       	push   0x101c8148
100ff9db:	ff 15 2c 30 22 10    	call   DWORD PTR ds:0x1022302c
100ff9e1:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
100ff9e4:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
100ff9e9:	83 c4 04             	add    esp,0x4
100ff9ec:	0f 57 c9             	xorps  xmm1,xmm1
100ff9ef:	0f 2e c1             	ucomiss xmm0,xmm1
100ff9f2:	9f                   	lahf
100ff9f3:	f6 c4 44             	test   ah,0x44
100ff9f6:	0f 8a 99 01 00 00    	jp     0x100ffb95
100ff9fc:	8a 0d 77 64 22 10    	mov    cl,BYTE PTR ds:0x10226477
100ffa02:	eb 03                	jmp    0x100ffa07
100ffa04:	0f 57 c9             	xorps  xmm1,xmm1
100ffa07:	8b 45 10             	mov    eax,DWORD PTR [ebp+0x10]
100ffa0a:	83 f8 03             	cmp    eax,0x3
100ffa0d:	0f 84 0b 01 00 00    	je     0x100ffb1e
100ffa13:	83 bf 44 01 00 00 00 	cmp    DWORD PTR [edi+0x144],0x0
100ffa1a:	74 05                	je     0x100ffa21
100ffa1c:	83 f8 01             	cmp    eax,0x1
100ffa1f:	eb 02                	jmp    0x100ffa23
100ffa21:	85 c0                	test   eax,eax
100ffa23:	0f 84 6c 01 00 00    	je     0x100ffb95
100ffa29:	83 f8 02             	cmp    eax,0x2
100ffa2c:	0f 85 ec 00 00 00    	jne    0x100ffb1e
100ffa32:	83 bf 44 01 00 00 00 	cmp    DWORD PTR [edi+0x144],0x0
100ffa39:	0f 84 55 02 00 00    	je     0x100ffc94
100ffa3f:	f3 0f 10 05 90 13 1a 	movss  xmm0,DWORD PTR ds:0x101a1390
100ffa46:	10 
100ffa47:	f3 0f 5d 45 14       	minss  xmm0,DWORD PTR [ebp+0x14]
100ffa4c:	0f 2f c8             	comiss xmm1,xmm0
100ffa4f:	76 08                	jbe    0x100ffa59
100ffa51:	f3 0f 10 05 84 ed 1d 	movss  xmm0,DWORD PTR ds:0x101ded84
100ffa58:	10 
100ffa59:	f3 0f 59 05 c0 22 1a 	mulss  xmm0,DWORD PTR ds:0x101a22c0
100ffa60:	10 
100ffa61:	8b 8f 4c 01 00 00    	mov    ecx,DWORD PTR [edi+0x14c]
100ffa67:	f3 0f 2c c0          	cvttss2si eax,xmm0
100ffa6b:	89 87 1c 01 00 00    	mov    DWORD PTR [edi+0x11c],eax
100ffa71:	85 c9                	test   ecx,ecx
100ffa73:	74 30                	je     0x100ffaa5
100ffa75:	50                   	push   eax
100ffa76:	68 80 00 00 00       	push   0x80
100ffa7b:	83 ec 08             	sub    esp,0x8
100ffa7e:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
100ffa85:	00 
100ffa86:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100ffa8d:	56                   	push   esi
100ffa8e:	ff b7 50 01 00 00    	push   DWORD PTR [edi+0x150]
100ffa94:	51                   	push   ecx
100ffa95:	e8 56 cf ff ff       	call   0x100fc9f0
100ffa9a:	83 c4 1c             	add    esp,0x1c
100ffa9d:	5f                   	pop    edi
100ffa9e:	5e                   	pop    esi
100ffa9f:	8b e5                	mov    esp,ebp
100ffaa1:	5d                   	pop    ebp
100ffaa2:	c2 10 00             	ret    0x10
100ffaa5:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
100ffaa8:	f6 81 a4 01 00 00 40 	test   BYTE PTR [ecx+0x1a4],0x40
100ffaaf:	74 3a                	je     0x100ffaeb
100ffab1:	6a 01                	push   0x1
100ffab3:	ff 15 68 30 22 10    	call   DWORD PTR ds:0x10223068
100ffab9:	83 c4 04             	add    esp,0x4
100ffabc:	85 c0                	test   eax,eax
100ffabe:	75 0e                	jne    0x100fface
100ffac0:	50                   	push   eax
100ffac1:	ff 15 5c 30 22 10    	call   DWORD PTR ds:0x1022305c
100ffac7:	83 c4 04             	add    esp,0x4
100ffaca:	85 c0                	test   eax,eax
100ffacc:	74 03                	je     0x100ffad1
100fface:	8b 40 7c             	mov    eax,DWORD PTR [eax+0x7c]
100ffad1:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100ffad4:	56                   	push   esi
100ffad5:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100ffadb:	e8 10 d0 ff ff       	call   0x100fcaf0
100ffae0:	83 c4 08             	add    esp,0x8
100ffae3:	5f                   	pop    edi
100ffae4:	5e                   	pop    esi
100ffae5:	8b e5                	mov    esp,ebp
100ffae7:	5d                   	pop    ebp
100ffae8:	c2 10 00             	ret    0x10
100ffaeb:	50                   	push   eax
100ffaec:	68 80 00 00 00       	push   0x80
100ffaf1:	83 ec 08             	sub    esp,0x8
100ffaf4:	8d 41 08             	lea    eax,[ecx+0x8]
100ffaf7:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
100ffafe:	00 
100ffaff:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100ffb06:	56                   	push   esi
100ffb07:	50                   	push   eax
100ffb08:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
100ffb0e:	e8 9d 87 01 00       	call   0x101182b0
100ffb13:	83 c4 1c             	add    esp,0x1c
100ffb16:	5f                   	pop    edi
100ffb17:	5e                   	pop    esi
100ffb18:	8b e5                	mov    esp,ebp
100ffb1a:	5d                   	pop    ebp
100ffb1b:	c2 10 00             	ret    0x10
100ffb1e:	83 bf 44 01 00 00 00 	cmp    DWORD PTR [edi+0x144],0x0
100ffb25:	0f 84 69 01 00 00    	je     0x100ffc94
100ffb2b:	53                   	push   ebx
100ffb2c:	8b 9f 14 01 00 00    	mov    ebx,DWORD PTR [edi+0x114]
100ffb32:	85 db                	test   ebx,ebx
100ffb34:	74 67                	je     0x100ffb9d
100ffb36:	8b b7 18 01 00 00    	mov    esi,DWORD PTR [edi+0x118]
100ffb3c:	3b f3                	cmp    esi,ebx
100ffb3e:	7f 54                	jg     0x100ffb94
100ffb40:	8b 87 20 01 00 00    	mov    eax,DWORD PTR [edi+0x120]
100ffb46:	46                   	inc    esi
100ffb47:	8b 8f e8 00 00 00    	mov    ecx,DWORD PTR [edi+0xe8]
100ffb4d:	89 87 ec 00 00 00    	mov    DWORD PTR [edi+0xec],eax
100ffb53:	b8 ff 00 00 00       	mov    eax,0xff
100ffb58:	2b c1                	sub    eax,ecx
100ffb5a:	89 b7 18 01 00 00    	mov    DWORD PTR [edi+0x118],esi
100ffb60:	99                   	cdq
100ffb61:	f7 fb                	idiv   ebx
100ffb63:	c7 87 f0 00 00 00 00 	mov    DWORD PTR [edi+0xf0],0x0
100ffb6a:	00 00 00 
100ffb6d:	0f af c6             	imul   eax,esi
100ffb70:	03 c1                	add    eax,ecx
100ffb72:	b9 ff 00 00 00       	mov    ecx,0xff
100ffb77:	3d ff 00 00 00       	cmp    eax,0xff
100ffb7c:	0f 4f c1             	cmovg  eax,ecx
100ffb7f:	89 87 e4 00 00 00    	mov    DWORD PTR [edi+0xe4],eax
100ffb85:	8b 07                	mov    eax,DWORD PTR [edi]
100ffb87:	51                   	push   ecx
100ffb88:	8b cf                	mov    ecx,edi
100ffb8a:	c7 04 24 cd cc cc 3d 	mov    DWORD PTR [esp],0x3dcccccd
100ffb91:	ff 50 08             	call   DWORD PTR [eax+0x8]
100ffb94:	5b                   	pop    ebx
100ffb95:	5f                   	pop    edi
100ffb96:	5e                   	pop    esi
100ffb97:	8b e5                	mov    esp,ebp
100ffb99:	5d                   	pop    ebp
100ffb9a:	c2 10 00             	ret    0x10
100ffb9d:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100ffba0:	c7 87 44 01 00 00 00 	mov    DWORD PTR [edi+0x144],0x0
100ffba7:	00 00 00 
100ffbaa:	83 88 a4 01 00 00 10 	or     DWORD PTR [eax+0x1a4],0x10
100ffbb1:	8b 87 24 01 00 00    	mov    eax,DWORD PTR [edi+0x124]
100ffbb7:	85 c0                	test   eax,eax
100ffbb9:	0f 85 aa 00 00 00    	jne    0x100ffc69
100ffbbf:	39 87 34 01 00 00    	cmp    DWORD PTR [edi+0x134],eax
100ffbc5:	0f 85 9e 00 00 00    	jne    0x100ffc69
100ffbcb:	8b 87 4c 01 00 00    	mov    eax,DWORD PTR [edi+0x14c]
100ffbd1:	85 c0                	test   eax,eax
100ffbd3:	74 19                	je     0x100ffbee
100ffbd5:	56                   	push   esi
100ffbd6:	ff b7 50 01 00 00    	push   DWORD PTR [edi+0x150]
100ffbdc:	50                   	push   eax
100ffbdd:	e8 ae ed f1 ff       	call   0x1001e990
100ffbe2:	83 c4 0c             	add    esp,0xc
100ffbe5:	5b                   	pop    ebx
100ffbe6:	5f                   	pop    edi
100ffbe7:	5e                   	pop    esi
100ffbe8:	8b e5                	mov    esp,ebp
100ffbea:	5d                   	pop    ebp
100ffbeb:	c2 10 00             	ret    0x10
100ffbee:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
100ffbf1:	f6 81 a4 01 00 00 40 	test   BYTE PTR [ecx+0x1a4],0x40
100ffbf8:	74 3d                	je     0x100ffc37
100ffbfa:	6a 01                	push   0x1
100ffbfc:	ff 15 68 30 22 10    	call   DWORD PTR ds:0x10223068
100ffc02:	83 c4 04             	add    esp,0x4
100ffc05:	85 c0                	test   eax,eax
100ffc07:	75 0e                	jne    0x100ffc17
100ffc09:	50                   	push   eax
100ffc0a:	ff 15 5c 30 22 10    	call   DWORD PTR ds:0x1022305c
100ffc10:	83 c4 04             	add    esp,0x4
100ffc13:	85 c0                	test   eax,eax
100ffc15:	74 03                	je     0x100ffc1a
100ffc17:	8b 40 7c             	mov    eax,DWORD PTR [eax+0x7c]
100ffc1a:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100ffc1d:	56                   	push   esi
100ffc1e:	6a 06                	push   0x6
100ffc20:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100ffc26:	e8 65 ed f1 ff       	call   0x1001e990
100ffc2b:	83 c4 0c             	add    esp,0xc
100ffc2e:	5b                   	pop    ebx
100ffc2f:	5f                   	pop    edi
100ffc30:	5e                   	pop    esi
100ffc31:	8b e5                	mov    esp,ebp
100ffc33:	5d                   	pop    ebp
100ffc34:	c2 10 00             	ret    0x10
100ffc37:	6a 00                	push   0x0
100ffc39:	6a 20                	push   0x20
100ffc3b:	83 ec 08             	sub    esp,0x8
100ffc3e:	8d 41 08             	lea    eax,[ecx+0x8]
100ffc41:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
100ffc48:	00 
100ffc49:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100ffc50:	56                   	push   esi
100ffc51:	50                   	push   eax
100ffc52:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
100ffc58:	e8 53 86 01 00       	call   0x101182b0
100ffc5d:	83 c4 1c             	add    esp,0x1c
100ffc60:	5b                   	pop    ebx
100ffc61:	5f                   	pop    edi
100ffc62:	5e                   	pop    esi
100ffc63:	8b e5                	mov    esp,ebp
100ffc65:	5d                   	pop    ebp
100ffc66:	c2 10 00             	ret    0x10
100ffc69:	89 87 f0 00 00 00    	mov    DWORD PTR [edi+0xf0],eax
100ffc6f:	8b 87 34 01 00 00    	mov    eax,DWORD PTR [edi+0x134]
100ffc75:	c7 87 ec 00 00 00 00 	mov    DWORD PTR [edi+0xec],0x0
100ffc7c:	00 00 00 
100ffc7f:	89 87 00 01 00 00    	mov    DWORD PTR [edi+0x100],eax
100ffc85:	c7 87 fc 00 00 00 00 	mov    DWORD PTR [edi+0xfc],0x0
100ffc8c:	00 00 00 
100ffc8f:	e9 f1 fe ff ff       	jmp    0x100ffb85
100ffc94:	84 c9                	test   cl,cl
100ffc96:	74 3a                	je     0x100ffcd2
100ffc98:	a1 90 31 22 10       	mov    eax,ds:0x10223190
100ffc9d:	85 c0                	test   eax,eax
100ffc9f:	74 31                	je     0x100ffcd2
100ffca1:	b9 01 00 00 00       	mov    ecx,0x1
100ffca6:	05 20 01 00 00       	add    eax,0x120
100ffcab:	0f 1f 44 00 00       	nop    DWORD PTR [eax+eax*1+0x0]
100ffcb0:	80 78 f0 00          	cmp    BYTE PTR [eax-0x10],0x0
100ffcb4:	74 1c                	je     0x100ffcd2
100ffcb6:	80 38 00             	cmp    BYTE PTR [eax],0x0
100ffcb9:	74 17                	je     0x100ffcd2
100ffcbb:	80 78 10 00          	cmp    BYTE PTR [eax+0x10],0x0
100ffcbf:	74 11                	je     0x100ffcd2
100ffcc1:	80 78 20 00          	cmp    BYTE PTR [eax+0x20],0x0
100ffcc5:	74 0b                	je     0x100ffcd2
100ffcc7:	83 c1 04             	add    ecx,0x4
100ffcca:	83 c0 40             	add    eax,0x40
100ffccd:	83 f9 40             	cmp    ecx,0x40
100ffcd0:	7e de                	jle    0x100ffcb0
100ffcd2:	83 bf 48 01 00 00 00 	cmp    DWORD PTR [edi+0x148],0x0
100ffcd9:	74 0f                	je     0x100ffcea
100ffcdb:	c7 87 44 01 00 00 01 	mov    DWORD PTR [edi+0x144],0x1
100ffce2:	00 00 00 
100ffce5:	e9 9a 00 00 00       	jmp    0x100ffd84
100ffcea:	8b 87 4c 01 00 00    	mov    eax,DWORD PTR [edi+0x14c]
100ffcf0:	85 c0                	test   eax,eax
100ffcf2:	74 25                	je     0x100ffd19
100ffcf4:	6a 64                	push   0x64
100ffcf6:	6a 20                	push   0x20
100ffcf8:	83 ec 08             	sub    esp,0x8
100ffcfb:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
100ffd02:	00 
100ffd03:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100ffd0a:	56                   	push   esi
100ffd0b:	ff b7 50 01 00 00    	push   DWORD PTR [edi+0x150]
100ffd11:	50                   	push   eax
100ffd12:	e8 d9 cc ff ff       	call   0x100fc9f0
100ffd17:	eb 68                	jmp    0x100ffd81
100ffd19:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
100ffd1c:	f6 81 a4 01 00 00 40 	test   BYTE PTR [ecx+0x1a4],0x40
100ffd23:	74 36                	je     0x100ffd5b
100ffd25:	6a 01                	push   0x1
100ffd27:	ff 15 68 30 22 10    	call   DWORD PTR ds:0x10223068
100ffd2d:	83 c4 04             	add    esp,0x4
100ffd30:	85 c0                	test   eax,eax
100ffd32:	75 0e                	jne    0x100ffd42
100ffd34:	50                   	push   eax
100ffd35:	ff 15 5c 30 22 10    	call   DWORD PTR ds:0x1022305c
100ffd3b:	83 c4 04             	add    esp,0x4
100ffd3e:	85 c0                	test   eax,eax
100ffd40:	74 03                	je     0x100ffd45
100ffd42:	8b 40 7c             	mov    eax,DWORD PTR [eax+0x7c]
100ffd45:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100ffd48:	56                   	push   esi
100ffd49:	6a 06                	push   0x6
100ffd4b:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100ffd51:	e8 3a ec f1 ff       	call   0x1001e990
100ffd56:	83 c4 0c             	add    esp,0xc
100ffd59:	eb 29                	jmp    0x100ffd84
100ffd5b:	6a 00                	push   0x0
100ffd5d:	6a 20                	push   0x20
100ffd5f:	83 ec 08             	sub    esp,0x8
100ffd62:	8d 41 08             	lea    eax,[ecx+0x8]
100ffd65:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
100ffd6c:	00 
100ffd6d:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100ffd74:	56                   	push   esi
100ffd75:	50                   	push   eax
100ffd76:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
100ffd7c:	e8 2f 85 01 00       	call   0x101182b0
100ffd81:	83 c4 1c             	add    esp,0x1c
100ffd84:	8b cf                	mov    ecx,edi
100ffd86:	e8 35 cf ff ff       	call   0x100fccc0
100ffd8b:	8b 87 4c 01 00 00    	mov    eax,DWORD PTR [edi+0x14c]
100ffd91:	85 c0                	test   eax,eax
100ffd93:	74 48                	je     0x100ffddd
100ffd95:	ff b7 1c 01 00 00    	push   DWORD PTR [edi+0x11c]
100ffd9b:	f3 0f 10 87 dc 00 00 	movss  xmm0,DWORD PTR [edi+0xdc]
100ffda2:	00 
100ffda3:	6a 00                	push   0x0
100ffda5:	83 ec 08             	sub    esp,0x8
100ffda8:	f3 0f 11 44 24 04    	movss  DWORD PTR [esp+0x4],xmm0
100ffdae:	66 0f 6e 87 2c 01 00 	movd   xmm0,DWORD PTR [edi+0x12c]
100ffdb5:	00 
100ffdb6:	f3 0f e6 c0          	cvtdq2pd xmm0,xmm0
100ffdba:	f2 0f 59 05 f0 46 1a 	mulsd  xmm0,QWORD PTR ds:0x101a46f0
100ffdc1:	10 
100ffdc2:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
100ffdc6:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100ffdcb:	56                   	push   esi
100ffdcc:	ff b7 50 01 00 00    	push   DWORD PTR [edi+0x150]
100ffdd2:	50                   	push   eax
100ffdd3:	e8 18 cc ff ff       	call   0x100fc9f0
100ffdd8:	e9 9b 00 00 00       	jmp    0x100ffe78
100ffddd:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
100ffde0:	f6 81 a4 01 00 00 40 	test   BYTE PTR [ecx+0x1a4],0x40
100ffde7:	74 49                	je     0x100ffe32
100ffde9:	6a 01                	push   0x1
100ffdeb:	ff 15 68 30 22 10    	call   DWORD PTR ds:0x10223068
100ffdf1:	83 c4 04             	add    esp,0x4
100ffdf4:	85 c0                	test   eax,eax
100ffdf6:	75 0e                	jne    0x100ffe06
100ffdf8:	50                   	push   eax
100ffdf9:	ff 15 5c 30 22 10    	call   DWORD PTR ds:0x1022305c
100ffdff:	83 c4 04             	add    esp,0x4
100ffe02:	85 c0                	test   eax,eax
100ffe04:	74 03                	je     0x100ffe09
100ffe06:	8b 40 7c             	mov    eax,DWORD PTR [eax+0x7c]
100ffe09:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100ffe0c:	56                   	push   esi
100ffe0d:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100ffe13:	e8 d8 cc ff ff       	call   0x100fcaf0
100ffe18:	8b 07                	mov    eax,DWORD PTR [edi]
100ffe1a:	83 c4 08             	add    esp,0x8
100ffe1d:	51                   	push   ecx
100ffe1e:	8b cf                	mov    ecx,edi
100ffe20:	c7 04 24 cd cc cc 3d 	mov    DWORD PTR [esp],0x3dcccccd
100ffe27:	ff 50 08             	call   DWORD PTR [eax+0x8]
100ffe2a:	5f                   	pop    edi
100ffe2b:	5e                   	pop    esi
100ffe2c:	8b e5                	mov    esp,ebp
100ffe2e:	5d                   	pop    ebp
100ffe2f:	c2 10 00             	ret    0x10
100ffe32:	ff b7 1c 01 00 00    	push   DWORD PTR [edi+0x11c]
100ffe38:	f3 0f 10 87 dc 00 00 	movss  xmm0,DWORD PTR [edi+0xdc]
100ffe3f:	00 
100ffe40:	8d 41 08             	lea    eax,[ecx+0x8]
100ffe43:	6a 00                	push   0x0
100ffe45:	83 ec 08             	sub    esp,0x8
100ffe48:	f3 0f 11 44 24 04    	movss  DWORD PTR [esp+0x4],xmm0
100ffe4e:	66 0f 6e 87 2c 01 00 	movd   xmm0,DWORD PTR [edi+0x12c]
100ffe55:	00 
100ffe56:	f3 0f e6 c0          	cvtdq2pd xmm0,xmm0
100ffe5a:	f2 0f 59 05 f0 46 1a 	mulsd  xmm0,QWORD PTR ds:0x101a46f0
100ffe61:	10 
100ffe62:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
100ffe66:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100ffe6b:	56                   	push   esi
100ffe6c:	50                   	push   eax
100ffe6d:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
100ffe73:	e8 38 84 01 00       	call   0x101182b0
100ffe78:	8b 07                	mov    eax,DWORD PTR [edi]
100ffe7a:	83 c4 1c             	add    esp,0x1c
100ffe7d:	51                   	push   ecx
100ffe7e:	8b cf                	mov    ecx,edi
100ffe80:	c7 04 24 cd cc cc 3d 	mov    DWORD PTR [esp],0x3dcccccd
100ffe87:	ff 50 08             	call   DWORD PTR [eax+0x8]
100ffe8a:	5f                   	pop    edi
100ffe8b:	5e                   	pop    esi
100ffe8c:	8b e5                	mov    esp,ebp
100ffe8e:	5d                   	pop    ebp
100ffe8f:	c2 10 00             	ret    0x10
