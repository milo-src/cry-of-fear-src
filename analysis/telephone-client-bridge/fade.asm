
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

10033aa0 <.text+0x32aa0>:
10033aa0:	56                   	push   esi
10033aa1:	57                   	push   edi
10033aa2:	8b f9                	mov    edi,ecx
10033aa4:	0f 57 d2             	xorps  xmm2,xmm2
10033aa7:	f3 0f 10 87 c8 00 00 	movss  xmm0,DWORD PTR [edi+0xc8]
10033aae:	00 
10033aaf:	0f 2f c2             	comiss xmm0,xmm2
10033ab2:	76 23                	jbe    0x10033ad7
10033ab4:	0f 5a c8             	cvtps2pd xmm1,xmm0
10033ab7:	f2 0f 10 05 b8 d1 18 	movsd  xmm0,QWORD PTR ds:0x1018d1b8
10033abe:	10 
10033abf:	f2 0f 59 05 58 4a 14 	mulsd  xmm0,QWORD PTR ds:0x10144a58
10033ac6:	10 
10033ac7:	f2 0f 5c c8          	subsd  xmm1,xmm0
10033acb:	66 0f 5a c1          	cvtpd2ps xmm0,xmm1
10033acf:	f3 0f 11 87 c8 00 00 	movss  DWORD PTR [edi+0xc8],xmm0
10033ad6:	00 
10033ad7:	0f 2f d0             	comiss xmm2,xmm0
10033ada:	76 0d                	jbe    0x10033ae9
10033adc:	c7 87 c8 00 00 00 00 	mov    DWORD PTR [edi+0xc8],0x0
10033ae3:	00 00 00 
10033ae6:	0f 57 c0             	xorps  xmm0,xmm0
10033ae9:	8b b7 ec 00 00 00    	mov    esi,DWORD PTR [edi+0xec]
10033aef:	83 ec 0c             	sub    esp,0xc
10033af2:	f3 0f 2c c0          	cvttss2si eax,xmm0
10033af6:	8b cc                	mov    ecx,esp
10033af8:	50                   	push   eax
10033af9:	68 ff 00 00 00       	push   0xff
10033afe:	68 ff 00 00 00       	push   0xff
10033b03:	68 ff 00 00 00       	push   0xff
10033b08:	e8 83 fd 07 00       	call   0x100b3890
10033b0d:	8b 06                	mov    eax,DWORD PTR [esi]
10033b0f:	8b ce                	mov    ecx,esi
10033b11:	ff 50 0c             	call   DWORD PTR [eax+0xc]
10033b14:	f3 0f 2c 87 c8 00 00 	cvttss2si eax,DWORD PTR [edi+0xc8]
10033b1b:	00 
10033b1c:	b9 80 00 00 00       	mov    ecx,0x80
10033b21:	3b c1                	cmp    eax,ecx
10033b23:	0f 4c c1             	cmovl  eax,ecx
10033b26:	83 ec 0c             	sub    esp,0xc
10033b29:	8b cc                	mov    ecx,esp
10033b2b:	50                   	push   eax
10033b2c:	6a 00                	push   0x0
10033b2e:	6a 00                	push   0x0
10033b30:	6a 00                	push   0x0
10033b32:	e8 59 fd 07 00       	call   0x100b3890
10033b37:	8b 07                	mov    eax,DWORD PTR [edi]
10033b39:	8b cf                	mov    ecx,edi
10033b3b:	ff 90 28 01 00 00    	call   DWORD PTR [eax+0x128]
10033b41:	5f                   	pop    edi
10033b42:	5e                   	pop    esi
10033b43:	c3                   	ret
