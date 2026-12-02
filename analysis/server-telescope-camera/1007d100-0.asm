
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1007d100 <.text+0x7c100>:
1007d100:	55                   	push   ebp
1007d101:	8b ec                	mov    ebp,esp
1007d103:	56                   	push   esi
1007d104:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1007d107:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1007d10a:	85 f6                	test   esi,esi
1007d10c:	75 13                	jne    0x1007d121
1007d10e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
1007d114:	85 c0                	test   eax,eax
1007d116:	74 06                	je     0x1007d11e
1007d118:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1007d11e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1007d121:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
1007d127:	85 c9                	test   ecx,ecx
1007d129:	74 07                	je     0x1007d132
1007d12b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1007d12e:	85 c0                	test   eax,eax
1007d130:	75 27                	jne    0x1007d159
1007d132:	68 68 03 00 00       	push   0x368
1007d137:	51                   	push   ecx
1007d138:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1007d13e:	83 c4 08             	add    esp,0x8
1007d141:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
1007d144:	85 c0                	test   eax,eax
1007d146:	74 0c                	je     0x1007d154
1007d148:	c7 00 d8 c7 1b 10    	mov    DWORD PTR [eax],0x101bc7d8
1007d14e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1007d151:	5e                   	pop    esi
1007d152:	5d                   	pop    ebp
1007d153:	c3                   	ret
1007d154:	33 c0                	xor    eax,eax
1007d156:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1007d159:	5e                   	pop    esi
1007d15a:	5d                   	pop    ebp
1007d15b:	c3                   	ret
