
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1003aba0 <.text+0x39ba0>:
1003aba0:	55                   	push   ebp
1003aba1:	8b ec                	mov    ebp,esp
1003aba3:	56                   	push   esi
1003aba4:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1003aba7:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1003abaa:	85 f6                	test   esi,esi
1003abac:	75 13                	jne    0x1003abc1
1003abae:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
1003abb4:	85 c0                	test   eax,eax
1003abb6:	74 06                	je     0x1003abbe
1003abb8:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1003abbe:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1003abc1:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
1003abc7:	85 c9                	test   ecx,ecx
1003abc9:	74 07                	je     0x1003abd2
1003abcb:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1003abce:	85 c0                	test   eax,eax
1003abd0:	75 27                	jne    0x1003abf9
1003abd2:	68 fc 01 00 00       	push   0x1fc
1003abd7:	51                   	push   ecx
1003abd8:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1003abde:	83 c4 08             	add    esp,0x8
1003abe1:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
1003abe4:	85 c0                	test   eax,eax
1003abe6:	74 0c                	je     0x1003abf4
1003abe8:	c7 00 dc e8 1a 10    	mov    DWORD PTR [eax],0x101ae8dc
1003abee:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1003abf1:	5e                   	pop    esi
1003abf2:	5d                   	pop    ebp
1003abf3:	c3                   	ret
1003abf4:	33 c0                	xor    eax,eax
1003abf6:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1003abf9:	5e                   	pop    esi
1003abfa:	5d                   	pop    ebp
1003abfb:	c3                   	ret
