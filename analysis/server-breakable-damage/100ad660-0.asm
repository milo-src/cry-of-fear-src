
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100ad660 <.text+0xac660>:
100ad660:	55                   	push   ebp
100ad661:	8b ec                	mov    ebp,esp
100ad663:	83 ec 08             	sub    esp,0x8
100ad666:	56                   	push   esi
100ad667:	8b f1                	mov    esi,ecx
100ad669:	6a 28                	push   0x28
100ad66b:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
100ad66e:	8d 82 e8 00 00 00    	lea    eax,[edx+0xe8]
100ad674:	50                   	push   eax
100ad675:	8d 82 dc 00 00 00    	lea    eax,[edx+0xdc]
100ad67b:	50                   	push   eax
100ad67c:	8d 45 f8             	lea    eax,[ebp-0x8]
100ad67f:	6a 02                	push   0x2
100ad681:	50                   	push   eax
100ad682:	e8 09 ad 06 00       	call   0x10118390
100ad687:	83 c4 14             	add    esp,0x14
100ad68a:	85 c0                	test   eax,eax
100ad68c:	74 1b                	je     0x100ad6a9
100ad68e:	8b 06                	mov    eax,DWORD PTR [esi]
100ad690:	51                   	push   ecx
100ad691:	8b ce                	mov    ecx,esi
100ad693:	c7 46 78 60 d6 0a 10 	mov    DWORD PTR [esi+0x78],0x100ad660
100ad69a:	c7 04 24 00 00 00 40 	mov    DWORD PTR [esp],0x40000000
100ad6a1:	ff 50 08             	call   DWORD PTR [eax+0x8]
100ad6a4:	5e                   	pop    esi
100ad6a5:	8b e5                	mov    esp,ebp
100ad6a7:	5d                   	pop    ebp
100ad6a8:	c3                   	ret
100ad6a9:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ad6ac:	f6 80 a4 01 00 00 08 	test   BYTE PTR [eax+0x1a4],0x8
100ad6b3:	74 43                	je     0x100ad6f8
100ad6b5:	8b 06                	mov    eax,DWORD PTR [esi]
100ad6b7:	51                   	push   ecx
100ad6b8:	8b ce                	mov    ecx,esi
100ad6ba:	c7 46 78 f0 d5 0a 10 	mov    DWORD PTR [esi+0x78],0x100ad5f0
100ad6c1:	c7 04 24 cd cc cc 3d 	mov    DWORD PTR [esp],0x3dcccccd
100ad6c8:	ff 50 08             	call   DWORD PTR [eax+0x8]
100ad6cb:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ad6ce:	c7 80 50 01 00 00 00 	mov    DWORD PTR [eax+0x150],0x0
100ad6d5:	00 00 00 
100ad6d8:	83 be 10 01 00 00 00 	cmp    DWORD PTR [esi+0x110],0x0
100ad6df:	75 17                	jne    0x100ad6f8
100ad6e1:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ad6e4:	c7 80 4c 01 00 00 02 	mov    DWORD PTR [eax+0x14c],0x2
100ad6eb:	00 00 00 
100ad6ee:	c7 86 0c 01 00 00 ff 	mov    DWORD PTR [esi+0x10c],0xff
100ad6f5:	00 00 00 
100ad6f8:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ad6fb:	c7 80 0c 01 00 00 04 	mov    DWORD PTR [eax+0x10c],0x4
100ad702:	00 00 00 
100ad705:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ad708:	81 a0 18 01 00 00 7f 	and    DWORD PTR [eax+0x118],0xffffff7f
100ad70f:	ff ff ff 
100ad712:	66 0f 6e 86 08 01 00 	movd   xmm0,DWORD PTR [esi+0x108]
100ad719:	00 
100ad71a:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ad71d:	0f 5b c0             	cvtdq2ps xmm0,xmm0
100ad720:	f3 0f 11 80 64 01 00 	movss  DWORD PTR [eax+0x164],xmm0
100ad727:	00 
100ad728:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100ad72b:	c7 86 80 00 00 00 e0 	mov    DWORD PTR [esi+0x80],0x100ac1e0
100ad732:	c1 0a 10 
100ad735:	f6 81 a4 01 00 00 01 	test   BYTE PTR [ecx+0x1a4],0x1
100ad73c:	75 0d                	jne    0x100ad74b
100ad73e:	c7 81 70 01 00 00 00 	mov    DWORD PTR [ecx+0x170],0x3f800000
100ad745:	00 80 3f 
100ad748:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100ad74b:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100ad750:	51                   	push   ecx
100ad751:	8b 89 d4 01 00 00    	mov    ecx,DWORD PTR [ecx+0x1d4]
100ad757:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100ad75e:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
100ad764:	6a 03                	push   0x3
100ad766:	56                   	push   esi
100ad767:	56                   	push   esi
100ad768:	51                   	push   ecx
100ad769:	e8 82 48 05 00       	call   0x10101ff0
100ad76e:	83 c4 14             	add    esp,0x14
100ad771:	5e                   	pop    esi
100ad772:	8b e5                	mov    esp,ebp
100ad774:	5d                   	pop    ebp
100ad775:	c3                   	ret
