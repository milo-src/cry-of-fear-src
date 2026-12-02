
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1009e1d0 <.text+0x9d1d0>:
1009e1d0:	56                   	push   esi
1009e1d1:	8b f1                	mov    esi,ecx
1009e1d3:	8b 06                	mov    eax,DWORD PTR [esi]
1009e1d5:	ff 50 30             	call   DWORD PTR [eax+0x30]
1009e1d8:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009e1db:	c7 80 0c 01 00 00 00 	mov    DWORD PTR [eax+0x10c],0x0
1009e1e2:	00 00 00 
1009e1e5:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009e1e8:	c7 80 18 01 00 00 80 	mov    DWORD PTR [eax+0x118],0x80
1009e1ef:	00 00 00 
1009e1f2:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009e1f5:	c7 80 08 01 00 00 00 	mov    DWORD PTR [eax+0x108],0x0
1009e1fc:	00 00 00 
1009e1ff:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009e202:	5e                   	pop    esi
1009e203:	83 b8 d8 01 00 00 00 	cmp    DWORD PTR [eax+0x1d8],0x0
1009e20a:	75 3c                	jne    0x1009e248
1009e20c:	f3 0f 10 40 10       	movss  xmm0,DWORD PTR [eax+0x10]
1009e211:	83 ec 18             	sub    esp,0x18
1009e214:	0f 5a c0             	cvtps2pd xmm0,xmm0
1009e217:	f2 0f 11 44 24 10    	movsd  QWORD PTR [esp+0x10],xmm0
1009e21d:	f3 0f 10 40 0c       	movss  xmm0,DWORD PTR [eax+0xc]
1009e222:	0f 5a c0             	cvtps2pd xmm0,xmm0
1009e225:	f2 0f 11 44 24 08    	movsd  QWORD PTR [esp+0x8],xmm0
1009e22b:	f3 0f 10 40 08       	movss  xmm0,DWORD PTR [eax+0x8]
1009e230:	0f 5a c0             	cvtps2pd xmm0,xmm0
1009e233:	f2 0f 11 04 24       	movsd  QWORD PTR [esp],xmm0
1009e238:	68 70 61 1c 10       	push   0x101c6170
1009e23d:	6a 01                	push   0x1
1009e23f:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
1009e245:	83 c4 20             	add    esp,0x20
1009e248:	c3                   	ret
