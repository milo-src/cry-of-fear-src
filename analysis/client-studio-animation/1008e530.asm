
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

1008e530 <.text+0x8d530>:
1008e530:	55                   	push   ebp
1008e531:	8b ec                	mov    ebp,esp
1008e533:	51                   	push   ecx
1008e534:	83 79 18 00          	cmp    DWORD PTR [ecx+0x18],0x0
1008e538:	c7 45 fc 00 00 80 3f 	mov    DWORD PTR [ebp-0x4],0x3f800000
1008e53f:	74 4d                	je     0x1008e58e
1008e541:	8b 41 30             	mov    eax,DWORD PTR [ecx+0x30]
1008e544:	f3 0f 10 80 10 0b 00 	movss  xmm0,DWORD PTR [eax+0xb10]
1008e54b:	00 
1008e54c:	f3 0f 10 88 0c 03 00 	movss  xmm1,DWORD PTR [eax+0x30c]
1008e553:	00 
1008e554:	0f 5a c0             	cvtps2pd xmm0,xmm0
1008e557:	0f 5a c9             	cvtps2pd xmm1,xmm1
1008e55a:	f2 0f 58 05 40 98 14 	addsd  xmm0,QWORD PTR ds:0x10149840
1008e561:	10 
1008e562:	66 0f 2f c8          	comisd xmm1,xmm0
1008e566:	72 26                	jb     0x1008e58e
1008e568:	f2 0f 10 41 08       	movsd  xmm0,QWORD PTR [ecx+0x8]
1008e56d:	f2 0f 5c c1          	subsd  xmm0,xmm1
1008e571:	f3 0f 10 0d e0 e3 13 	movss  xmm1,DWORD PTR ds:0x1013e3e0
1008e578:	10 
1008e579:	f2 0f 5e 05 48 ee 13 	divsd  xmm0,QWORD PTR ds:0x1013ee48
1008e580:	10 
1008e581:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1008e585:	f3 0f 5d c8          	minss  xmm1,xmm0
1008e589:	f3 0f 11 4d fc       	movss  DWORD PTR [ebp-0x4],xmm1
1008e58e:	d9 45 fc             	fld    DWORD PTR [ebp-0x4]
1008e591:	8b e5                	mov    esp,ebp
1008e593:	5d                   	pop    ebp
1008e594:	c3                   	ret
