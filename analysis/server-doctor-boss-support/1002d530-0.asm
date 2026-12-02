
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1002d530 <.text+0x2c530>:
1002d530:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002d535:	56                   	push   esi
1002d536:	8b f1                	mov    esi,ecx
1002d538:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1002d53c:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
1002d53f:	0f 2f 82 64 02 00 00 	comiss xmm0,DWORD PTR [edx+0x264]
1002d546:	0f 86 23 01 00 00    	jbe    0x1002d66f
1002d54c:	6a 07                	push   0x7
1002d54e:	6a 01                	push   0x1
1002d550:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1002d556:	48                   	dec    eax
1002d557:	83 c4 08             	add    esp,0x8
1002d55a:	83 f8 06             	cmp    eax,0x6
1002d55d:	0f 87 e9 00 00 00    	ja     0x1002d64c
1002d563:	ff 24 85 74 d6 02 10 	jmp    DWORD PTR [eax*4+0x1002d674]
1002d56a:	6a 64                	push   0x64
1002d56c:	6a 00                	push   0x0
1002d56e:	83 ec 08             	sub    esp,0x8
1002d571:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1002d578:	3f 
1002d579:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1002d580:	68 c8 cf 1a 10       	push   0x101acfc8
1002d585:	e9 af 00 00 00       	jmp    0x1002d639
1002d58a:	6a 64                	push   0x64
1002d58c:	6a 00                	push   0x0
1002d58e:	83 ec 08             	sub    esp,0x8
1002d591:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1002d598:	3f 
1002d599:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1002d5a0:	68 dc cf 1a 10       	push   0x101acfdc
1002d5a5:	e9 8f 00 00 00       	jmp    0x1002d639
1002d5aa:	6a 64                	push   0x64
1002d5ac:	6a 00                	push   0x0
1002d5ae:	83 ec 08             	sub    esp,0x8
1002d5b1:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1002d5b8:	3f 
1002d5b9:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1002d5c0:	68 f0 cf 1a 10       	push   0x101acff0
1002d5c5:	eb 72                	jmp    0x1002d639
1002d5c7:	6a 64                	push   0x64
1002d5c9:	6a 00                	push   0x0
1002d5cb:	83 ec 08             	sub    esp,0x8
1002d5ce:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1002d5d5:	3f 
1002d5d6:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1002d5dd:	68 04 d0 1a 10       	push   0x101ad004
1002d5e2:	eb 55                	jmp    0x1002d639
1002d5e4:	6a 64                	push   0x64
1002d5e6:	6a 00                	push   0x0
1002d5e8:	83 ec 08             	sub    esp,0x8
1002d5eb:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1002d5f2:	3f 
1002d5f3:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1002d5fa:	68 18 d0 1a 10       	push   0x101ad018
1002d5ff:	eb 38                	jmp    0x1002d639
1002d601:	6a 64                	push   0x64
1002d603:	6a 00                	push   0x0
1002d605:	83 ec 08             	sub    esp,0x8
1002d608:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1002d60f:	3f 
1002d610:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1002d617:	68 2c d0 1a 10       	push   0x101ad02c
1002d61c:	eb 1b                	jmp    0x1002d639
1002d61e:	6a 64                	push   0x64
1002d620:	6a 00                	push   0x0
1002d622:	83 ec 08             	sub    esp,0x8
1002d625:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1002d62c:	3f 
1002d62d:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1002d634:	68 40 d0 1a 10       	push   0x101ad040
1002d639:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002d63c:	6a 02                	push   0x2
1002d63e:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1002d644:	e8 a7 f3 0c 00       	call   0x100fc9f0
1002d649:	83 c4 1c             	add    esp,0x1c
1002d64c:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002d651:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1002d655:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002d658:	0f 5a c0             	cvtps2pd xmm0,xmm0
1002d65b:	f2 0f 58 05 48 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e48
1002d662:	10 
1002d663:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1002d667:	f3 0f 11 80 64 02 00 	movss  DWORD PTR [eax+0x264],xmm0
1002d66e:	00 
1002d66f:	5e                   	pop    esi
1002d670:	c3                   	ret
