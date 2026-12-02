
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1008ffe0 <.text+0x8efe0>:
1008ffe0:	55                   	push   ebp
1008ffe1:	8b ec                	mov    ebp,esp
1008ffe3:	56                   	push   esi
1008ffe4:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1008ffe7:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1008ffea:	85 f6                	test   esi,esi
1008ffec:	75 13                	jne    0x10090001
1008ffee:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
1008fff4:	85 c0                	test   eax,eax
1008fff6:	74 06                	je     0x1008fffe
1008fff8:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1008fffe:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10090001:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10090007:	85 c9                	test   ecx,ecx
10090009:	74 07                	je     0x10090012
1009000b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1009000e:	85 c0                	test   eax,eax
10090010:	75 27                	jne    0x10090039
10090012:	68 f4 03 00 00       	push   0x3f4
10090017:	51                   	push   ecx
10090018:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1009001e:	83 c4 08             	add    esp,0x8
10090021:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10090024:	85 c0                	test   eax,eax
10090026:	74 0c                	je     0x10090034
10090028:	c7 00 7c 7c 1c 10    	mov    DWORD PTR [eax],0x101c7c7c
1009002e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10090031:	5e                   	pop    esi
10090032:	5d                   	pop    ebp
10090033:	c3                   	ret
10090034:	33 c0                	xor    eax,eax
10090036:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10090039:	5e                   	pop    esi
1009003a:	5d                   	pop    ebp
1009003b:	c3                   	ret
