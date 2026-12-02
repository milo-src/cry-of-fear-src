
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100fcb70 <.text+0xfbb70>:
100fcb70:	55                   	push   ebp
100fcb71:	8b ec                	mov    ebp,esp
100fcb73:	83 e4 f8             	and    esp,0xfffffff8
100fcb76:	83 ec 50             	sub    esp,0x50
100fcb79:	56                   	push   esi
100fcb7a:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100fcb7d:	57                   	push   edi
100fcb7e:	56                   	push   esi
100fcb7f:	e8 ec fb ff ff       	call   0x100fc770
100fcb84:	f3 0f 10 86 78 01 00 	movss  xmm0,DWORD PTR [esi+0x178]
100fcb8b:	00 
100fcb8c:	8b f8                	mov    edi,eax
100fcb8e:	f3 0f 58 46 08       	addss  xmm0,DWORD PTR [esi+0x8]
100fcb93:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
100fcb96:	f3 0f 11 44 24 0c    	movss  DWORD PTR [esp+0xc],xmm0
100fcb9c:	f3 0f 10 86 7c 01 00 	movss  xmm0,DWORD PTR [esi+0x17c]
100fcba3:	00 
100fcba4:	f3 0f 58 46 0c       	addss  xmm0,DWORD PTR [esi+0xc]
100fcba9:	f3 0f 11 44 24 10    	movss  DWORD PTR [esp+0x10],xmm0
100fcbaf:	f3 0f 10 86 80 01 00 	movss  xmm0,DWORD PTR [esi+0x180]
100fcbb6:	00 
100fcbb7:	f3 0f 58 46 10       	addss  xmm0,DWORD PTR [esi+0x10]
100fcbbc:	f3 0f 11 44 24 14    	movss  DWORD PTR [esp+0x14],xmm0
100fcbc2:	f3 0f 10 80 78 01 00 	movss  xmm0,DWORD PTR [eax+0x178]
100fcbc9:	00 
100fcbca:	f3 0f 58 40 08       	addss  xmm0,DWORD PTR [eax+0x8]
100fcbcf:	f3 0f 11 44 24 18    	movss  DWORD PTR [esp+0x18],xmm0
100fcbd5:	f3 0f 10 80 7c 01 00 	movss  xmm0,DWORD PTR [eax+0x17c]
100fcbdc:	00 
100fcbdd:	f3 0f 58 40 0c       	addss  xmm0,DWORD PTR [eax+0xc]
100fcbe2:	f3 0f 11 44 24 1c    	movss  DWORD PTR [esp+0x1c],xmm0
100fcbe8:	f3 0f 10 80 80 01 00 	movss  xmm0,DWORD PTR [eax+0x180]
100fcbef:	00 
100fcbf0:	f3 0f 58 40 10       	addss  xmm0,DWORD PTR [eax+0x10]
100fcbf5:	8d 44 24 24          	lea    eax,[esp+0x24]
100fcbf9:	50                   	push   eax
100fcbfa:	ff b6 0c 02 00 00    	push   DWORD PTR [esi+0x20c]
100fcc00:	8d 44 24 20          	lea    eax,[esp+0x20]
100fcc04:	6a 01                	push   0x1
100fcc06:	50                   	push   eax
100fcc07:	8d 44 24 1c          	lea    eax,[esp+0x1c]
100fcc0b:	f3 0f 11 44 24 30    	movss  DWORD PTR [esp+0x30],xmm0
100fcc11:	50                   	push   eax
100fcc12:	e8 e9 db 01 00       	call   0x1011a800
100fcc17:	83 c4 18             	add    esp,0x18
100fcc1a:	83 7c 24 28 00       	cmp    DWORD PTR [esp+0x28],0x0
100fcc1f:	74 0b                	je     0x100fcc2c
100fcc21:	83 7c 24 2c 00       	cmp    DWORD PTR [esp+0x2c],0x0
100fcc26:	0f 85 85 00 00 00    	jne    0x100fccb1
100fcc2c:	f3 0f 10 44 24 30    	movss  xmm0,DWORD PTR [esp+0x30]
100fcc32:	0f 2e 05 90 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1390
100fcc39:	9f                   	lahf
100fcc3a:	f6 c4 44             	test   ah,0x44
100fcc3d:	7a 72                	jp     0x100fccb1
100fcc3f:	f3 0f 10 4c 24 34    	movss  xmm1,DWORD PTR [esp+0x34]
100fcc45:	f3 0f 10 54 24 38    	movss  xmm2,DWORD PTR [esp+0x38]
100fcc4b:	f3 0f 5c 54 24 0c    	subss  xmm2,DWORD PTR [esp+0xc]
100fcc51:	f3 0f 5c 4c 24 08    	subss  xmm1,DWORD PTR [esp+0x8]
100fcc57:	f3 0f 10 44 24 3c    	movss  xmm0,DWORD PTR [esp+0x3c]
100fcc5d:	f3 0f 5c 44 24 10    	subss  xmm0,DWORD PTR [esp+0x10]
100fcc63:	f3 0f 59 d2          	mulss  xmm2,xmm2
100fcc67:	f3 0f 59 c9          	mulss  xmm1,xmm1
100fcc6b:	f3 0f 59 c0          	mulss  xmm0,xmm0
100fcc6f:	f3 0f 58 d1          	addss  xmm2,xmm1
100fcc73:	0f 57 c9             	xorps  xmm1,xmm1
100fcc76:	f3 0f 58 d0          	addss  xmm2,xmm0
100fcc7a:	0f 5a c2             	cvtps2pd xmm0,xmm2
100fcc7d:	66 0f 2e c8          	ucomisd xmm1,xmm0
100fcc81:	77 06                	ja     0x100fcc89
100fcc83:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
100fcc87:	eb 05                	jmp    0x100fcc8e
100fcc89:	e8 02 f2 06 00       	call   0x1016be90
100fcc8e:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
100fcc92:	0f 2f 87 dc 00 00 00 	comiss xmm0,DWORD PTR [edi+0xdc]
100fcc99:	77 16                	ja     0x100fccb1
100fcc9b:	8b 45 10             	mov    eax,DWORD PTR [ebp+0x10]
100fcc9e:	85 c0                	test   eax,eax
100fcca0:	74 04                	je     0x100fcca6
100fcca2:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
100fcca6:	b8 01 00 00 00       	mov    eax,0x1
100fccab:	5f                   	pop    edi
100fccac:	5e                   	pop    esi
100fccad:	8b e5                	mov    esp,ebp
100fccaf:	5d                   	pop    ebp
100fccb0:	c3                   	ret
100fccb1:	5f                   	pop    edi
100fccb2:	33 c0                	xor    eax,eax
100fccb4:	5e                   	pop    esi
100fccb5:	8b e5                	mov    esp,ebp
100fccb7:	5d                   	pop    ebp
100fccb8:	c3                   	ret
