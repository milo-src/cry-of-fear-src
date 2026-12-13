
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10040f50 <.text+0x3ff50>:
10040f50:	56                   	push   esi
10040f51:	8b f1                	mov    esi,ecx
10040f53:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10040f56:	83 c0 50             	add    eax,0x50
10040f59:	50                   	push   eax
10040f5a:	e8 e1 82 0d 00       	call   0x10119240
10040f5f:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10040f64:	83 c4 04             	add    esp,0x4
10040f67:	f3 0f 10 8e b0 03 00 	movss  xmm1,DWORD PTR [esi+0x3b0]
10040f6e:	00 
10040f6f:	f3 0f 10 9e ac 03 00 	movss  xmm3,DWORD PTR [esi+0x3ac]
10040f76:	00 
10040f77:	f3 0f 10 96 b4 03 00 	movss  xmm2,DWORD PTR [esi+0x3b4]
10040f7e:	00 
10040f7f:	f3 0f 10 68 2c       	movss  xmm5,DWORD PTR [eax+0x2c]
10040f84:	f3 0f 10 40 28       	movss  xmm0,DWORD PTR [eax+0x28]
10040f89:	f3 0f 10 70 44       	movss  xmm6,DWORD PTR [eax+0x44]
10040f8e:	f3 0f 59 c3          	mulss  xmm0,xmm3
10040f92:	f3 0f 10 60 38       	movss  xmm4,DWORD PTR [eax+0x38]
10040f97:	f3 0f 59 e9          	mulss  xmm5,xmm1
10040f9b:	f3 0f 59 f1          	mulss  xmm6,xmm1
10040f9f:	f3 0f 58 e8          	addss  xmm5,xmm0
10040fa3:	f3 0f 59 e1          	mulss  xmm4,xmm1
10040fa7:	f3 0f 10 40 30       	movss  xmm0,DWORD PTR [eax+0x30]
10040fac:	f3 0f 59 c2          	mulss  xmm0,xmm2
10040fb0:	f3 0f 10 0d 80 1f 1a 	movss  xmm1,DWORD PTR ds:0x101a1f80
10040fb7:	10 
10040fb8:	f3 0f 58 e8          	addss  xmm5,xmm0
10040fbc:	0f 28 c3             	movaps xmm0,xmm3
10040fbf:	f3 0f 59 40 40       	mulss  xmm0,DWORD PTR [eax+0x40]
10040fc4:	f3 0f 59 58 34       	mulss  xmm3,DWORD PTR [eax+0x34]
10040fc9:	f3 0f 58 f0          	addss  xmm6,xmm0
10040fcd:	f3 0f 10 40 48       	movss  xmm0,DWORD PTR [eax+0x48]
10040fd2:	f3 0f 59 c2          	mulss  xmm0,xmm2
10040fd6:	f3 0f 58 e3          	addss  xmm4,xmm3
10040fda:	0f 28 dd             	movaps xmm3,xmm5
10040fdd:	0f 54 d9             	andps  xmm3,xmm1
10040fe0:	f3 0f 58 f0          	addss  xmm6,xmm0
10040fe4:	f3 0f 10 40 3c       	movss  xmm0,DWORD PTR [eax+0x3c]
10040fe9:	f3 0f 59 c2          	mulss  xmm0,xmm2
10040fed:	0f 28 d6             	movaps xmm2,xmm6
10040ff0:	f3 0f 58 e0          	addss  xmm4,xmm0
10040ff4:	0f 54 d1             	andps  xmm2,xmm1
10040ff7:	0f 2f da             	comiss xmm3,xmm2
10040ffa:	76 2e                	jbe    0x1004102a
10040ffc:	0f 28 c4             	movaps xmm0,xmm4
10040fff:	0f 54 c1             	andps  xmm0,xmm1
10041002:	0f 2f d8             	comiss xmm3,xmm0
10041005:	76 23                	jbe    0x1004102a
10041007:	0f 2f 2d 70 13 1a 10 	comiss xmm5,DWORD PTR ds:0x101a1370
1004100e:	8b ce                	mov    ecx,esi
10041010:	76 0c                	jbe    0x1004101e
10041012:	68 38 fe 1a 10       	push   0x101afe38
10041017:	e8 94 d9 fc ff       	call   0x1000e9b0
1004101c:	5e                   	pop    esi
1004101d:	c3                   	ret
1004101e:	68 40 fe 1a 10       	push   0x101afe40
10041023:	e8 88 d9 fc ff       	call   0x1000e9b0
10041028:	5e                   	pop    esi
10041029:	c3                   	ret
1004102a:	0f 28 c4             	movaps xmm0,xmm4
1004102d:	0f 54 c1             	andps  xmm0,xmm1
10041030:	0f 2f d0             	comiss xmm2,xmm0
10041033:	76 23                	jbe    0x10041058
10041035:	0f 2f 35 70 13 1a 10 	comiss xmm6,DWORD PTR ds:0x101a1370
1004103c:	8b ce                	mov    ecx,esi
1004103e:	76 0c                	jbe    0x1004104c
10041040:	68 4c fe 1a 10       	push   0x101afe4c
10041045:	e8 66 d9 fc ff       	call   0x1000e9b0
1004104a:	5e                   	pop    esi
1004104b:	c3                   	ret
1004104c:	68 54 fe 1a 10       	push   0x101afe54
10041051:	e8 5a d9 fc ff       	call   0x1000e9b0
10041056:	5e                   	pop    esi
10041057:	c3                   	ret
10041058:	0f 2f 25 70 13 1a 10 	comiss xmm4,DWORD PTR ds:0x101a1370
1004105f:	76 0e                	jbe    0x1004106f
10041061:	68 5c fe 1a 10       	push   0x101afe5c
10041066:	8b ce                	mov    ecx,esi
10041068:	e8 43 d9 fc ff       	call   0x1000e9b0
1004106d:	5e                   	pop    esi
1004106e:	c3                   	ret
1004106f:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10041072:	83 b8 74 01 00 00 00 	cmp    DWORD PTR [eax+0x174],0x0
10041079:	74 0e                	je     0x10041089
1004107b:	68 60 fe 1a 10       	push   0x101afe60
10041080:	8b ce                	mov    ecx,esi
10041082:	e8 29 d9 fc ff       	call   0x1000e9b0
10041087:	5e                   	pop    esi
10041088:	c3                   	ret
10041089:	68 68 fe 1a 10       	push   0x101afe68
1004108e:	8b ce                	mov    ecx,esi
10041090:	e8 1b d9 fc ff       	call   0x1000e9b0
10041095:	5e                   	pop    esi
10041096:	c3                   	ret
