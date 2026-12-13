
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10040040 <.text+0x3f040>:
10040040:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10040045:	56                   	push   esi
10040046:	8b f1                	mov    esi,ecx
10040048:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
1004004c:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
10040053:	00 
10040054:	0f 2f c1             	comiss xmm0,xmm1
10040057:	0f 87 b1 00 00 00    	ja     0x1004010e
1004005d:	f3 0f 10 86 d0 01 00 	movss  xmm0,DWORD PTR [esi+0x1d0]
10040064:	00 
10040065:	0f 2f c1             	comiss xmm0,xmm1
10040068:	0f 87 a0 00 00 00    	ja     0x1004010e
1004006e:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10040071:	6a 64                	push   0x64
10040073:	6a 00                	push   0x0
10040075:	83 ec 08             	sub    esp,0x8
10040078:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1004007f:	3f 
10040080:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10040087:	68 bc 8c 1a 10       	push   0x101a8cbc
1004008c:	6a 01                	push   0x1
1004008e:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10040094:	e8 57 c9 0b 00       	call   0x100fc9f0
10040099:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1004009f:	33 c0                	xor    eax,eax
100400a1:	83 c4 1c             	add    esp,0x1c
100400a4:	39 81 a8 1e 00 00    	cmp    DWORD PTR [ecx+0x1ea8],eax
100400aa:	6a 00                	push   0x0
100400ac:	0f 94 c0             	sete   al
100400af:	89 81 a8 1e 00 00    	mov    DWORD PTR [ecx+0x1ea8],eax
100400b5:	8b ce                	mov    ecx,esi
100400b7:	8b 06                	mov    eax,DWORD PTR [esi]
100400b9:	6a 01                	push   0x1
100400bb:	6a 03                	push   0x3
100400bd:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
100400c3:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
100400c9:	83 b9 a8 1e 00 00 00 	cmp    DWORD PTR [ecx+0x1ea8],0x0
100400d0:	8b 81 d0 05 00 00    	mov    eax,DWORD PTR [ecx+0x5d0]
100400d6:	74 09                	je     0x100400e1
100400d8:	a8 08                	test   al,0x8
100400da:	75 12                	jne    0x100400ee
100400dc:	83 c8 08             	or     eax,0x8
100400df:	eb 07                	jmp    0x100400e8
100400e1:	a8 08                	test   al,0x8
100400e3:	74 09                	je     0x100400ee
100400e5:	83 e0 f7             	and    eax,0xfffffff7
100400e8:	89 81 d0 05 00 00    	mov    DWORD PTR [ecx+0x5d0],eax
100400ee:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100400f3:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100400f7:	0f 5a c0             	cvtps2pd xmm0,xmm0
100400fa:	f2 0f 58 05 48 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e48
10040101:	10 
10040102:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10040106:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
1004010d:	00 
1004010e:	5e                   	pop    esi
1004010f:	c3                   	ret
