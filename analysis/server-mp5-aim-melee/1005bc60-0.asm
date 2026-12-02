
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1005bc60 <.text+0x5ac60>:
1005bc60:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005bc65:	56                   	push   esi
1005bc66:	8b f1                	mov    esi,ecx
1005bc68:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
1005bc6c:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
1005bc73:	00 
1005bc74:	0f 2f c1             	comiss xmm0,xmm1
1005bc77:	0f 87 a2 00 00 00    	ja     0x1005bd1f
1005bc7d:	f3 0f 10 86 d0 01 00 	movss  xmm0,DWORD PTR [esi+0x1d0]
1005bc84:	00 
1005bc85:	0f 2f c1             	comiss xmm0,xmm1
1005bc88:	0f 87 91 00 00 00    	ja     0x1005bd1f
1005bc8e:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
1005bc95:	0f 85 84 00 00 00    	jne    0x1005bd1f
1005bc9b:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
1005bca2:	75 7b                	jne    0x1005bd1f
1005bca4:	80 be 78 01 00 00 00 	cmp    BYTE PTR [esi+0x178],0x0
1005bcab:	75 72                	jne    0x1005bd1f
1005bcad:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1005bcb3:	51                   	push   ecx
1005bcb4:	c7 04 24 9a 99 99 3e 	mov    DWORD PTR [esp],0x3e99999a
1005bcbb:	8b 01                	mov    eax,DWORD PTR [ecx]
1005bcbd:	ff 50 08             	call   DWORD PTR [eax+0x8]
1005bcc0:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1005bcc6:	6a 00                	push   0x0
1005bcc8:	68 d8 44 1b 10       	push   0x101b44d8
1005bccd:	c7 40 78 90 97 0f 10 	mov    DWORD PTR [eax+0x78],0x100f9790
1005bcd4:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1005bcda:	e8 61 e5 08 00       	call   0x100ea240
1005bcdf:	8b 06                	mov    eax,DWORD PTR [esi]
1005bce1:	8b ce                	mov    ecx,esi
1005bce3:	6a 00                	push   0x0
1005bce5:	6a 01                	push   0x1
1005bce7:	6a 12                	push   0x12
1005bce9:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1005bcef:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005bcf4:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1005bcf8:	0f 5a c0             	cvtps2pd xmm0,xmm0
1005bcfb:	f2 0f 58 05 80 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e80
1005bd02:	10 
1005bd03:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1005bd07:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
1005bd0e:	00 
1005bd0f:	f3 0f 11 86 d0 01 00 	movss  DWORD PTR [esi+0x1d0],xmm0
1005bd16:	00 
1005bd17:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
1005bd1e:	00 
1005bd1f:	5e                   	pop    esi
1005bd20:	c3                   	ret
