
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100716e0 <.text+0x706e0>:
100716e0:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100716e5:	56                   	push   esi
100716e6:	8b f1                	mov    esi,ecx
100716e8:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
100716ef:	00 
100716f0:	0f 2f 00             	comiss xmm0,DWORD PTR [eax]
100716f3:	0f 87 a0 00 00 00    	ja     0x10071799
100716f9:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
100716ff:	f3 0f 10 05 d8 1e 1a 	movss  xmm0,DWORD PTR ds:0x101a1ed8
10071706:	10 
10071707:	0f 2f 81 f0 21 00 00 	comiss xmm0,DWORD PTR [ecx+0x21f0]
1007170e:	0f 87 85 00 00 00    	ja     0x10071799
10071714:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
1007171b:	75 7c                	jne    0x10071799
1007171d:	6a 00                	push   0x0
1007171f:	68 50 9b 1b 10       	push   0x101b9b50
10071724:	e8 17 8b 07 00       	call   0x100ea240
10071729:	8b 06                	mov    eax,DWORD PTR [esi]
1007172b:	8b ce                	mov    ecx,esi
1007172d:	6a 00                	push   0x0
1007172f:	6a 01                	push   0x1
10071731:	6a 01                	push   0x1
10071733:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10071739:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1007173f:	51                   	push   ecx
10071740:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10071747:	8b 01                	mov    eax,DWORD PTR [ecx]
10071749:	ff 50 08             	call   DWORD PTR [eax+0x8]
1007174c:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10071752:	c7 40 78 a0 7d 0e 10 	mov    DWORD PTR [eax+0x78],0x100e7da0
10071759:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007175e:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10071762:	0f 5a c0             	cvtps2pd xmm0,xmm0
10071765:	f2 0f 58 05 68 9b 1b 	addsd  xmm0,QWORD PTR ds:0x101b9b68
1007176c:	10 
1007176d:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10071771:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
10071778:	00 
10071779:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007177e:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10071782:	0f 5a c0             	cvtps2pd xmm0,xmm0
10071785:	f2 0f 58 05 68 9b 1b 	addsd  xmm0,QWORD PTR ds:0x101b9b68
1007178c:	10 
1007178d:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10071791:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
10071798:	00 
10071799:	5e                   	pop    esi
1007179a:	c3                   	ret
