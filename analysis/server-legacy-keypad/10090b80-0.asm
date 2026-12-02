
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10090b80 <.text+0x8fb80>:
10090b80:	55                   	push   ebp
10090b81:	8b ec                	mov    ebp,esp
10090b83:	56                   	push   esi
10090b84:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10090b87:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10090b8a:	85 f6                	test   esi,esi
10090b8c:	75 13                	jne    0x10090ba1
10090b8e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10090b94:	85 c0                	test   eax,eax
10090b96:	74 06                	je     0x10090b9e
10090b98:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
10090b9e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10090ba1:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10090ba7:	85 c9                	test   ecx,ecx
10090ba9:	74 07                	je     0x10090bb2
10090bab:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
10090bae:	85 c0                	test   eax,eax
10090bb0:	75 27                	jne    0x10090bd9
10090bb2:	68 68 03 00 00       	push   0x368
10090bb7:	51                   	push   ecx
10090bb8:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
10090bbe:	83 c4 08             	add    esp,0x8
10090bc1:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10090bc4:	85 c0                	test   eax,eax
10090bc6:	74 0c                	je     0x10090bd4
10090bc8:	c7 00 40 52 1c 10    	mov    DWORD PTR [eax],0x101c5240
10090bce:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10090bd1:	5e                   	pop    esi
10090bd2:	5d                   	pop    ebp
10090bd3:	c3                   	ret
10090bd4:	33 c0                	xor    eax,eax
10090bd6:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10090bd9:	5e                   	pop    esi
10090bda:	5d                   	pop    ebp
10090bdb:	c3                   	ret
