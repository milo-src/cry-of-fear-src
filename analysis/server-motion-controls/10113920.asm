
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10113920 <.text+0x112920>:
10113920:	55                   	push   ebp
10113921:	8b ec                	mov    ebp,esp
10113923:	57                   	push   edi
10113924:	8b f9                	mov    edi,ecx
10113926:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10113929:	8b 88 cc 01 00 00    	mov    ecx,DWORD PTR [eax+0x1cc]
1011392f:	85 c9                	test   ecx,ecx
10113931:	0f 84 8b 00 00 00    	je     0x101139c2
10113937:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1011393c:	53                   	push   ebx
1011393d:	8b 5d 08             	mov    ebx,DWORD PTR [ebp+0x8]
10113940:	56                   	push   esi
10113941:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10113947:	53                   	push   ebx
10113948:	03 c1                	add    eax,ecx
1011394a:	50                   	push   eax
1011394b:	6a 00                	push   0x0
1011394d:	e8 ae 4b 00 00       	call   0x10118500
10113952:	8b f0                	mov    esi,eax
10113954:	83 c4 0c             	add    esp,0xc
10113957:	85 f6                	test   esi,esi
10113959:	75 37                	jne    0x10113992
1011395b:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10113960:	8b 57 04             	mov    edx,DWORD PTR [edi+0x4]
10113963:	8b 88 98 00 00 00    	mov    ecx,DWORD PTR [eax+0x98]
10113969:	8b 82 cc 01 00 00    	mov    eax,DWORD PTR [edx+0x1cc]
1011396f:	03 c1                	add    eax,ecx
10113971:	50                   	push   eax
10113972:	8b 82 d0 01 00 00    	mov    eax,DWORD PTR [edx+0x1d0]
10113978:	03 c1                	add    eax,ecx
1011397a:	50                   	push   eax
1011397b:	68 00 3c 1e 10       	push   0x101e3c00
10113980:	6a 04                	push   0x4
10113982:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
10113988:	83 c4 10             	add    esp,0x10
1011398b:	5e                   	pop    esi
1011398c:	5b                   	pop    ebx
1011398d:	5f                   	pop    edi
1011398e:	5d                   	pop    ebp
1011398f:	c2 10 00             	ret    0x10
10113992:	53                   	push   ebx
10113993:	56                   	push   esi
10113994:	8b cf                	mov    ecx,edi
10113996:	e8 75 5b ff ff       	call   0x10109510
1011399b:	a1 88 31 22 10       	mov    eax,ds:0x10223188
101139a0:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
101139a3:	53                   	push   ebx
101139a4:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
101139aa:	03 81 cc 01 00 00    	add    eax,DWORD PTR [ecx+0x1cc]
101139b0:	50                   	push   eax
101139b1:	56                   	push   esi
101139b2:	e8 49 4b 00 00       	call   0x10118500
101139b7:	8b f0                	mov    esi,eax
101139b9:	83 c4 0c             	add    esp,0xc
101139bc:	85 f6                	test   esi,esi
101139be:	75 d2                	jne    0x10113992
101139c0:	5e                   	pop    esi
101139c1:	5b                   	pop    ebx
101139c2:	5f                   	pop    edi
101139c3:	5d                   	pop    ebp
101139c4:	c2 10 00             	ret    0x10
