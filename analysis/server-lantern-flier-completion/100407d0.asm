
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100407d0 <.text+0x3f7d0>:
100407d0:	55                   	push   ebp
100407d1:	8b ec                	mov    ebp,esp
100407d3:	f3 0f 10 4d 0c       	movss  xmm1,DWORD PTR [ebp+0xc]
100407d8:	0f 57 d2             	xorps  xmm2,xmm2
100407db:	f3 0f 5c 89 f0 00 00 	subss  xmm1,DWORD PTR [ecx+0xf0]
100407e2:	00 
100407e3:	0f 2f ca             	comiss xmm1,xmm2
100407e6:	f3 0f 11 4d 0c       	movss  DWORD PTR [ebp+0xc],xmm1
100407eb:	76 3b                	jbe    0x10040828
100407ed:	8b 45 10             	mov    eax,DWORD PTR [ebp+0x10]
100407f0:	f3 0f 10 1d 1c 1f 1a 	movss  xmm3,DWORD PTR ds:0x101a1f1c
100407f7:	10 
100407f8:	f3 0f 10 40 08       	movss  xmm0,DWORD PTR [eax+0x8]
100407fd:	0f 2f c2             	comiss xmm0,xmm2
10040800:	72 05                	jb     0x10040807
10040802:	0f 28 d3             	movaps xmm2,xmm3
10040805:	eb 08                	jmp    0x1004080f
10040807:	f3 0f 10 15 00 1f 1a 	movss  xmm2,DWORD PTR ds:0x101a1f00
1004080e:	10 
1004080f:	f3 0f 59 c2          	mulss  xmm0,xmm2
10040813:	f3 0f 58 c3          	addss  xmm0,xmm3
10040817:	0f 2f c1             	comiss xmm0,xmm1
1004081a:	f3 0f 11 45 10       	movss  DWORD PTR [ebp+0x10],xmm0
1004081f:	77 2e                	ja     0x1004084f
10040821:	d9 45 10             	fld    DWORD PTR [ebp+0x10]
10040824:	5d                   	pop    ebp
10040825:	c2 0c 00             	ret    0xc
10040828:	0f 2f d1             	comiss xmm2,xmm1
1004082b:	76 30                	jbe    0x1004085d
1004082d:	8b 45 10             	mov    eax,DWORD PTR [ebp+0x10]
10040830:	f3 0f 10 40 08       	movss  xmm0,DWORD PTR [eax+0x8]
10040835:	f3 0f 59 05 fc 1e 1a 	mulss  xmm0,DWORD PTR ds:0x101a1efc
1004083c:	10 
1004083d:	f3 0f 5c 05 c8 fe 1a 	subss  xmm0,DWORD PTR ds:0x101afec8
10040844:	10 
10040845:	0f 2f c8             	comiss xmm1,xmm0
10040848:	f3 0f 11 45 10       	movss  DWORD PTR [ebp+0x10],xmm0
1004084d:	76 07                	jbe    0x10040856
1004084f:	d9 45 0c             	fld    DWORD PTR [ebp+0xc]
10040852:	5d                   	pop    ebp
10040853:	c2 0c 00             	ret    0xc
10040856:	d9 45 10             	fld    DWORD PTR [ebp+0x10]
10040859:	5d                   	pop    ebp
1004085a:	c2 0c 00             	ret    0xc
1004085d:	d9 ee                	fldz
1004085f:	5d                   	pop    ebp
10040860:	c2 0c 00             	ret    0xc
