
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1003c7f0 <.text+0x3b7f0>:
1003c7f0:	56                   	push   esi
1003c7f1:	8b f1                	mov    esi,ecx
1003c7f3:	83 be e4 01 00 00 00 	cmp    DWORD PTR [esi+0x1e4],0x0
1003c7fa:	74 4b                	je     0x1003c847
1003c7fc:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003c802:	6a 01                	push   0x1
1003c804:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1003c807:	c7 80 64 01 00 00 00 	mov    DWORD PTR [eax+0x164],0x0
1003c80e:	00 00 00 
1003c811:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1003c817:	8b 01                	mov    eax,DWORD PTR [ecx]
1003c819:	ff 71 04             	push   DWORD PTR [ecx+0x4]
1003c81c:	ff 50 6c             	call   DWORD PTR [eax+0x6c]
1003c81f:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1003c825:	6a 01                	push   0x1
1003c827:	51                   	push   ecx
1003c828:	83 ec 0c             	sub    esp,0xc
1003c82b:	8b 01                	mov    eax,DWORD PTR [ecx]
1003c82d:	54                   	push   esp
1003c82e:	ff 90 04 01 00 00    	call   DWORD PTR [eax+0x104]
1003c834:	6a 01                	push   0x1
1003c836:	6a 00                	push   0x0
1003c838:	68 34 eb 1a 10       	push   0x101aeb34
1003c83d:	e8 fe a1 0d 00       	call   0x10116a40
1003c842:	83 c4 20             	add    esp,0x20
1003c845:	5e                   	pop    esi
1003c846:	c3                   	ret
1003c847:	8b 06                	mov    eax,DWORD PTR [esi]
1003c849:	ff 90 90 01 00 00    	call   DWORD PTR [eax+0x190]
1003c84f:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003c854:	8b ce                	mov    ecx,esi
1003c856:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003c85a:	8b 06                	mov    eax,DWORD PTR [esi]
1003c85c:	0f 5a c0             	cvtps2pd xmm0,xmm0
1003c85f:	f2 0f 58 05 18 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e18
1003c866:	10 
1003c867:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1003c86b:	f3 0f 11 86 b0 01 00 	movss  DWORD PTR [esi+0x1b0],xmm0
1003c872:	00 
1003c873:	5e                   	pop    esi
1003c874:	ff a0 7c 01 00 00    	jmp    DWORD PTR [eax+0x17c]
