
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

1008ffb0 <.text+0x8efb0>:
1008ffb0:	55                   	push   ebp
1008ffb1:	8b ec                	mov    ebp,esp
1008ffb3:	83 ec 34             	sub    esp,0x34
1008ffb6:	a1 00 06 19 10       	mov    eax,ds:0x10190600
1008ffbb:	33 c5                	xor    eax,ebp
1008ffbd:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
1008ffc0:	f3 0f 10 45 18       	movss  xmm0,DWORD PTR [ebp+0x18]
1008ffc5:	0f 57 d2             	xorps  xmm2,xmm2
1008ffc8:	0f 2f d0             	comiss xmm2,xmm0
1008ffcb:	8b 55 08             	mov    edx,DWORD PTR [ebp+0x8]
1008ffce:	8b c1                	mov    eax,ecx
1008ffd0:	8b 4d 10             	mov    ecx,DWORD PTR [ebp+0x10]
1008ffd3:	56                   	push   esi
1008ffd4:	8b 75 0c             	mov    esi,DWORD PTR [ebp+0xc]
1008ffd7:	89 45 d0             	mov    DWORD PTR [ebp-0x30],eax
1008ffda:	89 55 d8             	mov    DWORD PTR [ebp-0x28],edx
1008ffdd:	89 75 e8             	mov    DWORD PTR [ebp-0x18],esi
1008ffe0:	f3 0f 11 55 e4       	movss  DWORD PTR [ebp-0x1c],xmm2
1008ffe5:	77 11                	ja     0x1008fff8
1008ffe7:	f3 0f 10 15 f0 cc 13 	movss  xmm2,DWORD PTR ds:0x1013ccf0
1008ffee:	10 
1008ffef:	f3 0f 5d d0          	minss  xmm2,xmm0
1008fff3:	f3 0f 11 55 e4       	movss  DWORD PTR [ebp-0x1c],xmm2
1008fff8:	f2 0f 10 0d c0 ee 13 	movsd  xmm1,QWORD PTR ds:0x1013eec0
1008ffff:	10 
10090000:	8b 40 44             	mov    eax,DWORD PTR [eax+0x44]
10090003:	0f 5a c2             	cvtps2pd xmm0,xmm2
10090006:	c7 45 e0 00 00 00 00 	mov    DWORD PTR [ebp-0x20],0x0
1009000d:	83 b8 8c 00 00 00 00 	cmp    DWORD PTR [eax+0x8c],0x0
10090014:	f2 0f 5c c8          	subsd  xmm1,xmm0
10090018:	66 0f 5a c1          	cvtpd2ps xmm0,xmm1
1009001c:	f3 0f 11 45 d4       	movss  DWORD PTR [ebp-0x2c],xmm0
10090021:	0f 8e ea 00 00 00    	jle    0x10090111
10090027:	53                   	push   ebx
10090028:	8b 5d 14             	mov    ebx,DWORD PTR [ebp+0x14]
1009002b:	83 c6 04             	add    esi,0x4
1009002e:	8b c3                	mov    eax,ebx
10090030:	c7 45 dc 00 00 00 00 	mov    DWORD PTR [ebp-0x24],0x0
10090037:	2b 45 e8             	sub    eax,DWORD PTR [ebp-0x18]
1009003a:	2b ca                	sub    ecx,edx
1009003c:	57                   	push   edi
1009003d:	8b fa                	mov    edi,edx
1009003f:	89 45 e8             	mov    DWORD PTR [ebp-0x18],eax
10090042:	89 4d cc             	mov    DWORD PTR [ebp-0x34],ecx
10090045:	8d 45 ec             	lea    eax,[ebp-0x14]
10090048:	50                   	push   eax
10090049:	51                   	push   ecx
1009004a:	f3 0f 11 14 24       	movss  DWORD PTR [esp],xmm2
1009004f:	8d 04 39             	lea    eax,[ecx+edi*1]
10090052:	50                   	push   eax
10090053:	57                   	push   edi
10090054:	e8 97 13 00 00       	call   0x100913f0
10090059:	f3 0f 10 45 ec       	movss  xmm0,DWORD PTR [ebp-0x14]
1009005e:	83 c4 10             	add    esp,0x10
10090061:	8b 4d dc             	mov    ecx,DWORD PTR [ebp-0x24]
10090064:	8b 45 d8             	mov    eax,DWORD PTR [ebp-0x28]
10090067:	f3 0f 10 5d d4       	movss  xmm3,DWORD PTR [ebp-0x2c]
1009006c:	f3 0f 10 55 e4       	movss  xmm2,DWORD PTR [ebp-0x1c]
10090071:	f3 0f 11 07          	movss  DWORD PTR [edi],xmm0
10090075:	f3 0f 10 45 f0       	movss  xmm0,DWORD PTR [ebp-0x10]
1009007a:	f3 0f 11 47 04       	movss  DWORD PTR [edi+0x4],xmm0
1009007f:	83 c7 10             	add    edi,0x10
10090082:	f3 0f 10 45 f4       	movss  xmm0,DWORD PTR [ebp-0xc]
10090087:	f3 0f 11 44 01 08    	movss  DWORD PTR [ecx+eax*1+0x8],xmm0
1009008d:	f3 0f 10 45 f8       	movss  xmm0,DWORD PTR [ebp-0x8]
10090092:	f3 0f 11 44 01 0c    	movss  DWORD PTR [ecx+eax*1+0xc],xmm0
10090098:	0f 28 c3             	movaps xmm0,xmm3
1009009b:	f3 0f 10 0b          	movss  xmm1,DWORD PTR [ebx]
1009009f:	83 c1 10             	add    ecx,0x10
100900a2:	f3 0f 59 46 fc       	mulss  xmm0,DWORD PTR [esi-0x4]
100900a7:	8b 45 e8             	mov    eax,DWORD PTR [ebp-0x18]
100900aa:	f3 0f 59 ca          	mulss  xmm1,xmm2
100900ae:	8b 55 e0             	mov    edx,DWORD PTR [ebp-0x20]
100900b1:	42                   	inc    edx
100900b2:	89 4d dc             	mov    DWORD PTR [ebp-0x24],ecx
100900b5:	8b 4d cc             	mov    ecx,DWORD PTR [ebp-0x34]
100900b8:	f3 0f 58 c8          	addss  xmm1,xmm0
100900bc:	89 55 e0             	mov    DWORD PTR [ebp-0x20],edx
100900bf:	0f 28 c3             	movaps xmm0,xmm3
100900c2:	f3 0f 59 06          	mulss  xmm0,DWORD PTR [esi]
100900c6:	f3 0f 11 4e fc       	movss  DWORD PTR [esi-0x4],xmm1
100900cb:	f3 0f 10 0c 30       	movss  xmm1,DWORD PTR [eax+esi*1]
100900d0:	8b 45 d0             	mov    eax,DWORD PTR [ebp-0x30]
100900d3:	f3 0f 59 ca          	mulss  xmm1,xmm2
100900d7:	8b 40 44             	mov    eax,DWORD PTR [eax+0x44]
100900da:	f3 0f 58 c8          	addss  xmm1,xmm0
100900de:	f3 0f 10 46 04       	movss  xmm0,DWORD PTR [esi+0x4]
100900e3:	f3 0f 59 c3          	mulss  xmm0,xmm3
100900e7:	f3 0f 11 0e          	movss  DWORD PTR [esi],xmm1
100900eb:	f3 0f 10 4b 08       	movss  xmm1,DWORD PTR [ebx+0x8]
100900f0:	83 c3 0c             	add    ebx,0xc
100900f3:	f3 0f 59 ca          	mulss  xmm1,xmm2
100900f7:	f3 0f 58 c8          	addss  xmm1,xmm0
100900fb:	f3 0f 11 4e 04       	movss  DWORD PTR [esi+0x4],xmm1
10090100:	83 c6 0c             	add    esi,0xc
10090103:	3b 90 8c 00 00 00    	cmp    edx,DWORD PTR [eax+0x8c]
10090109:	0f 8c 36 ff ff ff    	jl     0x10090045
1009010f:	5f                   	pop    edi
10090110:	5b                   	pop    ebx
10090111:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
10090114:	33 cd                	xor    ecx,ebp
10090116:	5e                   	pop    esi
10090117:	e8 a4 41 02 00       	call   0x100b42c0
1009011c:	8b e5                	mov    esp,ebp
1009011e:	5d                   	pop    ebp
1009011f:	c2 14 00             	ret    0x14
