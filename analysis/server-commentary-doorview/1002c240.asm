
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1002c240 <.text+0x2b240>:
1002c240:	55                   	push   ebp
1002c241:	8b ec                	mov    ebp,esp
1002c243:	56                   	push   esi
1002c244:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1002c247:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1002c24a:	85 f6                	test   esi,esi
1002c24c:	75 13                	jne    0x1002c261
1002c24e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
1002c254:	85 c0                	test   eax,eax
1002c256:	74 06                	je     0x1002c25e
1002c258:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1002c25e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1002c261:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
1002c267:	85 c9                	test   ecx,ecx
1002c269:	74 07                	je     0x1002c272
1002c26b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1002c26e:	85 c0                	test   eax,eax
1002c270:	75 27                	jne    0x1002c299
1002c272:	68 00 01 00 00       	push   0x100
1002c277:	51                   	push   ecx
1002c278:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1002c27e:	83 c4 08             	add    esp,0x8
1002c281:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
1002c284:	85 c0                	test   eax,eax
1002c286:	74 0c                	je     0x1002c294
1002c288:	c7 00 34 ca 1a 10    	mov    DWORD PTR [eax],0x101aca34
1002c28e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1002c291:	5e                   	pop    esi
1002c292:	5d                   	pop    ebp
1002c293:	c3                   	ret
1002c294:	33 c0                	xor    eax,eax
1002c296:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1002c299:	5e                   	pop    esi
1002c29a:	5d                   	pop    ebp
1002c29b:	c3                   	ret
