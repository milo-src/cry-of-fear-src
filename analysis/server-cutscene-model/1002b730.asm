
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1002b730 <.text+0x2a730>:
1002b730:	55                   	push   ebp
1002b731:	8b ec                	mov    ebp,esp
1002b733:	56                   	push   esi
1002b734:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1002b737:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1002b73a:	85 f6                	test   esi,esi
1002b73c:	75 13                	jne    0x1002b751
1002b73e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
1002b744:	85 c0                	test   eax,eax
1002b746:	74 06                	je     0x1002b74e
1002b748:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1002b74e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1002b751:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
1002b757:	85 c9                	test   ecx,ecx
1002b759:	74 07                	je     0x1002b762
1002b75b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1002b75e:	85 c0                	test   eax,eax
1002b760:	75 27                	jne    0x1002b789
1002b762:	68 90 01 00 00       	push   0x190
1002b767:	51                   	push   ecx
1002b768:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1002b76e:	83 c4 08             	add    esp,0x8
1002b771:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
1002b774:	85 c0                	test   eax,eax
1002b776:	74 0c                	je     0x1002b784
1002b778:	c7 00 48 c8 1a 10    	mov    DWORD PTR [eax],0x101ac848
1002b77e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1002b781:	5e                   	pop    esi
1002b782:	5d                   	pop    ebp
1002b783:	c3                   	ret
1002b784:	33 c0                	xor    eax,eax
1002b786:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1002b789:	5e                   	pop    esi
1002b78a:	5d                   	pop    ebp
1002b78b:	c3                   	ret
