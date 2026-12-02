
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1005cd60 <.text+0x5bd60>:
1005cd60:	55                   	push   ebp
1005cd61:	8b ec                	mov    ebp,esp
1005cd63:	83 e4 f8             	and    esp,0xfffffff8
1005cd66:	83 ec 08             	sub    esp,0x8
1005cd69:	56                   	push   esi
1005cd6a:	8b f1                	mov    esi,ecx
1005cd6c:	57                   	push   edi
1005cd6d:	8b be 60 01 00 00    	mov    edi,DWORD PTR [esi+0x160]
1005cd73:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1005cd76:	f3 0f 10 48 24       	movss  xmm1,DWORD PTR [eax+0x24]
1005cd7b:	f3 0f 10 40 20       	movss  xmm0,DWORD PTR [eax+0x20]
1005cd80:	f3 0f 59 c0          	mulss  xmm0,xmm0
1005cd84:	f3 0f 59 c9          	mulss  xmm1,xmm1
1005cd88:	f3 0f 58 c1          	addss  xmm0,xmm1
1005cd8c:	0f 57 c9             	xorps  xmm1,xmm1
1005cd8f:	0f 5a c0             	cvtps2pd xmm0,xmm0
1005cd92:	66 0f 2e c8          	ucomisd xmm1,xmm0
1005cd96:	77 06                	ja     0x1005cd9e
1005cd98:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
1005cd9c:	eb 05                	jmp    0x1005cda3
1005cd9e:	e8 ed f0 10 00       	call   0x1016be90
1005cda3:	83 be f0 01 00 00 00 	cmp    DWORD PTR [esi+0x1f0],0x0
1005cdaa:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
1005cdae:	f3 0f 11 44 24 0c    	movss  DWORD PTR [esp+0xc],xmm0
1005cdb4:	0f 85 a4 03 00 00    	jne    0x1005d15e
1005cdba:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
1005cdc1:	0f 85 97 03 00 00    	jne    0x1005d15e
1005cdc7:	83 be 28 01 00 00 02 	cmp    DWORD PTR [esi+0x128],0x2
1005cdce:	0f 84 8a 03 00 00    	je     0x1005d15e
1005cdd4:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005cdd9:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1005cddd:	0f 2f 86 cc 01 00 00 	comiss xmm0,DWORD PTR [esi+0x1cc]
1005cde4:	0f 86 74 03 00 00    	jbe    0x1005d15e
1005cdea:	8b cf                	mov    ecx,edi
1005cdec:	e8 af 8f 09 00       	call   0x100f5da0
1005cdf1:	8b 8e 28 01 00 00    	mov    ecx,DWORD PTR [esi+0x128]
1005cdf7:	85 c0                	test   eax,eax
1005cdf9:	0f 84 8c 00 00 00    	je     0x1005ce8b
1005cdff:	85 c9                	test   ecx,ecx
1005ce01:	0f 85 fc 00 00 00    	jne    0x1005cf03
1005ce07:	8b 06                	mov    eax,DWORD PTR [esi]
1005ce09:	51                   	push   ecx
1005ce0a:	6a 01                	push   0x1
1005ce0c:	6a 0d                	push   0xd
1005ce0e:	8b ce                	mov    ecx,esi
1005ce10:	c7 86 28 01 00 00 05 	mov    DWORD PTR [esi+0x128],0x5
1005ce17:	00 00 00 
1005ce1a:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1005ce20:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1005ce26:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1005ce29:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
1005ce2f:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1005ce32:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1005ce38:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
1005ce3e:	83 c4 04             	add    esp,0x4
1005ce41:	50                   	push   eax
1005ce42:	e8 49 25 fb ff       	call   0x1000f390
1005ce47:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005ce4c:	d9 5c 24 10          	fstp   DWORD PTR [esp+0x10]
1005ce50:	f3 0f 10 54 24 10    	movss  xmm2,DWORD PTR [esp+0x10]
1005ce56:	0f 5a ca             	cvtps2pd xmm1,xmm2
1005ce59:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1005ce5d:	f2 0f 59 0d 48 1e 1a 	mulsd  xmm1,QWORD PTR ds:0x101a1e48
1005ce64:	10 
1005ce65:	0f 5a c0             	cvtps2pd xmm0,xmm0
1005ce68:	f2 0f 58 c8          	addsd  xmm1,xmm0
1005ce6c:	66 0f 5a c1          	cvtpd2ps xmm0,xmm1
1005ce70:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
1005ce77:	00 
1005ce78:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005ce7d:	f3 0f 58 10          	addss  xmm2,DWORD PTR [eax]
1005ce81:	f3 0f 11 96 2c 01 00 	movss  DWORD PTR [esi+0x12c],xmm2
1005ce88:	00 
1005ce89:	eb 75                	jmp    0x1005cf00
1005ce8b:	83 f9 05             	cmp    ecx,0x5
1005ce8e:	75 73                	jne    0x1005cf03
1005ce90:	8b 06                	mov    eax,DWORD PTR [esi]
1005ce92:	8b ce                	mov    ecx,esi
1005ce94:	6a 00                	push   0x0
1005ce96:	6a 01                	push   0x1
1005ce98:	6a 0e                	push   0xe
1005ce9a:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1005cea0:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1005cea6:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1005cea9:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
1005ceaf:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1005ceb2:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1005ceb8:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
1005cebe:	83 c4 04             	add    esp,0x4
1005cec1:	50                   	push   eax
1005cec2:	e8 c9 24 fb ff       	call   0x1000f390
1005cec7:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005cecc:	d9 5c 24 10          	fstp   DWORD PTR [esp+0x10]
1005ced0:	f3 0f 10 4c 24 10    	movss  xmm1,DWORD PTR [esp+0x10]
1005ced6:	0f 28 c1             	movaps xmm0,xmm1
1005ced9:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
1005cedd:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
1005cee4:	00 
1005cee5:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005ceea:	f3 0f 58 08          	addss  xmm1,DWORD PTR [eax]
1005ceee:	c7 86 28 01 00 00 00 	mov    DWORD PTR [esi+0x128],0x0
1005cef5:	00 00 00 
1005cef8:	f3 0f 11 8e d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm1
1005ceff:	00 
1005cf00:	83 c4 08             	add    esp,0x8
1005cf03:	f3 0f 10 4c 24 0c    	movss  xmm1,DWORD PTR [esp+0xc]
1005cf09:	0f 57 c0             	xorps  xmm0,xmm0
1005cf0c:	0f 2f c8             	comiss xmm1,xmm0
1005cf0f:	0f 86 a9 00 00 00    	jbe    0x1005cfbe
1005cf15:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1005cf1b:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1005cf1e:	f7 80 a8 01 00 00 00 	test   DWORD PTR [eax+0x1a8],0x40000
1005cf25:	00 04 00 
1005cf28:	0f 84 90 00 00 00    	je     0x1005cfbe
1005cf2e:	8b 86 28 01 00 00    	mov    eax,DWORD PTR [esi+0x128]
1005cf34:	83 f8 05             	cmp    eax,0x5
1005cf37:	0f 84 81 00 00 00    	je     0x1005cfbe
1005cf3d:	83 f8 01             	cmp    eax,0x1
1005cf40:	74 7c                	je     0x1005cfbe
1005cf42:	8b 06                	mov    eax,DWORD PTR [esi]
1005cf44:	8b ce                	mov    ecx,esi
1005cf46:	6a 00                	push   0x0
1005cf48:	6a 01                	push   0x1
1005cf4a:	6a 0a                	push   0xa
1005cf4c:	c7 86 28 01 00 00 01 	mov    DWORD PTR [esi+0x128],0x1
1005cf53:	00 00 00 
1005cf56:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1005cf5c:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1005cf62:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1005cf65:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
1005cf6b:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1005cf6e:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1005cf74:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
1005cf7a:	83 c4 04             	add    esp,0x4
1005cf7d:	50                   	push   eax
1005cf7e:	e8 0d 24 fb ff       	call   0x1000f390
1005cf83:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005cf88:	83 c4 08             	add    esp,0x8
1005cf8b:	d9 5c 24 08          	fstp   DWORD PTR [esp+0x8]
1005cf8f:	f3 0f 10 4c 24 08    	movss  xmm1,DWORD PTR [esp+0x8]
1005cf95:	0f 28 c1             	movaps xmm0,xmm1
1005cf98:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
1005cf9c:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
1005cfa3:	00 
1005cfa4:	0f 57 c0             	xorps  xmm0,xmm0
1005cfa7:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005cfac:	f3 0f 58 08          	addss  xmm1,DWORD PTR [eax]
1005cfb0:	f3 0f 11 8e 2c 01 00 	movss  DWORD PTR [esi+0x12c],xmm1
1005cfb7:	00 
1005cfb8:	f3 0f 10 4c 24 0c    	movss  xmm1,DWORD PTR [esp+0xc]
1005cfbe:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1005cfc4:	8b f9                	mov    edi,ecx
1005cfc6:	8b 51 04             	mov    edx,DWORD PTR [ecx+0x4]
1005cfc9:	f7 82 a8 01 00 00 00 	test   DWORD PTR [edx+0x1a8],0x40000
1005cfd0:	00 04 00 
1005cfd3:	0f 84 cf 00 00 00    	je     0x1005d0a8
1005cfd9:	0f 2f c8             	comiss xmm1,xmm0
1005cfdc:	0f 86 c6 00 00 00    	jbe    0x1005d0a8
1005cfe2:	8b 86 28 01 00 00    	mov    eax,DWORD PTR [esi+0x128]
1005cfe8:	83 f8 05             	cmp    eax,0x5
1005cfeb:	0f 84 b7 00 00 00    	je     0x1005d0a8
1005cff1:	83 f8 01             	cmp    eax,0x1
1005cff4:	0f 85 ae 00 00 00    	jne    0x1005d0a8
1005cffa:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005cfff:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1005d003:	0f 2f 86 2c 01 00 00 	comiss xmm0,DWORD PTR [esi+0x12c]
1005d00a:	0f 86 98 00 00 00    	jbe    0x1005d0a8
1005d010:	f3 0f 10 4a 24       	movss  xmm1,DWORD PTR [edx+0x24]
1005d015:	f3 0f 10 42 20       	movss  xmm0,DWORD PTR [edx+0x20]
1005d01a:	f3 0f 59 c0          	mulss  xmm0,xmm0
1005d01e:	f3 0f 59 c9          	mulss  xmm1,xmm1
1005d022:	f3 0f 58 c1          	addss  xmm0,xmm1
1005d026:	0f 57 c9             	xorps  xmm1,xmm1
1005d029:	0f 5a c0             	cvtps2pd xmm0,xmm0
1005d02c:	66 0f 2e c8          	ucomisd xmm1,xmm0
1005d030:	77 06                	ja     0x1005d038
1005d032:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
1005d036:	eb 05                	jmp    0x1005d03d
1005d038:	e8 53 ee 10 00       	call   0x1016be90
1005d03d:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
1005d041:	0f 57 c9             	xorps  xmm1,xmm1
1005d044:	0f 2e c1             	ucomiss xmm0,xmm1
1005d047:	9f                   	lahf
1005d048:	f6 c4 44             	test   ah,0x44
1005d04b:	7b 5e                	jnp    0x1005d0ab
1005d04d:	8b 06                	mov    eax,DWORD PTR [esi]
1005d04f:	8b ce                	mov    ecx,esi
1005d051:	6a 00                	push   0x0
1005d053:	6a 01                	push   0x1
1005d055:	6a 0b                	push   0xb
1005d057:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1005d05d:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1005d063:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1005d066:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
1005d06c:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1005d06f:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1005d075:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
1005d07b:	83 c4 04             	add    esp,0x4
1005d07e:	50                   	push   eax
1005d07f:	e8 0c 23 fb ff       	call   0x1000f390
1005d084:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005d089:	83 c4 08             	add    esp,0x8
1005d08c:	8b be 60 01 00 00    	mov    edi,DWORD PTR [esi+0x160]
1005d092:	d9 5c 24 08          	fstp   DWORD PTR [esp+0x8]
1005d096:	f3 0f 10 44 24 08    	movss  xmm0,DWORD PTR [esp+0x8]
1005d09c:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
1005d0a0:	f3 0f 11 86 2c 01 00 	movss  DWORD PTR [esi+0x12c],xmm0
1005d0a7:	00 
1005d0a8:	0f 57 c9             	xorps  xmm1,xmm1
1005d0ab:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1005d0ae:	f7 80 a8 01 00 00 00 	test   DWORD PTR [eax+0x1a8],0x40000
1005d0b5:	00 04 00 
1005d0b8:	74 0b                	je     0x1005d0c5
1005d0ba:	0f 2f 4c 24 0c       	comiss xmm1,DWORD PTR [esp+0xc]
1005d0bf:	0f 82 99 00 00 00    	jb     0x1005d15e
1005d0c5:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005d0ca:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1005d0ce:	0f 2f 86 2c 01 00 00 	comiss xmm0,DWORD PTR [esi+0x12c]
1005d0d5:	0f 86 83 00 00 00    	jbe    0x1005d15e
1005d0db:	8b 86 28 01 00 00    	mov    eax,DWORD PTR [esi+0x128]
1005d0e1:	83 f8 05             	cmp    eax,0x5
1005d0e4:	74 78                	je     0x1005d15e
1005d0e6:	83 f8 01             	cmp    eax,0x1
1005d0e9:	75 73                	jne    0x1005d15e
1005d0eb:	8b 06                	mov    eax,DWORD PTR [esi]
1005d0ed:	8b ce                	mov    ecx,esi
1005d0ef:	6a 00                	push   0x0
1005d0f1:	6a 01                	push   0x1
1005d0f3:	6a 0c                	push   0xc
1005d0f5:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1005d0fb:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1005d101:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1005d104:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
1005d10a:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1005d10d:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1005d113:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
1005d119:	83 c4 04             	add    esp,0x4
1005d11c:	50                   	push   eax
1005d11d:	e8 6e 22 fb ff       	call   0x1000f390
1005d122:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005d127:	83 c4 08             	add    esp,0x8
1005d12a:	d9 5c 24 08          	fstp   DWORD PTR [esp+0x8]
1005d12e:	f3 0f 10 4c 24 08    	movss  xmm1,DWORD PTR [esp+0x8]
1005d134:	0f 28 c1             	movaps xmm0,xmm1
1005d137:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
1005d13b:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
1005d142:	00 
1005d143:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005d148:	f3 0f 58 08          	addss  xmm1,DWORD PTR [eax]
1005d14c:	c7 86 28 01 00 00 00 	mov    DWORD PTR [esi+0x128],0x0
1005d153:	00 00 00 
1005d156:	f3 0f 11 8e d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm1
1005d15d:	00 
1005d15e:	8b ce                	mov    ecx,esi
1005d160:	e8 fb 03 0c 00       	call   0x1011d560
1005d165:	5f                   	pop    edi
1005d166:	5e                   	pop    esi
1005d167:	8b e5                	mov    esp,ebp
1005d169:	5d                   	pop    ebp
1005d16a:	c3                   	ret
