
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10021b80 <.text+0x20b80>:
10021b80:	55                   	push   ebp
10021b81:	8b ec                	mov    ebp,esp
10021b83:	56                   	push   esi
10021b84:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10021b87:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10021b8a:	85 f6                	test   esi,esi
10021b8c:	75 13                	jne    0x10021ba1
10021b8e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10021b94:	85 c0                	test   eax,eax
10021b96:	74 06                	je     0x10021b9e
10021b98:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
10021b9e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10021ba1:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10021ba7:	85 c9                	test   ecx,ecx
10021ba9:	74 07                	je     0x10021bb2
10021bab:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
10021bae:	85 c0                	test   eax,eax
10021bb0:	75 27                	jne    0x10021bd9
10021bb2:	68 dc 00 00 00       	push   0xdc
10021bb7:	51                   	push   ecx
10021bb8:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
10021bbe:	83 c4 08             	add    esp,0x8
10021bc1:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10021bc4:	85 c0                	test   eax,eax
10021bc6:	74 0c                	je     0x10021bd4
10021bc8:	c7 00 60 a8 1a 10    	mov    DWORD PTR [eax],0x101aa860
10021bce:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10021bd1:	5e                   	pop    esi
10021bd2:	5d                   	pop    ebp
10021bd3:	c3                   	ret
10021bd4:	33 c0                	xor    eax,eax
10021bd6:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10021bd9:	5e                   	pop    esi
10021bda:	5d                   	pop    ebp
10021bdb:	c3                   	ret
