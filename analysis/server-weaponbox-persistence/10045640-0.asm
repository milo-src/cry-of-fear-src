
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10045640 <.text+0x44640>:
10045640:	55                   	push   ebp
10045641:	8b ec                	mov    ebp,esp
10045643:	56                   	push   esi
10045644:	8b f1                	mov    esi,ecx
10045646:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
1004564c:	85 c9                	test   ecx,ecx
1004564e:	74 5c                	je     0x100456ac
10045650:	8b 01                	mov    eax,DWORD PTR [ecx]
10045652:	ff 50 20             	call   DWORD PTR [eax+0x20]
10045655:	85 c0                	test   eax,eax
10045657:	74 53                	je     0x100456ac
10045659:	6a 00                	push   0x0
1004565b:	6a 2d                	push   0x2d
1004565d:	8b 4d 08             	mov    ecx,DWORD PTR [ebp+0x8]
10045660:	68 18 df 1a 10       	push   0x101adf18
10045665:	6a 0f                	push   0xf
10045667:	8b 01                	mov    eax,DWORD PTR [ecx]
10045669:	ff 90 94 00 00 00    	call   DWORD PTR [eax+0x94]
1004566f:	83 f8 ff             	cmp    eax,0xffffffff
10045672:	74 41                	je     0x100456b5
10045674:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10045677:	6a 64                	push   0x64
10045679:	6a 00                	push   0x0
1004567b:	83 ec 08             	sub    esp,0x8
1004567e:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10045685:	3f 
10045686:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1004568d:	68 3c b5 1a 10       	push   0x101ab53c
10045692:	6a 03                	push   0x3
10045694:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1004569a:	e8 51 73 0b 00       	call   0x100fc9f0
1004569f:	83 c4 1c             	add    esp,0x1c
100456a2:	b8 01 00 00 00       	mov    eax,0x1
100456a7:	5e                   	pop    esi
100456a8:	5d                   	pop    ebp
100456a9:	c2 04 00             	ret    0x4
100456ac:	6a 00                	push   0x0
100456ae:	68 96 00 00 00       	push   0x96
100456b3:	eb a8                	jmp    0x1004565d
100456b5:	33 c0                	xor    eax,eax
100456b7:	5e                   	pop    esi
100456b8:	5d                   	pop    ebp
100456b9:	c2 04 00             	ret    0x4
