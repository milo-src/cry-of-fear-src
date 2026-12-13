
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1003a690 <.text+0x39690>:
1003a690:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
1003a693:	8b 88 b8 00 00 00    	mov    ecx,DWORD PTR [eax+0xb8]
1003a699:	85 c9                	test   ecx,ecx
1003a69b:	74 0f                	je     0x1003a6ac
1003a69d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003a6a2:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1003a6a8:	03 c1                	add    eax,ecx
1003a6aa:	eb 05                	jmp    0x1003a6b1
1003a6ac:	b8 2c e8 1a 10       	mov    eax,0x101ae82c
1003a6b1:	56                   	push   esi
1003a6b2:	50                   	push   eax
1003a6b3:	e8 d8 c2 0d 00       	call   0x10116990
1003a6b8:	83 c4 04             	add    esp,0x4
1003a6bb:	33 f6                	xor    esi,esi
1003a6bd:	0f 1f 00             	nop    DWORD PTR [eax]
1003a6c0:	ff b6 94 22 21 10    	push   DWORD PTR [esi+0x10212294]
1003a6c6:	e8 65 c3 0d 00       	call   0x10116a30
1003a6cb:	83 c6 04             	add    esi,0x4
1003a6ce:	83 c4 04             	add    esp,0x4
1003a6d1:	83 fe 0c             	cmp    esi,0xc
1003a6d4:	72 ea                	jb     0x1003a6c0
1003a6d6:	33 f6                	xor    esi,esi
1003a6d8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [eax+eax*1+0x0]
1003a6df:	00 
1003a6e0:	ff b6 a0 22 21 10    	push   DWORD PTR [esi+0x102122a0]
1003a6e6:	e8 45 c3 0d 00       	call   0x10116a30
1003a6eb:	83 c6 04             	add    esi,0x4
1003a6ee:	83 c4 04             	add    esp,0x4
1003a6f1:	83 fe 08             	cmp    esi,0x8
1003a6f4:	72 ea                	jb     0x1003a6e0
1003a6f6:	33 f6                	xor    esi,esi
1003a6f8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [eax+eax*1+0x0]
1003a6ff:	00 
1003a700:	ff b6 78 22 21 10    	push   DWORD PTR [esi+0x10212278]
1003a706:	e8 25 c3 0d 00       	call   0x10116a30
1003a70b:	83 c6 04             	add    esi,0x4
1003a70e:	83 c4 04             	add    esp,0x4
1003a711:	83 fe 08             	cmp    esi,0x8
1003a714:	72 ea                	jb     0x1003a700
1003a716:	33 f6                	xor    esi,esi
1003a718:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [eax+eax*1+0x0]
1003a71f:	00 
1003a720:	ff b6 80 22 21 10    	push   DWORD PTR [esi+0x10212280]
1003a726:	e8 05 c3 0d 00       	call   0x10116a30
1003a72b:	83 c6 04             	add    esi,0x4
1003a72e:	83 c4 04             	add    esp,0x4
1003a731:	83 fe 0c             	cmp    esi,0xc
1003a734:	72 ea                	jb     0x1003a720
1003a736:	33 f6                	xor    esi,esi
1003a738:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [eax+eax*1+0x0]
1003a73f:	00 
1003a740:	ff b6 8c 22 21 10    	push   DWORD PTR [esi+0x1021228c]
1003a746:	e8 e5 c2 0d 00       	call   0x10116a30
1003a74b:	83 c6 04             	add    esi,0x4
1003a74e:	83 c4 04             	add    esp,0x4
1003a751:	83 fe 08             	cmp    esi,0x8
1003a754:	72 ea                	jb     0x1003a740
1003a756:	68 40 e8 1a 10       	push   0x101ae840
1003a75b:	e8 d0 c2 0d 00       	call   0x10116a30
1003a760:	68 5c e8 1a 10       	push   0x101ae85c
1003a765:	e8 c6 c2 0d 00       	call   0x10116a30
1003a76a:	68 78 e8 1a 10       	push   0x101ae878
1003a76f:	e8 bc c2 0d 00       	call   0x10116a30
1003a774:	68 94 e8 1a 10       	push   0x101ae894
1003a779:	e8 b2 c2 0d 00       	call   0x10116a30
1003a77e:	83 c4 10             	add    esp,0x10
1003a781:	5e                   	pop    esi
1003a782:	c3                   	ret
