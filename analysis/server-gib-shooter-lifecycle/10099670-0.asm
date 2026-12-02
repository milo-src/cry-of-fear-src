
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10099670 <.text+0x98670>:
10099670:	83 3d ec 2e 22 10 01 	cmp    DWORD PTR ds:0x10222eec,0x1
10099677:	56                   	push   esi
10099678:	8b f1                	mov    esi,ecx
1009967a:	75 16                	jne    0x10099692
1009967c:	b8 10 13 1c 10       	mov    eax,0x101c1310
10099681:	50                   	push   eax
10099682:	e8 09 d3 07 00       	call   0x10116990
10099687:	83 c4 04             	add    esp,0x4
1009968a:	89 86 f8 00 00 00    	mov    DWORD PTR [esi+0xf8],eax
10099690:	5e                   	pop    esi
10099691:	c3                   	ret
10099692:	81 be 18 01 00 00 c3 	cmp    DWORD PTR [esi+0x118],0xc3
10099699:	00 00 00 
1009969c:	b9 70 ec 1b 10       	mov    ecx,0x101bec70
100996a1:	b8 84 ec 1b 10       	mov    eax,0x101bec84
100996a6:	0f 45 c1             	cmovne eax,ecx
100996a9:	50                   	push   eax
100996aa:	e8 e1 d2 07 00       	call   0x10116990
100996af:	83 c4 04             	add    esp,0x4
100996b2:	89 86 f8 00 00 00    	mov    DWORD PTR [esi+0xf8],eax
100996b8:	5e                   	pop    esi
100996b9:	c3                   	ret
