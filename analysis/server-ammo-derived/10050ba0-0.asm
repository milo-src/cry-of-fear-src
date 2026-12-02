
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10050ba0 <.text+0x4fba0>:
10050ba0:	55                   	push   ebp
10050ba1:	8b ec                	mov    ebp,esp
10050ba3:	56                   	push   esi
10050ba4:	8b f1                	mov    esi,ecx
10050ba6:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
10050bac:	85 c9                	test   ecx,ecx
10050bae:	74 5c                	je     0x10050c0c
10050bb0:	8b 01                	mov    eax,DWORD PTR [ecx]
10050bb2:	ff 50 20             	call   DWORD PTR [eax+0x20]
10050bb5:	85 c0                	test   eax,eax
10050bb7:	74 53                	je     0x10050c0c
10050bb9:	6a 00                	push   0x0
10050bbb:	6a 3c                	push   0x3c
10050bbd:	8b 4d 08             	mov    ecx,DWORD PTR [ebp+0x8]
10050bc0:	68 6c 25 1b 10       	push   0x101b256c
10050bc5:	6a 14                	push   0x14
10050bc7:	8b 01                	mov    eax,DWORD PTR [ecx]
10050bc9:	ff 90 94 00 00 00    	call   DWORD PTR [eax+0x94]
10050bcf:	83 f8 ff             	cmp    eax,0xffffffff
10050bd2:	74 41                	je     0x10050c15
10050bd4:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10050bd7:	6a 64                	push   0x64
10050bd9:	6a 00                	push   0x0
10050bdb:	83 ec 08             	sub    esp,0x8
10050bde:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10050be5:	3f 
10050be6:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10050bed:	68 3c b5 1a 10       	push   0x101ab53c
10050bf2:	6a 03                	push   0x3
10050bf4:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10050bfa:	e8 f1 bd 0a 00       	call   0x100fc9f0
10050bff:	83 c4 1c             	add    esp,0x1c
10050c02:	b8 01 00 00 00       	mov    eax,0x1
10050c07:	5e                   	pop    esi
10050c08:	5d                   	pop    ebp
10050c09:	c2 04 00             	ret    0x4
10050c0c:	6a 00                	push   0x0
10050c0e:	68 c8 00 00 00       	push   0xc8
10050c13:	eb a8                	jmp    0x10050bbd
10050c15:	33 c0                	xor    eax,eax
10050c17:	5e                   	pop    esi
10050c18:	5d                   	pop    ebp
10050c19:	c2 04 00             	ret    0x4
