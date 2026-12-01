
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10073f70 <.text+0x72f70>:
10073f70:	55                   	push   ebp
10073f71:	8b ec                	mov    ebp,esp
10073f73:	56                   	push   esi
10073f74:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10073f77:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10073f7a:	85 f6                	test   esi,esi
10073f7c:	75 13                	jne    0x10073f91
10073f7e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10073f84:	85 c0                	test   eax,eax
10073f86:	74 06                	je     0x10073f8e
10073f88:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
10073f8e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10073f91:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10073f97:	85 c9                	test   ecx,ecx
10073f99:	74 07                	je     0x10073fa2
10073f9b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
10073f9e:	85 c0                	test   eax,eax
10073fa0:	75 27                	jne    0x10073fc9
10073fa2:	68 04 01 00 00       	push   0x104
10073fa7:	51                   	push   ecx
10073fa8:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
10073fae:	83 c4 08             	add    esp,0x8
10073fb1:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10073fb4:	85 c0                	test   eax,eax
10073fb6:	74 0c                	je     0x10073fc4
10073fb8:	c7 00 b4 a2 1b 10    	mov    DWORD PTR [eax],0x101ba2b4
10073fbe:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10073fc1:	5e                   	pop    esi
10073fc2:	5d                   	pop    ebp
10073fc3:	c3                   	ret
10073fc4:	33 c0                	xor    eax,eax
10073fc6:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10073fc9:	5e                   	pop    esi
10073fca:	5d                   	pop    ebp
10073fcb:	c3                   	ret
