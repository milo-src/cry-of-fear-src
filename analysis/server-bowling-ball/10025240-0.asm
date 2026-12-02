
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10025240 <.text+0x24240>:
10025240:	55                   	push   ebp
10025241:	8b ec                	mov    ebp,esp
10025243:	56                   	push   esi
10025244:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10025247:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1002524a:	85 f6                	test   esi,esi
1002524c:	75 13                	jne    0x10025261
1002524e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10025254:	85 c0                	test   eax,eax
10025256:	74 06                	je     0x1002525e
10025258:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1002525e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10025261:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10025267:	85 c9                	test   ecx,ecx
10025269:	74 07                	je     0x10025272
1002526b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1002526e:	85 c0                	test   eax,eax
10025270:	75 27                	jne    0x10025299
10025272:	68 00 01 00 00       	push   0x100
10025277:	51                   	push   ecx
10025278:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1002527e:	83 c4 08             	add    esp,0x8
10025281:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10025284:	85 c0                	test   eax,eax
10025286:	74 0c                	je     0x10025294
10025288:	c7 00 28 b0 1a 10    	mov    DWORD PTR [eax],0x101ab028
1002528e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10025291:	5e                   	pop    esi
10025292:	5d                   	pop    ebp
10025293:	c3                   	ret
10025294:	33 c0                	xor    eax,eax
10025296:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10025299:	5e                   	pop    esi
1002529a:	5d                   	pop    ebp
1002529b:	c3                   	ret
