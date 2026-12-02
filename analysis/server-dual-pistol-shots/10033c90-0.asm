
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10033c90 <.text+0x32c90>:
10033c90:	55                   	push   ebp
10033c91:	8b ec                	mov    ebp,esp
10033c93:	83 ec 34             	sub    esp,0x34
10033c96:	53                   	push   ebx
10033c97:	56                   	push   esi
10033c98:	8b f1                	mov    esi,ecx
10033c9a:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
10033ca1:	0f 85 a8 07 00 00    	jne    0x1003444f
10033ca7:	83 3d d0 19 21 10 00 	cmp    DWORD PTR ds:0x102119d0,0x0
10033cae:	0f 85 9b 07 00 00    	jne    0x1003444f
10033cb4:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10033cba:	8b 51 04             	mov    edx,DWORD PTR [ecx+0x4]
10033cbd:	8b 82 a8 01 00 00    	mov    eax,DWORD PTR [edx+0x1a8]
10033cc3:	a9 00 00 04 00       	test   eax,0x40000
10033cc8:	0f 85 81 07 00 00    	jne    0x1003444f
10033cce:	a9 00 02 00 00       	test   eax,0x200
10033cd3:	0f 84 76 07 00 00    	je     0x1003444f
10033cd9:	8a 5d 08             	mov    bl,BYTE PTR [ebp+0x8]
10033cdc:	8b 81 b0 22 00 00    	mov    eax,DWORD PTR [ecx+0x22b0]
10033ce2:	84 db                	test   bl,bl
10033ce4:	74 6e                	je     0x10033d54
10033ce6:	a8 01                	test   al,0x1
10033ce8:	0f 84 61 07 00 00    	je     0x1003444f
10033cee:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10033cf3:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
10033cfa:	00 
10033cfb:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
10033cff:	0f 2f c1             	comiss xmm0,xmm1
10033d02:	0f 87 47 07 00 00    	ja     0x1003444f
10033d08:	83 b9 dc 05 00 00 00 	cmp    DWORD PTR [ecx+0x5dc],0x0
10033d0f:	0f 8f ac 00 00 00    	jg     0x10033dc1
10033d15:	0f 2f 0d ac 19 21 10 	comiss xmm1,DWORD PTR ds:0x102119ac
10033d1c:	0f 86 2d 07 00 00    	jbe    0x1003444f
10033d22:	8b 06                	mov    eax,DWORD PTR [esi]
10033d24:	8b ce                	mov    ecx,esi
10033d26:	ff 90 90 01 00 00    	call   DWORD PTR [eax+0x190]
10033d2c:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10033d31:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10033d35:	0f 5a c0             	cvtps2pd xmm0,xmm0
10033d38:	f2 0f 58 05 18 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e18
10033d3f:	10 
10033d40:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10033d44:	f3 0f 11 05 ac 19 21 	movss  DWORD PTR ds:0x102119ac,xmm0
10033d4b:	10 
10033d4c:	5e                   	pop    esi
10033d4d:	5b                   	pop    ebx
10033d4e:	8b e5                	mov    esp,ebp
10033d50:	5d                   	pop    ebp
10033d51:	c2 04 00             	ret    0x4
10033d54:	a9 00 08 00 00       	test   eax,0x800
10033d59:	0f 84 f0 06 00 00    	je     0x1003444f
10033d5f:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10033d64:	f3 0f 10 86 d0 01 00 	movss  xmm0,DWORD PTR [esi+0x1d0]
10033d6b:	00 
10033d6c:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
10033d70:	0f 2f c1             	comiss xmm0,xmm1
10033d73:	0f 87 d6 06 00 00    	ja     0x1003444f
10033d79:	83 b9 e0 05 00 00 00 	cmp    DWORD PTR [ecx+0x5e0],0x0
10033d80:	7f 3f                	jg     0x10033dc1
10033d82:	0f 2f 8e b0 01 00 00 	comiss xmm1,DWORD PTR [esi+0x1b0]
10033d89:	0f 86 c0 06 00 00    	jbe    0x1003444f
10033d8f:	8b 06                	mov    eax,DWORD PTR [esi]
10033d91:	8b ce                	mov    ecx,esi
10033d93:	ff 90 90 01 00 00    	call   DWORD PTR [eax+0x190]
10033d99:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10033d9e:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10033da2:	0f 5a c0             	cvtps2pd xmm0,xmm0
10033da5:	f2 0f 58 05 68 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e68
10033dac:	10 
10033dad:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10033db1:	f3 0f 11 86 b0 01 00 	movss  DWORD PTR [esi+0x1b0],xmm0
10033db8:	00 
10033db9:	5e                   	pop    esi
10033dba:	5b                   	pop    ebx
10033dbb:	8b e5                	mov    esp,ebp
10033dbd:	5d                   	pop    ebp
10033dbe:	c2 04 00             	ret    0x4
10033dc1:	83 ba c4 01 00 00 03 	cmp    DWORD PTR [edx+0x1c4],0x3
10033dc8:	74 b8                	je     0x10033d82
10033dca:	f3 0f 10 05 70 b6 1a 	movss  xmm0,DWORD PTR ds:0x101ab670
10033dd1:	10 
10033dd2:	f3 0f 10 48 28       	movss  xmm1,DWORD PTR [eax+0x28]
10033dd7:	f3 0f 10 78 2c       	movss  xmm7,DWORD PTR [eax+0x2c]
10033ddc:	f3 0f 10 58 34       	movss  xmm3,DWORD PTR [eax+0x34]
10033de1:	f3 0f 10 50 3c       	movss  xmm2,DWORD PTR [eax+0x3c]
10033de6:	f3 0f 10 70 40       	movss  xmm6,DWORD PTR [eax+0x40]
10033deb:	f3 0f 10 68 44       	movss  xmm5,DWORD PTR [eax+0x44]
10033df0:	f3 0f 10 60 48       	movss  xmm4,DWORD PTR [eax+0x48]
10033df5:	f3 0f 59 c8          	mulss  xmm1,xmm0
10033df9:	f3 0f 59 f8          	mulss  xmm7,xmm0
10033dfd:	f3 0f 11 4d 08       	movss  DWORD PTR [ebp+0x8],xmm1
10033e02:	f3 0f 10 48 30       	movss  xmm1,DWORD PTR [eax+0x30]
10033e07:	f3 0f 59 c8          	mulss  xmm1,xmm0
10033e0b:	f3 0f 10 05 28 1f 1a 	movss  xmm0,DWORD PTR ds:0x101a1f28
10033e12:	10 
10033e13:	f3 0f 59 d8          	mulss  xmm3,xmm0
10033e17:	f3 0f 11 4d fc       	movss  DWORD PTR [ebp-0x4],xmm1
10033e1c:	f3 0f 10 48 38       	movss  xmm1,DWORD PTR [eax+0x38]
10033e21:	f3 0f 59 d0          	mulss  xmm2,xmm0
10033e25:	f3 0f 59 c8          	mulss  xmm1,xmm0
10033e29:	f3 0f 10 05 74 b6 1a 	movss  xmm0,DWORD PTR ds:0x101ab674
10033e30:	10 
10033e31:	f3 0f 59 f0          	mulss  xmm6,xmm0
10033e35:	f3 0f 59 e8          	mulss  xmm5,xmm0
10033e39:	f3 0f 59 e0          	mulss  xmm4,xmm0
10033e3d:	f3 0f 58 f3          	addss  xmm6,xmm3
10033e41:	f3 0f 10 05 ec 1e 1a 	movss  xmm0,DWORD PTR ds:0x101a1eec
10033e48:	10 
10033e49:	f3 0f 58 e9          	addss  xmm5,xmm1
10033e4d:	f3 0f 58 e2          	addss  xmm4,xmm2
10033e51:	f3 0f 58 75 08       	addss  xmm6,DWORD PTR [ebp+0x8]
10033e56:	f3 0f 58 ef          	addss  xmm5,xmm7
10033e5a:	f3 0f 58 65 fc       	addss  xmm4,DWORD PTR [ebp-0x4]
10033e5f:	84 db                	test   bl,bl
10033e61:	0f 84 d4 00 00 00    	je     0x10033f3b
10033e67:	f3 0f 11 6d dc       	movss  DWORD PTR [ebp-0x24],xmm5
10033e6c:	f3 0f 11 65 e0       	movss  DWORD PTR [ebp-0x20],xmm4
10033e71:	f3 0f 11 75 d8       	movss  DWORD PTR [ebp-0x28],xmm6
10033e76:	f3 0f 10 48 40       	movss  xmm1,DWORD PTR [eax+0x40]
10033e7b:	f3 0f 10 70 44       	movss  xmm6,DWORD PTR [eax+0x44]
10033e80:	f3 0f 10 78 48       	movss  xmm7,DWORD PTR [eax+0x48]
10033e85:	f3 0f 10 58 28       	movss  xmm3,DWORD PTR [eax+0x28]
10033e8a:	f3 0f 10 50 30       	movss  xmm2,DWORD PTR [eax+0x30]
10033e8f:	f3 0f 59 c8          	mulss  xmm1,xmm0
10033e93:	6a 01                	push   0x1
10033e95:	ff b6 1c 02 00 00    	push   DWORD PTR [esi+0x21c]
10033e9b:	f3 0f 59 f0          	mulss  xmm6,xmm0
10033e9f:	51                   	push   ecx
10033ea0:	f3 0f 11 4d 08       	movss  DWORD PTR [ebp+0x8],xmm1
10033ea5:	f3 0f 10 48 2c       	movss  xmm1,DWORD PTR [eax+0x2c]
10033eaa:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10033ead:	f3 0f 59 f8          	mulss  xmm7,xmm0
10033eb1:	f3 0f 10 05 14 1f 1a 	movss  xmm0,DWORD PTR ds:0x101a1f14
10033eb8:	10 
10033eb9:	f3 0f 10 a8 78 01 00 	movss  xmm5,DWORD PTR [eax+0x178]
10033ec0:	00 
10033ec1:	f3 0f 10 a0 7c 01 00 	movss  xmm4,DWORD PTR [eax+0x17c]
10033ec8:	00 
10033ec9:	f3 0f 58 68 08       	addss  xmm5,DWORD PTR [eax+0x8]
10033ece:	f3 0f 58 60 0c       	addss  xmm4,DWORD PTR [eax+0xc]
10033ed3:	f3 0f 59 d8          	mulss  xmm3,xmm0
10033ed7:	f3 0f 59 c8          	mulss  xmm1,xmm0
10033edb:	f3 0f 59 d0          	mulss  xmm2,xmm0
10033edf:	f3 0f 58 eb          	addss  xmm5,xmm3
10033ee3:	f3 0f 10 80 80 01 00 	movss  xmm0,DWORD PTR [eax+0x180]
10033eea:	00 
10033eeb:	f3 0f 58 e1          	addss  xmm4,xmm1
10033eef:	f3 0f 58 40 10       	addss  xmm0,DWORD PTR [eax+0x10]
10033ef4:	f3 0f 5c 6d 08       	subss  xmm5,DWORD PTR [ebp+0x8]
10033ef9:	f3 0f 5c e6          	subss  xmm4,xmm6
10033efd:	f3 0f 58 c2          	addss  xmm0,xmm2
10033f01:	f3 0f 11 6d cc       	movss  DWORD PTR [ebp-0x34],xmm5
10033f06:	f3 0f 11 65 d0       	movss  DWORD PTR [ebp-0x30],xmm4
10033f0b:	f3 0f 5c c7          	subss  xmm0,xmm7
10033f0f:	f3 0f 11 45 d4       	movss  DWORD PTR [ebp-0x2c],xmm0
10033f14:	f3 0f 10 40 54       	movss  xmm0,DWORD PTR [eax+0x54]
10033f19:	8d 45 d8             	lea    eax,[ebp-0x28]
10033f1c:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10033f21:	50                   	push   eax
10033f22:	8d 45 cc             	lea    eax,[ebp-0x34]
10033f25:	50                   	push   eax
10033f26:	e8 45 90 0e 00       	call   0x1011cf70
10033f2b:	f3 0f 10 0d e0 1e 1a 	movss  xmm1,DWORD PTR ds:0x101a1ee0
10033f32:	10 
10033f33:	83 c4 14             	add    esp,0x14
10033f36:	e9 3e 01 00 00       	jmp    0x10034079
10033f3b:	f3 0f 11 6d d0       	movss  DWORD PTR [ebp-0x30],xmm5
10033f40:	f3 0f 11 65 d4       	movss  DWORD PTR [ebp-0x2c],xmm4
10033f45:	f3 0f 11 75 cc       	movss  DWORD PTR [ebp-0x34],xmm6
10033f4a:	f3 0f 10 48 40       	movss  xmm1,DWORD PTR [eax+0x40]
10033f4f:	f3 0f 10 70 44       	movss  xmm6,DWORD PTR [eax+0x44]
10033f54:	f3 0f 10 78 48       	movss  xmm7,DWORD PTR [eax+0x48]
10033f59:	f3 0f 10 58 28       	movss  xmm3,DWORD PTR [eax+0x28]
10033f5e:	f3 0f 10 50 30       	movss  xmm2,DWORD PTR [eax+0x30]
10033f63:	f3 0f 59 c8          	mulss  xmm1,xmm0
10033f67:	6a 01                	push   0x1
10033f69:	ff b6 1c 02 00 00    	push   DWORD PTR [esi+0x21c]
10033f6f:	f3 0f 59 f0          	mulss  xmm6,xmm0
10033f73:	51                   	push   ecx
10033f74:	f3 0f 11 4d 08       	movss  DWORD PTR [ebp+0x8],xmm1
10033f79:	f3 0f 10 48 2c       	movss  xmm1,DWORD PTR [eax+0x2c]
10033f7e:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10033f81:	f3 0f 59 f8          	mulss  xmm7,xmm0
10033f85:	f3 0f 10 05 14 1f 1a 	movss  xmm0,DWORD PTR ds:0x101a1f14
10033f8c:	10 
10033f8d:	f3 0f 10 a8 78 01 00 	movss  xmm5,DWORD PTR [eax+0x178]
10033f94:	00 
10033f95:	f3 0f 10 a0 7c 01 00 	movss  xmm4,DWORD PTR [eax+0x17c]
10033f9c:	00 
10033f9d:	f3 0f 58 68 08       	addss  xmm5,DWORD PTR [eax+0x8]
10033fa2:	f3 0f 58 60 0c       	addss  xmm4,DWORD PTR [eax+0xc]
10033fa7:	f3 0f 59 d8          	mulss  xmm3,xmm0
10033fab:	f3 0f 59 c8          	mulss  xmm1,xmm0
10033faf:	f3 0f 59 d0          	mulss  xmm2,xmm0
10033fb3:	f3 0f 58 eb          	addss  xmm5,xmm3
10033fb7:	f3 0f 10 80 80 01 00 	movss  xmm0,DWORD PTR [eax+0x180]
10033fbe:	00 
10033fbf:	f3 0f 58 e1          	addss  xmm4,xmm1
10033fc3:	f3 0f 58 40 10       	addss  xmm0,DWORD PTR [eax+0x10]
10033fc8:	f3 0f 58 6d 08       	addss  xmm5,DWORD PTR [ebp+0x8]
10033fcd:	f3 0f 58 e6          	addss  xmm4,xmm6
10033fd1:	f3 0f 58 c2          	addss  xmm0,xmm2
10033fd5:	f3 0f 11 6d d8       	movss  DWORD PTR [ebp-0x28],xmm5
10033fda:	f3 0f 11 65 dc       	movss  DWORD PTR [ebp-0x24],xmm4
10033fdf:	f3 0f 58 c7          	addss  xmm0,xmm7
10033fe3:	f3 0f 11 45 e0       	movss  DWORD PTR [ebp-0x20],xmm0
10033fe8:	f3 0f 10 40 54       	movss  xmm0,DWORD PTR [eax+0x54]
10033fed:	8d 45 cc             	lea    eax,[ebp-0x34]
10033ff0:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10033ff5:	50                   	push   eax
10033ff6:	8d 45 d8             	lea    eax,[ebp-0x28]
10033ff9:	50                   	push   eax
10033ffa:	e8 71 8f 0e 00       	call   0x1011cf70
10033fff:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10034005:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10034008:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003400e:	6a 00                	push   0x0
10034010:	ff 35 90 64 22 10    	push   DWORD PTR ds:0x10226490
10034016:	6a 01                	push   0x1
10034018:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1003401e:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10034021:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10034027:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
1003402d:	50                   	push   eax
1003402e:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
10034034:	68 e4 b5 1a 10       	push   0x101ab5e4
10034039:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
1003403f:	6a 01                	push   0x1
10034041:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10034047:	83 c4 34             	add    esp,0x34
1003404a:	8b ce                	mov    ecx,esi
1003404c:	6a 00                	push   0x0
1003404e:	ff b6 00 02 00 00    	push   DWORD PTR [esi+0x200]
10034054:	e8 a7 de ff ff       	call   0x10031f00
10034059:	50                   	push   eax
1003405a:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
10034060:	6a 00                	push   0x0
10034062:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
10034068:	83 c4 08             	add    esp,0x8
1003406b:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
10034071:	f3 0f 10 0d 70 1f 1a 	movss  xmm1,DWORD PTR ds:0x101a1f70
10034078:	10 
10034079:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1003407f:	83 ec 0c             	sub    esp,0xc
10034082:	c7 44 24 08 00 00 80 	mov    DWORD PTR [esp+0x8],0x40800000
10034089:	40 
1003408a:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x40800000
10034091:	40 
10034092:	f3 0f 11 0c 24       	movss  DWORD PTR [esp],xmm1
10034097:	e8 14 51 0c 00       	call   0x100f91b0
1003409c:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100340a2:	f3 0f 10 0d 24 97 1a 	movss  xmm1,DWORD PTR ds:0x101a9724
100340a9:	10 
100340aa:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100340ad:	f7 80 a8 01 00 00 00 	test   DWORD PTR [eax+0x1a8],0x4000
100340b4:	40 00 00 
100340b7:	74 0a                	je     0x100340c3
100340b9:	f3 0f 10 05 70 e0 1a 	movss  xmm0,DWORD PTR ds:0x101ae070
100340c0:	10 
100340c1:	eb 10                	jmp    0x100340d3
100340c3:	f3 0f 10 0d 1c 5e 1a 	movss  xmm1,DWORD PTR ds:0x101a5e1c
100340ca:	10 
100340cb:	f3 0f 10 05 d4 1d 1a 	movss  xmm0,DWORD PTR ds:0x101a1dd4
100340d2:	10 
100340d3:	83 ec 10             	sub    esp,0x10
100340d6:	83 c0 08             	add    eax,0x8
100340d9:	c7 44 24 0c 00 00 00 	mov    DWORD PTR [esp+0xc],0x40000000
100340e0:	40 
100340e1:	c7 44 24 08 9a 99 19 	mov    DWORD PTR [esp+0x8],0x3e19999a
100340e8:	3e 
100340e9:	f3 0f 11 44 24 04    	movss  DWORD PTR [esp+0x4],xmm0
100340ef:	f3 0f 11 0c 24       	movss  DWORD PTR [esp],xmm1
100340f4:	50                   	push   eax
100340f5:	e8 e6 5c 0e 00       	call   0x10119de0
100340fa:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10034100:	83 c4 14             	add    esp,0x14
10034103:	6a 05                	push   0x5
10034105:	e8 46 e9 0b 00       	call   0x100f2a50
1003410a:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10034110:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10034113:	83 88 18 01 00 00 02 	or     DWORD PTR [eax+0x118],0x2
1003411a:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10034120:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10034123:	f3 0f 10 50 68       	movss  xmm2,DWORD PTR [eax+0x68]
10034128:	f3 0f 10 48 6c       	movss  xmm1,DWORD PTR [eax+0x6c]
1003412d:	f3 0f 10 40 70       	movss  xmm0,DWORD PTR [eax+0x70]
10034132:	f3 0f 58 50 74       	addss  xmm2,DWORD PTR [eax+0x74]
10034137:	f3 0f 58 48 78       	addss  xmm1,DWORD PTR [eax+0x78]
1003413c:	f3 0f 58 40 7c       	addss  xmm0,DWORD PTR [eax+0x7c]
10034141:	8d 45 cc             	lea    eax,[ebp-0x34]
10034144:	50                   	push   eax
10034145:	f3 0f 11 55 cc       	movss  DWORD PTR [ebp-0x34],xmm2
1003414a:	f3 0f 11 4d d0       	movss  DWORD PTR [ebp-0x30],xmm1
1003414f:	f3 0f 11 45 d4       	movss  DWORD PTR [ebp-0x2c],xmm0
10034154:	e8 c7 51 0e 00       	call   0x10119320
10034159:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1003415f:	8d 55 e4             	lea    edx,[ebp-0x1c]
10034162:	83 c4 04             	add    esp,0x4
10034165:	8b 01                	mov    eax,DWORD PTR [ecx]
10034167:	52                   	push   edx
10034168:	ff 90 28 02 00 00    	call   DWORD PTR [eax+0x228]
1003416e:	51                   	push   ecx
1003416f:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10034175:	8d 45 f0             	lea    eax,[ebp-0x10]
10034178:	c7 04 24 d4 d0 31 3e 	mov    DWORD PTR [esp],0x3e31d0d4
1003417f:	50                   	push   eax
10034180:	e8 1b bd 0a 00       	call   0x100dfea0
10034185:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003418b:	c7 86 9c 01 00 00 00 	mov    DWORD PTR [esi+0x19c],0x40a00000
10034192:	00 a0 40 
10034195:	8b 88 88 22 00 00    	mov    ecx,DWORD PTR [eax+0x2288]
1003419b:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1003419e:	51                   	push   ecx
1003419f:	50                   	push   eax
100341a0:	8b 86 8c 01 00 00    	mov    eax,DWORD PTR [esi+0x18c]
100341a6:	84 db                	test   bl,bl
100341a8:	0f 84 9e 00 00 00    	je     0x1003424c
100341ae:	ff b6 10 02 00 00    	push   DWORD PTR [esi+0x210]
100341b4:	6a 02                	push   0x2
100341b6:	6a 03                	push   0x3
100341b8:	83 ec 10             	sub    esp,0x10
100341bb:	8b cc                	mov    ecx,esp
100341bd:	c7 44 24 0c 00 00 00 	mov    DWORD PTR [esp+0xc],0x46000000
100341c4:	46 
100341c5:	83 ec 0c             	sub    esp,0xc
100341c8:	89 01                	mov    DWORD PTR [ecx],eax
100341ca:	8b 86 90 01 00 00    	mov    eax,DWORD PTR [esi+0x190]
100341d0:	89 41 04             	mov    DWORD PTR [ecx+0x4],eax
100341d3:	8b 86 94 01 00 00    	mov    eax,DWORD PTR [esi+0x194]
100341d9:	89 41 08             	mov    DWORD PTR [ecx+0x8],eax
100341dc:	8b c4                	mov    eax,esp
100341de:	f3 0f 10 45 f0       	movss  xmm0,DWORD PTR [ebp-0x10]
100341e3:	83 ec 0c             	sub    esp,0xc
100341e6:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
100341ea:	f3 0f 10 45 f4       	movss  xmm0,DWORD PTR [ebp-0xc]
100341ef:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
100341f4:	f3 0f 10 45 f8       	movss  xmm0,DWORD PTR [ebp-0x8]
100341f9:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
100341fe:	8b c4                	mov    eax,esp
10034200:	f3 0f 10 45 e4       	movss  xmm0,DWORD PTR [ebp-0x1c]
10034205:	6a 01                	push   0x1
10034207:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
1003420b:	f3 0f 10 45 e8       	movss  xmm0,DWORD PTR [ebp-0x18]
10034210:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
10034215:	f3 0f 10 45 ec       	movss  xmm0,DWORD PTR [ebp-0x14]
1003421a:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
1003421f:	8d 45 cc             	lea    eax,[ebp-0x34]
10034222:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10034228:	50                   	push   eax
10034229:	e8 72 4a 05 00       	call   0x10088ca0
1003422e:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10034233:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10034237:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
1003423e:	10 
1003423f:	f3 0f 11 05 b0 19 21 	movss  DWORD PTR ds:0x102119b0,xmm0
10034246:	10 
10034247:	e9 99 00 00 00       	jmp    0x100342e5
1003424c:	ff b6 18 02 00 00    	push   DWORD PTR [esi+0x218]
10034252:	6a 02                	push   0x2
10034254:	6a 03                	push   0x3
10034256:	83 ec 10             	sub    esp,0x10
10034259:	8b cc                	mov    ecx,esp
1003425b:	c7 44 24 0c 00 00 00 	mov    DWORD PTR [esp+0xc],0x46000000
10034262:	46 
10034263:	83 ec 0c             	sub    esp,0xc
10034266:	89 01                	mov    DWORD PTR [ecx],eax
10034268:	8b 86 90 01 00 00    	mov    eax,DWORD PTR [esi+0x190]
1003426e:	89 41 04             	mov    DWORD PTR [ecx+0x4],eax
10034271:	8b 86 94 01 00 00    	mov    eax,DWORD PTR [esi+0x194]
10034277:	89 41 08             	mov    DWORD PTR [ecx+0x8],eax
1003427a:	8b c4                	mov    eax,esp
1003427c:	f3 0f 10 45 f0       	movss  xmm0,DWORD PTR [ebp-0x10]
10034281:	83 ec 0c             	sub    esp,0xc
10034284:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
10034288:	f3 0f 10 45 f4       	movss  xmm0,DWORD PTR [ebp-0xc]
1003428d:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
10034292:	f3 0f 10 45 f8       	movss  xmm0,DWORD PTR [ebp-0x8]
10034297:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
1003429c:	8b c4                	mov    eax,esp
1003429e:	f3 0f 10 45 e4       	movss  xmm0,DWORD PTR [ebp-0x1c]
100342a3:	6a 01                	push   0x1
100342a5:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
100342a9:	f3 0f 10 45 e8       	movss  xmm0,DWORD PTR [ebp-0x18]
100342ae:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
100342b3:	f3 0f 10 45 ec       	movss  xmm0,DWORD PTR [ebp-0x14]
100342b8:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
100342bd:	8d 45 cc             	lea    eax,[ebp-0x34]
100342c0:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
100342c6:	50                   	push   eax
100342c7:	e8 d4 49 05 00       	call   0x10088ca0
100342cc:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100342d1:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100342d5:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
100342dc:	10 
100342dd:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
100342e4:	00 
100342e5:	51                   	push   ecx
100342e6:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
100342ec:	c7 04 24 00 00 00 41 	mov    DWORD PTR [esp],0x41000000
100342f3:	e8 08 4e 0c 00       	call   0x100f9100
100342f8:	6a 0a                	push   0xa
100342fa:	6a 00                	push   0x0
100342fc:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
10034302:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10034308:	83 c4 08             	add    esp,0x8
1003430b:	8b 01                	mov    eax,DWORD PTR [ecx]
1003430d:	6a 01                	push   0x1
1003430f:	51                   	push   ecx
10034310:	83 ec 0c             	sub    esp,0xc
10034313:	54                   	push   esp
10034314:	ff 90 04 01 00 00    	call   DWORD PTR [eax+0x104]
1003431a:	6a 01                	push   0x1
1003431c:	6a 00                	push   0x0
1003431e:	68 8c de 1a 10       	push   0x101ade8c
10034323:	e8 18 27 0e 00       	call   0x10116a40
10034328:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003432e:	83 c4 20             	add    esp,0x20
10034331:	c7 80 98 22 00 00 01 	mov    DWORD PTR [eax+0x2298],0x1
10034338:	00 00 00 
1003433b:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10034340:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10034344:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003434a:	0f 5a c0             	cvtps2pd xmm0,xmm0
1003434d:	f2 0f 58 05 10 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e10
10034354:	10 
10034355:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10034359:	f3 0f 11 80 a0 22 00 	movss  DWORD PTR [eax+0x22a0],xmm0
10034360:	00 
10034361:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10034367:	8a 88 ea 21 00 00    	mov    cl,BYTE PTR [eax+0x21ea]
1003436d:	84 db                	test   bl,bl
1003436f:	0f 84 82 00 00 00    	je     0x100343f7
10034375:	84 c9                	test   cl,cl
10034377:	75 06                	jne    0x1003437f
10034379:	ff 88 dc 05 00 00    	dec    DWORD PTR [eax+0x5dc]
1003437f:	ff b6 04 02 00 00    	push   DWORD PTR [esi+0x204]
10034385:	8b ce                	mov    ecx,esi
10034387:	e8 44 da ff ff       	call   0x10031dd0
1003438c:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10034391:	8b ce                	mov    ecx,esi
10034393:	d8 00                	fadd   DWORD PTR [eax]
10034395:	d9 9e cc 01 00 00    	fstp   DWORD PTR [esi+0x1cc]
1003439b:	e8 a0 21 00 00       	call   0x10036540
100343a0:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
100343a6:	8b 81 dc 05 00 00    	mov    eax,DWORD PTR [ecx+0x5dc]
100343ac:	f7 d8                	neg    eax
100343ae:	1b c0                	sbb    eax,eax
100343b0:	83 c0 03             	add    eax,0x3
100343b3:	50                   	push   eax
100343b4:	51                   	push   ecx
100343b5:	b9 c0 18 21 10       	mov    ecx,0x102118c0
100343ba:	e8 51 4b 00 00       	call   0x10038f10
100343bf:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100343c5:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100343c8:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100343ce:	6a 00                	push   0x0
100343d0:	ff 35 14 66 22 10    	push   DWORD PTR ds:0x10226614
100343d6:	6a 01                	push   0x1
100343d8:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100343de:	6a 00                	push   0x0
100343e0:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100343e6:	83 c4 14             	add    esp,0x14
100343e9:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100343ef:	5e                   	pop    esi
100343f0:	5b                   	pop    ebx
100343f1:	8b e5                	mov    esp,ebp
100343f3:	5d                   	pop    ebp
100343f4:	c2 04 00             	ret    0x4
100343f7:	84 c9                	test   cl,cl
100343f9:	75 06                	jne    0x10034401
100343fb:	ff 88 e0 05 00 00    	dec    DWORD PTR [eax+0x5e0]
10034401:	ff b6 00 02 00 00    	push   DWORD PTR [esi+0x200]
10034407:	8b ce                	mov    ecx,esi
10034409:	e8 c2 d9 ff ff       	call   0x10031dd0
1003440e:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10034413:	8b ce                	mov    ecx,esi
10034415:	d8 00                	fadd   DWORD PTR [eax]
10034417:	d9 9e d0 01 00 00    	fstp   DWORD PTR [esi+0x1d0]
1003441d:	e8 1e 21 00 00       	call   0x10036540
10034422:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10034428:	8b 06                	mov    eax,DWORD PTR [esi]
1003442a:	6a 00                	push   0x0
1003442c:	6a 01                	push   0x1
1003442e:	83 b9 e0 05 00 00 00 	cmp    DWORD PTR [ecx+0x5e0],0x0
10034435:	8b ce                	mov    ecx,esi
10034437:	8b 80 98 01 00 00    	mov    eax,DWORD PTR [eax+0x198]
1003443d:	74 0c                	je     0x1003444b
1003443f:	6a 02                	push   0x2
10034441:	ff d0                	call   eax
10034443:	5e                   	pop    esi
10034444:	5b                   	pop    ebx
10034445:	8b e5                	mov    esp,ebp
10034447:	5d                   	pop    ebp
10034448:	c2 04 00             	ret    0x4
1003444b:	6a 03                	push   0x3
1003444d:	ff d0                	call   eax
1003444f:	5e                   	pop    esi
10034450:	5b                   	pop    ebx
10034451:	8b e5                	mov    esp,ebp
10034453:	5d                   	pop    ebp
10034454:	c2 04 00             	ret    0x4
