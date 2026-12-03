
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

1008b3f0 <.text+0x8a3f0>:
1008b3f0:	55                   	push   ebp
1008b3f1:	8b ec                	mov    ebp,esp
1008b3f3:	83 ec 08             	sub    esp,0x8
1008b3f6:	53                   	push   ebx
1008b3f7:	8b 5d 08             	mov    ebx,DWORD PTR [ebp+0x8]
1008b3fa:	56                   	push   esi
1008b3fb:	8b f1                	mov    esi,ecx
1008b3fd:	57                   	push   edi
1008b3fe:	8b 03                	mov    eax,DWORD PTR [ebx]
1008b400:	89 75 fc             	mov    DWORD PTR [ebp-0x4],esi
1008b403:	89 06                	mov    DWORD PTR [esi],eax
1008b405:	8d 4e 08             	lea    ecx,[esi+0x8]
1008b408:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
1008b40b:	89 46 04             	mov    DWORD PTR [esi+0x4],eax
1008b40e:	8d 43 08             	lea    eax,[ebx+0x8]
1008b411:	50                   	push   eax
1008b412:	e8 89 02 00 00       	call   0x1008b6a0
1008b417:	8d 83 5c 01 00 00    	lea    eax,[ebx+0x15c]
1008b41d:	50                   	push   eax
1008b41e:	8d 8e 5c 01 00 00    	lea    ecx,[esi+0x15c]
1008b424:	e8 77 02 00 00       	call   0x1008b6a0
1008b429:	8d 83 b0 02 00 00    	lea    eax,[ebx+0x2b0]
1008b42f:	50                   	push   eax
1008b430:	8d 8e b0 02 00 00    	lea    ecx,[esi+0x2b0]
1008b436:	e8 65 02 00 00       	call   0x1008b6a0
1008b43b:	8b 83 04 04 00 00    	mov    eax,DWORD PTR [ebx+0x404]
1008b441:	8d 93 1c 04 00 00    	lea    edx,[ebx+0x41c]
1008b447:	89 86 04 04 00 00    	mov    DWORD PTR [esi+0x404],eax
1008b44d:	bf 40 00 00 00       	mov    edi,0x40
1008b452:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
1008b455:	8d b3 08 04 00 00    	lea    esi,[ebx+0x408]
1008b45b:	2b d8                	sub    ebx,eax
1008b45d:	8d 88 14 04 00 00    	lea    ecx,[eax+0x414]
1008b463:	8b 06                	mov    eax,DWORD PTR [esi]
1008b465:	8d 76 1c             	lea    esi,[esi+0x1c]
1008b468:	89 41 f4             	mov    DWORD PTR [ecx-0xc],eax
1008b46b:	8d 52 1c             	lea    edx,[edx+0x1c]
1008b46e:	8b 42 d4             	mov    eax,DWORD PTR [edx-0x2c]
1008b471:	8d 49 1c             	lea    ecx,[ecx+0x1c]
1008b474:	89 41 dc             	mov    DWORD PTR [ecx-0x24],eax
1008b477:	8b 42 d8             	mov    eax,DWORD PTR [edx-0x28]
1008b47a:	89 41 e0             	mov    DWORD PTR [ecx-0x20],eax
1008b47d:	8b 44 0b e4          	mov    eax,DWORD PTR [ebx+ecx*1-0x1c]
1008b481:	89 41 e4             	mov    DWORD PTR [ecx-0x1c],eax
1008b484:	8b 42 e0             	mov    eax,DWORD PTR [edx-0x20]
1008b487:	89 41 e8             	mov    DWORD PTR [ecx-0x18],eax
1008b48a:	8b 42 e4             	mov    eax,DWORD PTR [edx-0x1c]
1008b48d:	89 41 ec             	mov    DWORD PTR [ecx-0x14],eax
1008b490:	8b 42 e8             	mov    eax,DWORD PTR [edx-0x18]
1008b493:	89 41 f0             	mov    DWORD PTR [ecx-0x10],eax
1008b496:	83 ef 01             	sub    edi,0x1
1008b499:	75 c8                	jne    0x1008b463
1008b49b:	8b 5d 08             	mov    ebx,DWORD PTR [ebp+0x8]
1008b49e:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
1008b4a1:	8b 83 08 0b 00 00    	mov    eax,DWORD PTR [ebx+0xb08]
1008b4a7:	89 81 08 0b 00 00    	mov    DWORD PTR [ecx+0xb08],eax
1008b4ad:	8b 83 0c 0b 00 00    	mov    eax,DWORD PTR [ebx+0xb0c]
1008b4b3:	89 81 0c 0b 00 00    	mov    DWORD PTR [ecx+0xb0c],eax
1008b4b9:	8b 83 10 0b 00 00    	mov    eax,DWORD PTR [ebx+0xb10]
1008b4bf:	89 81 10 0b 00 00    	mov    DWORD PTR [ecx+0xb10],eax
1008b4c5:	8b 83 14 0b 00 00    	mov    eax,DWORD PTR [ebx+0xb14]
1008b4cb:	89 81 14 0b 00 00    	mov    DWORD PTR [ecx+0xb14],eax
1008b4d1:	0f b7 83 18 0b 00 00 	movzx  eax,WORD PTR [ebx+0xb18]
1008b4d8:	66 89 81 18 0b 00 00 	mov    WORD PTR [ecx+0xb18],ax
1008b4df:	8b 83 1c 0b 00 00    	mov    eax,DWORD PTR [ebx+0xb1c]
1008b4e5:	89 81 1c 0b 00 00    	mov    DWORD PTR [ecx+0xb1c],eax
1008b4eb:	8b 83 20 0b 00 00    	mov    eax,DWORD PTR [ebx+0xb20]
1008b4f1:	89 81 20 0b 00 00    	mov    DWORD PTR [ecx+0xb20],eax
1008b4f7:	8b 83 24 0b 00 00    	mov    eax,DWORD PTR [ebx+0xb24]
1008b4fd:	89 81 24 0b 00 00    	mov    DWORD PTR [ecx+0xb24],eax
1008b503:	8b 83 28 0b 00 00    	mov    eax,DWORD PTR [ebx+0xb28]
1008b509:	89 81 28 0b 00 00    	mov    DWORD PTR [ecx+0xb28],eax
1008b50f:	8b 83 2c 0b 00 00    	mov    eax,DWORD PTR [ebx+0xb2c]
1008b515:	89 81 2c 0b 00 00    	mov    DWORD PTR [ecx+0xb2c],eax
1008b51b:	8b 83 30 0b 00 00    	mov    eax,DWORD PTR [ebx+0xb30]
1008b521:	89 81 30 0b 00 00    	mov    DWORD PTR [ecx+0xb30],eax
1008b527:	8b 83 34 0b 00 00    	mov    eax,DWORD PTR [ebx+0xb34]
1008b52d:	89 81 34 0b 00 00    	mov    DWORD PTR [ecx+0xb34],eax
1008b533:	8b 83 38 0b 00 00    	mov    eax,DWORD PTR [ebx+0xb38]
1008b539:	89 81 38 0b 00 00    	mov    DWORD PTR [ecx+0xb38],eax
1008b53f:	8b 83 3c 0b 00 00    	mov    eax,DWORD PTR [ebx+0xb3c]
1008b545:	89 81 3c 0b 00 00    	mov    DWORD PTR [ecx+0xb3c],eax
1008b54b:	0f b7 83 40 0b 00 00 	movzx  eax,WORD PTR [ebx+0xb40]
1008b552:	66 89 81 40 0b 00 00 	mov    WORD PTR [ecx+0xb40],ax
1008b559:	8b 83 44 0b 00 00    	mov    eax,DWORD PTR [ebx+0xb44]
1008b55f:	89 81 44 0b 00 00    	mov    DWORD PTR [ecx+0xb44],eax
1008b565:	8b 83 48 0b 00 00    	mov    eax,DWORD PTR [ebx+0xb48]
1008b56b:	89 81 48 0b 00 00    	mov    DWORD PTR [ecx+0xb48],eax
1008b571:	8b 83 4c 0b 00 00    	mov    eax,DWORD PTR [ebx+0xb4c]
1008b577:	89 81 4c 0b 00 00    	mov    DWORD PTR [ecx+0xb4c],eax
1008b57d:	8b 83 50 0b 00 00    	mov    eax,DWORD PTR [ebx+0xb50]
1008b583:	89 81 50 0b 00 00    	mov    DWORD PTR [ecx+0xb50],eax
1008b589:	8b 83 54 0b 00 00    	mov    eax,DWORD PTR [ebx+0xb54]
1008b58f:	89 81 54 0b 00 00    	mov    DWORD PTR [ecx+0xb54],eax
1008b595:	8b 83 58 0b 00 00    	mov    eax,DWORD PTR [ebx+0xb58]
1008b59b:	89 81 58 0b 00 00    	mov    DWORD PTR [ecx+0xb58],eax
1008b5a1:	8b 83 5c 0b 00 00    	mov    eax,DWORD PTR [ebx+0xb5c]
1008b5a7:	89 81 5c 0b 00 00    	mov    DWORD PTR [ecx+0xb5c],eax
1008b5ad:	8b 83 60 0b 00 00    	mov    eax,DWORD PTR [ebx+0xb60]
1008b5b3:	89 81 60 0b 00 00    	mov    DWORD PTR [ecx+0xb60],eax
1008b5b9:	8b 83 64 0b 00 00    	mov    eax,DWORD PTR [ebx+0xb64]
1008b5bf:	89 81 64 0b 00 00    	mov    DWORD PTR [ecx+0xb64],eax
1008b5c5:	8b 83 68 0b 00 00    	mov    eax,DWORD PTR [ebx+0xb68]
1008b5cb:	89 81 68 0b 00 00    	mov    DWORD PTR [ecx+0xb68],eax
1008b5d1:	8b 83 6c 0b 00 00    	mov    eax,DWORD PTR [ebx+0xb6c]
1008b5d7:	89 81 6c 0b 00 00    	mov    DWORD PTR [ecx+0xb6c],eax
1008b5dd:	8b 83 70 0b 00 00    	mov    eax,DWORD PTR [ebx+0xb70]
1008b5e3:	89 81 70 0b 00 00    	mov    DWORD PTR [ecx+0xb70],eax
1008b5e9:	8b 83 74 0b 00 00    	mov    eax,DWORD PTR [ebx+0xb74]
1008b5ef:	89 81 74 0b 00 00    	mov    DWORD PTR [ecx+0xb74],eax
1008b5f5:	8b 83 78 0b 00 00    	mov    eax,DWORD PTR [ebx+0xb78]
1008b5fb:	89 81 78 0b 00 00    	mov    DWORD PTR [ecx+0xb78],eax
1008b601:	8b 83 7c 0b 00 00    	mov    eax,DWORD PTR [ebx+0xb7c]
1008b607:	89 81 7c 0b 00 00    	mov    DWORD PTR [ecx+0xb7c],eax
1008b60d:	8b 83 80 0b 00 00    	mov    eax,DWORD PTR [ebx+0xb80]
1008b613:	89 81 80 0b 00 00    	mov    DWORD PTR [ecx+0xb80],eax
1008b619:	8b 83 84 0b 00 00    	mov    eax,DWORD PTR [ebx+0xb84]
1008b61f:	89 81 84 0b 00 00    	mov    DWORD PTR [ecx+0xb84],eax
1008b625:	8b 83 88 0b 00 00    	mov    eax,DWORD PTR [ebx+0xb88]
1008b62b:	89 81 88 0b 00 00    	mov    DWORD PTR [ecx+0xb88],eax
1008b631:	8b 83 8c 0b 00 00    	mov    eax,DWORD PTR [ebx+0xb8c]
1008b637:	89 81 8c 0b 00 00    	mov    DWORD PTR [ecx+0xb8c],eax
1008b63d:	8b 83 90 0b 00 00    	mov    eax,DWORD PTR [ebx+0xb90]
1008b643:	89 81 90 0b 00 00    	mov    DWORD PTR [ecx+0xb90],eax
1008b649:	8b 83 94 0b 00 00    	mov    eax,DWORD PTR [ebx+0xb94]
1008b64f:	89 81 94 0b 00 00    	mov    DWORD PTR [ecx+0xb94],eax
1008b655:	8b 83 98 0b 00 00    	mov    eax,DWORD PTR [ebx+0xb98]
1008b65b:	89 81 98 0b 00 00    	mov    DWORD PTR [ecx+0xb98],eax
1008b661:	8b 83 9c 0b 00 00    	mov    eax,DWORD PTR [ebx+0xb9c]
1008b667:	89 81 9c 0b 00 00    	mov    DWORD PTR [ecx+0xb9c],eax
1008b66d:	8b 83 a0 0b 00 00    	mov    eax,DWORD PTR [ebx+0xba0]
1008b673:	89 81 a0 0b 00 00    	mov    DWORD PTR [ecx+0xba0],eax
1008b679:	8b 83 a4 0b 00 00    	mov    eax,DWORD PTR [ebx+0xba4]
1008b67f:	89 81 a4 0b 00 00    	mov    DWORD PTR [ecx+0xba4],eax
1008b685:	8b c1                	mov    eax,ecx
1008b687:	0f 10 83 a8 0b 00 00 	movups xmm0,XMMWORD PTR [ebx+0xba8]
1008b68e:	5f                   	pop    edi
1008b68f:	5e                   	pop    esi
1008b690:	0f 11 81 a8 0b 00 00 	movups XMMWORD PTR [ecx+0xba8],xmm0
1008b697:	5b                   	pop    ebx
1008b698:	8b e5                	mov    esp,ebp
1008b69a:	5d                   	pop    ebp
1008b69b:	c2 04 00             	ret    0x4
