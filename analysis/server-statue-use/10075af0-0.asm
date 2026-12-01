
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10075af0 <.text+0x74af0>:
10075af0:	55                   	push   ebp
10075af1:	8b ec                	mov    ebp,esp
10075af3:	56                   	push   esi
10075af4:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10075af7:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10075afa:	85 f6                	test   esi,esi
10075afc:	75 13                	jne    0x10075b11
10075afe:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10075b04:	85 c0                	test   eax,eax
10075b06:	74 06                	je     0x10075b0e
10075b08:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
10075b0e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10075b11:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10075b17:	85 c9                	test   ecx,ecx
10075b19:	74 07                	je     0x10075b22
10075b1b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
10075b1e:	85 c0                	test   eax,eax
10075b20:	75 27                	jne    0x10075b49
10075b22:	68 88 01 00 00       	push   0x188
10075b27:	51                   	push   ecx
10075b28:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
10075b2e:	83 c4 08             	add    esp,0x8
10075b31:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10075b34:	85 c0                	test   eax,eax
10075b36:	74 0c                	je     0x10075b44
10075b38:	c7 00 50 aa 1b 10    	mov    DWORD PTR [eax],0x101baa50
10075b3e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10075b41:	5e                   	pop    esi
10075b42:	5d                   	pop    ebp
10075b43:	c3                   	ret
10075b44:	33 c0                	xor    eax,eax
10075b46:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10075b49:	5e                   	pop    esi
10075b4a:	5d                   	pop    ebp
10075b4b:	c3                   	ret
