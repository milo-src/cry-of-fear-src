
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10093370 <.text+0x92370>:
10093370:	55                   	push   ebp
10093371:	8b ec                	mov    ebp,esp
10093373:	56                   	push   esi
10093374:	57                   	push   edi
10093375:	8b f1                	mov    esi,ecx
10093377:	e8 44 17 00 00       	call   0x10094ac0
1009337c:	8b ce                	mov    ecx,esi
1009337e:	8b f8                	mov    edi,eax
10093380:	e8 8b 17 00 00       	call   0x10094b10
10093385:	f3 0f 10 07          	movss  xmm0,DWORD PTR [edi]
10093389:	8b c8                	mov    ecx,eax
1009338b:	f3 0f 10 0d d8 1d 1a 	movss  xmm1,DWORD PTR ds:0x101a1dd8
10093392:	10 
10093393:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
10093396:	f3 0f 58 01          	addss  xmm0,DWORD PTR [ecx]
1009339a:	f3 0f 59 c1          	mulss  xmm0,xmm1
1009339e:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
100933a2:	f3 0f 10 47 04       	movss  xmm0,DWORD PTR [edi+0x4]
100933a7:	f3 0f 58 41 04       	addss  xmm0,DWORD PTR [ecx+0x4]
100933ac:	f3 0f 59 c1          	mulss  xmm0,xmm1
100933b0:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
100933b5:	f3 0f 10 47 08       	movss  xmm0,DWORD PTR [edi+0x8]
100933ba:	f3 0f 58 41 08       	addss  xmm0,DWORD PTR [ecx+0x8]
100933bf:	5f                   	pop    edi
100933c0:	5e                   	pop    esi
100933c1:	f3 0f 59 c1          	mulss  xmm0,xmm1
100933c5:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
100933ca:	5d                   	pop    ebp
100933cb:	c2 04 00             	ret    0x4
