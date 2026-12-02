
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100fc830 <.text+0xfb830>:
100fc830:	55                   	push   ebp
100fc831:	8b ec                	mov    ebp,esp
100fc833:	56                   	push   esi
100fc834:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100fc837:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
100fc83a:	85 f6                	test   esi,esi
100fc83c:	75 13                	jne    0x100fc851
100fc83e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
100fc844:	85 c0                	test   eax,eax
100fc846:	74 06                	je     0x100fc84e
100fc848:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
100fc84e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
100fc851:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
100fc857:	85 c9                	test   ecx,ecx
100fc859:	74 07                	je     0x100fc862
100fc85b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
100fc85e:	85 c0                	test   eax,eax
100fc860:	75 27                	jne    0x100fc889
100fc862:	68 e0 00 00 00       	push   0xe0
100fc867:	51                   	push   ecx
100fc868:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
100fc86e:	83 c4 08             	add    esp,0x8
100fc871:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
100fc874:	85 c0                	test   eax,eax
100fc876:	74 0c                	je     0x100fc884
100fc878:	c7 00 6c ea 1d 10    	mov    DWORD PTR [eax],0x101dea6c
100fc87e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
100fc881:	5e                   	pop    esi
100fc882:	5d                   	pop    ebp
100fc883:	c3                   	ret
100fc884:	33 c0                	xor    eax,eax
100fc886:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
100fc889:	5e                   	pop    esi
100fc88a:	5d                   	pop    ebp
100fc88b:	c3                   	ret
