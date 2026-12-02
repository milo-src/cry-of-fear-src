
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10026000 <.text+0x25000>:
10026000:	56                   	push   esi
10026001:	8b f1                	mov    esi,ecx
10026003:	80 be f8 01 00 00 00 	cmp    BYTE PTR [esi+0x1f8],0x0
1002600a:	74 6e                	je     0x1002607a
1002600c:	83 be f0 01 00 00 00 	cmp    DWORD PTR [esi+0x1f0],0x0
10026013:	75 65                	jne    0x1002607a
10026015:	8b 06                	mov    eax,DWORD PTR [esi]
10026017:	6a 00                	push   0x0
10026019:	6a 01                	push   0x1
1002601b:	6a 00                	push   0x0
1002601d:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10026023:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10026028:	6a 64                	push   0x64
1002602a:	6a 00                	push   0x0
1002602c:	83 ec 08             	sub    esp,0x8
1002602f:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10026033:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
1002603a:	10 
1002603b:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10026041:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10026048:	3f 
10026049:	c6 86 f8 01 00 00 00 	mov    BYTE PTR [esi+0x1f8],0x0
10026050:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10026057:	0f c6 c0 00          	shufps xmm0,xmm0,0x0
1002605b:	0f 11 86 cc 01 00 00 	movups XMMWORD PTR [esi+0x1cc],xmm0
10026062:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10026065:	68 78 b5 1a 10       	push   0x101ab578
1002606a:	6a 01                	push   0x1
1002606c:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10026072:	e8 79 69 0d 00       	call   0x100fc9f0
10026077:	83 c4 1c             	add    esp,0x1c
1002607a:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002607f:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10026083:	0f 2f 86 00 01 00 00 	comiss xmm0,DWORD PTR [esi+0x100]
1002608a:	76 56                	jbe    0x100260e2
1002608c:	f3 0f 10 86 18 01 00 	movss  xmm0,DWORD PTR [esi+0x118]
10026093:	00 
10026094:	0f 57 c9             	xorps  xmm1,xmm1
10026097:	0f 2f c1             	comiss xmm0,xmm1
1002609a:	76 17                	jbe    0x100260b3
1002609c:	0f 5a c0             	cvtps2pd xmm0,xmm0
1002609f:	f2 0f 5c 05 18 1e 1a 	subsd  xmm0,QWORD PTR ds:0x101a1e18
100260a6:	10 
100260a7:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
100260ab:	f3 0f 11 86 18 01 00 	movss  DWORD PTR [esi+0x118],xmm0
100260b2:	00 
100260b3:	0f 2f c8             	comiss xmm1,xmm0
100260b6:	76 0a                	jbe    0x100260c2
100260b8:	c7 86 18 01 00 00 00 	mov    DWORD PTR [esi+0x118],0x0
100260bf:	00 00 00 
100260c2:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100260c7:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100260cb:	0f 5a c0             	cvtps2pd xmm0,xmm0
100260ce:	f2 0f 58 05 f8 1d 1a 	addsd  xmm0,QWORD PTR ds:0x101a1df8
100260d5:	10 
100260d6:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
100260da:	f3 0f 11 86 00 01 00 	movss  DWORD PTR [esi+0x100],xmm0
100260e1:	00 
100260e2:	8b ce                	mov    ecx,esi
100260e4:	5e                   	pop    esi
100260e5:	e9 76 74 0f 00       	jmp    0x1011d560
