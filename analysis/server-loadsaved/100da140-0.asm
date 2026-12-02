
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100da140 <.text+0xd9140>:
100da140:	55                   	push   ebp
100da141:	8b ec                	mov    ebp,esp
100da143:	56                   	push   esi
100da144:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100da147:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
100da14a:	85 f6                	test   esi,esi
100da14c:	75 13                	jne    0x100da161
100da14e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
100da154:	85 c0                	test   eax,eax
100da156:	74 06                	je     0x100da15e
100da158:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
100da15e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
100da161:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
100da167:	85 c9                	test   ecx,ecx
100da169:	74 07                	je     0x100da172
100da16b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
100da16e:	85 c0                	test   eax,eax
100da170:	75 27                	jne    0x100da199
100da172:	68 e4 00 00 00       	push   0xe4
100da177:	51                   	push   ecx
100da178:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
100da17e:	83 c4 08             	add    esp,0x8
100da181:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
100da184:	85 c0                	test   eax,eax
100da186:	74 0c                	je     0x100da194
100da188:	c7 00 68 c1 1d 10    	mov    DWORD PTR [eax],0x101dc168
100da18e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
100da191:	5e                   	pop    esi
100da192:	5d                   	pop    ebp
100da193:	c3                   	ret
100da194:	33 c0                	xor    eax,eax
100da196:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
100da199:	5e                   	pop    esi
100da19a:	5d                   	pop    ebp
100da19b:	c3                   	ret
