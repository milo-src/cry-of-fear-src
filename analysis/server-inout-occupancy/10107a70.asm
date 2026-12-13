
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10107a70 <.text+0x106a70>:
10107a70:	55                   	push   ebp
10107a71:	8b ec                	mov    ebp,esp
10107a73:	56                   	push   esi
10107a74:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10107a77:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10107a7a:	85 f6                	test   esi,esi
10107a7c:	75 13                	jne    0x10107a91
10107a7e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10107a84:	85 c0                	test   eax,eax
10107a86:	74 06                	je     0x10107a8e
10107a88:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
10107a8e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10107a91:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10107a97:	85 c9                	test   ecx,ecx
10107a99:	74 07                	je     0x10107aa2
10107a9b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
10107a9e:	85 c0                	test   eax,eax
10107aa0:	75 27                	jne    0x10107ac9
10107aa2:	68 ec 00 00 00       	push   0xec
10107aa7:	51                   	push   ecx
10107aa8:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
10107aae:	83 c4 08             	add    esp,0x8
10107ab1:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10107ab4:	85 c0                	test   eax,eax
10107ab6:	74 0c                	je     0x10107ac4
10107ab8:	c7 00 04 20 1e 10    	mov    DWORD PTR [eax],0x101e2004
10107abe:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10107ac1:	5e                   	pop    esi
10107ac2:	5d                   	pop    ebp
10107ac3:	c3                   	ret
10107ac4:	33 c0                	xor    eax,eax
10107ac6:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10107ac9:	5e                   	pop    esi
10107aca:	5d                   	pop    ebp
10107acb:	c3                   	ret
