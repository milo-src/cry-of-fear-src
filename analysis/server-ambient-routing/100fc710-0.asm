
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100fc710 <.text+0xfb710>:
100fc710:	55                   	push   ebp
100fc711:	8b ec                	mov    ebp,esp
100fc713:	56                   	push   esi
100fc714:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100fc717:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
100fc71a:	85 f6                	test   esi,esi
100fc71c:	75 13                	jne    0x100fc731
100fc71e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
100fc724:	85 c0                	test   eax,eax
100fc726:	74 06                	je     0x100fc72e
100fc728:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
100fc72e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
100fc731:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
100fc737:	85 c9                	test   ecx,ecx
100fc739:	74 07                	je     0x100fc742
100fc73b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
100fc73e:	85 c0                	test   eax,eax
100fc740:	75 27                	jne    0x100fc769
100fc742:	68 54 01 00 00       	push   0x154
100fc747:	51                   	push   ecx
100fc748:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
100fc74e:	83 c4 08             	add    esp,0x8
100fc751:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
100fc754:	85 c0                	test   eax,eax
100fc756:	74 0c                	je     0x100fc764
100fc758:	c7 00 fc e4 1d 10    	mov    DWORD PTR [eax],0x101de4fc
100fc75e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
100fc761:	5e                   	pop    esi
100fc762:	5d                   	pop    ebp
100fc763:	c3                   	ret
100fc764:	33 c0                	xor    eax,eax
100fc766:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
100fc769:	5e                   	pop    esi
100fc76a:	5d                   	pop    ebp
100fc76b:	c3                   	ret
