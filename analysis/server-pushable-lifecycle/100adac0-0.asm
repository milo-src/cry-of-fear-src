
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100adac0 <.text+0xacac0>:
100adac0:	56                   	push   esi
100adac1:	8b f1                	mov    esi,ecx
100adac3:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100adac6:	f6 80 a4 01 00 00 80 	test   BYTE PTR [eax+0x1a4],0x80
100adacd:	74 07                	je     0x100adad6
100adacf:	e8 3c fe ff ff       	call   0x100ad910
100adad4:	eb 05                	jmp    0x100adadb
100adad6:	8b 06                	mov    eax,DWORD PTR [esi]
100adad8:	ff 50 30             	call   DWORD PTR [eax+0x30]
100adadb:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100adade:	c7 80 08 01 00 00 0d 	mov    DWORD PTR [eax+0x108],0xd
100adae5:	00 00 00 
100adae8:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100adaeb:	c7 80 0c 01 00 00 02 	mov    DWORD PTR [eax+0x10c],0x2
100adaf2:	00 00 00 
100adaf5:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
100adaf8:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100adafd:	8b 8a b8 00 00 00    	mov    ecx,DWORD PTR [edx+0xb8]
100adb03:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
100adb09:	51                   	push   ecx
100adb0a:	ff b2 0c 02 00 00    	push   DWORD PTR [edx+0x20c]
100adb10:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
100adb16:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100adb19:	83 c4 08             	add    esp,0x8
100adb1c:	f3 0f 10 80 20 01 00 	movss  xmm0,DWORD PTR [eax+0x120]
100adb23:	00 
100adb24:	0f 2f 05 30 b5 1c 10 	comiss xmm0,DWORD PTR ds:0x101cb530
100adb2b:	76 0d                	jbe    0x100adb3a
100adb2d:	c7 80 20 01 00 00 00 	mov    DWORD PTR [eax+0x120],0x43c78000
100adb34:	80 c7 43 
100adb37:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100adb3a:	f3 0f 10 05 cc fe 1a 	movss  xmm0,DWORD PTR ds:0x101afecc
100adb41:	10 
100adb42:	f3 0f 5c 80 20 01 00 	subss  xmm0,DWORD PTR [eax+0x120]
100adb49:	00 
100adb4a:	f3 0f 11 86 20 01 00 	movss  DWORD PTR [esi+0x120],xmm0
100adb51:	00 
100adb52:	81 88 a8 01 00 00 00 	or     DWORD PTR [eax+0x1a8],0x8000
100adb59:	80 00 00 
100adb5c:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100adb5f:	c7 80 20 01 00 00 00 	mov    DWORD PTR [eax+0x120],0x0
100adb66:	00 00 00 
100adb69:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100adb6c:	f3 0f 10 40 10       	movss  xmm0,DWORD PTR [eax+0x10]
100adb71:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
100adb78:	10 
100adb79:	f3 0f 11 40 10       	movss  DWORD PTR [eax+0x10],xmm0
100adb7e:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100adb81:	83 c0 08             	add    eax,0x8
100adb84:	50                   	push   eax
100adb85:	56                   	push   esi
100adb86:	e8 55 c4 06 00       	call   0x10119fe0
100adb8b:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100adb8e:	83 c4 08             	add    esp,0x8
100adb91:	66 0f 6e 81 10 01 00 	movd   xmm0,DWORD PTR [ecx+0x110]
100adb98:	00 
100adb99:	f3 0f 10 89 e8 00 00 	movss  xmm1,DWORD PTR [ecx+0xe8]
100adba0:	00 
100adba1:	f3 0f 5c 89 dc 00 00 	subss  xmm1,DWORD PTR [ecx+0xdc]
100adba8:	00 
100adba9:	0f 5b c0             	cvtdq2ps xmm0,xmm0
100adbac:	f3 0f 59 c8          	mulss  xmm1,xmm0
100adbb0:	f3 0f 10 81 ec 00 00 	movss  xmm0,DWORD PTR [ecx+0xec]
100adbb7:	00 
100adbb8:	f3 0f 5c 81 e0 00 00 	subss  xmm0,DWORD PTR [ecx+0xe0]
100adbbf:	00 
100adbc0:	f3 0f 59 c8          	mulss  xmm1,xmm0
100adbc4:	0f 5a c1             	cvtps2pd xmm0,xmm1
100adbc7:	f2 0f 59 05 28 b5 1c 	mulsd  xmm0,QWORD PTR ds:0x101cb528
100adbce:	10 
100adbcf:	f2 0f 2c c0          	cvttsd2si eax,xmm0
100adbd3:	89 81 10 01 00 00    	mov    DWORD PTR [ecx+0x110],eax
100adbd9:	c7 86 24 01 00 00 00 	mov    DWORD PTR [esi+0x124],0x0
100adbe0:	00 00 00 
100adbe3:	5e                   	pop    esi
100adbe4:	c3                   	ret
