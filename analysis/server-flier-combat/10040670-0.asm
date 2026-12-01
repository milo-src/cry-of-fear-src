
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10040670 <.text+0x3f670>:
10040670:	55                   	push   ebp
10040671:	8b ec                	mov    ebp,esp
10040673:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
10040676:	f3 0f 10 48 10       	movss  xmm1,DWORD PTR [eax+0x10]
1004067b:	f3 0f 5c 89 fc 02 00 	subss  xmm1,DWORD PTR [ecx+0x2fc]
10040682:	00 
10040683:	0f 2f 0d 28 97 1a 10 	comiss xmm1,DWORD PTR ds:0x101a9728
1004068a:	72 24                	jb     0x100406b0
1004068c:	f3 0f 10 05 c0 fe 1a 	movss  xmm0,DWORD PTR ds:0x101afec0
10040693:	10 
10040694:	0f 2f c1             	comiss xmm0,xmm1
10040697:	76 17                	jbe    0x100406b0
10040699:	f3 0f 10 05 bc fe 1a 	movss  xmm0,DWORD PTR ds:0x101afebc
100406a0:	10 
100406a1:	0f 2f 45 0c          	comiss xmm0,DWORD PTR [ebp+0xc]
100406a5:	72 09                	jb     0x100406b0
100406a7:	b8 01 00 00 00       	mov    eax,0x1
100406ac:	5d                   	pop    ebp
100406ad:	c2 08 00             	ret    0x8
100406b0:	33 c0                	xor    eax,eax
100406b2:	5d                   	pop    ebp
100406b3:	c2 08 00             	ret    0x8
