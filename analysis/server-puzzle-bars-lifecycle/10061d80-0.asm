
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10061d80 <.text+0x60d80>:
10061d80:	55                   	push   ebp
10061d81:	8b ec                	mov    ebp,esp
10061d83:	56                   	push   esi
10061d84:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10061d87:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10061d8a:	85 f6                	test   esi,esi
10061d8c:	75 13                	jne    0x10061da1
10061d8e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10061d94:	85 c0                	test   eax,eax
10061d96:	74 06                	je     0x10061d9e
10061d98:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
10061d9e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10061da1:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10061da7:	85 c9                	test   ecx,ecx
10061da9:	74 07                	je     0x10061db2
10061dab:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
10061dae:	85 c0                	test   eax,eax
10061db0:	75 27                	jne    0x10061dd9
10061db2:	68 68 03 00 00       	push   0x368
10061db7:	51                   	push   ecx
10061db8:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
10061dbe:	83 c4 08             	add    esp,0x8
10061dc1:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10061dc4:	85 c0                	test   eax,eax
10061dc6:	74 0c                	je     0x10061dd4
10061dc8:	c7 00 84 61 1b 10    	mov    DWORD PTR [eax],0x101b6184
10061dce:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10061dd1:	5e                   	pop    esi
10061dd2:	5d                   	pop    ebp
10061dd3:	c3                   	ret
10061dd4:	33 c0                	xor    eax,eax
10061dd6:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10061dd9:	5e                   	pop    esi
10061dda:	5d                   	pop    ebp
10061ddb:	c3                   	ret
