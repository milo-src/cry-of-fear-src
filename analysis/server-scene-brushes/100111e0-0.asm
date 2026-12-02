
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100111e0 <.text+0x101e0>:
100111e0:	f3 0f 7e 05 34 2f 22 	movq   xmm0,QWORD PTR ds:0x10222f34
100111e7:	10 
100111e8:	56                   	push   esi
100111e9:	8b f1                	mov    esi,ecx
100111eb:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
100111ee:	66 0f d6 42 50       	movq   QWORD PTR [edx+0x50],xmm0
100111f3:	a1 3c 2f 22 10       	mov    eax,ds:0x10222f3c
100111f8:	89 42 58             	mov    DWORD PTR [edx+0x58],eax
100111fb:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100111fe:	c7 80 08 01 00 00 07 	mov    DWORD PTR [eax+0x108],0x7
10011205:	00 00 00 
10011208:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1001120b:	c7 80 0c 01 00 00 04 	mov    DWORD PTR [eax+0x10c],0x4
10011212:	00 00 00 
10011215:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
10011218:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1001121d:	8b 8a b8 00 00 00    	mov    ecx,DWORD PTR [edx+0xb8]
10011223:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
10011229:	51                   	push   ecx
1001122a:	ff b2 0c 02 00 00    	push   DWORD PTR [edx+0x20c]
10011230:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
10011236:	83 c4 08             	add    esp,0x8
10011239:	83 7e 14 00          	cmp    DWORD PTR [esi+0x14],0x0
1001123d:	75 0d                	jne    0x1001124c
1001123f:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10011242:	81 88 a8 01 00 00 00 	or     DWORD PTR [eax+0x1a8],0x2000000
10011249:	00 00 02 
1001124c:	5e                   	pop    esi
1001124d:	c3                   	ret
