
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10040600 <.text+0x3f600>:
10040600:	55                   	push   ebp
10040601:	8b ec                	mov    ebp,esp
10040603:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
10040606:	56                   	push   esi
10040607:	f3 0f 10 40 10       	movss  xmm0,DWORD PTR [eax+0x10]
1004060c:	f3 0f 5c 81 fc 02 00 	subss  xmm0,DWORD PTR [ecx+0x2fc]
10040613:	00 
10040614:	0f 54 05 80 1f 1a 10 	andps  xmm0,XMMWORD PTR ds:0x101a1f80
1004061b:	0f 2f 05 28 97 1a 10 	comiss xmm0,DWORD PTR ds:0x101a9728
10040622:	77 3f                	ja     0x10040663
10040624:	f3 0f 10 05 04 1f 1a 	movss  xmm0,DWORD PTR ds:0x101a1f04
1004062b:	10 
1004062c:	0f 2f 45 0c          	comiss xmm0,DWORD PTR [ebp+0xc]
10040630:	72 31                	jb     0x10040663
10040632:	8d b1 84 01 00 00    	lea    esi,[ecx+0x184]
10040638:	8b ce                	mov    ecx,esi
1004063a:	e8 41 71 fd ff       	call   0x10017780
1004063f:	85 c0                	test   eax,eax
10040641:	74 20                	je     0x10040663
10040643:	8b ce                	mov    ecx,esi
10040645:	e8 56 71 fd ff       	call   0x100177a0
1004064a:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1004064d:	f7 80 a8 01 00 00 00 	test   DWORD PTR [eax+0x1a8],0x200
10040654:	02 00 00 
10040657:	74 0a                	je     0x10040663
10040659:	b8 01 00 00 00       	mov    eax,0x1
1004065e:	5e                   	pop    esi
1004065f:	5d                   	pop    ebp
10040660:	c2 08 00             	ret    0x8
10040663:	33 c0                	xor    eax,eax
10040665:	5e                   	pop    esi
10040666:	5d                   	pop    ebp
10040667:	c2 08 00             	ret    0x8
