
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1005c1b0 <.text+0x5b1b0>:
1005c1b0:	56                   	push   esi
1005c1b1:	8b f1                	mov    esi,ecx
1005c1b3:	83 be e4 01 00 00 00 	cmp    DWORD PTR [esi+0x1e4],0x0
1005c1ba:	74 4b                	je     0x1005c207
1005c1bc:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1005c1c2:	6a 01                	push   0x1
1005c1c4:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1005c1c7:	c7 80 64 01 00 00 00 	mov    DWORD PTR [eax+0x164],0x0
1005c1ce:	00 00 00 
1005c1d1:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1005c1d7:	8b 01                	mov    eax,DWORD PTR [ecx]
1005c1d9:	ff 71 04             	push   DWORD PTR [ecx+0x4]
1005c1dc:	ff 50 6c             	call   DWORD PTR [eax+0x6c]
1005c1df:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1005c1e5:	6a 01                	push   0x1
1005c1e7:	51                   	push   ecx
1005c1e8:	83 ec 0c             	sub    esp,0xc
1005c1eb:	8b 01                	mov    eax,DWORD PTR [ecx]
1005c1ed:	54                   	push   esp
1005c1ee:	ff 90 04 01 00 00    	call   DWORD PTR [eax+0x104]
1005c1f4:	6a 01                	push   0x1
1005c1f6:	6a 00                	push   0x0
1005c1f8:	68 60 44 1b 10       	push   0x101b4460
1005c1fd:	e8 3e a8 0b 00       	call   0x10116a40
1005c202:	83 c4 20             	add    esp,0x20
1005c205:	5e                   	pop    esi
1005c206:	c3                   	ret
1005c207:	8b 06                	mov    eax,DWORD PTR [esi]
1005c209:	ff 90 90 01 00 00    	call   DWORD PTR [eax+0x190]
1005c20f:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005c214:	8b ce                	mov    ecx,esi
1005c216:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1005c21a:	8b 06                	mov    eax,DWORD PTR [esi]
1005c21c:	0f 5a c0             	cvtps2pd xmm0,xmm0
1005c21f:	f2 0f 58 05 18 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e18
1005c226:	10 
1005c227:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1005c22b:	f3 0f 11 86 b0 01 00 	movss  DWORD PTR [esi+0x1b0],xmm0
1005c232:	00 
1005c233:	5e                   	pop    esi
1005c234:	ff a0 7c 01 00 00    	jmp    DWORD PTR [eax+0x17c]
