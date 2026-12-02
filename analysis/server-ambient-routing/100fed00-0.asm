
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100fed00 <.text+0xfdd00>:
100fed00:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100fed05:	56                   	push   esi
100fed06:	8b f1                	mov    esi,ecx
100fed08:	57                   	push   edi
100fed09:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
100fed0c:	8b ba d8 01 00 00    	mov    edi,DWORD PTR [edx+0x1d8]
100fed12:	03 b8 98 00 00 00    	add    edi,DWORD PTR [eax+0x98]
100fed18:	f6 82 a4 01 00 00 40 	test   BYTE PTR [edx+0x1a4],0x40
100fed1f:	74 34                	je     0x100fed55
100fed21:	6a 01                	push   0x1
100fed23:	ff 15 68 30 22 10    	call   DWORD PTR ds:0x10223068
100fed29:	83 c4 04             	add    esp,0x4
100fed2c:	85 c0                	test   eax,eax
100fed2e:	75 0e                	jne    0x100fed3e
100fed30:	50                   	push   eax
100fed31:	ff 15 5c 30 22 10    	call   DWORD PTR ds:0x1022305c
100fed37:	83 c4 04             	add    esp,0x4
100fed3a:	85 c0                	test   eax,eax
100fed3c:	74 03                	je     0x100fed41
100fed3e:	8b 40 7c             	mov    eax,DWORD PTR [eax+0x7c]
100fed41:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100fed44:	57                   	push   edi
100fed45:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100fed4b:	e8 a0 dd ff ff       	call   0x100fcaf0
100fed50:	83 c4 08             	add    esp,0x8
100fed53:	eb 4e                	jmp    0x100feda3
100fed55:	ff b6 1c 01 00 00    	push   DWORD PTR [esi+0x11c]
100fed5b:	f3 0f 10 86 dc 00 00 	movss  xmm0,DWORD PTR [esi+0xdc]
100fed62:	00 
100fed63:	68 00 01 00 00       	push   0x100
100fed68:	83 ec 08             	sub    esp,0x8
100fed6b:	f3 0f 11 44 24 04    	movss  DWORD PTR [esp+0x4],xmm0
100fed71:	66 0f 6e 86 2c 01 00 	movd   xmm0,DWORD PTR [esi+0x12c]
100fed78:	00 
100fed79:	f3 0f e6 c0          	cvtdq2pd xmm0,xmm0
100fed7d:	f2 0f 59 05 f0 46 1a 	mulsd  xmm0,QWORD PTR ds:0x101a46f0
100fed84:	10 
100fed85:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
100fed89:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100fed8e:	57                   	push   edi
100fed8f:	ff b6 50 01 00 00    	push   DWORD PTR [esi+0x150]
100fed95:	ff b6 4c 01 00 00    	push   DWORD PTR [esi+0x14c]
100fed9b:	e8 50 dc ff ff       	call   0x100fc9f0
100feda0:	83 c4 1c             	add    esp,0x1c
100feda3:	8b 06                	mov    eax,DWORD PTR [esi]
100feda5:	51                   	push   ecx
100feda6:	8b ce                	mov    ecx,esi
100feda8:	c7 46 78 70 d8 0f 10 	mov    DWORD PTR [esi+0x78],0x100fd870
100fedaf:	c7 04 24 cd cc cc 3d 	mov    DWORD PTR [esp],0x3dcccccd
100fedb6:	ff 50 08             	call   DWORD PTR [eax+0x8]
100fedb9:	5f                   	pop    edi
100fedba:	5e                   	pop    esi
100fedbb:	c3                   	ret
