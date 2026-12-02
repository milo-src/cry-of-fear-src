
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10031ab0 <.text+0x30ab0>:
10031ab0:	55                   	push   ebp
10031ab1:	8b ec                	mov    ebp,esp
10031ab3:	80 7d 08 00          	cmp    BYTE PTR [ebp+0x8],0x0
10031ab7:	56                   	push   esi
10031ab8:	8b f1                	mov    esi,ecx
10031aba:	0f 85 ea 00 00 00    	jne    0x10031baa
10031ac0:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10031ac6:	85 c9                	test   ecx,ecx
10031ac8:	0f 84 dc 00 00 00    	je     0x10031baa
10031ace:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10031ad3:	f3 0f 10 86 d0 01 00 	movss  xmm0,DWORD PTR [esi+0x1d0]
10031ada:	00 
10031adb:	0f 2f 00             	comiss xmm0,DWORD PTR [eax]
10031ade:	0f 87 c6 00 00 00    	ja     0x10031baa
10031ae4:	57                   	push   edi
10031ae5:	6a 0d                	push   0xd
10031ae7:	e8 24 e8 0a 00       	call   0x100e0310
10031aec:	8b f8                	mov    edi,eax
10031aee:	85 ff                	test   edi,edi
10031af0:	0f 84 b3 00 00 00    	je     0x10031ba9
10031af6:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
10031af9:	8b 06                	mov    eax,DWORD PTR [esi]
10031afb:	83 b9 48 02 00 00 00 	cmp    DWORD PTR [ecx+0x248],0x0
10031b02:	7e 59                	jle    0x10031b5d
10031b04:	6a 00                	push   0x0
10031b06:	6a 01                	push   0x1
10031b08:	6a 08                	push   0x8
10031b0a:	8b ce                	mov    ecx,esi
10031b0c:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10031b12:	8b 06                	mov    eax,DWORD PTR [esi]
10031b14:	51                   	push   ecx
10031b15:	8b ce                	mov    ecx,esi
10031b17:	c7 04 24 66 66 66 3f 	mov    DWORD PTR [esp],0x3f666666
10031b1e:	ff 50 08             	call   DWORD PTR [eax+0x8]
10031b21:	c7 46 78 00 61 03 10 	mov    DWORD PTR [esi+0x78],0x10036100
10031b28:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10031b2d:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10031b31:	0f 5a c0             	cvtps2pd xmm0,xmm0
10031b34:	f2 0f 58 05 88 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e88
10031b3b:	10 
10031b3c:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10031b40:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
10031b47:	00 
10031b48:	f3 0f 11 86 d0 01 00 	movss  DWORD PTR [esi+0x1d0],xmm0
10031b4f:	00 
10031b50:	c6 87 f8 01 00 00 01 	mov    BYTE PTR [edi+0x1f8],0x1
10031b57:	5f                   	pop    edi
10031b58:	5e                   	pop    esi
10031b59:	5d                   	pop    ebp
10031b5a:	c2 04 00             	ret    0x4
10031b5d:	51                   	push   ecx
10031b5e:	8b ce                	mov    ecx,esi
10031b60:	c7 04 24 f6 28 5c 3f 	mov    DWORD PTR [esp],0x3f5c28f6
10031b67:	ff 50 08             	call   DWORD PTR [eax+0x8]
10031b6a:	8b 06                	mov    eax,DWORD PTR [esi]
10031b6c:	8b ce                	mov    ecx,esi
10031b6e:	6a 00                	push   0x0
10031b70:	6a 01                	push   0x1
10031b72:	6a 0f                	push   0xf
10031b74:	c7 46 78 c0 17 03 10 	mov    DWORD PTR [esi+0x78],0x100317c0
10031b7b:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10031b81:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10031b86:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10031b8a:	0f 5a c0             	cvtps2pd xmm0,xmm0
10031b8d:	f2 0f 58 05 88 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e88
10031b94:	10 
10031b95:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10031b99:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
10031ba0:	00 
10031ba1:	f3 0f 11 86 d0 01 00 	movss  DWORD PTR [esi+0x1d0],xmm0
10031ba8:	00 
10031ba9:	5f                   	pop    edi
10031baa:	5e                   	pop    esi
10031bab:	5d                   	pop    ebp
10031bac:	c2 04 00             	ret    0x4
