
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10099840 <.text+0x98840>:
10099840:	53                   	push   ebx
10099841:	57                   	push   edi
10099842:	8b f9                	mov    edi,ecx
10099844:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10099847:	8b 90 b8 00 00 00    	mov    edx,DWORD PTR [eax+0xb8]
1009984d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10099852:	03 90 98 00 00 00    	add    edx,DWORD PTR [eax+0x98]
10099858:	52                   	push   edx
10099859:	e8 32 d1 07 00       	call   0x10116990
1009985e:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10099861:	83 c4 04             	add    esp,0x4
10099864:	8b 98 98 01 00 00    	mov    ebx,DWORD PTR [eax+0x198]
1009986a:	85 db                	test   ebx,ebx
1009986c:	74 3d                	je     0x100998ab
1009986e:	56                   	push   esi
1009986f:	8b b0 14 01 00 00    	mov    esi,DWORD PTR [eax+0x114]
10099875:	53                   	push   ebx
10099876:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
1009987c:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
1009987f:	83 c4 04             	add    esp,0x4
10099882:	89 81 10 01 00 00    	mov    DWORD PTR [ecx+0x110],eax
10099888:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1009988b:	89 b0 14 01 00 00    	mov    DWORD PTR [eax+0x114],esi
10099891:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10099894:	5e                   	pop    esi
10099895:	89 98 98 01 00 00    	mov    DWORD PTR [eax+0x198],ebx
1009989b:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1009989e:	5f                   	pop    edi
1009989f:	5b                   	pop    ebx
100998a0:	c7 80 08 01 00 00 0c 	mov    DWORD PTR [eax+0x108],0xc
100998a7:	00 00 00 
100998aa:	c3                   	ret
100998ab:	c7 80 10 01 00 00 00 	mov    DWORD PTR [eax+0x110],0x0
100998b2:	00 00 00 
100998b5:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100998b8:	5f                   	pop    edi
100998b9:	5b                   	pop    ebx
100998ba:	c7 80 14 01 00 00 00 	mov    DWORD PTR [eax+0x114],0x0
100998c1:	00 00 00 
100998c4:	c3                   	ret
