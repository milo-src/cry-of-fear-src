
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

10012340 <.text+0x11340>:
10012340:	55                   	push   ebp
10012341:	8b ec                	mov    ebp,esp
10012343:	53                   	push   ebx
10012344:	56                   	push   esi
10012345:	57                   	push   edi
10012346:	8b 3d 80 da 1a 10    	mov    edi,DWORD PTR ds:0x101ada80
1001234c:	33 db                	xor    ebx,ebx
1001234e:	83 ef 01             	sub    edi,0x1
10012351:	78 34                	js     0x10012387
10012353:	8d 04 1f             	lea    eax,[edi+ebx*1]
10012356:	99                   	cdq
10012357:	2b c2                	sub    eax,edx
10012359:	8b f0                	mov    esi,eax
1001235b:	d1 fe                	sar    esi,1
1001235d:	6b c6 0d             	imul   eax,esi,0xd
10012360:	6a 0c                	push   0xc
10012362:	05 88 da 1a 10       	add    eax,0x101ada88
10012367:	50                   	push   eax
10012368:	ff 75 08             	push   DWORD PTR [ebp+0x8]
1001236b:	e8 03 97 0f 00       	call   0x1010ba73
10012370:	83 c4 0c             	add    esp,0xc
10012373:	85 c0                	test   eax,eax
10012375:	74 17                	je     0x1001238e
10012377:	7e 05                	jle    0x1001237e
10012379:	8d 5e 01             	lea    ebx,[esi+0x1]
1001237c:	eb 05                	jmp    0x10012383
1001237e:	79 03                	jns    0x10012383
10012380:	8d 7e ff             	lea    edi,[esi-0x1]
10012383:	3b df                	cmp    ebx,edi
10012385:	7e cc                	jle    0x10012353
10012387:	5f                   	pop    edi
10012388:	5e                   	pop    esi
10012389:	b0 43                	mov    al,0x43
1001238b:	5b                   	pop    ebx
1001238c:	5d                   	pop    ebp
1001238d:	c3                   	ret
1001238e:	8a 86 88 f4 1a 10    	mov    al,BYTE PTR [esi+0x101af488]
10012394:	5f                   	pop    edi
10012395:	5e                   	pop    esi
10012396:	5b                   	pop    ebx
10012397:	5d                   	pop    ebp
10012398:	c3                   	ret
