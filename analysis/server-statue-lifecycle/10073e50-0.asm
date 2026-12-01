
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10073e50 <.text+0x72e50>:
10073e50:	55                   	push   ebp
10073e51:	8b ec                	mov    ebp,esp
10073e53:	56                   	push   esi
10073e54:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10073e57:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10073e5a:	85 f6                	test   esi,esi
10073e5c:	75 13                	jne    0x10073e71
10073e5e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10073e64:	85 c0                	test   eax,eax
10073e66:	74 06                	je     0x10073e6e
10073e68:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
10073e6e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10073e71:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10073e77:	85 c9                	test   ecx,ecx
10073e79:	74 07                	je     0x10073e82
10073e7b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
10073e7e:	85 c0                	test   eax,eax
10073e80:	75 27                	jne    0x10073ea9
10073e82:	68 04 01 00 00       	push   0x104
10073e87:	51                   	push   ecx
10073e88:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
10073e8e:	83 c4 08             	add    esp,0x8
10073e91:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10073e94:	85 c0                	test   eax,eax
10073e96:	74 0c                	je     0x10073ea4
10073e98:	c7 00 d8 a3 1b 10    	mov    DWORD PTR [eax],0x101ba3d8
10073e9e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10073ea1:	5e                   	pop    esi
10073ea2:	5d                   	pop    ebp
10073ea3:	c3                   	ret
10073ea4:	33 c0                	xor    eax,eax
10073ea6:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10073ea9:	5e                   	pop    esi
10073eaa:	5d                   	pop    ebp
10073eab:	c3                   	ret
