
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1008fb60 <.text+0x8eb60>:
1008fb60:	55                   	push   ebp
1008fb61:	8b ec                	mov    ebp,esp
1008fb63:	56                   	push   esi
1008fb64:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1008fb67:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1008fb6a:	85 f6                	test   esi,esi
1008fb6c:	75 13                	jne    0x1008fb81
1008fb6e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
1008fb74:	85 c0                	test   eax,eax
1008fb76:	74 06                	je     0x1008fb7e
1008fb78:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1008fb7e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1008fb81:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
1008fb87:	85 c9                	test   ecx,ecx
1008fb89:	74 07                	je     0x1008fb92
1008fb8b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1008fb8e:	85 c0                	test   eax,eax
1008fb90:	75 27                	jne    0x1008fbb9
1008fb92:	68 dc 00 00 00       	push   0xdc
1008fb97:	51                   	push   ecx
1008fb98:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1008fb9e:	83 c4 08             	add    esp,0x8
1008fba1:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
1008fba4:	85 c0                	test   eax,eax
1008fba6:	74 0c                	je     0x1008fbb4
1008fba8:	c7 00 e0 78 1c 10    	mov    DWORD PTR [eax],0x101c78e0
1008fbae:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1008fbb1:	5e                   	pop    esi
1008fbb2:	5d                   	pop    ebp
1008fbb3:	c3                   	ret
1008fbb4:	33 c0                	xor    eax,eax
1008fbb6:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1008fbb9:	5e                   	pop    esi
1008fbba:	5d                   	pop    ebp
1008fbbb:	c3                   	ret
