
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1002ed60 <.text+0x2dd60>:
1002ed60:	55                   	push   ebp
1002ed61:	8b ec                	mov    ebp,esp
1002ed63:	56                   	push   esi
1002ed64:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1002ed67:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1002ed6a:	85 f6                	test   esi,esi
1002ed6c:	75 13                	jne    0x1002ed81
1002ed6e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
1002ed74:	85 c0                	test   eax,eax
1002ed76:	74 06                	je     0x1002ed7e
1002ed78:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1002ed7e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1002ed81:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
1002ed87:	85 c9                	test   ecx,ecx
1002ed89:	74 07                	je     0x1002ed92
1002ed8b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1002ed8e:	85 c0                	test   eax,eax
1002ed90:	75 27                	jne    0x1002edb9
1002ed92:	68 ec 00 00 00       	push   0xec
1002ed97:	51                   	push   ecx
1002ed98:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1002ed9e:	83 c4 08             	add    esp,0x8
1002eda1:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
1002eda4:	85 c0                	test   eax,eax
1002eda6:	74 0c                	je     0x1002edb4
1002eda8:	c7 00 8c d3 1a 10    	mov    DWORD PTR [eax],0x101ad38c
1002edae:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1002edb1:	5e                   	pop    esi
1002edb2:	5d                   	pop    ebp
1002edb3:	c3                   	ret
1002edb4:	33 c0                	xor    eax,eax
1002edb6:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1002edb9:	5e                   	pop    esi
1002edba:	5d                   	pop    ebp
1002edbb:	c3                   	ret
