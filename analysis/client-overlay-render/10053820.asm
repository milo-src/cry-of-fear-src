
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

10053820 <.text+0x52820>:
10053820:	55                   	push   ebp
10053821:	8b ec                	mov    ebp,esp
10053823:	83 7d 08 01          	cmp    DWORD PTR [ebp+0x8],0x1
10053827:	74 04                	je     0x1005382d
10053829:	33 c0                	xor    eax,eax
1005382b:	5d                   	pop    ebp
1005382c:	c3                   	ret
1005382d:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
10053830:	b9 2b 00 00 00       	mov    ecx,0x2b
10053835:	56                   	push   esi
10053836:	8b 75 10             	mov    esi,DWORD PTR [ebp+0x10]
10053839:	57                   	push   edi
1005383a:	c7 00 30 f8 18 10    	mov    DWORD PTR [eax],0x1018f830
10053840:	bf b0 57 54 10       	mov    edi,0x105457b0
10053845:	f3 a5                	rep movs DWORD PTR es:[edi],DWORD PTR ds:[esi]
10053847:	e8 c4 ff ff ff       	call   0x10053810
1005384c:	5f                   	pop    edi
1005384d:	b8 01 00 00 00       	mov    eax,0x1
10053852:	5e                   	pop    esi
10053853:	5d                   	pop    ebp
10053854:	c3                   	ret
