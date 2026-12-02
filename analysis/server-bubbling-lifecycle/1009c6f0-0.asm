
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1009c6f0 <.text+0x9b6f0>:
1009c6f0:	56                   	push   esi
1009c6f1:	57                   	push   edi
1009c6f2:	8b f9                	mov    edi,ecx
1009c6f4:	8b 07                	mov    eax,DWORD PTR [edi]
1009c6f6:	ff 50 30             	call   DWORD PTR [eax+0x30]
1009c6f9:	8b 77 04             	mov    esi,DWORD PTR [edi+0x4]
1009c6fc:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1009c701:	8b 96 b8 00 00 00    	mov    edx,DWORD PTR [esi+0xb8]
1009c707:	03 90 98 00 00 00    	add    edx,DWORD PTR [eax+0x98]
1009c70d:	52                   	push   edx
1009c70e:	ff b6 0c 02 00 00    	push   DWORD PTR [esi+0x20c]
1009c714:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
1009c71a:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1009c71d:	0f 57 c9             	xorps  xmm1,xmm1
1009c720:	83 c4 08             	add    esp,0x8
1009c723:	c7 80 0c 01 00 00 00 	mov    DWORD PTR [eax+0x10c],0x0
1009c72a:	00 00 00 
1009c72d:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1009c730:	c7 80 50 01 00 00 00 	mov    DWORD PTR [eax+0x150],0x0
1009c737:	00 00 00 
1009c73a:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1009c73d:	c7 80 4c 01 00 00 02 	mov    DWORD PTR [eax+0x14c],0x2
1009c744:	00 00 00 
1009c747:	8b 57 04             	mov    edx,DWORD PTR [edi+0x4]
1009c74a:	f3 0f 10 82 fc 01 00 	movss  xmm0,DWORD PTR [edx+0x1fc]
1009c751:	00 
1009c752:	0f 2f c1             	comiss xmm0,xmm1
1009c755:	77 07                	ja     0x1009c75e
1009c757:	0f 57 05 e0 13 1a 10 	xorps  xmm0,XMMWORD PTR ds:0x101a13e0
1009c75e:	f3 0f 2c c8          	cvttss2si ecx,xmm0
1009c762:	8b c1                	mov    eax,ecx
1009c764:	c1 f8 08             	sar    eax,0x8
1009c767:	66 0f 6e c0          	movd   xmm0,eax
1009c76b:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1009c76e:	0f b6 c1             	movzx  eax,cl
1009c771:	f3 0f 11 82 54 01 00 	movss  DWORD PTR [edx+0x154],xmm0
1009c778:	00 
1009c779:	66 0f 6e c0          	movd   xmm0,eax
1009c77d:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1009c780:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1009c783:	f3 0f 11 80 58 01 00 	movss  DWORD PTR [eax+0x158],xmm0
1009c78a:	00 
1009c78b:	33 c0                	xor    eax,eax
1009c78d:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
1009c790:	0f 2f 89 fc 01 00 00 	comiss xmm1,DWORD PTR [ecx+0x1fc]
1009c797:	0f 97 c0             	seta   al
1009c79a:	66 0f 6e c0          	movd   xmm0,eax
1009c79e:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1009c7a1:	f3 0f 11 81 5c 01 00 	movss  DWORD PTR [ecx+0x15c],xmm0
1009c7a8:	00 
1009c7a9:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1009c7ac:	f6 80 a4 01 00 00 01 	test   BYTE PTR [eax+0x1a4],0x1
1009c7b3:	75 23                	jne    0x1009c7d8
1009c7b5:	8b 07                	mov    eax,DWORD PTR [edi]
1009c7b7:	51                   	push   ecx
1009c7b8:	8b cf                	mov    ecx,edi
1009c7ba:	c7 47 78 00 4a 09 10 	mov    DWORD PTR [edi+0x78],0x10094a00
1009c7c1:	c7 04 24 00 00 00 40 	mov    DWORD PTR [esp],0x40000000
1009c7c8:	ff 50 08             	call   DWORD PTR [eax+0x8]
1009c7cb:	c7 87 e8 00 00 00 01 	mov    DWORD PTR [edi+0xe8],0x1
1009c7d2:	00 00 00 
1009c7d5:	5f                   	pop    edi
1009c7d6:	5e                   	pop    esi
1009c7d7:	c3                   	ret
1009c7d8:	c7 87 e8 00 00 00 00 	mov    DWORD PTR [edi+0xe8],0x0
1009c7df:	00 00 00 
1009c7e2:	5f                   	pop    edi
1009c7e3:	5e                   	pop    esi
1009c7e4:	c3                   	ret
