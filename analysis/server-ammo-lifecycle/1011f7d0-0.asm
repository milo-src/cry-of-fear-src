
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1011f7d0 <.text+0x11e7d0>:
1011f7d0:	55                   	push   ebp
1011f7d1:	8b ec                	mov    ebp,esp
1011f7d3:	83 ec 18             	sub    esp,0x18
1011f7d6:	56                   	push   esi
1011f7d7:	8b f1                	mov    esi,ecx
1011f7d9:	c7 45 f4 00 00 80 40 	mov    DWORD PTR [ebp-0xc],0x40800000
1011f7e0:	c7 45 f8 00 00 80 40 	mov    DWORD PTR [ebp-0x8],0x40800000
1011f7e7:	c7 45 fc 00 00 00 41 	mov    DWORD PTR [ebp-0x4],0x41000000
1011f7ee:	c7 45 e8 00 00 80 c0 	mov    DWORD PTR [ebp-0x18],0xc0800000
1011f7f5:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1011f7f8:	c7 45 ec 00 00 80 c0 	mov    DWORD PTR [ebp-0x14],0xc0800000
1011f7ff:	c7 45 f0 00 00 00 00 	mov    DWORD PTR [ebp-0x10],0x0
1011f806:	c7 80 08 01 00 00 06 	mov    DWORD PTR [eax+0x108],0x6
1011f80d:	00 00 00 
1011f810:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1011f813:	c7 80 0c 01 00 00 01 	mov    DWORD PTR [eax+0x10c],0x1
1011f81a:	00 00 00 
1011f81d:	8d 45 f4             	lea    eax,[ebp-0xc]
1011f820:	50                   	push   eax
1011f821:	8d 45 e8             	lea    eax,[ebp-0x18]
1011f824:	50                   	push   eax
1011f825:	ff 76 04             	push   DWORD PTR [esi+0x4]
1011f828:	e8 03 a8 ff ff       	call   0x1011a030
1011f82d:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1011f830:	83 c0 08             	add    eax,0x8
1011f833:	50                   	push   eax
1011f834:	56                   	push   esi
1011f835:	e8 a6 a7 ff ff       	call   0x10119fe0
1011f83a:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1011f83d:	83 c4 14             	add    esp,0x14
1011f840:	83 b8 54 02 00 00 01 	cmp    DWORD PTR [eax+0x254],0x1
1011f847:	75 07                	jne    0x1011f850
1011f849:	c7 46 7c e0 c5 11 10 	mov    DWORD PTR [esi+0x7c],0x1011c5e0
1011f850:	c7 80 60 01 00 00 63 	mov    DWORD PTR [eax+0x160],0x63
1011f857:	00 00 00 
1011f85a:	8b 4e 14             	mov    ecx,DWORD PTR [esi+0x14]
1011f85d:	c7 86 80 00 00 00 b0 	mov    DWORD PTR [esi+0x80],0x10017ab0
1011f864:	7a 01 10 
1011f867:	85 c9                	test   ecx,ecx
1011f869:	74 16                	je     0x1011f881
1011f86b:	8b 01                	mov    eax,DWORD PTR [ecx]
1011f86d:	ff 50 40             	call   DWORD PTR [eax+0x40]
1011f870:	83 e0 02             	and    eax,0x2
1011f873:	83 c8 08             	or     eax,0x8
1011f876:	89 86 dc 00 00 00    	mov    DWORD PTR [esi+0xdc],eax
1011f87c:	5e                   	pop    esi
1011f87d:	8b e5                	mov    esp,ebp
1011f87f:	5d                   	pop    ebp
1011f880:	c3                   	ret
1011f881:	b8 02 00 00 00       	mov    eax,0x2
1011f886:	83 c8 08             	or     eax,0x8
1011f889:	89 86 dc 00 00 00    	mov    DWORD PTR [esi+0xdc],eax
1011f88f:	5e                   	pop    esi
1011f890:	8b e5                	mov    esp,ebp
1011f892:	5d                   	pop    ebp
1011f893:	c3                   	ret
