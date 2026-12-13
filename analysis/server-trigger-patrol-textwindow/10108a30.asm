
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10108a30 <.text+0x107a30>:
10108a30:	55                   	push   ebp
10108a31:	8b ec                	mov    ebp,esp
10108a33:	56                   	push   esi
10108a34:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10108a37:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10108a3a:	85 f6                	test   esi,esi
10108a3c:	75 13                	jne    0x10108a51
10108a3e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10108a44:	85 c0                	test   eax,eax
10108a46:	74 06                	je     0x10108a4e
10108a48:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
10108a4e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10108a51:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10108a57:	85 c9                	test   ecx,ecx
10108a59:	74 07                	je     0x10108a62
10108a5b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
10108a5e:	85 c0                	test   eax,eax
10108a60:	75 27                	jne    0x10108a89
10108a62:	68 dc 00 00 00       	push   0xdc
10108a67:	51                   	push   ecx
10108a68:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
10108a6e:	83 c4 08             	add    esp,0x8
10108a71:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10108a74:	85 c0                	test   eax,eax
10108a76:	74 0c                	je     0x10108a84
10108a78:	c7 00 18 43 1e 10    	mov    DWORD PTR [eax],0x101e4318
10108a7e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10108a81:	5e                   	pop    esi
10108a82:	5d                   	pop    ebp
10108a83:	c3                   	ret
10108a84:	33 c0                	xor    eax,eax
10108a86:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10108a89:	5e                   	pop    esi
10108a8a:	5d                   	pop    ebp
10108a8b:	c3                   	ret
