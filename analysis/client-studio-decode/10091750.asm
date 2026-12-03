
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

10091750 <.text+0x90750>:
10091750:	55                   	push   ebp
10091751:	8b ec                	mov    ebp,esp
10091753:	8b 4d 0c             	mov    ecx,DWORD PTR [ebp+0xc]
10091756:	33 d2                	xor    edx,edx
10091758:	56                   	push   esi
10091759:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1009175c:	2b f1                	sub    esi,ecx
1009175e:	66 90                	xchg   ax,ax
10091760:	f3 0f 10 04 0e       	movss  xmm0,DWORD PTR [esi+ecx*1]
10091765:	0f 2e 01             	ucomiss xmm0,DWORD PTR [ecx]
10091768:	9f                   	lahf
10091769:	f6 c4 44             	test   ah,0x44
1009176c:	7a 11                	jp     0x1009177f
1009176e:	42                   	inc    edx
1009176f:	83 c1 04             	add    ecx,0x4
10091772:	83 fa 03             	cmp    edx,0x3
10091775:	7c e9                	jl     0x10091760
10091777:	b8 01 00 00 00       	mov    eax,0x1
1009177c:	5e                   	pop    esi
1009177d:	5d                   	pop    ebp
1009177e:	c3                   	ret
1009177f:	33 c0                	xor    eax,eax
10091781:	5e                   	pop    esi
10091782:	5d                   	pop    ebp
10091783:	c3                   	ret
