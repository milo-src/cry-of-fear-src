
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10108730 <.text+0x107730>:
10108730:	55                   	push   ebp
10108731:	8b ec                	mov    ebp,esp
10108733:	56                   	push   esi
10108734:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10108737:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1010873a:	85 f6                	test   esi,esi
1010873c:	75 13                	jne    0x10108751
1010873e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10108744:	85 c0                	test   eax,eax
10108746:	74 06                	je     0x1010874e
10108748:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1010874e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10108751:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10108757:	85 c9                	test   ecx,ecx
10108759:	74 07                	je     0x10108762
1010875b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1010875e:	85 c0                	test   eax,eax
10108760:	75 27                	jne    0x10108789
10108762:	68 90 01 00 00       	push   0x190
10108767:	51                   	push   ecx
10108768:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1010876e:	83 c4 08             	add    esp,0x8
10108771:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10108774:	85 c0                	test   eax,eax
10108776:	74 0c                	je     0x10108784
10108778:	c7 00 c0 4f 1e 10    	mov    DWORD PTR [eax],0x101e4fc0
1010877e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10108781:	5e                   	pop    esi
10108782:	5d                   	pop    ebp
10108783:	c3                   	ret
10108784:	33 c0                	xor    eax,eax
10108786:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10108789:	5e                   	pop    esi
1010878a:	5d                   	pop    ebp
1010878b:	c3                   	ret
