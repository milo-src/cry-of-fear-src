
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1005d910 <.text+0x5c910>:
1005d910:	55                   	push   ebp
1005d911:	8b ec                	mov    ebp,esp
1005d913:	56                   	push   esi
1005d914:	8b f1                	mov    esi,ecx
1005d916:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
1005d91c:	85 c9                	test   ecx,ecx
1005d91e:	74 5c                	je     0x1005d97c
1005d920:	8b 01                	mov    eax,DWORD PTR [ecx]
1005d922:	ff 50 20             	call   DWORD PTR [eax+0x20]
1005d925:	85 c0                	test   eax,eax
1005d927:	74 53                	je     0x1005d97c
1005d929:	6a 00                	push   0x0
1005d92b:	6a 18                	push   0x18
1005d92d:	8b 4d 08             	mov    ecx,DWORD PTR [ebp+0x8]
1005d930:	68 40 df 1a 10       	push   0x101adf40
1005d935:	6a 08                	push   0x8
1005d937:	8b 01                	mov    eax,DWORD PTR [ecx]
1005d939:	ff 90 94 00 00 00    	call   DWORD PTR [eax+0x94]
1005d93f:	83 f8 ff             	cmp    eax,0xffffffff
1005d942:	74 3e                	je     0x1005d982
1005d944:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1005d947:	6a 64                	push   0x64
1005d949:	6a 00                	push   0x0
1005d94b:	83 ec 08             	sub    esp,0x8
1005d94e:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1005d955:	3f 
1005d956:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1005d95d:	68 3c b5 1a 10       	push   0x101ab53c
1005d962:	6a 03                	push   0x3
1005d964:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1005d96a:	e8 81 f0 09 00       	call   0x100fc9f0
1005d96f:	83 c4 1c             	add    esp,0x1c
1005d972:	b8 01 00 00 00       	mov    eax,0x1
1005d977:	5e                   	pop    esi
1005d978:	5d                   	pop    ebp
1005d979:	c2 04 00             	ret    0x4
1005d97c:	6a 00                	push   0x0
1005d97e:	6a 50                	push   0x50
1005d980:	eb ab                	jmp    0x1005d92d
1005d982:	33 c0                	xor    eax,eax
1005d984:	5e                   	pop    esi
1005d985:	5d                   	pop    ebp
1005d986:	c2 04 00             	ret    0x4
