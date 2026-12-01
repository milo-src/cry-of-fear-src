
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1009fbf0 <.text+0x9ebf0>:
1009fbf0:	55                   	push   ebp
1009fbf1:	8b ec                	mov    ebp,esp
1009fbf3:	83 e4 f8             	and    esp,0xfffffff8
1009fbf6:	83 ec 5c             	sub    esp,0x5c
1009fbf9:	53                   	push   ebx
1009fbfa:	56                   	push   esi
1009fbfb:	8b f1                	mov    esi,ecx
1009fbfd:	57                   	push   edi
1009fbfe:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1009fc01:	8b 96 00 01 00 00    	mov    edx,DWORD PTR [esi+0x100]
1009fc07:	f3 0f 10 41 08       	movss  xmm0,DWORD PTR [ecx+0x8]
1009fc0c:	f3 0f 11 44 24 18    	movss  DWORD PTR [esp+0x18],xmm0
1009fc12:	f3 0f 10 41 0c       	movss  xmm0,DWORD PTR [ecx+0xc]
1009fc17:	f3 0f 11 44 24 1c    	movss  DWORD PTR [esp+0x1c],xmm0
1009fc1d:	f3 0f 10 41 10       	movss  xmm0,DWORD PTR [ecx+0x10]
1009fc22:	f3 0f 11 44 24 20    	movss  DWORD PTR [esp+0x20],xmm0
1009fc28:	85 d2                	test   edx,edx
1009fc2a:	74 32                	je     0x1009fc5e
1009fc2c:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1009fc31:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1009fc37:	03 c2                	add    eax,edx
1009fc39:	50                   	push   eax
1009fc3a:	6a 00                	push   0x0
1009fc3c:	8d 44 24 2c          	lea    eax,[esp+0x2c]
1009fc40:	56                   	push   esi
1009fc41:	50                   	push   eax
1009fc42:	e8 c9 84 01 00       	call   0x100b8110
1009fc47:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1009fc4a:	83 c4 10             	add    esp,0x10
1009fc4d:	f3 0f 7e 00          	movq   xmm0,QWORD PTR [eax]
1009fc51:	66 0f d6 44 24 18    	movq   QWORD PTR [esp+0x18],xmm0
1009fc57:	8b 40 08             	mov    eax,DWORD PTR [eax+0x8]
1009fc5a:	89 44 24 20          	mov    DWORD PTR [esp+0x20],eax
1009fc5e:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1009fc63:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1009fc69:	03 81 d8 01 00 00    	add    eax,DWORD PTR [ecx+0x1d8]
1009fc6f:	83 be 04 01 00 00 00 	cmp    DWORD PTR [esi+0x104],0x0
1009fc76:	50                   	push   eax
1009fc77:	74 53                	je     0x1009fccc
1009fc79:	6a 00                	push   0x0
1009fc7b:	8d 44 24 2c          	lea    eax,[esp+0x2c]
1009fc7f:	56                   	push   esi
1009fc80:	50                   	push   eax
1009fc81:	e8 ba 85 01 00       	call   0x100b8240
1009fc86:	f3 0f 10 5c 24 28    	movss  xmm3,DWORD PTR [esp+0x28]
1009fc8c:	83 c4 10             	add    esp,0x10
1009fc8f:	f3 0f 10 64 24 1c    	movss  xmm4,DWORD PTR [esp+0x1c]
1009fc95:	f3 0f 10 6c 24 20    	movss  xmm5,DWORD PTR [esp+0x20]
1009fc9b:	f3 0f 10 10          	movss  xmm2,DWORD PTR [eax]
1009fc9f:	f3 0f 10 48 04       	movss  xmm1,DWORD PTR [eax+0x4]
1009fca4:	f3 0f 58 d3          	addss  xmm2,xmm3
1009fca8:	f3 0f 10 40 08       	movss  xmm0,DWORD PTR [eax+0x8]
1009fcad:	f3 0f 58 cc          	addss  xmm1,xmm4
1009fcb1:	f3 0f 58 c5          	addss  xmm0,xmm5
1009fcb5:	0f 14 d1             	unpcklps xmm2,xmm1
1009fcb8:	f3 0f 11 44 24 2c    	movss  DWORD PTR [esp+0x2c],xmm0
1009fcbe:	8b 44 24 2c          	mov    eax,DWORD PTR [esp+0x2c]
1009fcc2:	66 0f d6 96 ec 00 00 	movq   QWORD PTR [esi+0xec],xmm2
1009fcc9:	00 
1009fcca:	eb 30                	jmp    0x1009fcfc
1009fccc:	8b ce                	mov    ecx,esi
1009fcce:	e8 bd a3 ff ff       	call   0x1009a090
1009fcd3:	f3 0f 10 5c 24 18    	movss  xmm3,DWORD PTR [esp+0x18]
1009fcd9:	f3 0f 10 64 24 1c    	movss  xmm4,DWORD PTR [esp+0x1c]
1009fcdf:	f3 0f 10 6c 24 20    	movss  xmm5,DWORD PTR [esp+0x20]
1009fce5:	85 c0                	test   eax,eax
1009fce7:	74 19                	je     0x1009fd02
1009fce9:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1009fcec:	f3 0f 7e 40 08       	movq   xmm0,QWORD PTR [eax+0x8]
1009fcf1:	66 0f d6 86 ec 00 00 	movq   QWORD PTR [esi+0xec],xmm0
1009fcf8:	00 
1009fcf9:	8b 40 10             	mov    eax,DWORD PTR [eax+0x10]
1009fcfc:	89 86 f4 00 00 00    	mov    DWORD PTR [esi+0xf4],eax
1009fd02:	8b 86 fc 00 00 00    	mov    eax,DWORD PTR [esi+0xfc]
1009fd08:	33 db                	xor    ebx,ebx
1009fd0a:	8b f8                	mov    edi,eax
1009fd0c:	83 e7 01             	and    edi,0x1
1009fd0f:	83 f8 01             	cmp    eax,0x1
1009fd12:	7e 07                	jle    0x1009fd1b
1009fd14:	83 f8 03             	cmp    eax,0x3
1009fd17:	0f 9e c3             	setle  bl
1009fd1a:	43                   	inc    ebx
1009fd1b:	83 be f8 00 00 00 00 	cmp    DWORD PTR [esi+0xf8],0x0
1009fd22:	8d 86 ec 00 00 00    	lea    eax,[esi+0xec]
1009fd28:	0f 84 dc 00 00 00    	je     0x1009fe0a
1009fd2e:	f3 0f 10 40 04       	movss  xmm0,DWORD PTR [eax+0x4]
1009fd33:	f3 0f 10 10          	movss  xmm2,DWORD PTR [eax]
1009fd37:	f3 0f 5c c4          	subss  xmm0,xmm4
1009fd3b:	f3 0f 5c d3          	subss  xmm2,xmm3
1009fd3f:	f3 0f 10 58 08       	movss  xmm3,DWORD PTR [eax+0x8]
1009fd44:	f3 0f 5c dd          	subss  xmm3,xmm5
1009fd48:	0f 28 c8             	movaps xmm1,xmm0
1009fd4b:	f3 0f 11 44 24 10    	movss  DWORD PTR [esp+0x10],xmm0
1009fd51:	f3 0f 59 c8          	mulss  xmm1,xmm0
1009fd55:	0f 28 c2             	movaps xmm0,xmm2
1009fd58:	f3 0f 59 c2          	mulss  xmm0,xmm2
1009fd5c:	f3 0f 11 54 24 0c    	movss  DWORD PTR [esp+0xc],xmm2
1009fd62:	f3 0f 11 5c 24 14    	movss  DWORD PTR [esp+0x14],xmm3
1009fd68:	f3 0f 58 c8          	addss  xmm1,xmm0
1009fd6c:	0f 28 c3             	movaps xmm0,xmm3
1009fd6f:	f3 0f 59 c3          	mulss  xmm0,xmm3
1009fd73:	f3 0f 58 c8          	addss  xmm1,xmm0
1009fd77:	0f 5a c1             	cvtps2pd xmm0,xmm1
1009fd7a:	0f 57 c9             	xorps  xmm1,xmm1
1009fd7d:	66 0f 2e c8          	ucomisd xmm1,xmm0
1009fd81:	77 06                	ja     0x1009fd89
1009fd83:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
1009fd87:	eb 05                	jmp    0x1009fd8e
1009fd89:	e8 02 c1 0c 00       	call   0x1016be90
1009fd8e:	f3 0f 10 15 90 13 1a 	movss  xmm2,DWORD PTR ds:0x101a1390
1009fd95:	10 
1009fd96:	0f 57 c9             	xorps  xmm1,xmm1
1009fd99:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
1009fd9d:	0f 2e c1             	ucomiss xmm0,xmm1
1009fda0:	9f                   	lahf
1009fda1:	f6 c4 44             	test   ah,0x44
1009fda4:	7a 05                	jp     0x1009fdab
1009fda6:	0f 57 db             	xorps  xmm3,xmm3
1009fda9:	eb 1c                	jmp    0x1009fdc7
1009fdab:	f3 0f 5e d0          	divss  xmm2,xmm0
1009fdaf:	0f 28 ca             	movaps xmm1,xmm2
1009fdb2:	0f 28 da             	movaps xmm3,xmm2
1009fdb5:	f3 0f 59 4c 24 0c    	mulss  xmm1,DWORD PTR [esp+0xc]
1009fdbb:	f3 0f 59 5c 24 10    	mulss  xmm3,DWORD PTR [esp+0x10]
1009fdc1:	f3 0f 59 54 24 14    	mulss  xmm2,DWORD PTR [esp+0x14]
1009fdc7:	f3 0f 10 05 d8 61 1a 	movss  xmm0,DWORD PTR ds:0x101a61d8
1009fdce:	10 
1009fdcf:	8d 44 24 30          	lea    eax,[esp+0x30]
1009fdd3:	f3 0f 59 c8          	mulss  xmm1,xmm0
1009fdd7:	50                   	push   eax
1009fdd8:	f3 0f 59 d8          	mulss  xmm3,xmm0
1009fddc:	8d 44 24 28          	lea    eax,[esp+0x28]
1009fde0:	f3 0f 58 4c 24 1c    	addss  xmm1,DWORD PTR [esp+0x1c]
1009fde6:	f3 0f 59 d0          	mulss  xmm2,xmm0
1009fdea:	f3 0f 58 5c 24 20    	addss  xmm3,DWORD PTR [esp+0x20]
1009fdf0:	f3 0f 58 54 24 24    	addss  xmm2,DWORD PTR [esp+0x24]
1009fdf6:	f3 0f 11 4c 24 28    	movss  DWORD PTR [esp+0x28],xmm1
1009fdfc:	f3 0f 11 5c 24 2c    	movss  DWORD PTR [esp+0x2c],xmm3
1009fe02:	f3 0f 11 54 24 30    	movss  DWORD PTR [esp+0x30],xmm2
1009fe08:	eb 05                	jmp    0x1009fe0f
1009fe0a:	8d 4c 24 30          	lea    ecx,[esp+0x30]
1009fe0e:	51                   	push   ecx
1009fe0f:	6a 00                	push   0x0
1009fe11:	57                   	push   edi
1009fe12:	53                   	push   ebx
1009fe13:	50                   	push   eax
1009fe14:	8d 44 24 2c          	lea    eax,[esp+0x2c]
1009fe18:	50                   	push   eax
1009fe19:	e8 02 aa 07 00       	call   0x1011a820
1009fe1e:	f3 0f 10 44 24 30    	movss  xmm0,DWORD PTR [esp+0x30]
1009fe24:	8d 44 24 48          	lea    eax,[esp+0x48]
1009fe28:	83 c4 18             	add    esp,0x18
1009fe2b:	8b ce                	mov    ecx,esi
1009fe2d:	50                   	push   eax
1009fe2e:	83 ec 0c             	sub    esp,0xc
1009fe31:	8b c4                	mov    eax,esp
1009fe33:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
1009fe37:	f3 0f 10 44 24 2c    	movss  xmm0,DWORD PTR [esp+0x2c]
1009fe3d:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
1009fe42:	f3 0f 10 44 24 30    	movss  xmm0,DWORD PTR [esp+0x30]
1009fe48:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
1009fe4d:	e8 0e 4a ff ff       	call   0x10094860
1009fe52:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009fe55:	83 b8 cc 01 00 00 00 	cmp    DWORD PTR [eax+0x1cc],0x0
1009fe5c:	0f 84 8e 00 00 00    	je     0x1009fef0
1009fe62:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1009fe67:	c7 80 84 00 00 00 01 	mov    DWORD PTR [eax+0x84],0x1
1009fe6e:	00 00 00 
1009fe71:	8d 44 24 30          	lea    eax,[esp+0x30]
1009fe75:	50                   	push   eax
1009fe76:	6a 00                	push   0x0
1009fe78:	6a 00                	push   0x0
1009fe7a:	8d 86 ec 00 00 00    	lea    eax,[esi+0xec]
1009fe80:	50                   	push   eax
1009fe81:	8d 44 24 28          	lea    eax,[esp+0x28]
1009fe85:	50                   	push   eax
1009fe86:	e8 75 a9 07 00       	call   0x1011a800
1009fe8b:	83 c4 14             	add    esp,0x14
1009fe8e:	8d 44 24 30          	lea    eax,[esp+0x30]
1009fe92:	8b ce                	mov    ecx,esi
1009fe94:	50                   	push   eax
1009fe95:	e8 d6 4e ff ff       	call   0x10094d70
1009fe9a:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
1009fe9d:	8b 8a a4 01 00 00    	mov    ecx,DWORD PTR [edx+0x1a4]
1009fea3:	85 c0                	test   eax,eax
1009fea5:	74 3d                	je     0x1009fee4
1009fea7:	f7 c1 00 00 08 00    	test   ecx,0x80000
1009fead:	75 41                	jne    0x1009fef0
1009feaf:	51                   	push   ecx
1009feb0:	8b 8a cc 01 00 00    	mov    ecx,DWORD PTR [edx+0x1cc]
1009feb6:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
1009febd:	6a 03                	push   0x3
1009febf:	56                   	push   esi
1009fec0:	50                   	push   eax
1009fec1:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1009fec6:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
1009fecc:	51                   	push   ecx
1009fecd:	e8 1e 21 06 00       	call   0x10101ff0
1009fed2:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009fed5:	83 c4 14             	add    esp,0x14
1009fed8:	81 88 a4 01 00 00 00 	or     DWORD PTR [eax+0x1a4],0x80000
1009fedf:	00 08 00 
1009fee2:	eb 0c                	jmp    0x1009fef0
1009fee4:	81 e1 ff ff f7 ff    	and    ecx,0xfff7ffff
1009feea:	89 8a a4 01 00 00    	mov    DWORD PTR [edx+0x1a4],ecx
1009fef0:	8b 06                	mov    eax,DWORD PTR [esi]
1009fef2:	51                   	push   ecx
1009fef3:	8b ce                	mov    ecx,esi
1009fef5:	c7 04 24 cd cc cc 3d 	mov    DWORD PTR [esp],0x3dcccccd
1009fefc:	ff 50 08             	call   DWORD PTR [eax+0x8]
1009feff:	5f                   	pop    edi
1009ff00:	5e                   	pop    esi
1009ff01:	5b                   	pop    ebx
1009ff02:	8b e5                	mov    esp,ebp
1009ff04:	5d                   	pop    ebp
1009ff05:	c3                   	ret
