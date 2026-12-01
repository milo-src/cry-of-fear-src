
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100b7ff0 <.text+0xb6ff0>:
100b7ff0:	55                   	push   ebp
100b7ff1:	8b ec                	mov    ebp,esp
100b7ff3:	56                   	push   esi
100b7ff4:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100b7ff7:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
100b7ffa:	85 f6                	test   esi,esi
100b7ffc:	75 13                	jne    0x100b8011
100b7ffe:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
100b8004:	85 c0                	test   eax,eax
100b8006:	74 06                	je     0x100b800e
100b8008:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
100b800e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
100b8011:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
100b8017:	85 c9                	test   ecx,ecx
100b8019:	74 07                	je     0x100b8022
100b801b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
100b801e:	85 c0                	test   eax,eax
100b8020:	75 27                	jne    0x100b8049
100b8022:	68 0c 01 00 00       	push   0x10c
100b8027:	51                   	push   ecx
100b8028:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
100b802e:	83 c4 08             	add    esp,0x8
100b8031:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
100b8034:	85 c0                	test   eax,eax
100b8036:	74 0c                	je     0x100b8044
100b8038:	c7 00 80 2d 1d 10    	mov    DWORD PTR [eax],0x101d2d80
100b803e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
100b8041:	5e                   	pop    esi
100b8042:	5d                   	pop    ebp
100b8043:	c3                   	ret
100b8044:	33 c0                	xor    eax,eax
100b8046:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
100b8049:	5e                   	pop    esi
100b804a:	5d                   	pop    ebp
100b804b:	c3                   	ret
