
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100946f0 <.text+0x936f0>:
100946f0:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100946f5:	56                   	push   esi
100946f6:	8b f1                	mov    esi,ecx
100946f8:	f3 0f 10 10          	movss  xmm2,DWORD PTR [eax]
100946fc:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100946ff:	f3 0f 5c 96 dc 00 00 	subss  xmm2,DWORD PTR [esi+0xdc]
10094706:	00 
10094707:	f3 0f 10 80 fc 01 00 	movss  xmm0,DWORD PTR [eax+0x1fc]
1009470e:	00 
1009470f:	f3 0f 59 c2          	mulss  xmm0,xmm2
10094713:	f3 0f 58 80 48 01 00 	addss  xmm0,DWORD PTR [eax+0x148]
1009471a:	00 
1009471b:	f3 0f 11 80 48 01 00 	movss  DWORD PTR [eax+0x148],xmm0
10094722:	00 
10094723:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10094726:	f3 0f 10 88 64 01 00 	movss  xmm1,DWORD PTR [eax+0x164]
1009472d:	00 
1009472e:	f3 0f 10 80 50 01 00 	movss  xmm0,DWORD PTR [eax+0x150]
10094735:	00 
10094736:	f3 0f 59 ca          	mulss  xmm1,xmm2
1009473a:	f3 0f 5c c1          	subss  xmm0,xmm1
1009473e:	f3 0f 11 80 50 01 00 	movss  DWORD PTR [eax+0x150],xmm0
10094745:	00 
10094746:	0f 57 c0             	xorps  xmm0,xmm0
10094749:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009474c:	0f 2f 80 50 01 00 00 	comiss xmm0,DWORD PTR [eax+0x150]
10094753:	72 15                	jb     0x1009476a
10094755:	56                   	push   esi
10094756:	c7 80 50 01 00 00 00 	mov    DWORD PTR [eax+0x150],0x0
1009475d:	00 00 00 
10094760:	e8 9b 51 08 00       	call   0x10119900
10094765:	83 c4 04             	add    esp,0x4
10094768:	5e                   	pop    esi
10094769:	c3                   	ret
1009476a:	8b 06                	mov    eax,DWORD PTR [esi]
1009476c:	51                   	push   ecx
1009476d:	c7 04 24 cd cc cc 3d 	mov    DWORD PTR [esp],0x3dcccccd
10094774:	ff 50 08             	call   DWORD PTR [eax+0x8]
10094777:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1009477c:	8b 00                	mov    eax,DWORD PTR [eax]
1009477e:	89 86 dc 00 00 00    	mov    DWORD PTR [esi+0xdc],eax
10094784:	5e                   	pop    esi
10094785:	c3                   	ret
