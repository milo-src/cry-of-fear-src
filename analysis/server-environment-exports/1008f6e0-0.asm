
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1008f6e0 <.text+0x8e6e0>:
1008f6e0:	55                   	push   ebp
1008f6e1:	8b ec                	mov    ebp,esp
1008f6e3:	56                   	push   esi
1008f6e4:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1008f6e7:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1008f6ea:	85 f6                	test   esi,esi
1008f6ec:	75 13                	jne    0x1008f701
1008f6ee:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
1008f6f4:	85 c0                	test   eax,eax
1008f6f6:	74 06                	je     0x1008f6fe
1008f6f8:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1008f6fe:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1008f701:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
1008f707:	85 c9                	test   ecx,ecx
1008f709:	74 07                	je     0x1008f712
1008f70b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1008f70e:	85 c0                	test   eax,eax
1008f710:	75 27                	jne    0x1008f739
1008f712:	68 ec 00 00 00       	push   0xec
1008f717:	51                   	push   ecx
1008f718:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1008f71e:	83 c4 08             	add    esp,0x8
1008f721:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
1008f724:	85 c0                	test   eax,eax
1008f726:	74 0c                	je     0x1008f734
1008f728:	c7 00 e4 0b 1c 10    	mov    DWORD PTR [eax],0x101c0be4
1008f72e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1008f731:	5e                   	pop    esi
1008f732:	5d                   	pop    ebp
1008f733:	c3                   	ret
1008f734:	33 c0                	xor    eax,eax
1008f736:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1008f739:	5e                   	pop    esi
1008f73a:	5d                   	pop    ebp
1008f73b:	c3                   	ret
