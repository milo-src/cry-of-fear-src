
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

100506de <.text+0x4f6de>:
100506de:	a1 54 27 1b 10       	mov    eax,ds:0x101b2754
100506e3:	f3 0f 11 45 cc       	movss  DWORD PTR [ebp-0x34],xmm0
100506e8:	8b 80 c0 00 00 00    	mov    eax,DWORD PTR [eax+0xc0]
100506ee:	ff d0                	call   eax
100506f0:	8b c8                	mov    ecx,eax
100506f2:	83 c4 18             	add    esp,0x18
100506f5:	85 c9                	test   ecx,ecx
100506f7:	0f 84 83 00 00 00    	je     0x10050780
100506fd:	81 09 00 00 08 00    	or     DWORD PTR [ecx],0x80000
10050703:	f3 0f 10 45 f4       	movss  xmm0,DWORD PTR [ebp-0xc]
10050708:	f3 0f 10 25 28 ef 13 	movss  xmm4,DWORD PTR ds:0x1013ef28
1005070f:	10 
10050710:	f3 0f 10 9d 7c ff ff 	movss  xmm3,DWORD PTR [ebp-0x84]
10050717:	ff 
10050718:	f3 0f 10 4d fc       	movss  xmm1,DWORD PTR [ebp-0x4]
1005071d:	f3 0f 10 55 80       	movss  xmm2,DWORD PTR [ebp-0x80]
10050722:	f3 0f 59 c4          	mulss  xmm0,xmm4
10050726:	f3 0f 59 cc          	mulss  xmm1,xmm4
1005072a:	f3 0f 5c d8          	subss  xmm3,xmm0
1005072e:	f3 0f 10 45 f8       	movss  xmm0,DWORD PTR [ebp-0x8]
10050733:	f3 0f 59 c4          	mulss  xmm0,xmm4
10050737:	f3 0f 5c d0          	subss  xmm2,xmm0
1005073b:	f3 0f 10 45 84       	movss  xmm0,DWORD PTR [ebp-0x7c]
10050740:	f3 0f 5c c1          	subss  xmm0,xmm1
10050744:	0f 14 da             	unpcklps xmm3,xmm2
10050747:	f3 0f 11 85 58 ff ff 	movss  DWORD PTR [ebp-0xa8],xmm0
1005074e:	ff 
1005074f:	8b 85 58 ff ff ff    	mov    eax,DWORD PTR [ebp-0xa8]
10050755:	66 0f d6 99 70 01 00 	movq   QWORD PTR [ecx+0x170],xmm3
1005075c:	00 
1005075d:	89 81 78 01 00 00    	mov    DWORD PTR [ecx+0x178],eax
10050763:	f3 0f 7e 45 b8       	movq   xmm0,QWORD PTR [ebp-0x48]
10050768:	66 0f d6 81 7c 01 00 	movq   QWORD PTR [ecx+0x17c],xmm0
1005076f:	00 
10050770:	8b 45 c0             	mov    eax,DWORD PTR [ebp-0x40]
10050773:	89 81 84 01 00 00    	mov    DWORD PTR [ecx+0x184],eax
10050779:	c7 41 28 d0 e3 04 10 	mov    DWORD PTR [ecx+0x28],0x1004e3d0
