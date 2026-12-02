
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

101078f0 <.text+0x1068f0>:
101078f0:	55                   	push   ebp
101078f1:	8b ec                	mov    ebp,esp
101078f3:	56                   	push   esi
101078f4:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
101078f7:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
101078fa:	85 f6                	test   esi,esi
101078fc:	75 13                	jne    0x10107911
101078fe:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10107904:	85 c0                	test   eax,eax
10107906:	74 06                	je     0x1010790e
10107908:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1010790e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10107911:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10107917:	85 c9                	test   ecx,ecx
10107919:	74 07                	je     0x10107922
1010791b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1010791e:	85 c0                	test   eax,eax
10107920:	75 27                	jne    0x10107949
10107922:	68 e0 00 00 00       	push   0xe0
10107927:	51                   	push   ecx
10107928:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1010792e:	83 c4 08             	add    esp,0x8
10107931:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10107934:	85 c0                	test   eax,eax
10107936:	74 0c                	je     0x10107944
10107938:	c7 00 24 02 1e 10    	mov    DWORD PTR [eax],0x101e0224
1010793e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10107941:	5e                   	pop    esi
10107942:	5d                   	pop    ebp
10107943:	c3                   	ret
10107944:	33 c0                	xor    eax,eax
10107946:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10107949:	5e                   	pop    esi
1010794a:	5d                   	pop    ebp
1010794b:	c3                   	ret
