
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100aa8e0 <.text+0xa98e0>:
100aa8e0:	55                   	push   ebp
100aa8e1:	8b ec                	mov    ebp,esp
100aa8e3:	56                   	push   esi
100aa8e4:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100aa8e7:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
100aa8ea:	85 f6                	test   esi,esi
100aa8ec:	75 13                	jne    0x100aa901
100aa8ee:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
100aa8f4:	85 c0                	test   eax,eax
100aa8f6:	74 06                	je     0x100aa8fe
100aa8f8:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
100aa8fe:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
100aa901:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
100aa907:	85 c9                	test   ecx,ecx
100aa909:	74 07                	je     0x100aa912
100aa90b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
100aa90e:	85 c0                	test   eax,eax
100aa910:	75 27                	jne    0x100aa939
100aa912:	68 70 03 00 00       	push   0x370
100aa917:	51                   	push   ecx
100aa918:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
100aa91e:	83 c4 08             	add    esp,0x8
100aa921:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
100aa924:	85 c0                	test   eax,eax
100aa926:	74 0c                	je     0x100aa934
100aa928:	c7 00 88 a9 1c 10    	mov    DWORD PTR [eax],0x101ca988
100aa92e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
100aa931:	5e                   	pop    esi
100aa932:	5d                   	pop    ebp
100aa933:	c3                   	ret
100aa934:	33 c0                	xor    eax,eax
100aa936:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
100aa939:	5e                   	pop    esi
100aa93a:	5d                   	pop    ebp
100aa93b:	c3                   	ret
