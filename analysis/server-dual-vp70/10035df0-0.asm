
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10035df0 <.text+0x34df0>:
10035df0:	55                   	push   ebp
10035df1:	8b ec                	mov    ebp,esp
10035df3:	8a 45 08             	mov    al,BYTE PTR [ebp+0x8]
10035df6:	56                   	push   esi
10035df7:	8b f1                	mov    esi,ecx
10035df9:	88 86 fc 01 00 00    	mov    BYTE PTR [esi+0x1fc],al
10035dff:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
10035e06:	0f 85 23 01 00 00    	jne    0x10035f2f
10035e0c:	83 3d d0 19 21 10 00 	cmp    DWORD PTR ds:0x102119d0,0x0
10035e13:	0f 85 16 01 00 00    	jne    0x10035f2f
10035e19:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10035e1f:	57                   	push   edi
10035e20:	8b 79 04             	mov    edi,DWORD PTR [ecx+0x4]
10035e23:	8b 97 a8 01 00 00    	mov    edx,DWORD PTR [edi+0x1a8]
10035e29:	f7 c2 00 00 04 00    	test   edx,0x40000
10035e2f:	0f 85 f9 00 00 00    	jne    0x10035f2e
10035e35:	f7 c2 00 02 00 00    	test   edx,0x200
10035e3b:	0f 84 ed 00 00 00    	je     0x10035f2e
10035e41:	8b 91 b0 22 00 00    	mov    edx,DWORD PTR [ecx+0x22b0]
10035e47:	84 c0                	test   al,al
10035e49:	74 69                	je     0x10035eb4
10035e4b:	f6 c2 01             	test   dl,0x1
10035e4e:	0f 84 da 00 00 00    	je     0x10035f2e
10035e54:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10035e59:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
10035e60:	00 
10035e61:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
10035e65:	0f 2f c1             	comiss xmm0,xmm1
10035e68:	0f 87 c0 00 00 00    	ja     0x10035f2e
10035e6e:	83 b9 dc 05 00 00 00 	cmp    DWORD PTR [ecx+0x5dc],0x0
10035e75:	7f 64                	jg     0x10035edb
10035e77:	0f 2f 0d ac 19 21 10 	comiss xmm1,DWORD PTR ds:0x102119ac
10035e7e:	0f 86 aa 00 00 00    	jbe    0x10035f2e
10035e84:	8b 06                	mov    eax,DWORD PTR [esi]
10035e86:	8b ce                	mov    ecx,esi
10035e88:	ff 90 90 01 00 00    	call   DWORD PTR [eax+0x190]
10035e8e:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10035e93:	5f                   	pop    edi
10035e94:	5e                   	pop    esi
10035e95:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10035e99:	0f 5a c0             	cvtps2pd xmm0,xmm0
10035e9c:	f2 0f 58 05 18 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e18
10035ea3:	10 
10035ea4:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10035ea8:	f3 0f 11 05 ac 19 21 	movss  DWORD PTR ds:0x102119ac,xmm0
10035eaf:	10 
10035eb0:	5d                   	pop    ebp
10035eb1:	c2 04 00             	ret    0x4
10035eb4:	f7 c2 00 08 00 00    	test   edx,0x800
10035eba:	74 72                	je     0x10035f2e
10035ebc:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10035ec1:	f3 0f 10 86 d0 01 00 	movss  xmm0,DWORD PTR [esi+0x1d0]
10035ec8:	00 
10035ec9:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
10035ecd:	0f 2f c1             	comiss xmm0,xmm1
10035ed0:	77 5c                	ja     0x10035f2e
10035ed2:	83 b9 e0 05 00 00 00 	cmp    DWORD PTR [ecx+0x5e0],0x0
10035ed9:	7e 09                	jle    0x10035ee4
10035edb:	83 bf c4 01 00 00 03 	cmp    DWORD PTR [edi+0x1c4],0x3
10035ee2:	75 39                	jne    0x10035f1d
10035ee4:	0f 2f 8e b0 01 00 00 	comiss xmm1,DWORD PTR [esi+0x1b0]
10035eeb:	76 41                	jbe    0x10035f2e
10035eed:	8b 06                	mov    eax,DWORD PTR [esi]
10035eef:	8b ce                	mov    ecx,esi
10035ef1:	ff 90 90 01 00 00    	call   DWORD PTR [eax+0x190]
10035ef7:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10035efc:	5f                   	pop    edi
10035efd:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10035f01:	0f 5a c0             	cvtps2pd xmm0,xmm0
10035f04:	f2 0f 58 05 68 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e68
10035f0b:	10 
10035f0c:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10035f10:	f3 0f 11 86 b0 01 00 	movss  DWORD PTR [esi+0x1b0],xmm0
10035f17:	00 
10035f18:	5e                   	pop    esi
10035f19:	5d                   	pop    ebp
10035f1a:	c2 04 00             	ret    0x4
10035f1d:	8b ce                	mov    ecx,esi
10035f1f:	c7 86 f8 01 00 00 00 	mov    DWORD PTR [esi+0x1f8],0x0
10035f26:	00 00 00 
10035f29:	e8 f2 06 00 00       	call   0x10036620
10035f2e:	5f                   	pop    edi
10035f2f:	5e                   	pop    esi
10035f30:	5d                   	pop    ebp
10035f31:	c2 04 00             	ret    0x4
