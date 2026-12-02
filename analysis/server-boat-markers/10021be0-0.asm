
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10021be0 <.text+0x20be0>:
10021be0:	55                   	push   ebp
10021be1:	8b ec                	mov    ebp,esp
10021be3:	56                   	push   esi
10021be4:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10021be7:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10021bea:	85 f6                	test   esi,esi
10021bec:	75 13                	jne    0x10021c01
10021bee:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10021bf4:	85 c0                	test   eax,eax
10021bf6:	74 06                	je     0x10021bfe
10021bf8:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
10021bfe:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10021c01:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10021c07:	85 c9                	test   ecx,ecx
10021c09:	74 07                	je     0x10021c12
10021c0b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
10021c0e:	85 c0                	test   eax,eax
10021c10:	75 27                	jne    0x10021c39
10021c12:	68 dc 00 00 00       	push   0xdc
10021c17:	51                   	push   ecx
10021c18:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
10021c1e:	83 c4 08             	add    esp,0x8
10021c21:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10021c24:	85 c0                	test   eax,eax
10021c26:	74 0c                	je     0x10021c34
10021c28:	c7 00 40 a7 1a 10    	mov    DWORD PTR [eax],0x101aa740
10021c2e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10021c31:	5e                   	pop    esi
10021c32:	5d                   	pop    ebp
10021c33:	c3                   	ret
10021c34:	33 c0                	xor    eax,eax
10021c36:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10021c39:	5e                   	pop    esi
10021c3a:	5d                   	pop    ebp
10021c3b:	c3                   	ret
