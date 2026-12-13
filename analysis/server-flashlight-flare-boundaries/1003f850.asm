
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1003f850 <.text+0x3e850>:
1003f850:	55                   	push   ebp
1003f851:	8b ec                	mov    ebp,esp
1003f853:	83 e4 f8             	and    esp,0xfffffff8
1003f856:	83 ec 08             	sub    esp,0x8
1003f859:	56                   	push   esi
1003f85a:	8b f1                	mov    esi,ecx
1003f85c:	57                   	push   edi
1003f85d:	8b be 60 01 00 00    	mov    edi,DWORD PTR [esi+0x160]
1003f863:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1003f866:	f3 0f 10 48 24       	movss  xmm1,DWORD PTR [eax+0x24]
1003f86b:	f3 0f 10 40 20       	movss  xmm0,DWORD PTR [eax+0x20]
1003f870:	f3 0f 59 c0          	mulss  xmm0,xmm0
1003f874:	f3 0f 59 c9          	mulss  xmm1,xmm1
1003f878:	f3 0f 58 c1          	addss  xmm0,xmm1
1003f87c:	0f 57 c9             	xorps  xmm1,xmm1
1003f87f:	0f 5a c0             	cvtps2pd xmm0,xmm0
1003f882:	66 0f 2e c8          	ucomisd xmm1,xmm0
1003f886:	77 06                	ja     0x1003f88e
1003f888:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
1003f88c:	eb 05                	jmp    0x1003f893
1003f88e:	e8 fd c5 12 00       	call   0x1016be90
1003f893:	83 be f0 01 00 00 00 	cmp    DWORD PTR [esi+0x1f0],0x0
1003f89a:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
1003f89e:	f3 0f 11 44 24 0c    	movss  DWORD PTR [esp+0xc],xmm0
1003f8a4:	0f 85 a4 03 00 00    	jne    0x1003fc4e
1003f8aa:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
1003f8b1:	0f 85 97 03 00 00    	jne    0x1003fc4e
1003f8b7:	83 be 28 01 00 00 02 	cmp    DWORD PTR [esi+0x128],0x2
1003f8be:	0f 84 8a 03 00 00    	je     0x1003fc4e
1003f8c4:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003f8c9:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003f8cd:	0f 2f 86 cc 01 00 00 	comiss xmm0,DWORD PTR [esi+0x1cc]
1003f8d4:	0f 86 74 03 00 00    	jbe    0x1003fc4e
1003f8da:	8b cf                	mov    ecx,edi
1003f8dc:	e8 bf 64 0b 00       	call   0x100f5da0
1003f8e1:	8b 8e 28 01 00 00    	mov    ecx,DWORD PTR [esi+0x128]
1003f8e7:	85 c0                	test   eax,eax
1003f8e9:	0f 84 8c 00 00 00    	je     0x1003f97b
1003f8ef:	85 c9                	test   ecx,ecx
1003f8f1:	0f 85 fc 00 00 00    	jne    0x1003f9f3
1003f8f7:	8b 06                	mov    eax,DWORD PTR [esi]
1003f8f9:	51                   	push   ecx
1003f8fa:	6a 01                	push   0x1
1003f8fc:	6a 0c                	push   0xc
1003f8fe:	8b ce                	mov    ecx,esi
1003f900:	c7 86 28 01 00 00 05 	mov    DWORD PTR [esi+0x128],0x5
1003f907:	00 00 00 
1003f90a:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1003f910:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003f916:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1003f919:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
1003f91f:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003f922:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003f928:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
1003f92e:	83 c4 04             	add    esp,0x4
1003f931:	50                   	push   eax
1003f932:	e8 59 fa fc ff       	call   0x1000f390
1003f937:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003f93c:	d9 5c 24 10          	fstp   DWORD PTR [esp+0x10]
1003f940:	f3 0f 10 54 24 10    	movss  xmm2,DWORD PTR [esp+0x10]
1003f946:	0f 5a ca             	cvtps2pd xmm1,xmm2
1003f949:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003f94d:	f2 0f 59 0d 48 1e 1a 	mulsd  xmm1,QWORD PTR ds:0x101a1e48
1003f954:	10 
1003f955:	0f 5a c0             	cvtps2pd xmm0,xmm0
1003f958:	f2 0f 58 c8          	addsd  xmm1,xmm0
1003f95c:	66 0f 5a c1          	cvtpd2ps xmm0,xmm1
1003f960:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
1003f967:	00 
1003f968:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003f96d:	f3 0f 58 10          	addss  xmm2,DWORD PTR [eax]
1003f971:	f3 0f 11 96 2c 01 00 	movss  DWORD PTR [esi+0x12c],xmm2
1003f978:	00 
1003f979:	eb 75                	jmp    0x1003f9f0
1003f97b:	83 f9 05             	cmp    ecx,0x5
1003f97e:	75 73                	jne    0x1003f9f3
1003f980:	8b 06                	mov    eax,DWORD PTR [esi]
1003f982:	8b ce                	mov    ecx,esi
1003f984:	6a 00                	push   0x0
1003f986:	6a 01                	push   0x1
1003f988:	6a 0d                	push   0xd
1003f98a:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1003f990:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003f996:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1003f999:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
1003f99f:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003f9a2:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003f9a8:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
1003f9ae:	83 c4 04             	add    esp,0x4
1003f9b1:	50                   	push   eax
1003f9b2:	e8 d9 f9 fc ff       	call   0x1000f390
1003f9b7:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003f9bc:	d9 5c 24 10          	fstp   DWORD PTR [esp+0x10]
1003f9c0:	f3 0f 10 4c 24 10    	movss  xmm1,DWORD PTR [esp+0x10]
1003f9c6:	0f 28 c1             	movaps xmm0,xmm1
1003f9c9:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
1003f9cd:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
1003f9d4:	00 
1003f9d5:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003f9da:	f3 0f 58 08          	addss  xmm1,DWORD PTR [eax]
1003f9de:	c7 86 28 01 00 00 00 	mov    DWORD PTR [esi+0x128],0x0
1003f9e5:	00 00 00 
1003f9e8:	f3 0f 11 8e d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm1
1003f9ef:	00 
1003f9f0:	83 c4 08             	add    esp,0x8
1003f9f3:	f3 0f 10 4c 24 0c    	movss  xmm1,DWORD PTR [esp+0xc]
1003f9f9:	0f 57 c0             	xorps  xmm0,xmm0
1003f9fc:	0f 2f c8             	comiss xmm1,xmm0
1003f9ff:	0f 86 a9 00 00 00    	jbe    0x1003faae
1003fa05:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003fa0b:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1003fa0e:	f7 80 a8 01 00 00 00 	test   DWORD PTR [eax+0x1a8],0x40000
1003fa15:	00 04 00 
1003fa18:	0f 84 90 00 00 00    	je     0x1003faae
1003fa1e:	8b 86 28 01 00 00    	mov    eax,DWORD PTR [esi+0x128]
1003fa24:	83 f8 05             	cmp    eax,0x5
1003fa27:	0f 84 81 00 00 00    	je     0x1003faae
1003fa2d:	83 f8 01             	cmp    eax,0x1
1003fa30:	74 7c                	je     0x1003faae
1003fa32:	8b 06                	mov    eax,DWORD PTR [esi]
1003fa34:	8b ce                	mov    ecx,esi
1003fa36:	6a 00                	push   0x0
1003fa38:	6a 01                	push   0x1
1003fa3a:	6a 04                	push   0x4
1003fa3c:	c7 86 28 01 00 00 01 	mov    DWORD PTR [esi+0x128],0x1
1003fa43:	00 00 00 
1003fa46:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1003fa4c:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003fa52:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1003fa55:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
1003fa5b:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003fa5e:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003fa64:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
1003fa6a:	83 c4 04             	add    esp,0x4
1003fa6d:	50                   	push   eax
1003fa6e:	e8 1d f9 fc ff       	call   0x1000f390
1003fa73:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003fa78:	83 c4 08             	add    esp,0x8
1003fa7b:	d9 5c 24 08          	fstp   DWORD PTR [esp+0x8]
1003fa7f:	f3 0f 10 4c 24 08    	movss  xmm1,DWORD PTR [esp+0x8]
1003fa85:	0f 28 c1             	movaps xmm0,xmm1
1003fa88:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
1003fa8c:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
1003fa93:	00 
1003fa94:	0f 57 c0             	xorps  xmm0,xmm0
1003fa97:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003fa9c:	f3 0f 58 08          	addss  xmm1,DWORD PTR [eax]
1003faa0:	f3 0f 11 8e 2c 01 00 	movss  DWORD PTR [esi+0x12c],xmm1
1003faa7:	00 
1003faa8:	f3 0f 10 4c 24 0c    	movss  xmm1,DWORD PTR [esp+0xc]
1003faae:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1003fab4:	8b f9                	mov    edi,ecx
1003fab6:	8b 51 04             	mov    edx,DWORD PTR [ecx+0x4]
1003fab9:	f7 82 a8 01 00 00 00 	test   DWORD PTR [edx+0x1a8],0x40000
1003fac0:	00 04 00 
1003fac3:	0f 84 cf 00 00 00    	je     0x1003fb98
1003fac9:	0f 2f c8             	comiss xmm1,xmm0
1003facc:	0f 86 c6 00 00 00    	jbe    0x1003fb98
1003fad2:	8b 86 28 01 00 00    	mov    eax,DWORD PTR [esi+0x128]
1003fad8:	83 f8 05             	cmp    eax,0x5
1003fadb:	0f 84 b7 00 00 00    	je     0x1003fb98
1003fae1:	83 f8 01             	cmp    eax,0x1
1003fae4:	0f 85 ae 00 00 00    	jne    0x1003fb98
1003faea:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003faef:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003faf3:	0f 2f 86 2c 01 00 00 	comiss xmm0,DWORD PTR [esi+0x12c]
1003fafa:	0f 86 98 00 00 00    	jbe    0x1003fb98
1003fb00:	f3 0f 10 4a 24       	movss  xmm1,DWORD PTR [edx+0x24]
1003fb05:	f3 0f 10 42 20       	movss  xmm0,DWORD PTR [edx+0x20]
1003fb0a:	f3 0f 59 c0          	mulss  xmm0,xmm0
1003fb0e:	f3 0f 59 c9          	mulss  xmm1,xmm1
1003fb12:	f3 0f 58 c1          	addss  xmm0,xmm1
1003fb16:	0f 57 c9             	xorps  xmm1,xmm1
1003fb19:	0f 5a c0             	cvtps2pd xmm0,xmm0
1003fb1c:	66 0f 2e c8          	ucomisd xmm1,xmm0
1003fb20:	77 06                	ja     0x1003fb28
1003fb22:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
1003fb26:	eb 05                	jmp    0x1003fb2d
1003fb28:	e8 63 c3 12 00       	call   0x1016be90
1003fb2d:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
1003fb31:	0f 57 c9             	xorps  xmm1,xmm1
1003fb34:	0f 2e c1             	ucomiss xmm0,xmm1
1003fb37:	9f                   	lahf
1003fb38:	f6 c4 44             	test   ah,0x44
1003fb3b:	7b 5e                	jnp    0x1003fb9b
1003fb3d:	8b 06                	mov    eax,DWORD PTR [esi]
1003fb3f:	8b ce                	mov    ecx,esi
1003fb41:	6a 00                	push   0x0
1003fb43:	6a 01                	push   0x1
1003fb45:	6a 05                	push   0x5
1003fb47:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1003fb4d:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003fb53:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1003fb56:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
1003fb5c:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003fb5f:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003fb65:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
1003fb6b:	83 c4 04             	add    esp,0x4
1003fb6e:	50                   	push   eax
1003fb6f:	e8 1c f8 fc ff       	call   0x1000f390
1003fb74:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003fb79:	83 c4 08             	add    esp,0x8
1003fb7c:	8b be 60 01 00 00    	mov    edi,DWORD PTR [esi+0x160]
1003fb82:	d9 5c 24 08          	fstp   DWORD PTR [esp+0x8]
1003fb86:	f3 0f 10 44 24 08    	movss  xmm0,DWORD PTR [esp+0x8]
1003fb8c:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
1003fb90:	f3 0f 11 86 2c 01 00 	movss  DWORD PTR [esi+0x12c],xmm0
1003fb97:	00 
1003fb98:	0f 57 c9             	xorps  xmm1,xmm1
1003fb9b:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1003fb9e:	f7 80 a8 01 00 00 00 	test   DWORD PTR [eax+0x1a8],0x40000
1003fba5:	00 04 00 
1003fba8:	74 0b                	je     0x1003fbb5
1003fbaa:	0f 2f 4c 24 0c       	comiss xmm1,DWORD PTR [esp+0xc]
1003fbaf:	0f 82 99 00 00 00    	jb     0x1003fc4e
1003fbb5:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003fbba:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003fbbe:	0f 2f 86 2c 01 00 00 	comiss xmm0,DWORD PTR [esi+0x12c]
1003fbc5:	0f 86 83 00 00 00    	jbe    0x1003fc4e
1003fbcb:	8b 86 28 01 00 00    	mov    eax,DWORD PTR [esi+0x128]
1003fbd1:	83 f8 05             	cmp    eax,0x5
1003fbd4:	74 78                	je     0x1003fc4e
1003fbd6:	83 f8 01             	cmp    eax,0x1
1003fbd9:	75 73                	jne    0x1003fc4e
1003fbdb:	8b 06                	mov    eax,DWORD PTR [esi]
1003fbdd:	8b ce                	mov    ecx,esi
1003fbdf:	6a 00                	push   0x0
1003fbe1:	6a 01                	push   0x1
1003fbe3:	6a 06                	push   0x6
1003fbe5:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1003fbeb:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003fbf1:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1003fbf4:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
1003fbfa:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003fbfd:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003fc03:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
1003fc09:	83 c4 04             	add    esp,0x4
1003fc0c:	50                   	push   eax
1003fc0d:	e8 7e f7 fc ff       	call   0x1000f390
1003fc12:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003fc17:	83 c4 08             	add    esp,0x8
1003fc1a:	d9 5c 24 08          	fstp   DWORD PTR [esp+0x8]
1003fc1e:	f3 0f 10 4c 24 08    	movss  xmm1,DWORD PTR [esp+0x8]
1003fc24:	0f 28 c1             	movaps xmm0,xmm1
1003fc27:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
1003fc2b:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
1003fc32:	00 
1003fc33:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003fc38:	f3 0f 58 08          	addss  xmm1,DWORD PTR [eax]
1003fc3c:	c7 86 28 01 00 00 00 	mov    DWORD PTR [esi+0x128],0x0
1003fc43:	00 00 00 
1003fc46:	f3 0f 11 8e d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm1
1003fc4d:	00 
1003fc4e:	8b ce                	mov    ecx,esi
1003fc50:	e8 0b d9 0d 00       	call   0x1011d560
1003fc55:	5f                   	pop    edi
1003fc56:	5e                   	pop    esi
1003fc57:	8b e5                	mov    esp,ebp
1003fc59:	5d                   	pop    ebp
1003fc5a:	c3                   	ret
