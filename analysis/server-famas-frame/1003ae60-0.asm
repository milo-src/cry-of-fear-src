
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1003ae60 <.text+0x39e60>:
1003ae60:	55                   	push   ebp
1003ae61:	8b ec                	mov    ebp,esp
1003ae63:	51                   	push   ecx
1003ae64:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003ae69:	56                   	push   esi
1003ae6a:	8b f1                	mov    esi,ecx
1003ae6c:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1003ae72:	03 86 10 01 00 00    	add    eax,DWORD PTR [esi+0x110]
1003ae78:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1003ae7e:	50                   	push   eax
1003ae7f:	68 48 ec 1a 10       	push   0x101aec48
1003ae84:	e8 e7 50 0a 00       	call   0x100dff70
1003ae89:	8d 50 01             	lea    edx,[eax+0x1]
1003ae8c:	0f 1f 40 00          	nop    DWORD PTR [eax+0x0]
1003ae90:	8a 08                	mov    cl,BYTE PTR [eax]
1003ae92:	40                   	inc    eax
1003ae93:	84 c9                	test   cl,cl
1003ae95:	75 f9                	jne    0x1003ae90
1003ae97:	2b c2                	sub    eax,edx
1003ae99:	74 31                	je     0x1003aecc
1003ae9b:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003aea0:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1003aea6:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1003aeac:	03 86 10 01 00 00    	add    eax,DWORD PTR [esi+0x110]
1003aeb2:	50                   	push   eax
1003aeb3:	68 48 ec 1a 10       	push   0x101aec48
1003aeb8:	e8 b3 50 0a 00       	call   0x100dff70
1003aebd:	50                   	push   eax
1003aebe:	e8 29 47 13 00       	call   0x1016f5ec
1003aec3:	d9 9e 7c 01 00 00    	fstp   DWORD PTR [esi+0x17c]
1003aec9:	83 c4 04             	add    esp,0x4
1003aecc:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003aed1:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1003aed7:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1003aedd:	03 86 10 01 00 00    	add    eax,DWORD PTR [esi+0x110]
1003aee3:	50                   	push   eax
1003aee4:	68 5c ec 1a 10       	push   0x101aec5c
1003aee9:	e8 82 50 0a 00       	call   0x100dff70
1003aeee:	8d 50 01             	lea    edx,[eax+0x1]
1003aef1:	8a 08                	mov    cl,BYTE PTR [eax]
1003aef3:	40                   	inc    eax
1003aef4:	84 c9                	test   cl,cl
1003aef6:	75 f9                	jne    0x1003aef1
1003aef8:	2b c2                	sub    eax,edx
1003aefa:	74 31                	je     0x1003af2d
1003aefc:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003af01:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1003af07:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1003af0d:	03 86 10 01 00 00    	add    eax,DWORD PTR [esi+0x110]
1003af13:	50                   	push   eax
1003af14:	68 5c ec 1a 10       	push   0x101aec5c
1003af19:	e8 52 50 0a 00       	call   0x100dff70
1003af1e:	50                   	push   eax
1003af1f:	e8 c8 46 13 00       	call   0x1016f5ec
1003af24:	d9 9e 80 01 00 00    	fstp   DWORD PTR [esi+0x180]
1003af2a:	83 c4 04             	add    esp,0x4
1003af2d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003af32:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1003af38:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1003af3e:	03 86 10 01 00 00    	add    eax,DWORD PTR [esi+0x110]
1003af44:	50                   	push   eax
1003af45:	68 6c ec 1a 10       	push   0x101aec6c
1003af4a:	e8 21 50 0a 00       	call   0x100dff70
1003af4f:	8d 50 01             	lea    edx,[eax+0x1]
1003af52:	8a 08                	mov    cl,BYTE PTR [eax]
1003af54:	40                   	inc    eax
1003af55:	84 c9                	test   cl,cl
1003af57:	75 f9                	jne    0x1003af52
1003af59:	2b c2                	sub    eax,edx
1003af5b:	74 31                	je     0x1003af8e
1003af5d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003af62:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1003af68:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1003af6e:	03 86 10 01 00 00    	add    eax,DWORD PTR [esi+0x110]
1003af74:	50                   	push   eax
1003af75:	68 6c ec 1a 10       	push   0x101aec6c
1003af7a:	e8 f1 4f 0a 00       	call   0x100dff70
1003af7f:	50                   	push   eax
1003af80:	e8 67 46 13 00       	call   0x1016f5ec
1003af85:	d9 9e 84 01 00 00    	fstp   DWORD PTR [esi+0x184]
1003af8b:	83 c4 04             	add    esp,0x4
1003af8e:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003af93:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1003af99:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1003af9f:	03 86 10 01 00 00    	add    eax,DWORD PTR [esi+0x110]
1003afa5:	50                   	push   eax
1003afa6:	68 7c ec 1a 10       	push   0x101aec7c
1003afab:	e8 c0 4f 0a 00       	call   0x100dff70
1003afb0:	8d 50 01             	lea    edx,[eax+0x1]
1003afb3:	8a 08                	mov    cl,BYTE PTR [eax]
1003afb5:	40                   	inc    eax
1003afb6:	84 c9                	test   cl,cl
1003afb8:	75 f9                	jne    0x1003afb3
1003afba:	2b c2                	sub    eax,edx
1003afbc:	74 31                	je     0x1003afef
1003afbe:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003afc3:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1003afc9:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1003afcf:	03 86 10 01 00 00    	add    eax,DWORD PTR [esi+0x110]
1003afd5:	50                   	push   eax
1003afd6:	68 7c ec 1a 10       	push   0x101aec7c
1003afdb:	e8 90 4f 0a 00       	call   0x100dff70
1003afe0:	50                   	push   eax
1003afe1:	e8 78 05 13 00       	call   0x1016b55e
1003afe6:	83 c4 04             	add    esp,0x4
1003afe9:	89 86 88 01 00 00    	mov    DWORD PTR [esi+0x188],eax
1003afef:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003aff5:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1003aff8:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003affe:	6a 00                	push   0x0
1003b000:	ff 35 68 66 22 10    	push   DWORD PTR ds:0x10226668
1003b006:	6a 01                	push   0x1
1003b008:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1003b00e:	83 c4 0c             	add    esp,0xc
1003b011:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
1003b018:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
1003b01e:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
1003b025:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
1003b02b:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
1003b032:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
1003b038:	6a 00                	push   0x0
1003b03a:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1003b040:	6a 00                	push   0x0
1003b042:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1003b048:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
1003b04e:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003b054:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1003b057:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003b05d:	6a 00                	push   0x0
1003b05f:	ff 35 cc 65 22 10    	push   DWORD PTR ds:0x102265cc
1003b065:	6a 01                	push   0x1
1003b067:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1003b06d:	83 c4 18             	add    esp,0x18
1003b070:	c7 04 24 00 00 af 43 	mov    DWORD PTR [esp],0x43af0000
1003b077:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
1003b07d:	6a 00                	push   0x0
1003b07f:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1003b085:	6a 00                	push   0x0
1003b087:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1003b08d:	83 c4 0c             	add    esp,0xc
1003b090:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
1003b096:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003b09c:	8b ce                	mov    ecx,esi
1003b09e:	6a 00                	push   0x0
1003b0a0:	6a 01                	push   0x1
1003b0a2:	6a 12                	push   0x12
1003b0a4:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1003b0a7:	c7 80 74 02 00 00 00 	mov    DWORD PTR [eax+0x274],0x42b40000
1003b0ae:	00 b4 42 
1003b0b1:	8b 06                	mov    eax,DWORD PTR [esi]
1003b0b3:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1003b0b9:	c6 86 78 01 00 00 00 	mov    BYTE PTR [esi+0x178],0x0
1003b0c0:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003b0c5:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003b0c9:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003b0cf:	0f 5a c0             	cvtps2pd xmm0,xmm0
1003b0d2:	f2 0f 58 05 78 13 1a 	addsd  xmm0,QWORD PTR ds:0x101a1378
1003b0d9:	10 
1003b0da:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1003b0de:	f3 0f 11 86 d4 01 00 	movss  DWORD PTR [esi+0x1d4],xmm0
1003b0e5:	00 
1003b0e6:	f3 0f 11 86 d0 01 00 	movss  DWORD PTR [esi+0x1d0],xmm0
1003b0ed:	00 
1003b0ee:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
1003b0f5:	00 
1003b0f6:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1003b0f9:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
1003b0ff:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003b102:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003b108:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
1003b10e:	83 c4 04             	add    esp,0x4
1003b111:	50                   	push   eax
1003b112:	e8 79 42 fd ff       	call   0x1000f390
1003b117:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003b11c:	83 c4 08             	add    esp,0x8
1003b11f:	d8 00                	fadd   DWORD PTR [eax]
1003b121:	d9 9e d8 01 00 00    	fstp   DWORD PTR [esi+0x1d8]
1003b127:	5e                   	pop    esi
1003b128:	8b e5                	mov    esp,ebp
1003b12a:	5d                   	pop    ebp
1003b12b:	c3                   	ret
