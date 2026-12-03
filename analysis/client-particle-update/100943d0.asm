
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

100943d0 <.text+0x933d0>:
100943d0:	55                   	push   ebp
100943d1:	8b ec                	mov    ebp,esp
100943d3:	83 ec 0c             	sub    esp,0xc
100943d6:	57                   	push   edi
100943d7:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
100943da:	0f 57 c9             	xorps  xmm1,xmm1
100943dd:	c7 45 f4 00 00 00 00 	mov    DWORD PTR [ebp-0xc],0x0
100943e4:	c7 45 f8 00 00 00 00 	mov    DWORD PTR [ebp-0x8],0x0
100943eb:	c7 45 fc 00 00 80 3f 	mov    DWORD PTR [ebp-0x4],0x3f800000
100943f2:	f3 0f 10 07          	movss  xmm0,DWORD PTR [edi]
100943f6:	0f 2e c1             	ucomiss xmm0,xmm1
100943f9:	9f                   	lahf
100943fa:	f6 c4 44             	test   ah,0x44
100943fd:	7a 41                	jp     0x10094440
100943ff:	f3 0f 10 47 04       	movss  xmm0,DWORD PTR [edi+0x4]
10094404:	0f 2e c1             	ucomiss xmm0,xmm1
10094407:	9f                   	lahf
10094408:	f6 c4 44             	test   ah,0x44
1009440b:	7a 33                	jp     0x10094440
1009440d:	8b 45 10             	mov    eax,DWORD PTR [ebp+0x10]
10094410:	5f                   	pop    edi
10094411:	c7 00 00 00 00 00    	mov    DWORD PTR [eax],0x0
10094417:	c7 40 04 00 00 80 3f 	mov    DWORD PTR [eax+0x4],0x3f800000
1009441e:	c7 40 08 00 00 00 00 	mov    DWORD PTR [eax+0x8],0x0
10094425:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
10094428:	c7 00 00 00 80 3f    	mov    DWORD PTR [eax],0x3f800000
1009442e:	c7 40 04 00 00 00 00 	mov    DWORD PTR [eax+0x4],0x0
10094435:	c7 40 08 00 00 00 00 	mov    DWORD PTR [eax+0x8],0x0
1009443c:	8b e5                	mov    esp,ebp
1009443e:	5d                   	pop    ebp
1009443f:	c3                   	ret
10094440:	ff 75 10             	push   DWORD PTR [ebp+0x10]
10094443:	8d 45 f4             	lea    eax,[ebp-0xc]
10094446:	50                   	push   eax
10094447:	57                   	push   edi
10094448:	e8 e3 cc ff ff       	call   0x10091130
1009444d:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
10094450:	57                   	push   edi
10094451:	ff 75 10             	push   DWORD PTR [ebp+0x10]
10094454:	e8 d7 cc ff ff       	call   0x10091130
10094459:	83 c4 18             	add    esp,0x18
1009445c:	5f                   	pop    edi
1009445d:	8b e5                	mov    esp,ebp
1009445f:	5d                   	pop    ebp
10094460:	c3                   	ret
