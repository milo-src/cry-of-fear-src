
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10108910 <.text+0x107910>:
10108910:	55                   	push   ebp
10108911:	8b ec                	mov    ebp,esp
10108913:	56                   	push   esi
10108914:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10108917:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1010891a:	85 f6                	test   esi,esi
1010891c:	75 13                	jne    0x10108931
1010891e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10108924:	85 c0                	test   eax,eax
10108926:	74 06                	je     0x1010892e
10108928:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1010892e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10108931:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10108937:	85 c9                	test   ecx,ecx
10108939:	74 07                	je     0x10108942
1010893b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1010893e:	85 c0                	test   eax,eax
10108940:	75 27                	jne    0x10108969
10108942:	68 f0 00 00 00       	push   0xf0
10108947:	51                   	push   ecx
10108948:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1010894e:	83 c4 08             	add    esp,0x8
10108951:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10108954:	85 c0                	test   eax,eax
10108956:	74 0c                	je     0x10108964
10108958:	c7 00 38 35 1e 10    	mov    DWORD PTR [eax],0x101e3538
1010895e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10108961:	5e                   	pop    esi
10108962:	5d                   	pop    ebp
10108963:	c3                   	ret
10108964:	33 c0                	xor    eax,eax
10108966:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10108969:	5e                   	pop    esi
1010896a:	5d                   	pop    ebp
1010896b:	c3                   	ret
