
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100a38e0 <.text+0xa28e0>:
100a38e0:	a1 90 31 22 10       	mov    eax,ds:0x10223190
100a38e5:	56                   	push   esi
100a38e6:	8b f1                	mov    esi,ecx
100a38e8:	85 c0                	test   eax,eax
100a38ea:	0f 84 d7 01 00 00    	je     0x100a3ac7
100a38f0:	8b 8e dc 00 00 00    	mov    ecx,DWORD PTR [esi+0xdc]
100a38f6:	85 c9                	test   ecx,ecx
100a38f8:	74 0b                	je     0x100a3905
100a38fa:	89 88 e0 00 00 00    	mov    DWORD PTR [eax+0xe0],ecx
100a3900:	a1 90 31 22 10       	mov    eax,ds:0x10223190
100a3905:	8b 8e e0 00 00 00    	mov    ecx,DWORD PTR [esi+0xe0]
100a390b:	85 c9                	test   ecx,ecx
100a390d:	74 0b                	je     0x100a391a
100a390f:	89 88 e4 00 00 00    	mov    DWORD PTR [eax+0xe4],ecx
100a3915:	a1 90 31 22 10       	mov    eax,ds:0x10223190
100a391a:	8b 8e e4 00 00 00    	mov    ecx,DWORD PTR [esi+0xe4]
100a3920:	85 c9                	test   ecx,ecx
100a3922:	74 0b                	je     0x100a392f
100a3924:	89 88 e8 00 00 00    	mov    DWORD PTR [eax+0xe8],ecx
100a392a:	a1 90 31 22 10       	mov    eax,ds:0x10223190
100a392f:	8b 8e e8 00 00 00    	mov    ecx,DWORD PTR [esi+0xe8]
100a3935:	85 c9                	test   ecx,ecx
100a3937:	74 0b                	je     0x100a3944
100a3939:	89 88 ec 00 00 00    	mov    DWORD PTR [eax+0xec],ecx
100a393f:	a1 90 31 22 10       	mov    eax,ds:0x10223190
100a3944:	8b 8e ec 00 00 00    	mov    ecx,DWORD PTR [esi+0xec]
100a394a:	85 c9                	test   ecx,ecx
100a394c:	74 0b                	je     0x100a3959
100a394e:	89 88 f0 00 00 00    	mov    DWORD PTR [eax+0xf0],ecx
100a3954:	a1 90 31 22 10       	mov    eax,ds:0x10223190
100a3959:	8b 8e f0 00 00 00    	mov    ecx,DWORD PTR [esi+0xf0]
100a395f:	85 c9                	test   ecx,ecx
100a3961:	74 0b                	je     0x100a396e
100a3963:	89 88 f4 00 00 00    	mov    DWORD PTR [eax+0xf4],ecx
100a3969:	a1 90 31 22 10       	mov    eax,ds:0x10223190
100a396e:	8b 8e f4 00 00 00    	mov    ecx,DWORD PTR [esi+0xf4]
100a3974:	85 c9                	test   ecx,ecx
100a3976:	74 06                	je     0x100a397e
100a3978:	89 88 f8 00 00 00    	mov    DWORD PTR [eax+0xf8],ecx
100a397e:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100a3983:	53                   	push   ebx
100a3984:	bb 01 00 00 00       	mov    ebx,0x1
100a3989:	39 98 90 00 00 00    	cmp    DWORD PTR [eax+0x90],ebx
100a398f:	0f 8c 31 01 00 00    	jl     0x100a3ac6
100a3995:	57                   	push   edi
100a3996:	53                   	push   ebx
100a3997:	e8 e4 5c 07 00       	call   0x10119680
100a399c:	8b f8                	mov    edi,eax
100a399e:	83 c4 04             	add    esp,0x4
100a39a1:	85 ff                	test   edi,edi
100a39a3:	0f 84 0a 01 00 00    	je     0x100a3ab3
100a39a9:	83 be ec 00 00 00 00 	cmp    DWORD PTR [esi+0xec],0x0
100a39b0:	74 3f                	je     0x100a39f1
100a39b2:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
100a39b5:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
100a39bb:	6a 00                	push   0x0
100a39bd:	ff 35 e8 66 22 10    	push   DWORD PTR ds:0x102266e8
100a39c3:	6a 01                	push   0x1
100a39c5:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100a39cb:	a1 90 31 22 10       	mov    eax,ds:0x10223190
100a39d0:	8b 88 f0 00 00 00    	mov    ecx,DWORD PTR [eax+0xf0]
100a39d6:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100a39db:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
100a39e1:	51                   	push   ecx
100a39e2:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100a39e8:	83 c4 14             	add    esp,0x14
100a39eb:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100a39f1:	83 be f0 00 00 00 00 	cmp    DWORD PTR [esi+0xf0],0x0
100a39f8:	74 3f                	je     0x100a3a39
100a39fa:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100a39fd:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100a3a03:	6a 00                	push   0x0
100a3a05:	ff 35 ec 66 22 10    	push   DWORD PTR ds:0x102266ec
100a3a0b:	6a 01                	push   0x1
100a3a0d:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100a3a13:	a1 90 31 22 10       	mov    eax,ds:0x10223190
100a3a18:	8b 88 f4 00 00 00    	mov    ecx,DWORD PTR [eax+0xf4]
100a3a1e:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100a3a23:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
100a3a29:	51                   	push   ecx
100a3a2a:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100a3a30:	83 c4 14             	add    esp,0x14
100a3a33:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100a3a39:	83 be f4 00 00 00 00 	cmp    DWORD PTR [esi+0xf4],0x0
100a3a40:	74 3f                	je     0x100a3a81
100a3a42:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100a3a45:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100a3a4b:	6a 00                	push   0x0
100a3a4d:	ff 35 f0 66 22 10    	push   DWORD PTR ds:0x102266f0
100a3a53:	6a 01                	push   0x1
100a3a55:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100a3a5b:	a1 90 31 22 10       	mov    eax,ds:0x10223190
100a3a60:	8b 88 f8 00 00 00    	mov    ecx,DWORD PTR [eax+0xf8]
100a3a66:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100a3a6b:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
100a3a71:	51                   	push   ecx
100a3a72:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100a3a78:	83 c4 14             	add    esp,0x14
100a3a7b:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100a3a81:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
100a3a87:	85 c9                	test   ecx,ecx
100a3a89:	74 28                	je     0x100a3ab3
100a3a8b:	8b 01                	mov    eax,DWORD PTR [ecx]
100a3a8d:	ff 50 20             	call   DWORD PTR [eax+0x20]
100a3a90:	85 c0                	test   eax,eax
100a3a92:	74 1f                	je     0x100a3ab3
100a3a94:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100a3a97:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100a3a9d:	ff 15 f0 30 22 10    	call   DWORD PTR ds:0x102230f0
100a3aa3:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
100a3aa9:	83 c4 04             	add    esp,0x4
100a3aac:	8b 11                	mov    edx,DWORD PTR [ecx]
100a3aae:	50                   	push   eax
100a3aaf:	57                   	push   edi
100a3ab0:	ff 52 6c             	call   DWORD PTR [edx+0x6c]
100a3ab3:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100a3ab8:	43                   	inc    ebx
100a3ab9:	3b 98 90 00 00 00    	cmp    ebx,DWORD PTR [eax+0x90]
100a3abf:	0f 8e d1 fe ff ff    	jle    0x100a3996
100a3ac5:	5f                   	pop    edi
100a3ac6:	5b                   	pop    ebx
100a3ac7:	5e                   	pop    esi
100a3ac8:	c2 10 00             	ret    0x10
