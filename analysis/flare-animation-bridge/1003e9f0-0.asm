
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1003e9f0 <.text+0x3d9f0>:
1003e9f0:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003e9f5:	56                   	push   esi
1003e9f6:	8b f1                	mov    esi,ecx
1003e9f8:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
1003e9fc:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
1003ea03:	00 
1003ea04:	0f 2f c1             	comiss xmm0,xmm1
1003ea07:	0f 87 f3 00 00 00    	ja     0x1003eb00
1003ea0d:	f3 0f 10 86 d0 01 00 	movss  xmm0,DWORD PTR [esi+0x1d0]
1003ea14:	00 
1003ea15:	0f 2f c1             	comiss xmm0,xmm1
1003ea18:	0f 87 e2 00 00 00    	ja     0x1003eb00
1003ea1e:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
1003ea25:	0f 85 d5 00 00 00    	jne    0x1003eb00
1003ea2b:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
1003ea32:	0f 85 c8 00 00 00    	jne    0x1003eb00
1003ea38:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003ea3b:	8b 16                	mov    edx,DWORD PTR [esi]
1003ea3d:	83 b8 48 02 00 00 00 	cmp    DWORD PTR [eax+0x248],0x0
1003ea44:	7e 68                	jle    0x1003eaae
1003ea46:	6a 00                	push   0x0
1003ea48:	6a 01                	push   0x1
1003ea4a:	6a 07                	push   0x7
1003ea4c:	ff 92 98 01 00 00    	call   DWORD PTR [edx+0x198]
1003ea52:	8b 06                	mov    eax,DWORD PTR [esi]
1003ea54:	51                   	push   ecx
1003ea55:	8b ce                	mov    ecx,esi
1003ea57:	c7 04 24 66 66 66 3f 	mov    DWORD PTR [esp],0x3f666666
1003ea5e:	ff 50 08             	call   DWORD PTR [eax+0x8]
1003ea61:	c7 46 78 10 f1 03 10 	mov    DWORD PTR [esi+0x78],0x1003f110
1003ea68:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003ea6d:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003ea71:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003ea77:	0f 5a c0             	cvtps2pd xmm0,xmm0
1003ea7a:	c6 86 f8 01 00 00 01 	mov    BYTE PTR [esi+0x1f8],0x1
1003ea81:	f2 0f 58 05 88 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e88
1003ea88:	10 
1003ea89:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1003ea8d:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
1003ea94:	00 
1003ea95:	f3 0f 11 86 d0 01 00 	movss  DWORD PTR [esi+0x1d0],xmm0
1003ea9c:	00 
1003ea9d:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
1003eaa4:	00 
1003eaa5:	83 a0 d0 05 00 00 ef 	and    DWORD PTR [eax+0x5d0],0xffffffef
1003eaac:	5e                   	pop    esi
1003eaad:	c3                   	ret
1003eaae:	51                   	push   ecx
1003eaaf:	c7 04 24 f6 28 5c 3f 	mov    DWORD PTR [esp],0x3f5c28f6
1003eab6:	ff 52 08             	call   DWORD PTR [edx+0x8]
1003eab9:	8b 06                	mov    eax,DWORD PTR [esi]
1003eabb:	8b ce                	mov    ecx,esi
1003eabd:	6a 00                	push   0x0
1003eabf:	6a 01                	push   0x1
1003eac1:	6a 03                	push   0x3
1003eac3:	c7 46 78 10 dd 03 10 	mov    DWORD PTR [esi+0x78],0x1003dd10
1003eaca:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1003ead0:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003ead5:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003ead9:	0f 5a c0             	cvtps2pd xmm0,xmm0
1003eadc:	f2 0f 58 05 88 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e88
1003eae3:	10 
1003eae4:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1003eae8:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
1003eaef:	00 
1003eaf0:	f3 0f 11 86 d0 01 00 	movss  DWORD PTR [esi+0x1d0],xmm0
1003eaf7:	00 
1003eaf8:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
1003eaff:	00 
1003eb00:	5e                   	pop    esi
1003eb01:	c3                   	ret
