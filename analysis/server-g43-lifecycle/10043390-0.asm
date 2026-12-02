
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10043390 <.text+0x42390>:
10043390:	55                   	push   ebp
10043391:	8b ec                	mov    ebp,esp
10043393:	56                   	push   esi
10043394:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10043397:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1004339a:	85 f6                	test   esi,esi
1004339c:	75 13                	jne    0x100433b1
1004339e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
100433a4:	85 c0                	test   eax,eax
100433a6:	74 06                	je     0x100433ae
100433a8:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
100433ae:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
100433b1:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
100433b7:	85 c9                	test   ecx,ecx
100433b9:	74 07                	je     0x100433c2
100433bb:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
100433be:	85 c0                	test   eax,eax
100433c0:	75 27                	jne    0x100433e9
100433c2:	68 fc 01 00 00       	push   0x1fc
100433c7:	51                   	push   ecx
100433c8:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
100433ce:	83 c4 08             	add    esp,0x8
100433d1:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
100433d4:	85 c0                	test   eax,eax
100433d6:	74 0c                	je     0x100433e4
100433d8:	c7 00 e8 00 1b 10    	mov    DWORD PTR [eax],0x101b00e8
100433de:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
100433e1:	5e                   	pop    esi
100433e2:	5d                   	pop    ebp
100433e3:	c3                   	ret
100433e4:	33 c0                	xor    eax,eax
100433e6:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
100433e9:	5e                   	pop    esi
100433ea:	5d                   	pop    ebp
100433eb:	c3                   	ret
