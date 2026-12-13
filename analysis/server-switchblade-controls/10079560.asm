
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10079560 <.text+0x78560>:
10079560:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10079565:	56                   	push   esi
10079566:	8b f1                	mov    esi,ecx
10079568:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
1007956c:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
10079573:	00 
10079574:	0f 2f c1             	comiss xmm0,xmm1
10079577:	0f 87 0b 01 00 00    	ja     0x10079688
1007957d:	f3 0f 10 86 d0 01 00 	movss  xmm0,DWORD PTR [esi+0x1d0]
10079584:	00 
10079585:	0f 2f c1             	comiss xmm0,xmm1
10079588:	0f 87 fa 00 00 00    	ja     0x10079688
1007958e:	f3 0f 10 86 d8 01 00 	movss  xmm0,DWORD PTR [esi+0x1d8]
10079595:	00 
10079596:	0f 2f c1             	comiss xmm0,xmm1
10079599:	0f 87 e9 00 00 00    	ja     0x10079688
1007959f:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
100795a6:	0f 85 dc 00 00 00    	jne    0x10079688
100795ac:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
100795b3:	0f 85 cf 00 00 00    	jne    0x10079688
100795b9:	68 57 02 00 00       	push   0x257
100795be:	6a 00                	push   0x0
100795c0:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100795c6:	83 c4 08             	add    esp,0x8
100795c9:	83 f8 32             	cmp    eax,0x32
100795cc:	0f 85 b6 00 00 00    	jne    0x10079688
100795d2:	80 be 78 01 00 00 00 	cmp    BYTE PTR [esi+0x178],0x0
100795d9:	0f 85 a9 00 00 00    	jne    0x10079688
100795df:	80 be 04 02 00 00 00 	cmp    BYTE PTR [esi+0x204],0x0
100795e6:	6a 02                	push   0x2
100795e8:	6a 00                	push   0x0
100795ea:	74 51                	je     0x1007963d
100795ec:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100795f2:	83 c4 08             	add    esp,0x8
100795f5:	83 e8 00             	sub    eax,0x0
100795f8:	74 31                	je     0x1007962b
100795fa:	83 e8 01             	sub    eax,0x1
100795fd:	74 1a                	je     0x10079619
100795ff:	83 e8 01             	sub    eax,0x1
10079602:	0f 85 80 00 00 00    	jne    0x10079688
10079608:	50                   	push   eax
10079609:	8b 06                	mov    eax,DWORD PTR [esi]
1007960b:	8b ce                	mov    ecx,esi
1007960d:	6a 01                	push   0x1
1007960f:	6a 19                	push   0x19
10079611:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10079617:	5e                   	pop    esi
10079618:	c3                   	ret
10079619:	8b 06                	mov    eax,DWORD PTR [esi]
1007961b:	8b ce                	mov    ecx,esi
1007961d:	6a 00                	push   0x0
1007961f:	6a 01                	push   0x1
10079621:	6a 18                	push   0x18
10079623:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10079629:	5e                   	pop    esi
1007962a:	c3                   	ret
1007962b:	8b 06                	mov    eax,DWORD PTR [esi]
1007962d:	8b ce                	mov    ecx,esi
1007962f:	6a 00                	push   0x0
10079631:	6a 01                	push   0x1
10079633:	6a 17                	push   0x17
10079635:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1007963b:	5e                   	pop    esi
1007963c:	c3                   	ret
1007963d:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
10079643:	83 c4 08             	add    esp,0x8
10079646:	83 e8 00             	sub    eax,0x0
10079649:	74 2d                	je     0x10079678
1007964b:	83 e8 01             	sub    eax,0x1
1007964e:	74 16                	je     0x10079666
10079650:	83 e8 01             	sub    eax,0x1
10079653:	75 33                	jne    0x10079688
10079655:	50                   	push   eax
10079656:	8b 06                	mov    eax,DWORD PTR [esi]
10079658:	8b ce                	mov    ecx,esi
1007965a:	6a 01                	push   0x1
1007965c:	6a 16                	push   0x16
1007965e:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10079664:	5e                   	pop    esi
10079665:	c3                   	ret
10079666:	8b 06                	mov    eax,DWORD PTR [esi]
10079668:	8b ce                	mov    ecx,esi
1007966a:	6a 00                	push   0x0
1007966c:	6a 01                	push   0x1
1007966e:	6a 15                	push   0x15
10079670:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10079676:	5e                   	pop    esi
10079677:	c3                   	ret
10079678:	8b 06                	mov    eax,DWORD PTR [esi]
1007967a:	8b ce                	mov    ecx,esi
1007967c:	6a 00                	push   0x0
1007967e:	6a 01                	push   0x1
10079680:	6a 14                	push   0x14
10079682:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10079688:	5e                   	pop    esi
10079689:	c3                   	ret
