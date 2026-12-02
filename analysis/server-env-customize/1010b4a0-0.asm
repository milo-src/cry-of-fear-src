
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1010b4a0 <.text+0x10a4a0>:
1010b4a0:	55                   	push   ebp
1010b4a1:	8b ec                	mov    ebp,esp
1010b4a3:	53                   	push   ebx
1010b4a4:	8b 5d 08             	mov    ebx,DWORD PTR [ebp+0x8]
1010b4a7:	83 fb 04             	cmp    ebx,0x4
1010b4aa:	75 15                	jne    0x1010b4c1
1010b4ac:	8b 45 10             	mov    eax,DWORD PTR [ebp+0x10]
1010b4af:	83 f8 01             	cmp    eax,0x1
1010b4b2:	75 04                	jne    0x1010b4b8
1010b4b4:	8b d8                	mov    ebx,eax
1010b4b6:	eb 32                	jmp    0x1010b4ea
1010b4b8:	85 c0                	test   eax,eax
1010b4ba:	75 25                	jne    0x1010b4e1
1010b4bc:	8d 58 02             	lea    ebx,[eax+0x2]
1010b4bf:	eb 29                	jmp    0x1010b4ea
1010b4c1:	83 fb 05             	cmp    ebx,0x5
1010b4c4:	75 16                	jne    0x1010b4dc
1010b4c6:	8b 45 10             	mov    eax,DWORD PTR [ebp+0x10]
1010b4c9:	83 f8 01             	cmp    eax,0x1
1010b4cc:	75 05                	jne    0x1010b4d3
1010b4ce:	8d 58 01             	lea    ebx,[eax+0x1]
1010b4d1:	eb 17                	jmp    0x1010b4ea
1010b4d3:	85 c0                	test   eax,eax
1010b4d5:	75 0a                	jne    0x1010b4e1
1010b4d7:	8d 58 01             	lea    ebx,[eax+0x1]
1010b4da:	eb 0e                	jmp    0x1010b4ea
1010b4dc:	83 fb 03             	cmp    ebx,0x3
1010b4df:	75 09                	jne    0x1010b4ea
1010b4e1:	33 db                	xor    ebx,ebx
1010b4e3:	39 5d 0c             	cmp    DWORD PTR [ebp+0xc],ebx
1010b4e6:	0f 95 c3             	setne  bl
1010b4e9:	43                   	inc    ebx
1010b4ea:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
1010b4ed:	f6 80 a4 01 00 00 04 	test   BYTE PTR [eax+0x1a4],0x4
1010b4f4:	74 36                	je     0x1010b52c
1010b4f6:	83 fb 01             	cmp    ebx,0x1
1010b4f9:	75 19                	jne    0x1010b514
1010b4fb:	ff 75 14             	push   DWORD PTR [ebp+0x14]
1010b4fe:	68 14 16 1e 10       	push   0x101e1614
1010b503:	53                   	push   ebx
1010b504:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
1010b50a:	83 c4 0c             	add    esp,0xc
1010b50d:	8b c3                	mov    eax,ebx
1010b50f:	5b                   	pop    ebx
1010b510:	5d                   	pop    ebp
1010b511:	c2 10 00             	ret    0x10
1010b514:	83 fb 02             	cmp    ebx,0x2
1010b517:	75 13                	jne    0x1010b52c
1010b519:	ff 75 14             	push   DWORD PTR [ebp+0x14]
1010b51c:	68 1c 16 1e 10       	push   0x101e161c
1010b521:	6a 01                	push   0x1
1010b523:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
1010b529:	83 c4 0c             	add    esp,0xc
1010b52c:	8b c3                	mov    eax,ebx
1010b52e:	5b                   	pop    ebx
1010b52f:	5d                   	pop    ebp
1010b530:	c2 10 00             	ret    0x10
