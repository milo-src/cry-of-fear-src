
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1008fb00 <.text+0x8eb00>:
1008fb00:	55                   	push   ebp
1008fb01:	8b ec                	mov    ebp,esp
1008fb03:	56                   	push   esi
1008fb04:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1008fb07:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1008fb0a:	85 f6                	test   esi,esi
1008fb0c:	75 13                	jne    0x1008fb21
1008fb0e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
1008fb14:	85 c0                	test   eax,eax
1008fb16:	74 06                	je     0x1008fb1e
1008fb18:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1008fb1e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1008fb21:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
1008fb27:	85 c9                	test   ecx,ecx
1008fb29:	74 07                	je     0x1008fb32
1008fb2b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1008fb2e:	85 c0                	test   eax,eax
1008fb30:	75 27                	jne    0x1008fb59
1008fb32:	68 dc 00 00 00       	push   0xdc
1008fb37:	51                   	push   ecx
1008fb38:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1008fb3e:	83 c4 08             	add    esp,0x8
1008fb41:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
1008fb44:	85 c0                	test   eax,eax
1008fb46:	74 0c                	je     0x1008fb54
1008fb48:	c7 00 c0 77 1c 10    	mov    DWORD PTR [eax],0x101c77c0
1008fb4e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1008fb51:	5e                   	pop    esi
1008fb52:	5d                   	pop    ebp
1008fb53:	c3                   	ret
1008fb54:	33 c0                	xor    eax,eax
1008fb56:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1008fb59:	5e                   	pop    esi
1008fb5a:	5d                   	pop    ebp
1008fb5b:	c3                   	ret
