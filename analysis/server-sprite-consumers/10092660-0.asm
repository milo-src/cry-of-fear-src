
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10092660 <.text+0x91660>:
10092660:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10092665:	56                   	push   esi
10092666:	8b f1                	mov    esi,ecx
10092668:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1009266c:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
1009266f:	0f 2f 82 e8 01 00 00 	comiss xmm0,DWORD PTR [edx+0x1e8]
10092676:	76 0b                	jbe    0x10092683
10092678:	56                   	push   esi
10092679:	e8 82 72 08 00       	call   0x10119900
1009267e:	83 c4 04             	add    esp,0x4
10092681:	5e                   	pop    esi
10092682:	c3                   	ret
10092683:	e8 88 ff ff ff       	call   0x10092610
10092688:	8b 06                	mov    eax,DWORD PTR [esi]
1009268a:	51                   	push   ecx
1009268b:	8b ce                	mov    ecx,esi
1009268d:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
10092694:	ff 50 08             	call   DWORD PTR [eax+0x8]
10092697:	5e                   	pop    esi
10092698:	c3                   	ret
