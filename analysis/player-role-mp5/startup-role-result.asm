
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

1007a41f <.text+0x7941f>:
1007a41f:	84 db                	test   bl,bl
1007a421:	75 0c                	jne    0x1007a42f
1007a423:	c7 05 3c 33 54 10 01 	mov    DWORD PTR ds:0x1054333c,0x1
1007a42a:	00 00 00 
1007a42d:	eb 2c                	jmp    0x1007a45b
1007a42f:	80 fb 01             	cmp    bl,0x1
1007a432:	75 27                	jne    0x1007a45b
1007a434:	c7 05 3c 33 54 10 02 	mov    DWORD PTR ds:0x1054333c,0x2
1007a43b:	00 00 00 
1007a43e:	eb 1b                	jmp    0x1007a45b
1007a440:	33 c0                	xor    eax,eax
1007a442:	a3 3c 33 54 10       	mov    ds:0x1054333c,eax
1007a447:	84 db                	test   bl,bl
1007a449:	74 10                	je     0x1007a45b
1007a44b:	80 fb 01             	cmp    bl,0x1
1007a44e:	b9 03 00 00 00       	mov    ecx,0x3
1007a453:	0f 44 c1             	cmove  eax,ecx
1007a456:	a3 3c 33 54 10       	mov    ds:0x1054333c,eax
1007a45b:	8b 35 14 a3 13 10    	mov    esi,DWORD PTR ds:0x1013a314
1007a461:	ff d6                	call   esi
1007a463:	85 c0                	test   eax,eax
1007a465:	74 51                	je     0x1007a4b8
1007a467:	ff d6                	call   esi
1007a469:	8d 8d e4 fd ff ff    	lea    ecx,[ebp-0x21c]
1007a46f:	51                   	push   ecx
1007a470:	8b c8                	mov    ecx,eax
1007a472:	8b 10                	mov    edx,DWORD PTR [eax]
1007a474:	ff 52 08             	call   DWORD PTR [edx+0x8]
1007a477:	8b 95 e8 fd ff ff    	mov    edx,DWORD PTR [ebp-0x218]
1007a47d:	8b 8d e4 fd ff ff    	mov    ecx,DWORD PTR [ebp-0x21c]
1007a483:	e8 08 ac 03 00       	call   0x100b5090
1007a488:	66 0f 2e 05 98 ed 14 	ucomisd xmm0,QWORD PTR ds:0x1014ed98
1007a48f:	10 
1007a490:	9f                   	lahf
1007a491:	f6 c4 44             	test   ah,0x44
1007a494:	7a 0a                	jp     0x1007a4a0
1007a496:	c7 05 3c 33 54 10 04 	mov    DWORD PTR ds:0x1054333c,0x4
1007a49d:	00 00 00 
1007a4a0:	66 0f 2e 05 a0 ed 14 	ucomisd xmm0,QWORD PTR ds:0x1014eda0
1007a4a7:	10 
1007a4a8:	9f                   	lahf
1007a4a9:	f6 c4 44             	test   ah,0x44
1007a4ac:	7a 0a                	jp     0x1007a4b8
1007a4ae:	c7 05 3c 33 54 10 04 	mov    DWORD PTR ds:0x1054333c,0x4
1007a4b5:	00 00 00 
