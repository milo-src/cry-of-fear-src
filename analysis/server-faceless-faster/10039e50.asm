
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10039e50 <.text+0x38e50>:
10039e50:	55                   	push   ebp
10039e51:	8b ec                	mov    ebp,esp
10039e53:	56                   	push   esi
10039e54:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10039e57:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10039e5a:	85 f6                	test   esi,esi
10039e5c:	75 13                	jne    0x10039e71
10039e5e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10039e64:	85 c0                	test   eax,eax
10039e66:	74 06                	je     0x10039e6e
10039e68:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
10039e6e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10039e71:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10039e77:	85 c9                	test   ecx,ecx
10039e79:	74 07                	je     0x10039e82
10039e7b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
10039e7e:	85 c0                	test   eax,eax
10039e80:	75 27                	jne    0x10039ea9
10039e82:	68 6c 03 00 00       	push   0x36c
10039e87:	51                   	push   ecx
10039e88:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
10039e8e:	83 c4 08             	add    esp,0x8
10039e91:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10039e94:	85 c0                	test   eax,eax
10039e96:	74 0c                	je     0x10039ea4
10039e98:	c7 00 e8 e5 1a 10    	mov    DWORD PTR [eax],0x101ae5e8
10039e9e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10039ea1:	5e                   	pop    esi
10039ea2:	5d                   	pop    ebp
10039ea3:	c3                   	ret
10039ea4:	33 c0                	xor    eax,eax
10039ea6:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10039ea9:	5e                   	pop    esi
10039eaa:	5d                   	pop    ebp
10039eab:	c3                   	ret
