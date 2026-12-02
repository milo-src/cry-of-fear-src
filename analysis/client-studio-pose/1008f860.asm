
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

1008f860 <.text+0x8e860>:
1008f860:	55                   	push   ebp
1008f861:	8b ec                	mov    ebp,esp
1008f863:	83 ec 4c             	sub    esp,0x4c
1008f866:	a1 00 06 19 10       	mov    eax,ds:0x10190600
1008f86b:	33 c5                	xor    eax,ebp
1008f86d:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
1008f870:	53                   	push   ebx
1008f871:	56                   	push   esi
1008f872:	57                   	push   edi
1008f873:	8b f9                	mov    edi,ecx
1008f875:	8b 4f 30             	mov    ecx,DWORD PTR [edi+0x30]
1008f878:	8b 57 44             	mov    edx,DWORD PTR [edi+0x44]
1008f87b:	8b 81 dc 02 00 00    	mov    eax,DWORD PTR [ecx+0x2dc]
1008f881:	3b 82 a4 00 00 00    	cmp    eax,DWORD PTR [edx+0xa4]
1008f887:	7c 10                	jl     0x1008f899
1008f889:	c7 81 dc 02 00 00 00 	mov    DWORD PTR [ecx+0x2dc],0x0
1008f890:	00 00 00 
1008f893:	8b 4f 30             	mov    ecx,DWORD PTR [edi+0x30]
1008f896:	8b 57 44             	mov    edx,DWORD PTR [edi+0x44]
1008f899:	69 99 dc 02 00 00 b0 	imul   ebx,DWORD PTR [ecx+0x2dc],0xb0
1008f8a0:	00 00 00 
1008f8a3:	8b cf                	mov    ecx,edi
1008f8a5:	8b 07                	mov    eax,DWORD PTR [edi]
1008f8a7:	03 9a a8 00 00 00    	add    ebx,DWORD PTR [edx+0xa8]
1008f8ad:	8b 40 2c             	mov    eax,DWORD PTR [eax+0x2c]
1008f8b0:	03 da                	add    ebx,edx
1008f8b2:	53                   	push   ebx
1008f8b3:	ff d0                	call   eax
1008f8b5:	8b 07                	mov    eax,DWORD PTR [edi]
1008f8b7:	8b cf                	mov    ecx,edi
1008f8b9:	53                   	push   ebx
1008f8ba:	ff 77 34             	push   DWORD PTR [edi+0x34]
1008f8bd:	dd 5d b4             	fstp   QWORD PTR [ebp-0x4c]
1008f8c0:	ff 50 10             	call   DWORD PTR [eax+0x10]
1008f8c3:	f2 0f 10 45 b4       	movsd  xmm0,QWORD PTR [ebp-0x4c]
1008f8c8:	8b f0                	mov    esi,eax
1008f8ca:	8b 17                	mov    edx,DWORD PTR [edi]
1008f8cc:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1008f8d0:	51                   	push   ecx
1008f8d1:	8b cf                	mov    ecx,edi
1008f8d3:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1008f8d8:	56                   	push   esi
1008f8d9:	53                   	push   ebx
1008f8da:	68 48 15 55 10       	push   0x10551548
1008f8df:	68 48 0f 55 10       	push   0x10550f48
1008f8e4:	ff 52 44             	call   DWORD PTR [edx+0x44]
1008f8e7:	83 7b 78 01          	cmp    DWORD PTR [ebx+0x78],0x1
1008f8eb:	0f 8e da 01 00 00    	jle    0x1008facb
1008f8f1:	8b 47 44             	mov    eax,DWORD PTR [edi+0x44]
1008f8f4:	f2 0f 10 45 b4       	movsd  xmm0,QWORD PTR [ebp-0x4c]
1008f8f9:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1008f8fd:	51                   	push   ecx
1008f8fe:	8b 80 8c 00 00 00    	mov    eax,DWORD PTR [eax+0x8c]
1008f904:	8b cf                	mov    ecx,edi
1008f906:	8d 04 40             	lea    eax,[eax+eax*2]
1008f909:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1008f90e:	8d 34 86             	lea    esi,[esi+eax*4]
1008f911:	8b 07                	mov    eax,DWORD PTR [edi]
1008f913:	56                   	push   esi
1008f914:	53                   	push   ebx
1008f915:	68 48 23 55 10       	push   0x10552348
1008f91a:	68 48 1d 55 10       	push   0x10551d48
1008f91f:	ff 50 44             	call   DWORD PTR [eax+0x44]
1008f922:	8b 07                	mov    eax,DWORD PTR [edi]
1008f924:	8b cf                	mov    ecx,edi
1008f926:	8b 40 28             	mov    eax,DWORD PTR [eax+0x28]
1008f929:	ff d0                	call   eax
1008f92b:	8b 4f 30             	mov    ecx,DWORD PTR [edi+0x30]
1008f92e:	f2 0f 10 15 c0 ee 13 	movsd  xmm2,QWORD PTR ds:0x1013eec0
1008f935:	10 
1008f936:	d9 5d c8             	fstp   DWORD PTR [ebp-0x38]
1008f939:	f3 0f 10 4d c8       	movss  xmm1,DWORD PTR [ebp-0x38]
1008f93e:	0f b6 81 1c 03 00 00 	movzx  eax,BYTE PTR [ecx+0x31c]
1008f945:	0f 5a c1             	cvtps2pd xmm0,xmm1
1008f948:	8b 17                	mov    edx,DWORD PTR [edi]
1008f94a:	51                   	push   ecx
1008f94b:	f2 0f 5c d0          	subsd  xmm2,xmm0
1008f94f:	66 0f 6e c0          	movd   xmm0,eax
1008f953:	0f b6 81 40 0b 00 00 	movzx  eax,BYTE PTR [ecx+0xb40]
1008f95a:	8b cf                	mov    ecx,edi
1008f95c:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1008f95f:	f2 0f 11 55 bc       	movsd  QWORD PTR [ebp-0x44],xmm2
1008f964:	f3 0f 59 c1          	mulss  xmm0,xmm1
1008f968:	0f 5a c8             	cvtps2pd xmm1,xmm0
1008f96b:	66 0f 6e c0          	movd   xmm0,eax
1008f96f:	f3 0f e6 c0          	cvtdq2pd xmm0,xmm0
1008f973:	f2 0f 59 c2          	mulsd  xmm0,xmm2
1008f977:	f2 0f 58 c8          	addsd  xmm1,xmm0
1008f97b:	f2 0f 5e 0d e0 68 14 	divsd  xmm1,QWORD PTR ds:0x101468e0
1008f982:	10 
1008f983:	66 0f 5a c1          	cvtpd2ps xmm0,xmm1
1008f987:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1008f98c:	68 48 1d 55 10       	push   0x10551d48
1008f991:	68 48 23 55 10       	push   0x10552348
1008f996:	68 48 0f 55 10       	push   0x10550f48
1008f99b:	68 48 15 55 10       	push   0x10551548
1008f9a0:	ff 52 34             	call   DWORD PTR [edx+0x34]
1008f9a3:	83 7b 78 04          	cmp    DWORD PTR [ebx+0x78],0x4
1008f9a7:	0f 85 1e 01 00 00    	jne    0x1008facb
1008f9ad:	8b 47 44             	mov    eax,DWORD PTR [edi+0x44]
1008f9b0:	f2 0f 10 45 b4       	movsd  xmm0,QWORD PTR [ebp-0x4c]
1008f9b5:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1008f9b9:	51                   	push   ecx
1008f9ba:	8b 80 8c 00 00 00    	mov    eax,DWORD PTR [eax+0x8c]
1008f9c0:	8b cf                	mov    ecx,edi
1008f9c2:	8d 04 40             	lea    eax,[eax+eax*2]
1008f9c5:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1008f9ca:	8d 34 86             	lea    esi,[esi+eax*4]
1008f9cd:	8b 07                	mov    eax,DWORD PTR [edi]
1008f9cf:	56                   	push   esi
1008f9d0:	53                   	push   ebx
1008f9d1:	68 48 31 55 10       	push   0x10553148
1008f9d6:	68 48 2b 55 10       	push   0x10552b48
1008f9db:	ff 50 44             	call   DWORD PTR [eax+0x44]
1008f9de:	8b 47 44             	mov    eax,DWORD PTR [edi+0x44]
1008f9e1:	f2 0f 10 45 b4       	movsd  xmm0,QWORD PTR [ebp-0x4c]
1008f9e6:	8b 17                	mov    edx,DWORD PTR [edi]
1008f9e8:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1008f9ec:	8b 80 8c 00 00 00    	mov    eax,DWORD PTR [eax+0x8c]
1008f9f2:	51                   	push   ecx
1008f9f3:	8b cf                	mov    ecx,edi
1008f9f5:	8d 04 40             	lea    eax,[eax+eax*2]
1008f9f8:	8d 04 86             	lea    eax,[esi+eax*4]
1008f9fb:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1008fa00:	50                   	push   eax
1008fa01:	53                   	push   ebx
1008fa02:	68 48 3f 55 10       	push   0x10553f48
1008fa07:	68 48 39 55 10       	push   0x10553948
1008fa0c:	ff 52 44             	call   DWORD PTR [edx+0x44]
1008fa0f:	8b 4f 30             	mov    ecx,DWORD PTR [edi+0x30]
1008fa12:	8b 17                	mov    edx,DWORD PTR [edi]
1008fa14:	51                   	push   ecx
1008fa15:	0f b6 81 1c 03 00 00 	movzx  eax,BYTE PTR [ecx+0x31c]
1008fa1c:	66 0f 6e c0          	movd   xmm0,eax
1008fa20:	0f b6 81 40 0b 00 00 	movzx  eax,BYTE PTR [ecx+0xb40]
1008fa27:	8b cf                	mov    ecx,edi
1008fa29:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1008fa2c:	f3 0f 59 45 c8       	mulss  xmm0,DWORD PTR [ebp-0x38]
1008fa31:	0f 5a c8             	cvtps2pd xmm1,xmm0
1008fa34:	66 0f 6e c0          	movd   xmm0,eax
1008fa38:	f3 0f e6 c0          	cvtdq2pd xmm0,xmm0
1008fa3c:	f2 0f 59 45 bc       	mulsd  xmm0,QWORD PTR [ebp-0x44]
1008fa41:	f2 0f 58 c8          	addsd  xmm1,xmm0
1008fa45:	f2 0f 5e 0d e0 68 14 	divsd  xmm1,QWORD PTR ds:0x101468e0
1008fa4c:	10 
1008fa4d:	66 0f 5a c1          	cvtpd2ps xmm0,xmm1
1008fa51:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1008fa56:	68 48 39 55 10       	push   0x10553948
1008fa5b:	68 48 3f 55 10       	push   0x10553f48
1008fa60:	68 48 2b 55 10       	push   0x10552b48
1008fa65:	68 48 31 55 10       	push   0x10553148
1008fa6a:	ff 52 34             	call   DWORD PTR [edx+0x34]
1008fa6d:	8b 4f 30             	mov    ecx,DWORD PTR [edi+0x30]
1008fa70:	8b 17                	mov    edx,DWORD PTR [edi]
1008fa72:	51                   	push   ecx
1008fa73:	0f b6 81 1d 03 00 00 	movzx  eax,BYTE PTR [ecx+0x31d]
1008fa7a:	66 0f 6e c0          	movd   xmm0,eax
1008fa7e:	0f b6 81 41 0b 00 00 	movzx  eax,BYTE PTR [ecx+0xb41]
1008fa85:	8b cf                	mov    ecx,edi
1008fa87:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1008fa8a:	f3 0f 59 45 c8       	mulss  xmm0,DWORD PTR [ebp-0x38]
1008fa8f:	0f 5a c8             	cvtps2pd xmm1,xmm0
1008fa92:	66 0f 6e c0          	movd   xmm0,eax
1008fa96:	f3 0f e6 c0          	cvtdq2pd xmm0,xmm0
1008fa9a:	f2 0f 59 45 bc       	mulsd  xmm0,QWORD PTR [ebp-0x44]
1008fa9f:	f2 0f 58 c8          	addsd  xmm1,xmm0
1008faa3:	f2 0f 5e 0d e0 68 14 	divsd  xmm1,QWORD PTR ds:0x101468e0
1008faaa:	10 
1008faab:	66 0f 5a c1          	cvtpd2ps xmm0,xmm1
1008faaf:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1008fab4:	68 48 2b 55 10       	push   0x10552b48
1008fab9:	68 48 31 55 10       	push   0x10553148
1008fabe:	68 48 0f 55 10       	push   0x10550f48
1008fac3:	68 48 15 55 10       	push   0x10551548
1008fac8:	ff 52 34             	call   DWORD PTR [edx+0x34]
1008facb:	83 7f 18 00          	cmp    DWORD PTR [edi+0x18],0x0
1008facf:	0f 84 44 02 00 00    	je     0x1008fd19
1008fad5:	8b 57 30             	mov    edx,DWORD PTR [edi+0x30]
1008fad8:	f3 0f 10 82 14 0b 00 	movss  xmm0,DWORD PTR [edx+0xb14]
1008fadf:	00 
1008fae0:	0f 2e 05 ec cc 13 10 	ucomiss xmm0,DWORD PTR ds:0x1013ccec
1008fae7:	9f                   	lahf
1008fae8:	f6 c4 44             	test   ah,0x44
1008faeb:	0f 8b 28 02 00 00    	jnp    0x1008fd19
1008faf1:	0f 5a c0             	cvtps2pd xmm0,xmm0
1008faf4:	f2 0f 58 05 60 ee 13 	addsd  xmm0,QWORD PTR ds:0x1013ee60
1008fafb:	10 
1008fafc:	66 0f 2f 47 08       	comisd xmm0,QWORD PTR [edi+0x8]
1008fb01:	0f 86 12 02 00 00    	jbe    0x1008fd19
1008fb07:	8b 4f 44             	mov    ecx,DWORD PTR [edi+0x44]
1008fb0a:	8b 82 34 0b 00 00    	mov    eax,DWORD PTR [edx+0xb34]
1008fb10:	3b 81 a4 00 00 00    	cmp    eax,DWORD PTR [ecx+0xa4]
1008fb16:	0f 8d fd 01 00 00    	jge    0x1008fd19
1008fb1c:	8b 99 a8 00 00 00    	mov    ebx,DWORD PTR [ecx+0xa8]
1008fb22:	69 c0 b0 00 00 00    	imul   eax,eax,0xb0
1008fb28:	03 d8                	add    ebx,eax
1008fb2a:	8b 07                	mov    eax,DWORD PTR [edi]
1008fb2c:	03 d9                	add    ebx,ecx
1008fb2e:	8b cf                	mov    ecx,edi
1008fb30:	53                   	push   ebx
1008fb31:	ff 77 34             	push   DWORD PTR [edi+0x34]
1008fb34:	ff 50 10             	call   DWORD PTR [eax+0x10]
1008fb37:	8b 4f 30             	mov    ecx,DWORD PTR [edi+0x30]
1008fb3a:	8b f0                	mov    esi,eax
1008fb3c:	8b 17                	mov    edx,DWORD PTR [edi]
1008fb3e:	51                   	push   ecx
1008fb3f:	f3 0f 10 81 38 0b 00 	movss  xmm0,DWORD PTR [ecx+0xb38]
1008fb46:	00 
1008fb47:	8b cf                	mov    ecx,edi
1008fb49:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1008fb4e:	56                   	push   esi
1008fb4f:	53                   	push   ebx
1008fb50:	68 48 4d 55 10       	push   0x10554d48
1008fb55:	68 48 47 55 10       	push   0x10554748
1008fb5a:	ff 52 44             	call   DWORD PTR [edx+0x44]
1008fb5d:	83 7b 78 01          	cmp    DWORD PTR [ebx+0x78],0x1
1008fb61:	0f 8e 60 01 00 00    	jle    0x1008fcc7
1008fb67:	8b 47 44             	mov    eax,DWORD PTR [edi+0x44]
1008fb6a:	8b 17                	mov    edx,DWORD PTR [edi]
1008fb6c:	51                   	push   ecx
1008fb6d:	8b cf                	mov    ecx,edi
1008fb6f:	8b 80 8c 00 00 00    	mov    eax,DWORD PTR [eax+0x8c]
1008fb75:	8d 04 40             	lea    eax,[eax+eax*2]
1008fb78:	8d 34 86             	lea    esi,[esi+eax*4]
1008fb7b:	8b 47 30             	mov    eax,DWORD PTR [edi+0x30]
1008fb7e:	f3 0f 10 80 38 0b 00 	movss  xmm0,DWORD PTR [eax+0xb38]
1008fb85:	00 
1008fb86:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1008fb8b:	56                   	push   esi
1008fb8c:	53                   	push   ebx
1008fb8d:	68 48 23 55 10       	push   0x10552348
1008fb92:	68 48 1d 55 10       	push   0x10551d48
1008fb97:	ff 52 44             	call   DWORD PTR [edx+0x44]
1008fb9a:	8b 47 30             	mov    eax,DWORD PTR [edi+0x30]
1008fb9d:	8b 17                	mov    edx,DWORD PTR [edi]
1008fb9f:	51                   	push   ecx
1008fba0:	8b cf                	mov    ecx,edi
1008fba2:	0f b6 80 18 0b 00 00 	movzx  eax,BYTE PTR [eax+0xb18]
1008fba9:	66 0f 6e c0          	movd   xmm0,eax
1008fbad:	f3 0f e6 c0          	cvtdq2pd xmm0,xmm0
1008fbb1:	f2 0f 5e 05 e0 68 14 	divsd  xmm0,QWORD PTR ds:0x101468e0
1008fbb8:	10 
1008fbb9:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1008fbbd:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1008fbc2:	68 48 1d 55 10       	push   0x10551d48
1008fbc7:	68 48 23 55 10       	push   0x10552348
1008fbcc:	68 48 47 55 10       	push   0x10554748
1008fbd1:	68 48 4d 55 10       	push   0x10554d48
1008fbd6:	ff 52 34             	call   DWORD PTR [edx+0x34]
1008fbd9:	83 7b 78 04          	cmp    DWORD PTR [ebx+0x78],0x4
1008fbdd:	0f 85 e4 00 00 00    	jne    0x1008fcc7
1008fbe3:	8b 47 44             	mov    eax,DWORD PTR [edi+0x44]
1008fbe6:	8b 17                	mov    edx,DWORD PTR [edi]
1008fbe8:	51                   	push   ecx
1008fbe9:	8b cf                	mov    ecx,edi
1008fbeb:	8b 80 8c 00 00 00    	mov    eax,DWORD PTR [eax+0x8c]
1008fbf1:	8d 04 40             	lea    eax,[eax+eax*2]
1008fbf4:	8d 34 86             	lea    esi,[esi+eax*4]
1008fbf7:	8b 47 30             	mov    eax,DWORD PTR [edi+0x30]
1008fbfa:	f3 0f 10 80 38 0b 00 	movss  xmm0,DWORD PTR [eax+0xb38]
1008fc01:	00 
1008fc02:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1008fc07:	56                   	push   esi
1008fc08:	53                   	push   ebx
1008fc09:	68 48 31 55 10       	push   0x10553148
1008fc0e:	68 48 2b 55 10       	push   0x10552b48
1008fc13:	ff 52 44             	call   DWORD PTR [edx+0x44]
1008fc16:	8b 47 30             	mov    eax,DWORD PTR [edi+0x30]
1008fc19:	8b 17                	mov    edx,DWORD PTR [edi]
1008fc1b:	51                   	push   ecx
1008fc1c:	8b cf                	mov    ecx,edi
1008fc1e:	f3 0f 10 80 38 0b 00 	movss  xmm0,DWORD PTR [eax+0xb38]
1008fc25:	00 
1008fc26:	8b 47 44             	mov    eax,DWORD PTR [edi+0x44]
1008fc29:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1008fc2e:	8b 80 8c 00 00 00    	mov    eax,DWORD PTR [eax+0x8c]
1008fc34:	8d 04 40             	lea    eax,[eax+eax*2]
1008fc37:	8d 04 86             	lea    eax,[esi+eax*4]
1008fc3a:	50                   	push   eax
1008fc3b:	53                   	push   ebx
1008fc3c:	68 48 3f 55 10       	push   0x10553f48
1008fc41:	68 48 39 55 10       	push   0x10553948
1008fc46:	ff 52 44             	call   DWORD PTR [edx+0x44]
1008fc49:	8b 47 30             	mov    eax,DWORD PTR [edi+0x30]
1008fc4c:	8b 17                	mov    edx,DWORD PTR [edi]
1008fc4e:	51                   	push   ecx
1008fc4f:	8b cf                	mov    ecx,edi
1008fc51:	0f b6 80 18 0b 00 00 	movzx  eax,BYTE PTR [eax+0xb18]
1008fc58:	66 0f 6e c0          	movd   xmm0,eax
1008fc5c:	f3 0f e6 c0          	cvtdq2pd xmm0,xmm0
1008fc60:	f2 0f 5e 05 e0 68 14 	divsd  xmm0,QWORD PTR ds:0x101468e0
1008fc67:	10 
1008fc68:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1008fc6c:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1008fc71:	68 48 39 55 10       	push   0x10553948
1008fc76:	68 48 3f 55 10       	push   0x10553f48
1008fc7b:	68 48 2b 55 10       	push   0x10552b48
1008fc80:	68 48 31 55 10       	push   0x10553148
1008fc85:	ff 52 34             	call   DWORD PTR [edx+0x34]
1008fc88:	8b 47 30             	mov    eax,DWORD PTR [edi+0x30]
1008fc8b:	8b 17                	mov    edx,DWORD PTR [edi]
1008fc8d:	51                   	push   ecx
1008fc8e:	8b cf                	mov    ecx,edi
1008fc90:	0f b6 80 19 0b 00 00 	movzx  eax,BYTE PTR [eax+0xb19]
1008fc97:	66 0f 6e c0          	movd   xmm0,eax
1008fc9b:	f3 0f e6 c0          	cvtdq2pd xmm0,xmm0
1008fc9f:	f2 0f 5e 05 e0 68 14 	divsd  xmm0,QWORD PTR ds:0x101468e0
1008fca6:	10 
1008fca7:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1008fcab:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1008fcb0:	68 48 2b 55 10       	push   0x10552b48
1008fcb5:	68 48 31 55 10       	push   0x10553148
1008fcba:	68 48 47 55 10       	push   0x10554748
1008fcbf:	68 48 4d 55 10       	push   0x10554d48
1008fcc4:	ff 52 34             	call   DWORD PTR [edx+0x34]
1008fcc7:	8b 47 30             	mov    eax,DWORD PTR [edi+0x30]
1008fcca:	f2 0f 10 4f 08       	movsd  xmm1,QWORD PTR [edi+0x8]
1008fccf:	8b 17                	mov    edx,DWORD PTR [edi]
1008fcd1:	51                   	push   ecx
1008fcd2:	f3 0f 10 80 14 0b 00 	movss  xmm0,DWORD PTR [eax+0xb14]
1008fcd9:	00 
1008fcda:	8b cf                	mov    ecx,edi
1008fcdc:	0f 5a c0             	cvtps2pd xmm0,xmm0
1008fcdf:	f2 0f 5c c8          	subsd  xmm1,xmm0
1008fce3:	f2 0f 10 05 c0 ee 13 	movsd  xmm0,QWORD PTR ds:0x1013eec0
1008fcea:	10 
1008fceb:	f2 0f 5e 0d 60 ee 13 	divsd  xmm1,QWORD PTR ds:0x1013ee60
1008fcf2:	10 
1008fcf3:	f2 0f 5c c1          	subsd  xmm0,xmm1
1008fcf7:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1008fcfb:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1008fd00:	68 48 47 55 10       	push   0x10554748
1008fd05:	68 48 4d 55 10       	push   0x10554d48
1008fd0a:	68 48 0f 55 10       	push   0x10550f48
1008fd0f:	68 48 15 55 10       	push   0x10551548
1008fd14:	ff 52 34             	call   DWORD PTR [edx+0x34]
1008fd17:	eb 14                	jmp    0x1008fd2d
1008fd19:	f2 0f 10 45 b4       	movsd  xmm0,QWORD PTR [ebp-0x4c]
1008fd1e:	8b 47 30             	mov    eax,DWORD PTR [edi+0x30]
1008fd21:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1008fd25:	f3 0f 11 80 38 0b 00 	movss  DWORD PTR [eax+0xb38],xmm0
1008fd2c:	00 
1008fd2d:	8b 47 44             	mov    eax,DWORD PTR [edi+0x44]
1008fd30:	8b f0                	mov    esi,eax
1008fd32:	8b 4f 38             	mov    ecx,DWORD PTR [edi+0x38]
1008fd35:	8b 98 90 00 00 00    	mov    ebx,DWORD PTR [eax+0x90]
1008fd3b:	03 d8                	add    ebx,eax
1008fd3d:	89 5d b8             	mov    DWORD PTR [ebp-0x48],ebx
1008fd40:	85 c9                	test   ecx,ecx
1008fd42:	0f 84 07 01 00 00    	je     0x1008fe4f
1008fd48:	8b 91 7c 01 00 00    	mov    edx,DWORD PTR [ecx+0x17c]
1008fd4e:	85 d2                	test   edx,edx
1008fd50:	0f 84 f9 00 00 00    	je     0x1008fe4f
1008fd56:	3b 90 a4 00 00 00    	cmp    edx,DWORD PTR [eax+0xa4]
1008fd5c:	7c 10                	jl     0x1008fd6e
1008fd5e:	c7 81 7c 01 00 00 00 	mov    DWORD PTR [ecx+0x17c],0x0
1008fd65:	00 00 00 
1008fd68:	8b 4f 38             	mov    ecx,DWORD PTR [edi+0x38]
1008fd6b:	8b 47 44             	mov    eax,DWORD PTR [edi+0x44]
1008fd6e:	69 b1 7c 01 00 00 b0 	imul   esi,DWORD PTR [ecx+0x17c],0xb0
1008fd75:	00 00 00 
1008fd78:	8b cf                	mov    ecx,edi
1008fd7a:	03 b0 a8 00 00 00    	add    esi,DWORD PTR [eax+0xa8]
1008fd80:	03 f0                	add    esi,eax
1008fd82:	8b 07                	mov    eax,DWORD PTR [edi]
1008fd84:	56                   	push   esi
1008fd85:	ff 77 34             	push   DWORD PTR [edi+0x34]
1008fd88:	ff 50 10             	call   DWORD PTR [eax+0x10]
1008fd8b:	8b 4f 38             	mov    ecx,DWORD PTR [edi+0x38]
1008fd8e:	8b 17                	mov    edx,DWORD PTR [edi]
1008fd90:	51                   	push   ecx
1008fd91:	f3 0f 10 81 80 01 00 	movss  xmm0,DWORD PTR [ecx+0x180]
1008fd98:	00 
1008fd99:	8b cf                	mov    ecx,edi
1008fd9b:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1008fda0:	50                   	push   eax
1008fda1:	56                   	push   esi
1008fda2:	68 48 23 55 10       	push   0x10552348
1008fda7:	68 48 1d 55 10       	push   0x10551d48
1008fdac:	ff 52 44             	call   DWORD PTR [edx+0x44]
1008fdaf:	8b 77 44             	mov    esi,DWORD PTR [edi+0x44]
1008fdb2:	c7 45 c8 00 00 00 00 	mov    DWORD PTR [ebp-0x38],0x0
1008fdb9:	83 be 8c 00 00 00 00 	cmp    DWORD PTR [esi+0x8c],0x0
1008fdc0:	0f 8e 89 00 00 00    	jle    0x1008fe4f
1008fdc6:	8b c3                	mov    eax,ebx
1008fdc8:	33 db                	xor    ebx,ebx
1008fdca:	89 45 c4             	mov    DWORD PTR [ebp-0x3c],eax
1008fdcd:	89 5d c0             	mov    DWORD PTR [ebp-0x40],ebx
1008fdd0:	b9 84 16 15 10       	mov    ecx,0x10151684
1008fdd5:	8a 10                	mov    dl,BYTE PTR [eax]
1008fdd7:	3a 11                	cmp    dl,BYTE PTR [ecx]
1008fdd9:	75 1a                	jne    0x1008fdf5
1008fddb:	84 d2                	test   dl,dl
1008fddd:	74 12                	je     0x1008fdf1
1008fddf:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
1008fde2:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
1008fde5:	75 0e                	jne    0x1008fdf5
1008fde7:	83 c0 02             	add    eax,0x2
1008fdea:	83 c1 02             	add    ecx,0x2
1008fded:	84 d2                	test   dl,dl
1008fdef:	75 e4                	jne    0x1008fdd5
1008fdf1:	33 c0                	xor    eax,eax
1008fdf3:	eb 05                	jmp    0x1008fdfa
1008fdf5:	1b c0                	sbb    eax,eax
1008fdf7:	83 c8 01             	or     eax,0x1
1008fdfa:	85 c0                	test   eax,eax
1008fdfc:	74 51                	je     0x1008fe4f
1008fdfe:	8b 55 c0             	mov    edx,DWORD PTR [ebp-0x40]
1008fe01:	f3 0f 7e 83 48 1d 55 	movq   xmm0,QWORD PTR [ebx+0x10551d48]
1008fe08:	10 
1008fe09:	8b 83 50 1d 55 10    	mov    eax,DWORD PTR [ebx+0x10551d50]
1008fe0f:	8b 4d c8             	mov    ecx,DWORD PTR [ebp-0x38]
1008fe12:	66 0f d6 83 48 0f 55 	movq   QWORD PTR [ebx+0x10550f48],xmm0
1008fe19:	10 
1008fe1a:	41                   	inc    ecx
1008fe1b:	0f 10 82 48 23 55 10 	movups xmm0,XMMWORD PTR [edx+0x10552348]
1008fe22:	89 83 50 0f 55 10    	mov    DWORD PTR [ebx+0x10550f50],eax
1008fe28:	83 c3 0c             	add    ebx,0xc
1008fe2b:	8b 45 c4             	mov    eax,DWORD PTR [ebp-0x3c]
1008fe2e:	0f 11 82 48 15 55 10 	movups XMMWORD PTR [edx+0x10551548],xmm0
1008fe35:	8b 77 44             	mov    esi,DWORD PTR [edi+0x44]
1008fe38:	83 c0 70             	add    eax,0x70
1008fe3b:	83 c2 10             	add    edx,0x10
1008fe3e:	89 4d c8             	mov    DWORD PTR [ebp-0x38],ecx
1008fe41:	89 45 c4             	mov    DWORD PTR [ebp-0x3c],eax
1008fe44:	89 55 c0             	mov    DWORD PTR [ebp-0x40],edx
1008fe47:	3b 8e 8c 00 00 00    	cmp    ecx,DWORD PTR [esi+0x8c]
1008fe4d:	7c 81                	jl     0x1008fdd0
1008fe4f:	83 be 8c 00 00 00 00 	cmp    DWORD PTR [esi+0x8c],0x0
1008fe56:	c7 45 c0 00 00 00 00 	mov    DWORD PTR [ebp-0x40],0x0
1008fe5d:	0f 8e 33 01 00 00    	jle    0x1008ff96
1008fe63:	8b 45 b8             	mov    eax,DWORD PTR [ebp-0x48]
1008fe66:	33 f6                	xor    esi,esi
1008fe68:	ba 48 15 55 10       	mov    edx,0x10551548
1008fe6d:	83 c0 20             	add    eax,0x20
1008fe70:	bb 4c 0f 55 10       	mov    ebx,0x10550f4c
1008fe75:	89 55 c4             	mov    DWORD PTR [ebp-0x3c],edx
1008fe78:	89 45 c8             	mov    DWORD PTR [ebp-0x38],eax
1008fe7b:	0f 1f 44 00 00       	nop    DWORD PTR [eax+eax*1+0x0]
1008fe80:	8d 45 cc             	lea    eax,[ebp-0x34]
1008fe83:	50                   	push   eax
1008fe84:	52                   	push   edx
1008fe85:	e8 36 13 00 00       	call   0x100911c0
1008fe8a:	f3 0f 10 43 fc       	movss  xmm0,DWORD PTR [ebx-0x4]
1008fe8f:	83 c4 08             	add    esp,0x8
1008fe92:	8b 45 c8             	mov    eax,DWORD PTR [ebp-0x38]
1008fe95:	f3 0f 11 45 d8       	movss  DWORD PTR [ebp-0x28],xmm0
1008fe9a:	f3 0f 10 03          	movss  xmm0,DWORD PTR [ebx]
1008fe9e:	f3 0f 11 45 e8       	movss  DWORD PTR [ebp-0x18],xmm0
1008fea3:	f3 0f 10 43 04       	movss  xmm0,DWORD PTR [ebx+0x4]
1008fea8:	f3 0f 11 45 f8       	movss  DWORD PTR [ebp-0x8],xmm0
1008fead:	8b 10                	mov    edx,DWORD PTR [eax]
1008feaf:	83 fa ff             	cmp    edx,0xffffffff
1008feb2:	75 79                	jne    0x1008ff2d
1008feb4:	ff 15 50 58 54 10    	call   DWORD PTR ds:0x10545850
1008feba:	8b 8f a8 40 00 00    	mov    ecx,DWORD PTR [edi+0x40a8]
1008fec0:	03 ce                	add    ecx,esi
1008fec2:	85 c0                	test   eax,eax
1008fec4:	51                   	push   ecx
1008fec5:	8d 45 cc             	lea    eax,[ebp-0x34]
1008fec8:	50                   	push   eax
1008fec9:	74 27                	je     0x1008fef2
1008fecb:	ff b7 a0 40 00 00    	push   DWORD PTR [edi+0x40a0]
1008fed1:	e8 3a 10 00 00       	call   0x10090f10
1008fed6:	8b 87 ac 40 00 00    	mov    eax,DWORD PTR [edi+0x40ac]
1008fedc:	03 c6                	add    eax,esi
1008fede:	50                   	push   eax
1008fedf:	8b 87 a8 40 00 00    	mov    eax,DWORD PTR [edi+0x40a8]
1008fee5:	03 c6                	add    eax,esi
1008fee7:	50                   	push   eax
1008fee8:	e8 a3 12 00 00       	call   0x10091190
1008feed:	83 c4 14             	add    esp,0x14
1008fef0:	eb 26                	jmp    0x1008ff18
1008fef2:	ff b7 a4 40 00 00    	push   DWORD PTR [edi+0x40a4]
1008fef8:	e8 13 10 00 00       	call   0x10090f10
1008fefd:	8b 87 ac 40 00 00    	mov    eax,DWORD PTR [edi+0x40ac]
1008ff03:	03 c6                	add    eax,esi
1008ff05:	50                   	push   eax
1008ff06:	8d 45 cc             	lea    eax,[ebp-0x34]
1008ff09:	50                   	push   eax
1008ff0a:	ff b7 a0 40 00 00    	push   DWORD PTR [edi+0x40a0]
1008ff10:	e8 fb 0f 00 00       	call   0x10090f10
1008ff15:	83 c4 18             	add    esp,0x18
1008ff18:	8b 87 a8 40 00 00    	mov    eax,DWORD PTR [edi+0x40a8]
1008ff1e:	8b cf                	mov    ecx,edi
1008ff20:	8b 17                	mov    edx,DWORD PTR [edi]
1008ff22:	03 c6                	add    eax,esi
1008ff24:	50                   	push   eax
1008ff25:	ff 77 30             	push   DWORD PTR [edi+0x30]
1008ff28:	ff 52 30             	call   DWORD PTR [edx+0x30]
1008ff2b:	eb 40                	jmp    0x1008ff6d
1008ff2d:	8b 8f a8 40 00 00    	mov    ecx,DWORD PTR [edi+0x40a8]
1008ff33:	8d 04 0e             	lea    eax,[esi+ecx*1]
1008ff36:	50                   	push   eax
1008ff37:	8d 45 cc             	lea    eax,[ebp-0x34]
1008ff3a:	50                   	push   eax
1008ff3b:	8d 04 52             	lea    eax,[edx+edx*2]
1008ff3e:	c1 e0 04             	shl    eax,0x4
1008ff41:	03 c1                	add    eax,ecx
1008ff43:	50                   	push   eax
1008ff44:	e8 c7 0f 00 00       	call   0x10090f10
1008ff49:	8b 8f ac 40 00 00    	mov    ecx,DWORD PTR [edi+0x40ac]
1008ff4f:	8d 04 0e             	lea    eax,[esi+ecx*1]
1008ff52:	50                   	push   eax
1008ff53:	8d 45 cc             	lea    eax,[ebp-0x34]
1008ff56:	50                   	push   eax
1008ff57:	8b 45 c8             	mov    eax,DWORD PTR [ebp-0x38]
1008ff5a:	8b 00                	mov    eax,DWORD PTR [eax]
1008ff5c:	8d 04 40             	lea    eax,[eax+eax*2]
1008ff5f:	c1 e0 04             	shl    eax,0x4
1008ff62:	03 c1                	add    eax,ecx
1008ff64:	50                   	push   eax
1008ff65:	e8 a6 0f 00 00       	call   0x10090f10
1008ff6a:	83 c4 18             	add    esp,0x18
1008ff6d:	8b 4d c0             	mov    ecx,DWORD PTR [ebp-0x40]
1008ff70:	83 c3 0c             	add    ebx,0xc
1008ff73:	8b 47 44             	mov    eax,DWORD PTR [edi+0x44]
1008ff76:	41                   	inc    ecx
1008ff77:	8b 55 c4             	mov    edx,DWORD PTR [ebp-0x3c]
1008ff7a:	83 c6 30             	add    esi,0x30
1008ff7d:	83 45 c8 70          	add    DWORD PTR [ebp-0x38],0x70
1008ff81:	83 c2 10             	add    edx,0x10
1008ff84:	89 4d c0             	mov    DWORD PTR [ebp-0x40],ecx
1008ff87:	89 55 c4             	mov    DWORD PTR [ebp-0x3c],edx
1008ff8a:	3b 88 8c 00 00 00    	cmp    ecx,DWORD PTR [eax+0x8c]
1008ff90:	0f 8c ea fe ff ff    	jl     0x1008fe80
1008ff96:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
1008ff99:	5f                   	pop    edi
1008ff9a:	5e                   	pop    esi
1008ff9b:	33 cd                	xor    ecx,ebp
1008ff9d:	5b                   	pop    ebx
1008ff9e:	e8 1d 43 02 00       	call   0x100b42c0
1008ffa3:	8b e5                	mov    esp,ebp
1008ffa5:	5d                   	pop    ebp
1008ffa6:	c3                   	ret
