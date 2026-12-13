
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10049710 <.text+0x48710>:
10049710:	55                   	push   ebp
10049711:	8b ec                	mov    ebp,esp
10049713:	56                   	push   esi
10049714:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10049717:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1004971a:	85 f6                	test   esi,esi
1004971c:	75 13                	jne    0x10049731
1004971e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10049724:	85 c0                	test   eax,eax
10049726:	74 06                	je     0x1004972e
10049728:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1004972e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10049731:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10049737:	85 c9                	test   ecx,ecx
10049739:	74 07                	je     0x10049742
1004973b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1004973e:	85 c0                	test   eax,eax
10049740:	75 27                	jne    0x10049769
10049742:	68 dc 00 00 00       	push   0xdc
10049747:	51                   	push   ecx
10049748:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1004974e:	83 c4 08             	add    esp,0x8
10049751:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10049754:	85 c0                	test   eax,eax
10049756:	74 0c                	je     0x10049764
10049758:	c7 00 d0 11 1b 10    	mov    DWORD PTR [eax],0x101b11d0
1004975e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10049761:	5e                   	pop    esi
10049762:	5d                   	pop    ebp
10049763:	c3                   	ret
10049764:	33 c0                	xor    eax,eax
10049766:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10049769:	5e                   	pop    esi
1004976a:	5d                   	pop    ebp
1004976b:	c3                   	ret
