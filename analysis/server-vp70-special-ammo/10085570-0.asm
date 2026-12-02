
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10085570 <.text+0x84570>:
10085570:	55                   	push   ebp
10085571:	8b ec                	mov    ebp,esp
10085573:	83 ec 0c             	sub    esp,0xc
10085576:	56                   	push   esi
10085577:	6a 00                	push   0x0
10085579:	68 ff 00 00 00       	push   0xff
1008557e:	83 ec 08             	sub    esp,0x8
10085581:	c7 45 f4 00 00 00 43 	mov    DWORD PTR [ebp-0xc],0x43000000
10085588:	8b f1                	mov    esi,ecx
1008558a:	c7 45 f8 00 00 00 43 	mov    DWORD PTR [ebp-0x8],0x43000000
10085591:	8d 45 f4             	lea    eax,[ebp-0xc]
10085594:	c7 45 fc 00 00 00 43 	mov    DWORD PTR [ebp-0x4],0x43000000
1008559b:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
100855a2:	00 
100855a3:	c7 04 24 00 00 00 3f 	mov    DWORD PTR [esp],0x3f000000
100855aa:	50                   	push   eax
100855ab:	ff b6 60 01 00 00    	push   DWORD PTR [esi+0x160]
100855b1:	c7 46 78 00 00 00 00 	mov    DWORD PTR [esi+0x78],0x0
100855b8:	c7 86 48 01 00 00 00 	mov    DWORD PTR [esi+0x148],0x0
100855bf:	00 00 00 
100855c2:	c7 86 40 01 00 00 00 	mov    DWORD PTR [esi+0x140],0x0
100855c9:	00 00 00 
100855cc:	e8 2f 46 09 00       	call   0x10119c00
100855d1:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100855d7:	83 c4 18             	add    esp,0x18
100855da:	8b 48 04             	mov    ecx,DWORD PTR [eax+0x4]
100855dd:	f3 0f 10 81 60 02 00 	movss  xmm0,DWORD PTR [ecx+0x260]
100855e4:	00 
100855e5:	0f 2e 05 e0 1e 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1ee0
100855ec:	9f                   	lahf
100855ed:	f6 c4 44             	test   ah,0x44
100855f0:	7a 0a                	jp     0x100855fc
100855f2:	c7 81 60 02 00 00 00 	mov    DWORD PTR [ecx+0x260],0x0
100855f9:	00 00 00 
100855fc:	8b 06                	mov    eax,DWORD PTR [esi]
100855fe:	8b ce                	mov    ecx,esi
10085600:	6a 00                	push   0x0
10085602:	6a 01                	push   0x1
10085604:	6a 01                	push   0x1
10085606:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1008560c:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10085611:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10085615:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
1008561c:	10 
1008561d:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10085623:	f3 0f 11 80 08 03 00 	movss  DWORD PTR [eax+0x308],xmm0
1008562a:	00 
1008562b:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10085630:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10085634:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
1008563b:	10 
1008563c:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
10085643:	00 
10085644:	f3 0f 11 86 d0 01 00 	movss  DWORD PTR [esi+0x1d0],xmm0
1008564b:	00 
1008564c:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
10085653:	00 
10085654:	5e                   	pop    esi
10085655:	8b e5                	mov    esp,ebp
10085657:	5d                   	pop    ebp
10085658:	c3                   	ret
