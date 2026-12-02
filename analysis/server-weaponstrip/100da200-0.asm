
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100da200 <.text+0xd9200>:
100da200:	55                   	push   ebp
100da201:	8b ec                	mov    ebp,esp
100da203:	56                   	push   esi
100da204:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100da207:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
100da20a:	85 f6                	test   esi,esi
100da20c:	75 13                	jne    0x100da221
100da20e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
100da214:	85 c0                	test   eax,eax
100da216:	74 06                	je     0x100da21e
100da218:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
100da21e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
100da221:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
100da227:	85 c9                	test   ecx,ecx
100da229:	74 07                	je     0x100da232
100da22b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
100da22e:	85 c0                	test   eax,eax
100da230:	75 27                	jne    0x100da259
100da232:	68 28 01 00 00       	push   0x128
100da237:	51                   	push   ecx
100da238:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
100da23e:	83 c4 08             	add    esp,0x8
100da241:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
100da244:	85 c0                	test   eax,eax
100da246:	74 0c                	je     0x100da254
100da248:	c7 00 d4 bf 1d 10    	mov    DWORD PTR [eax],0x101dbfd4
100da24e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
100da251:	5e                   	pop    esi
100da252:	5d                   	pop    ebp
100da253:	c3                   	ret
100da254:	33 c0                	xor    eax,eax
100da256:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
100da259:	5e                   	pop    esi
100da25a:	5d                   	pop    ebp
100da25b:	c3                   	ret
