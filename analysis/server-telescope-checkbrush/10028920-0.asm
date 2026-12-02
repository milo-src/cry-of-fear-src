
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10028920 <.text+0x27920>:
10028920:	55                   	push   ebp
10028921:	8b ec                	mov    ebp,esp
10028923:	56                   	push   esi
10028924:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10028927:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1002892a:	85 f6                	test   esi,esi
1002892c:	75 13                	jne    0x10028941
1002892e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10028934:	85 c0                	test   eax,eax
10028936:	74 06                	je     0x1002893e
10028938:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1002893e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10028941:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10028947:	85 c9                	test   ecx,ecx
10028949:	74 07                	je     0x10028952
1002894b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1002894e:	85 c0                	test   eax,eax
10028950:	75 27                	jne    0x10028979
10028952:	68 88 01 00 00       	push   0x188
10028957:	51                   	push   ecx
10028958:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1002895e:	83 c4 08             	add    esp,0x8
10028961:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10028964:	85 c0                	test   eax,eax
10028966:	74 0c                	je     0x10028974
10028968:	c7 00 d0 bf 1a 10    	mov    DWORD PTR [eax],0x101abfd0
1002896e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10028971:	5e                   	pop    esi
10028972:	5d                   	pop    ebp
10028973:	c3                   	ret
10028974:	33 c0                	xor    eax,eax
10028976:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10028979:	5e                   	pop    esi
1002897a:	5d                   	pop    ebp
1002897b:	c3                   	ret
