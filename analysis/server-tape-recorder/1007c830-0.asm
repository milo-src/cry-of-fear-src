
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1007c830 <.text+0x7b830>:
1007c830:	55                   	push   ebp
1007c831:	8b ec                	mov    ebp,esp
1007c833:	83 ec 18             	sub    esp,0x18
1007c836:	56                   	push   esi
1007c837:	8b f1                	mov    esi,ecx
1007c839:	8b 06                	mov    eax,DWORD PTR [esi]
1007c83b:	ff 50 30             	call   DWORD PTR [eax+0x30]
1007c83e:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1007c841:	8b 91 b8 00 00 00    	mov    edx,DWORD PTR [ecx+0xb8]
1007c847:	85 d2                	test   edx,edx
1007c849:	74 10                	je     0x1007c85b
1007c84b:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007c850:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1007c856:	03 c2                	add    eax,edx
1007c858:	50                   	push   eax
1007c859:	eb 05                	jmp    0x1007c860
1007c85b:	68 c8 4a 1b 10       	push   0x101b4ac8
1007c860:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
1007c866:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
1007c86c:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007c86f:	83 c4 08             	add    esp,0x8
1007c872:	83 c0 08             	add    eax,0x8
1007c875:	50                   	push   eax
1007c876:	56                   	push   esi
1007c877:	e8 64 d7 09 00       	call   0x10119fe0
1007c87c:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007c87f:	c7 45 f4 00 00 20 41 	mov    DWORD PTR [ebp-0xc],0x41200000
1007c886:	c7 45 f8 00 00 c0 40 	mov    DWORD PTR [ebp-0x8],0x40c00000
1007c88d:	c7 45 fc 00 00 00 3f 	mov    DWORD PTR [ebp-0x4],0x3f000000
1007c894:	c7 80 0c 01 00 00 02 	mov    DWORD PTR [eax+0x10c],0x2
1007c89b:	00 00 00 
1007c89e:	8d 45 f4             	lea    eax,[ebp-0xc]
1007c8a1:	50                   	push   eax
1007c8a2:	8d 45 e8             	lea    eax,[ebp-0x18]
1007c8a5:	c7 45 e8 00 00 20 c1 	mov    DWORD PTR [ebp-0x18],0xc1200000
1007c8ac:	50                   	push   eax
1007c8ad:	ff 76 04             	push   DWORD PTR [esi+0x4]
1007c8b0:	c7 45 ec 00 00 c0 c0 	mov    DWORD PTR [ebp-0x14],0xc0c00000
1007c8b7:	c7 45 f0 00 00 00 bf 	mov    DWORD PTR [ebp-0x10],0xbf000000
1007c8be:	e8 6d d7 09 00       	call   0x1011a030
1007c8c3:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007c8c6:	83 c4 14             	add    esp,0x14
1007c8c9:	f6 80 a4 01 00 00 02 	test   BYTE PTR [eax+0x1a4],0x2
1007c8d0:	75 24                	jne    0x1007c8f6
1007c8d2:	f3 0f 10 40 10       	movss  xmm0,DWORD PTR [eax+0x10]
1007c8d7:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
1007c8de:	10 
1007c8df:	f3 0f 11 40 10       	movss  DWORD PTR [eax+0x10],xmm0
1007c8e4:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007c8e7:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1007c8ed:	ff 15 b0 2f 22 10    	call   DWORD PTR ds:0x10222fb0
1007c8f3:	83 c4 04             	add    esp,0x4
1007c8f6:	8b 06                	mov    eax,DWORD PTR [esi]
1007c8f8:	51                   	push   ecx
1007c8f9:	8b ce                	mov    ecx,esi
1007c8fb:	c7 86 80 00 00 00 30 	mov    DWORD PTR [esi+0x80],0x1007c930
1007c902:	c9 07 10 
1007c905:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1007c90c:	ff 50 08             	call   DWORD PTR [eax+0x8]
1007c90f:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007c912:	c7 46 78 40 c4 07 10 	mov    DWORD PTR [esi+0x78],0x1007c440
1007c919:	5e                   	pop    esi
1007c91a:	c7 80 60 01 00 00 a7 	mov    DWORD PTR [eax+0x160],0xa7
1007c921:	00 00 00 
1007c924:	8b e5                	mov    esp,ebp
1007c926:	5d                   	pop    ebp
1007c927:	c3                   	ret
