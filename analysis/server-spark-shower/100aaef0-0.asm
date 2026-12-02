
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100aaef0 <.text+0xa9ef0>:
100aaef0:	56                   	push   esi
100aaef1:	8b f1                	mov    esi,ecx
100aaef3:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100aaef6:	83 c0 08             	add    eax,0x8
100aaef9:	50                   	push   eax
100aaefa:	e8 91 f3 06 00       	call   0x1011a290
100aaeff:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100aaf02:	83 c4 04             	add    esp,0x4
100aaf05:	f3 0f 10 80 fc 01 00 	movss  xmm0,DWORD PTR [eax+0x1fc]
100aaf0c:	00 
100aaf0d:	0f 5a c0             	cvtps2pd xmm0,xmm0
100aaf10:	f2 0f 5c 05 f8 1d 1a 	subsd  xmm0,QWORD PTR ds:0x101a1df8
100aaf17:	10 
100aaf18:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
100aaf1c:	f3 0f 11 80 fc 01 00 	movss  DWORD PTR [eax+0x1fc],xmm0
100aaf23:	00 
100aaf24:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100aaf27:	f3 0f 10 80 fc 01 00 	movss  xmm0,DWORD PTR [eax+0x1fc]
100aaf2e:	00 
100aaf2f:	0f 2f 05 70 13 1a 10 	comiss xmm0,DWORD PTR ds:0x101a1370
100aaf36:	76 1e                	jbe    0x100aaf56
100aaf38:	8b 06                	mov    eax,DWORD PTR [esi]
100aaf3a:	51                   	push   ecx
100aaf3b:	8b ce                	mov    ecx,esi
100aaf3d:	c7 04 24 cd cc cc 3d 	mov    DWORD PTR [esp],0x3dcccccd
100aaf44:	ff 50 08             	call   DWORD PTR [eax+0x8]
100aaf47:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100aaf4a:	5e                   	pop    esi
100aaf4b:	81 a0 a8 01 00 00 ff 	and    DWORD PTR [eax+0x1a8],0xfffffdff
100aaf52:	fd ff ff 
100aaf55:	c3                   	ret
100aaf56:	56                   	push   esi
100aaf57:	e8 a4 e9 06 00       	call   0x10119900
100aaf5c:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100aaf5f:	83 c4 04             	add    esp,0x4
100aaf62:	81 a0 a8 01 00 00 ff 	and    DWORD PTR [eax+0x1a8],0xfffffdff
100aaf69:	fd ff ff 
100aaf6c:	5e                   	pop    esi
100aaf6d:	c3                   	ret
