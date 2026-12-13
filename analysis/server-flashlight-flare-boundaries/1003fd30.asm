
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1003fd30 <.text+0x3ed30>:
1003fd30:	55                   	push   ebp
1003fd31:	8b ec                	mov    ebp,esp
1003fd33:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003fd38:	83 ec 50             	sub    esp,0x50
1003fd3b:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
1003fd3f:	56                   	push   esi
1003fd40:	8b f1                	mov    esi,ecx
1003fd42:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
1003fd49:	00 
1003fd4a:	0f 2f c1             	comiss xmm0,xmm1
1003fd4d:	0f 87 b5 01 00 00    	ja     0x1003ff08
1003fd53:	f3 0f 10 86 d0 01 00 	movss  xmm0,DWORD PTR [esi+0x1d0]
1003fd5a:	00 
1003fd5b:	0f 2f c1             	comiss xmm0,xmm1
1003fd5e:	0f 87 a4 01 00 00    	ja     0x1003ff08
1003fd64:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
1003fd6b:	0f 85 97 01 00 00    	jne    0x1003ff08
1003fd71:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
1003fd78:	0f 85 8a 01 00 00    	jne    0x1003ff08
1003fd7e:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1003fd84:	53                   	push   ebx
1003fd85:	51                   	push   ecx
1003fd86:	c7 04 24 9a 99 99 3e 	mov    DWORD PTR [esp],0x3e99999a
1003fd8d:	8b 01                	mov    eax,DWORD PTR [ecx]
1003fd8f:	ff 50 08             	call   DWORD PTR [eax+0x8]
1003fd92:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003fd98:	6a 00                	push   0x0
1003fd9a:	68 84 f1 1a 10       	push   0x101af184
1003fd9f:	c7 40 78 90 97 0f 10 	mov    DWORD PTR [eax+0x78],0x100f9790
1003fda6:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1003fdac:	e8 8f a4 0a 00       	call   0x100ea240
1003fdb1:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003fdb7:	32 db                	xor    bl,bl
1003fdb9:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1003fdbc:	83 c0 74             	add    eax,0x74
1003fdbf:	50                   	push   eax
1003fdc0:	e8 5b 95 0d 00       	call   0x10119320
1003fdc5:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1003fdcb:	8d 55 f4             	lea    edx,[ebp-0xc]
1003fdce:	83 c4 04             	add    esp,0x4
1003fdd1:	8b 01                	mov    eax,DWORD PTR [ecx]
1003fdd3:	52                   	push   edx
1003fdd4:	ff 90 28 02 00 00    	call   DWORD PTR [eax+0x228]
1003fdda:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003fddf:	f3 0f 10 0d 28 97 1a 	movss  xmm1,DWORD PTR ds:0x101a9728
1003fde6:	10 
1003fde7:	f3 0f 10 50 2c       	movss  xmm2,DWORD PTR [eax+0x2c]
1003fdec:	f3 0f 10 58 30       	movss  xmm3,DWORD PTR [eax+0x30]
1003fdf1:	f3 0f 10 40 28       	movss  xmm0,DWORD PTR [eax+0x28]
1003fdf6:	8d 45 b0             	lea    eax,[ebp-0x50]
1003fdf9:	50                   	push   eax
1003fdfa:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003fe00:	f3 0f 59 c1          	mulss  xmm0,xmm1
1003fe04:	f3 0f 59 d1          	mulss  xmm2,xmm1
1003fe08:	f3 0f 58 45 f4       	addss  xmm0,DWORD PTR [ebp-0xc]
1003fe0d:	f3 0f 59 d9          	mulss  xmm3,xmm1
1003fe11:	f3 0f 58 55 f8       	addss  xmm2,DWORD PTR [ebp-0x8]
1003fe16:	f3 0f 58 5d fc       	addss  xmm3,DWORD PTR [ebp-0x4]
1003fe1b:	f3 0f 11 45 e8       	movss  DWORD PTR [ebp-0x18],xmm0
1003fe20:	f3 0f 11 55 ec       	movss  DWORD PTR [ebp-0x14],xmm2
1003fe25:	f3 0f 11 5d f0       	movss  DWORD PTR [ebp-0x10],xmm3
1003fe2a:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1003fe2d:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003fe33:	8d 45 e8             	lea    eax,[ebp-0x18]
1003fe36:	6a 00                	push   0x0
1003fe38:	50                   	push   eax
1003fe39:	8d 45 f4             	lea    eax,[ebp-0xc]
1003fe3c:	50                   	push   eax
1003fe3d:	e8 be a9 0d 00       	call   0x1011a800
1003fe42:	f3 0f 10 45 c0       	movss  xmm0,DWORD PTR [ebp-0x40]
1003fe47:	83 c4 14             	add    esp,0x14
1003fe4a:	f3 0f 10 0d 90 13 1a 	movss  xmm1,DWORD PTR ds:0x101a1390
1003fe51:	10 
1003fe52:	0f 2f c1             	comiss xmm0,xmm1
1003fe55:	72 3b                	jb     0x1003fe92
1003fe57:	8d 45 b0             	lea    eax,[ebp-0x50]
1003fe5a:	50                   	push   eax
1003fe5b:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003fe61:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1003fe64:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003fe6a:	8d 45 e8             	lea    eax,[ebp-0x18]
1003fe6d:	6a 03                	push   0x3
1003fe6f:	6a 00                	push   0x0
1003fe71:	50                   	push   eax
1003fe72:	8d 45 f4             	lea    eax,[ebp-0xc]
1003fe75:	50                   	push   eax
1003fe76:	e8 65 a9 0d 00       	call   0x1011a7e0
1003fe7b:	f3 0f 10 45 c0       	movss  xmm0,DWORD PTR [ebp-0x40]
1003fe80:	83 c4 18             	add    esp,0x18
1003fe83:	f3 0f 10 0d 90 13 1a 	movss  xmm1,DWORD PTR ds:0x101a1390
1003fe8a:	10 
1003fe8b:	0f 2f c8             	comiss xmm1,xmm0
1003fe8e:	76 31                	jbe    0x1003fec1
1003fe90:	b3 01                	mov    bl,0x1
1003fe92:	0f 2f c8             	comiss xmm1,xmm0
1003fe95:	76 2a                	jbe    0x1003fec1
1003fe97:	8b 45 e0             	mov    eax,DWORD PTR [ebp-0x20]
1003fe9a:	85 c0                	test   eax,eax
1003fe9c:	75 0e                	jne    0x1003feac
1003fe9e:	50                   	push   eax
1003fe9f:	ff 15 5c 30 22 10    	call   DWORD PTR ds:0x1022305c
1003fea5:	83 c4 04             	add    esp,0x4
1003fea8:	85 c0                	test   eax,eax
1003feaa:	74 15                	je     0x1003fec1
1003feac:	83 78 7c 00          	cmp    DWORD PTR [eax+0x7c],0x0
1003feb0:	74 0f                	je     0x1003fec1
1003feb2:	8b 06                	mov    eax,DWORD PTR [esi]
1003feb4:	6a 00                	push   0x0
1003feb6:	6a 01                	push   0x1
1003feb8:	05 98 01 00 00       	add    eax,0x198
1003febd:	6a 0a                	push   0xa
1003febf:	eb 19                	jmp    0x1003feda
1003fec1:	8b 06                	mov    eax,DWORD PTR [esi]
1003fec3:	05 98 01 00 00       	add    eax,0x198
1003fec8:	84 db                	test   bl,bl
1003feca:	74 08                	je     0x1003fed4
1003fecc:	6a 00                	push   0x0
1003fece:	6a 01                	push   0x1
1003fed0:	6a 0a                	push   0xa
1003fed2:	eb 06                	jmp    0x1003feda
1003fed4:	6a 00                	push   0x0
1003fed6:	6a 01                	push   0x1
1003fed8:	6a 0b                	push   0xb
1003feda:	8b ce                	mov    ecx,esi
1003fedc:	ff 10                	call   DWORD PTR [eax]
1003fede:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003fee3:	5b                   	pop    ebx
1003fee4:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003fee8:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
1003feef:	10 
1003fef0:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
1003fef7:	00 
1003fef8:	f3 0f 11 86 d0 01 00 	movss  DWORD PTR [esi+0x1d0],xmm0
1003feff:	00 
1003ff00:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
1003ff07:	00 
1003ff08:	5e                   	pop    esi
1003ff09:	8b e5                	mov    esp,ebp
1003ff0b:	5d                   	pop    ebp
1003ff0c:	c3                   	ret
