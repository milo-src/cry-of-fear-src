
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1003ebf0 <.text+0x3dbf0>:
1003ebf0:	55                   	push   ebp
1003ebf1:	8b ec                	mov    ebp,esp
1003ebf3:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003ebf8:	83 ec 50             	sub    esp,0x50
1003ebfb:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
1003ebff:	56                   	push   esi
1003ec00:	8b f1                	mov    esi,ecx
1003ec02:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
1003ec09:	00 
1003ec0a:	0f 2f c1             	comiss xmm0,xmm1
1003ec0d:	0f 87 f6 01 00 00    	ja     0x1003ee09
1003ec13:	f3 0f 10 86 d0 01 00 	movss  xmm0,DWORD PTR [esi+0x1d0]
1003ec1a:	00 
1003ec1b:	0f 2f c1             	comiss xmm0,xmm1
1003ec1e:	0f 87 e5 01 00 00    	ja     0x1003ee09
1003ec24:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
1003ec2b:	0f 85 d8 01 00 00    	jne    0x1003ee09
1003ec31:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
1003ec38:	0f 85 cb 01 00 00    	jne    0x1003ee09
1003ec3e:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1003ec44:	53                   	push   ebx
1003ec45:	51                   	push   ecx
1003ec46:	c7 04 24 9a 99 99 3e 	mov    DWORD PTR [esp],0x3e99999a
1003ec4d:	8b 01                	mov    eax,DWORD PTR [ecx]
1003ec4f:	ff 50 08             	call   DWORD PTR [eax+0x8]
1003ec52:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003ec58:	6a 00                	push   0x0
1003ec5a:	68 84 f1 1a 10       	push   0x101af184
1003ec5f:	c7 40 78 90 97 0f 10 	mov    DWORD PTR [eax+0x78],0x100f9790
1003ec66:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1003ec6c:	e8 cf b5 0a 00       	call   0x100ea240
1003ec71:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003ec77:	32 db                	xor    bl,bl
1003ec79:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1003ec7c:	83 c0 74             	add    eax,0x74
1003ec7f:	50                   	push   eax
1003ec80:	e8 9b a6 0d 00       	call   0x10119320
1003ec85:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1003ec8b:	8d 55 f4             	lea    edx,[ebp-0xc]
1003ec8e:	83 c4 04             	add    esp,0x4
1003ec91:	8b 01                	mov    eax,DWORD PTR [ecx]
1003ec93:	52                   	push   edx
1003ec94:	ff 90 28 02 00 00    	call   DWORD PTR [eax+0x228]
1003ec9a:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003ec9f:	f3 0f 10 0d 28 97 1a 	movss  xmm1,DWORD PTR ds:0x101a9728
1003eca6:	10 
1003eca7:	f3 0f 10 50 2c       	movss  xmm2,DWORD PTR [eax+0x2c]
1003ecac:	f3 0f 10 58 30       	movss  xmm3,DWORD PTR [eax+0x30]
1003ecb1:	f3 0f 10 40 28       	movss  xmm0,DWORD PTR [eax+0x28]
1003ecb6:	8d 45 b0             	lea    eax,[ebp-0x50]
1003ecb9:	50                   	push   eax
1003ecba:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003ecc0:	f3 0f 59 c1          	mulss  xmm0,xmm1
1003ecc4:	f3 0f 59 d1          	mulss  xmm2,xmm1
1003ecc8:	f3 0f 58 45 f4       	addss  xmm0,DWORD PTR [ebp-0xc]
1003eccd:	f3 0f 59 d9          	mulss  xmm3,xmm1
1003ecd1:	f3 0f 58 55 f8       	addss  xmm2,DWORD PTR [ebp-0x8]
1003ecd6:	f3 0f 58 5d fc       	addss  xmm3,DWORD PTR [ebp-0x4]
1003ecdb:	f3 0f 11 45 e8       	movss  DWORD PTR [ebp-0x18],xmm0
1003ece0:	f3 0f 11 55 ec       	movss  DWORD PTR [ebp-0x14],xmm2
1003ece5:	f3 0f 11 5d f0       	movss  DWORD PTR [ebp-0x10],xmm3
1003ecea:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1003eced:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003ecf3:	8d 45 e8             	lea    eax,[ebp-0x18]
1003ecf6:	6a 00                	push   0x0
1003ecf8:	50                   	push   eax
1003ecf9:	8d 45 f4             	lea    eax,[ebp-0xc]
1003ecfc:	50                   	push   eax
1003ecfd:	e8 fe ba 0d 00       	call   0x1011a800
1003ed02:	f3 0f 10 45 c0       	movss  xmm0,DWORD PTR [ebp-0x40]
1003ed07:	83 c4 14             	add    esp,0x14
1003ed0a:	f3 0f 10 0d 90 13 1a 	movss  xmm1,DWORD PTR ds:0x101a1390
1003ed11:	10 
1003ed12:	0f 2f c1             	comiss xmm0,xmm1
1003ed15:	72 3b                	jb     0x1003ed52
1003ed17:	8d 45 b0             	lea    eax,[ebp-0x50]
1003ed1a:	50                   	push   eax
1003ed1b:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003ed21:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1003ed24:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003ed2a:	8d 45 e8             	lea    eax,[ebp-0x18]
1003ed2d:	6a 03                	push   0x3
1003ed2f:	6a 00                	push   0x0
1003ed31:	50                   	push   eax
1003ed32:	8d 45 f4             	lea    eax,[ebp-0xc]
1003ed35:	50                   	push   eax
1003ed36:	e8 a5 ba 0d 00       	call   0x1011a7e0
1003ed3b:	f3 0f 10 45 c0       	movss  xmm0,DWORD PTR [ebp-0x40]
1003ed40:	83 c4 18             	add    esp,0x18
1003ed43:	f3 0f 10 0d 90 13 1a 	movss  xmm1,DWORD PTR ds:0x101a1390
1003ed4a:	10 
1003ed4b:	0f 2f c8             	comiss xmm1,xmm0
1003ed4e:	76 2b                	jbe    0x1003ed7b
1003ed50:	b3 01                	mov    bl,0x1
1003ed52:	0f 2f c8             	comiss xmm1,xmm0
1003ed55:	76 24                	jbe    0x1003ed7b
1003ed57:	8b 45 e0             	mov    eax,DWORD PTR [ebp-0x20]
1003ed5a:	85 c0                	test   eax,eax
1003ed5c:	75 0e                	jne    0x1003ed6c
1003ed5e:	50                   	push   eax
1003ed5f:	ff 15 5c 30 22 10    	call   DWORD PTR ds:0x1022305c
1003ed65:	83 c4 04             	add    esp,0x4
1003ed68:	85 c0                	test   eax,eax
1003ed6a:	74 0f                	je     0x1003ed7b
1003ed6c:	83 78 7c 00          	cmp    DWORD PTR [eax+0x7c],0x0
1003ed70:	b9 01 00 00 00       	mov    ecx,0x1
1003ed75:	0f b6 db             	movzx  ebx,bl
1003ed78:	0f 45 d9             	cmovne ebx,ecx
1003ed7b:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003ed7e:	8b ce                	mov    ecx,esi
1003ed80:	8b 16                	mov    edx,DWORD PTR [esi]
1003ed82:	6a 00                	push   0x0
1003ed84:	6a 01                	push   0x1
1003ed86:	83 b8 48 02 00 00 01 	cmp    DWORD PTR [eax+0x248],0x1
1003ed8d:	75 0c                	jne    0x1003ed9b
1003ed8f:	84 db                	test   bl,bl
1003ed91:	74 04                	je     0x1003ed97
1003ed93:	6a 16                	push   0x16
1003ed95:	eb 0e                	jmp    0x1003eda5
1003ed97:	6a 17                	push   0x17
1003ed99:	eb 0a                	jmp    0x1003eda5
1003ed9b:	84 db                	test   bl,bl
1003ed9d:	74 04                	je     0x1003eda3
1003ed9f:	6a 11                	push   0x11
1003eda1:	eb 02                	jmp    0x1003eda5
1003eda3:	6a 12                	push   0x12
1003eda5:	ff 92 98 01 00 00    	call   DWORD PTR [edx+0x198]
1003edab:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003edb1:	6a 64                	push   0x64
1003edb3:	6a 00                	push   0x0
1003edb5:	83 ec 08             	sub    esp,0x8
1003edb8:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1003edbb:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1003edc2:	3f 
1003edc3:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1003edca:	68 30 8b 1a 10       	push   0x101a8b30
1003edcf:	6a 00                	push   0x0
1003edd1:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003edd7:	e8 14 dc 0b 00       	call   0x100fc9f0
1003eddc:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003ede1:	83 c4 1c             	add    esp,0x1c
1003ede4:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003ede8:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
1003edef:	10 
1003edf0:	5b                   	pop    ebx
1003edf1:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
1003edf8:	00 
1003edf9:	f3 0f 11 86 d0 01 00 	movss  DWORD PTR [esi+0x1d0],xmm0
1003ee00:	00 
1003ee01:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
1003ee08:	00 
1003ee09:	5e                   	pop    esi
1003ee0a:	8b e5                	mov    esp,ebp
1003ee0c:	5d                   	pop    ebp
1003ee0d:	c3                   	ret
