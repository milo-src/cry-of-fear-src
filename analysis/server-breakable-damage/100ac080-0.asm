
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100ac080 <.text+0xab080>:
100ac080:	55                   	push   ebp
100ac081:	8b ec                	mov    ebp,esp
100ac083:	83 e4 f8             	and    esp,0xfffffff8
100ac086:	51                   	push   ecx
100ac087:	53                   	push   ebx
100ac088:	56                   	push   esi
100ac089:	57                   	push   edi
100ac08a:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
100ac08d:	8b f1                	mov    esi,ecx
100ac08f:	8b cf                	mov    ecx,edi
100ac091:	8b 07                	mov    eax,DWORD PTR [edi]
100ac093:	8b 5f 04             	mov    ebx,DWORD PTR [edi+0x4]
100ac096:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
100ac09c:	85 c0                	test   eax,eax
100ac09e:	0f 84 2f 01 00 00    	je     0x100ac1d3
100ac0a4:	8b ce                	mov    ecx,esi
100ac0a6:	e8 d5 0a 00 00       	call   0x100acb80
100ac0ab:	85 c0                	test   eax,eax
100ac0ad:	0f 84 20 01 00 00    	je     0x100ac1d3
100ac0b3:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100ac0b6:	8b c1                	mov    eax,ecx
100ac0b8:	f6 81 a4 01 00 00 02 	test   BYTE PTR [ecx+0x1a4],0x2
100ac0bf:	0f 84 9f 00 00 00    	je     0x100ac164
100ac0c5:	f3 0f 10 4b 24       	movss  xmm1,DWORD PTR [ebx+0x24]
100ac0ca:	f3 0f 10 53 20       	movss  xmm2,DWORD PTR [ebx+0x20]
100ac0cf:	f3 0f 10 43 28       	movss  xmm0,DWORD PTR [ebx+0x28]
100ac0d4:	f3 0f 59 d2          	mulss  xmm2,xmm2
100ac0d8:	f3 0f 59 c9          	mulss  xmm1,xmm1
100ac0dc:	f3 0f 59 c0          	mulss  xmm0,xmm0
100ac0e0:	f3 0f 58 d1          	addss  xmm2,xmm1
100ac0e4:	0f 57 c9             	xorps  xmm1,xmm1
100ac0e7:	f3 0f 58 d0          	addss  xmm2,xmm0
100ac0eb:	0f 5a c2             	cvtps2pd xmm0,xmm2
100ac0ee:	66 0f 2e c8          	ucomisd xmm1,xmm0
100ac0f2:	77 06                	ja     0x100ac0fa
100ac0f4:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
100ac0f8:	eb 05                	jmp    0x100ac0ff
100ac0fa:	e8 91 fd 0b 00       	call   0x1016be90
100ac0ff:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100ac102:	8b c1                	mov    eax,ecx
100ac104:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
100ac108:	f3 0f 5a c0          	cvtss2sd xmm0,xmm0
100ac10c:	f2 0f 59 05 f0 46 1a 	mulsd  xmm0,QWORD PTR ds:0x101a46f0
100ac113:	10 
100ac114:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
100ac118:	0f 2f 81 64 01 00 00 	comiss xmm0,DWORD PTR [ecx+0x164]
100ac11f:	f3 0f 11 44 24 0c    	movss  DWORD PTR [esp+0xc],xmm0
100ac125:	72 3d                	jb     0x100ac164
100ac127:	8b 06                	mov    eax,DWORD PTR [esi]
100ac129:	6a 01                	push   0x1
100ac12b:	51                   	push   ecx
100ac12c:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100ac131:	8b ce                	mov    ecx,esi
100ac133:	53                   	push   ebx
100ac134:	53                   	push   ebx
100ac135:	c7 46 7c 00 00 00 00 	mov    DWORD PTR [esi+0x7c],0x0
100ac13c:	ff 50 64             	call   DWORD PTR [eax+0x64]
100ac13f:	f3 0f 10 44 24 0c    	movss  xmm0,DWORD PTR [esp+0xc]
100ac145:	f3 0f 59 05 74 e0 1a 	mulss  xmm0,DWORD PTR ds:0x101ae074
100ac14c:	10 
100ac14d:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ac150:	8b 17                	mov    edx,DWORD PTR [edi]
100ac152:	6a 04                	push   0x4
100ac154:	51                   	push   ecx
100ac155:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100ac15a:	8b cf                	mov    ecx,edi
100ac15c:	50                   	push   eax
100ac15d:	50                   	push   eax
100ac15e:	ff 52 64             	call   DWORD PTR [edx+0x64]
100ac161:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ac164:	f6 80 a4 01 00 00 04 	test   BYTE PTR [eax+0x1a4],0x4
100ac16b:	74 66                	je     0x100ac1d3
100ac16d:	f3 0f 10 88 f0 00 00 	movss  xmm1,DWORD PTR [eax+0xf0]
100ac174:	00 
100ac175:	f3 0f 5c 0d 80 13 1a 	subss  xmm1,DWORD PTR ds:0x101a1380
100ac17c:	10 
100ac17d:	f3 0f 10 83 cc 00 00 	movss  xmm0,DWORD PTR [ebx+0xcc]
100ac184:	00 
100ac185:	0f 2f c1             	comiss xmm0,xmm1
100ac188:	72 49                	jb     0x100ac1d3
100ac18a:	8b ce                	mov    ecx,esi
100ac18c:	e8 ff 00 00 00       	call   0x100ac290
100ac191:	f3 0f 10 86 dc 00 00 	movss  xmm0,DWORD PTR [esi+0xdc]
100ac198:	00 
100ac199:	0f 2e 05 70 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1370
100ac1a0:	c7 46 78 40 c4 0a 10 	mov    DWORD PTR [esi+0x78],0x100ac440
100ac1a7:	c7 46 7c 00 00 00 00 	mov    DWORD PTR [esi+0x7c],0x0
100ac1ae:	9f                   	lahf
100ac1af:	f6 c4 44             	test   ah,0x44
100ac1b2:	7a 12                	jp     0x100ac1c6
100ac1b4:	f3 0f 10 05 cc 1d 1a 	movss  xmm0,DWORD PTR ds:0x101a1dcc
100ac1bb:	10 
100ac1bc:	c7 86 dc 00 00 00 cd 	mov    DWORD PTR [esi+0xdc],0x3dcccccd
100ac1c3:	cc cc 3d 
100ac1c6:	8b 06                	mov    eax,DWORD PTR [esi]
100ac1c8:	51                   	push   ecx
100ac1c9:	8b ce                	mov    ecx,esi
100ac1cb:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100ac1d0:	ff 50 08             	call   DWORD PTR [eax+0x8]
100ac1d3:	5f                   	pop    edi
100ac1d4:	5e                   	pop    esi
100ac1d5:	5b                   	pop    ebx
100ac1d6:	8b e5                	mov    esp,ebp
100ac1d8:	5d                   	pop    ebp
100ac1d9:	c2 04 00             	ret    0x4
