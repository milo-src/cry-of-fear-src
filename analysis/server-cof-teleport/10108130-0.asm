
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10108130 <.text+0x107130>:
10108130:	55                   	push   ebp
10108131:	8b ec                	mov    ebp,esp
10108133:	56                   	push   esi
10108134:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10108137:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1010813a:	85 f6                	test   esi,esi
1010813c:	75 13                	jne    0x10108151
1010813e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10108144:	85 c0                	test   eax,eax
10108146:	74 06                	je     0x1010814e
10108148:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1010814e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10108151:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10108157:	85 c9                	test   ecx,ecx
10108159:	74 07                	je     0x10108162
1010815b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1010815e:	85 c0                	test   eax,eax
10108160:	75 27                	jne    0x10108189
10108162:	68 80 01 00 00       	push   0x180
10108167:	51                   	push   ecx
10108168:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1010816e:	83 c4 08             	add    esp,0x8
10108171:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10108174:	85 c0                	test   eax,eax
10108176:	74 0c                	je     0x10108184
10108178:	c7 00 28 48 1e 10    	mov    DWORD PTR [eax],0x101e4828
1010817e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10108181:	5e                   	pop    esi
10108182:	5d                   	pop    ebp
10108183:	c3                   	ret
10108184:	33 c0                	xor    eax,eax
10108186:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10108189:	5e                   	pop    esi
1010818a:	5d                   	pop    ebp
1010818b:	c3                   	ret
